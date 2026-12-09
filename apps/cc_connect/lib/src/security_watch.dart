import 'dart:convert';

import 'package:cc_connect/src/binding_store.dart';
import 'package:cc_connect/src/connect_log.dart';
import 'package:cc_connect_core/cc_connect_core.dart';
import 'package:crypto/crypto.dart' as crypto;

/// When a kind of refusal becomes a security signal: [threshold] lines of
/// [event] with [discriminator] inside one [window].
final class SecurityRule {
  /// Creates the rule.
  const SecurityRule(
    this.event,
    this.discriminator, {
    required this.threshold,
    this.window = const Duration(minutes: 10),
  });

  /// The log event counted.
  final String event;

  /// The event's `reason` or `bucket` this rule counts; `*` counts each
  /// value no other rule of the event names, on a counter of its own; empty
  /// for an event that carries neither.
  final String discriminator;

  /// Lines inside one [window] that raise the signal.
  final int threshold;

  /// The counting window.
  final Duration window;
}

/// Every refusal Connect treats as a sign of an attack once it repeats, and
/// how often it must repeat.
///
/// A threshold of 1 is kept for refusals with no innocent cause (a retired
/// or blocked install still calling, a sign-in burned by wrong codes) and
/// for budgets whose exhaustion stops the service for everybody; those
/// count per hour, so a server that keeps calling raises one signal an hour
/// rather than one per window. Everything a healthy deployment produces now
/// and then (a clock that drifted, a retried request, a scanner) needs a
/// burst.
const List<SecurityRule> securityRules = [
  // Signed requests.
  SecurityRule('auth.refused', 'retired', threshold: 1, window: _hour),
  SecurityRule('auth.refused', 'blocked', threshold: 1, window: _hour),
  // An edge may resend one GET; three reuses of a nonce is somebody else.
  SecurityRule('auth.refused', 'replay', threshold: 3),
  SecurityRule('auth.refused', 'signature', threshold: 20),
  SecurityRule('auth.refused', 'digest', threshold: 20),
  SecurityRule('auth.refused', 'stale', threshold: 50),
  SecurityRule('auth.refused', 'malformed', threshold: 100),
  // Seals presented by an install they were not made for, or forged.
  SecurityRule('seal.refused', 'decrypt', threshold: 5),
  SecurityRule('seal.refused', 'malformed', threshold: 20),
  // Sign-ins: guessed confirm codes and another install's login.
  SecurityRule('oauth.claim_refused', 'attempts', threshold: 1, window: _hour),
  SecurityRule('oauth.claim_refused', 'other_login', threshold: 3),
  SecurityRule('oauth.claim_refused', 'code', threshold: 10),
  SecurityRule('oauth.claim_refused', 'verifier', threshold: 10),
  // The consent page posted from somewhere else.
  SecurityRule('oauth.done_refused', 'cross_site', threshold: 5),
  SecurityRule('oauth.done_refused', 'origin', threshold: 5),
  SecurityRule('oauth.done_refused', 'no_origin', threshold: 5),
  SecurityRule('oauth.done_refused', 'token', threshold: 5),
  // Slack hooks with Slack's headers and a signature that does not verify.
  SecurityRule('slack.signature_refused', 'signature', threshold: 5),
  SecurityRule('slack.signature_refused', 'stale', threshold: 20),
  // Budgets everybody shares: dry means nobody is served.
  SecurityRule('ratelimit.hit', 'global', threshold: 1, window: _hour),
  SecurityRule('ratelimit.hit', 'hook_global', threshold: 1, window: _hour),
  SecurityRule('ratelimit.hit', 'verify', threshold: 1, window: _hour),
  SecurityRule('ratelimit.hit', 'github_ceiling', threshold: 1, window: _hour),
  SecurityRule(
    'ratelimit.hit',
    'github_exchange_ceiling',
    threshold: 1,
    window: _hour,
  ),
  SecurityRule(
    'ratelimit.hit',
    'github_app_ceiling',
    threshold: 1,
    window: _hour,
  ),
  // Any other budget, each on its own counter.
  SecurityRule('ratelimit.hit', '*', threshold: 50),
  // One account holding more live repository tokens than the warn cap.
  SecurityRule('github.token_cap', '', threshold: 1, window: _hour),
];

const Duration _hour = Duration(hours: 1);

final class _Count {
  _Count(this.since);

  final DateTime since;
  int count = 0;
}

/// Turns repeated refusals into `security.refusals` lines.
///
/// [observe] sees every line the logger is asked for, before sampling, so
/// the counts are exact: a sampled `auth.refused` line shows one line a
/// minute, this counts each refusal. A counter is keyed by the event and its
/// reason or bucket only, never by an address, install or account, so the
/// counters are a small fixed set whatever is sent.
///
/// A signal is written when a counter reaches its rule's threshold, and
/// again at ten and a hundred times it (and so on) inside the same window,
/// which says how large a burst got without a timer. `security.refusals` is
/// an error line: with a Sentry DSN it is reported there.
final class SecurityWatch {
  /// Creates the watch over [rules], writing to [_log].
  SecurityWatch(
    this._log, {
    List<SecurityRule> rules = securityRules,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now {
    for (final rule in rules) {
      (_rules[rule.event] ??= {})[rule.discriminator] = rule;
    }
  }

  /// Counters kept at once; a value past it is not counted.
  static const int maxCounters = 256;

  final ConnectLog _log;
  final DateTime Function() _clock;
  final Map<String, Map<String, SecurityRule>> _rules = {};
  final Map<String, _Count> _counts = {};

  /// Counts one [event] line carrying [fields] ([ConnectLog.observer]).
  void observe(String event, Map<String, Object?> fields) {
    final rules = _rules[event];
    if (rules == null) {
      return;
    }
    final reason = fields['reason'];
    final bucket = fields['bucket'];
    final field = reason is String
        ? 'reason'
        : bucket is String
        ? 'bucket'
        : null;
    final value = field == null ? '' : fields[field]! as String;
    final rule = rules[value] ?? rules['*'];
    if (rule == null) {
      return;
    }
    final now = _clock();
    final key = '$event\u0000$value';
    var counter = _counts[key];
    if (counter == null || now.difference(counter.since) >= rule.window) {
      if (counter == null && _counts.length >= maxCounters) {
        _counts.removeWhere(
          (_, c) => now.difference(c.since) >= const Duration(hours: 1),
        );
        if (_counts.length >= maxCounters) {
          return;
        }
      }
      counter = _counts[key] = _Count(now);
    }
    final count = ++counter.count;
    if (!_reportsAt(count, rule.threshold)) {
      return;
    }
    _log.event('security.refusals', {
      'source_event': event,
      ?field: value,
      'count': count,
    }, ConnectLogLevel.error);
  }

  /// At the threshold, then at 10, 100, … times it.
  static bool _reportsAt(int count, int threshold) {
    for (var mark = threshold; mark <= count; mark *= 10) {
      if (mark == count) {
        return true;
      }
    }
    return false;
  }
}

/// Notices a server that signs somebody in for the first time, and an
/// account signed in on a server it was never on before.
///
/// A seal opens only for the install it was made for, so a sign-in is the
/// only way an account reaches another server: that is where [signedIn]
/// looks. What is kept, in the [BindingStore], is three kinds of SHA-256
/// digest (an install, an account, an account on an install), never an id.
///
/// Nothing here can change a request's outcome: a store that fails or is
/// full is logged and the sign-in or refresh goes on.
final class SignInSightings {
  /// Creates the sightings over [_bindings], writing to [_log].
  SignInSightings(this._bindings, this._log);

  final BindingStore _bindings;
  final ConnectLog _log;

  /// The digest kept for [kind] and [parts]: 128 bits of a SHA-256, hex.
  static String digest(String kind, List<String> parts) => crypto.sha256
      .convert(
        utf8.encode(['cc-connect/sighting/v1', kind, ...parts].join('\n')),
      )
      .toString()
      .substring(0, 32);

  static String _install(String installId) => digest('install', [installId]);

  static String _account(ConnectProvider provider, String accountId) =>
      digest('account', [provider.name, accountId]);

  static String _pair(
    ConnectProvider provider,
    String accountId,
    String installId,
  ) => digest('pair', [provider.name, accountId, installId]);

  /// A sign-in [installId] just completed on [provider], as [accountId] when
  /// the provider names one. Writes `security.install_first_seen` (warn) for
  /// a server's first sign-in ever, and `security.account_new_install`
  /// (error) when the account is known from another server and new on this
  /// one.
  Future<void> signedIn({
    required String installId,
    required ConnectProvider provider,
    String? accountId,
  }) => _guarded(() async {
    final install = _log.tag(installId);
    if (await _sight(_install(installId)) == Sighting.first) {
      _log.event('security.install_first_seen', {
        'install': install,
        'provider': provider.name,
      }, ConnectLogLevel.warn);
    }
    if (accountId == null || accountId.isEmpty) {
      return;
    }
    // The account before the pair: "known" must mean known before now.
    final account = await _sight(_account(provider, accountId));
    final pair = await _sight(_pair(provider, accountId, installId));
    if (account == Sighting.known && pair == Sighting.first) {
      _log.event('security.account_new_install', {
        'install': install,
        'provider': provider.name,
        if (provider == ConnectProvider.github)
          'github_user_id': int.tryParse(accountId),
      }, ConnectLogLevel.error);
    }
  });

  /// Records a grant that already exists (a refresh), without a line: the
  /// sign-ins made before sightings were kept become known, so only a
  /// later sign-in somewhere else is new.
  Future<void> seen({
    required String installId,
    required ConnectProvider provider,
    required String accountId,
  }) => _guarded(() async {
    await _sight(_install(installId));
    if (accountId.isNotEmpty) {
      await _sight(_account(provider, accountId));
      await _sight(_pair(provider, accountId, installId));
    }
  });

  Future<Sighting> _sight(String digest) async {
    final sighting = await _bindings.sight(digest);
    if (sighting == Sighting.full) {
      _log.sampled('security.sightings_unrecorded', 'full', const {
        'reason': 'full',
      }, ConnectLogLevel.error);
    }
    return sighting;
  }

  Future<void> _guarded(Future<void> Function() body) async {
    try {
      await body();
    } on Object {
      _log.sampled('security.sightings_unrecorded', 'store', const {
        'reason': 'store_unavailable',
      });
    }
  }
}
