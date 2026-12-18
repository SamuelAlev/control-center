import 'dart:convert';

import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';

/// What a page answered to an engine's script evaluation: the value it
/// returned, or the error text the engine or the page reported.
///
/// Unlike the shared scripts' tolerant `evaluateJson`, a caller's own script
/// must hear WHY it failed (a syntax error, a thrown exception), so the
/// error is kept rather than collapsed to null.
class BrowserScriptOutcome {
  /// The script produced [value].
  const BrowserScriptOutcome.value(this.value) : error = null;

  /// The script failed with [error].
  const BrowserScriptOutcome.error(String this.error) : value = null;

  /// What the expression evaluated to, as the engine serialized it.
  final Object? value;

  /// Why it failed, or null when it did not.
  final String? error;
}

/// The result of a caller's `evaluate` script.
class BrowserEvaluateResult {
  /// The script returned; [json] is its JSON, cut at [length] characters
  /// when [truncated].
  const BrowserEvaluateResult({
    required this.json,
    required this.length,
    required this.truncated,
  }) : error = null;

  /// The script did not finish.
  const BrowserEvaluateResult.failed(String this.error)
    : json = null,
      length = 0,
      truncated = false;

  /// The returned value as JSON, or null for `undefined` (and on error).
  final String? json;

  /// The full length of the JSON before any cut.
  final int length;

  /// Whether [json] is a prefix of the whole.
  final bool truncated;

  /// Why the script failed, or null.
  final String? error;
}

/// The in-page wrapper around a caller's [script].
///
/// The script is an expression, or a function body that uses `return`; it
/// runs inside an async function, so it may `await`. Its value is serialized
/// IN THE PAGE and cut to [kBrowserEvaluateMaxResultChars] before it leaves,
/// so a page returning a megabyte never sends one. The wrapper evaluates to
/// a JSON string, like every shared script, so the three engines' different
/// value serializations do not matter.
String browserEvaluateWrapper(String script) {
  final body = RegExp(r'\breturn\b').hasMatch(script)
      ? script
      : 'return (\n$script\n);';
  return '''
(async () => {
  try {
    const __ccValue = await (async () => {
$body
    })();
    let json;
    try { json = JSON.stringify(__ccValue); } catch (e) { json = JSON.stringify(String(__ccValue)); }
    if (json === undefined) return JSON.stringify({ ok: true, json: null, length: 0 });
    const length = json.length;
    return JSON.stringify({ ok: true, json: length > $kBrowserEvaluateMaxResultChars ? json.slice(0, $kBrowserEvaluateMaxResultChars) : json, length: length });
  } catch (e) {
    return JSON.stringify({ ok: false, error: String((e && (e.stack || e.message)) || e).slice(0, 2000) });
  }
})()
''';
}

/// Reads what [browserEvaluateWrapper] produced, via an engine's raw
/// [outcome].
BrowserEvaluateResult readEvaluateOutcome(BrowserScriptOutcome outcome) {
  final error = outcome.error;
  if (error != null) {
    return BrowserEvaluateResult.failed(error);
  }
  final raw = outcome.value;
  if (raw is! String) {
    return const BrowserEvaluateResult.failed('the page did not answer');
  }
  final Object? decoded;
  try {
    decoded = jsonDecode(raw);
  } on FormatException {
    return const BrowserEvaluateResult.failed('the page answered garbage');
  }
  if (decoded is! Map) {
    return const BrowserEvaluateResult.failed('the page answered garbage');
  }
  if (decoded['ok'] != true) {
    return BrowserEvaluateResult.failed('${decoded['error'] ?? 'it threw'}');
  }
  final json = decoded['json'];
  final length = decoded['length'];
  return BrowserEvaluateResult(
    json: json is String ? json : null,
    length: length is int ? length : 0,
    truncated: json is String && length is int && length > json.length,
  );
}

/// One tab of the browser.
class BrowserTab {
  /// Creates a [BrowserTab].
  const BrowserTab({
    required this.id,
    required this.url,
    required this.title,
    required this.current,
  });

  /// The engine's handle for it.
  final String id;

  /// Its address, or empty when the engine does not say without switching.
  final String url;

  /// Its title, or empty when the engine does not say.
  final String title;

  /// Whether it is the one being driven.
  final bool current;
}

/// One request the page made.
class BrowserNetworkEntry {
  /// Creates a [BrowserNetworkEntry].
  BrowserNetworkEntry({
    required this.method,
    required this.url,
    this.type,
    this.status,
    this.failure,
  });

  /// The HTTP method, or empty when the engine does not say.
  final String method;

  /// The URL, without credentials or fragment, cut to a readable length.
  final String url;

  /// The resource type (document, script, xhr, fetch, image...), when known.
  String? type;

  /// The response status, once one arrived.
  int? status;

  /// Why it failed, when it did.
  String? failure;

  /// One line for a model.
  String get line {
    final outcome = failure != null
        ? 'failed: $failure'
        : status != null
        ? '$status'
        : 'pending';
    final kind = type == null || type!.isEmpty ? '' : ' [$type]';
    final verb = method.isEmpty ? '' : '$method ';
    return '$verb$url$kind -> $outcome';
  }
}

/// A bounded record of the page's requests, keyed by the engine's request
/// id. Only the method, the URL, the type and the outcome are kept: never a
/// header, a cookie or a body.
class BrowserNetworkRecorder {
  final Map<String, BrowserNetworkEntry> _entries = {};

  /// Records a request leaving.
  void request(
    String id, {
    required String method,
    required String url,
    String? type,
  }) {
    _entries.remove(id);
    _entries[id] = BrowserNetworkEntry(
      method: method,
      url: browserNetworkUrl(url),
      type: type,
    );
    while (_entries.length > kBrowserNetworkMaxEntries) {
      _entries.remove(_entries.keys.first);
    }
  }

  /// Records [id]'s response.
  void response(String id, {int? status, String? type}) {
    final entry = _entries[id];
    if (entry == null) {
      return;
    }
    entry.status = status ?? entry.status;
    if (type != null && type.isNotEmpty) {
      entry.type ??= type;
    }
  }

  /// Records [id] failing.
  void failed(String id, String reason) {
    _entries[id]?.failure = reason.isEmpty ? 'failed' : reason;
  }

  /// The newest [limit] requests, oldest first.
  List<BrowserNetworkEntry> latest(int limit) {
    final all = _entries.values.toList();
    return all.length <= limit ? all : all.sublist(all.length - limit);
  }

  /// Forgets everything.
  void clear() => _entries.clear();
}

/// [url] without credentials or fragment, cut to 300 characters.
String browserNetworkUrl(String url) {
  var out = url;
  final parsed = Uri.tryParse(url);
  if (parsed != null && parsed.hasScheme) {
    out = parsed.replace(userInfo: '').removeFragment().toString();
  }
  return out.length > 300 ? '${out.substring(0, 300)}…' : out;
}

/// What an engine's `network` answer carries.
class BrowserNetworkLog {
  /// Creates a [BrowserNetworkLog].
  const BrowserNetworkLog({required this.entries, this.caveat});

  /// The requests, oldest first.
  final List<BrowserNetworkEntry> entries;

  /// What this engine cannot see, said outside the page's content.
  final String? caveat;
}

/// What clearing a site's data removed, in counts. Never a value.
class BrowserSiteDataCleared {
  /// Creates a [BrowserSiteDataCleared].
  const BrowserSiteDataCleared({
    required this.origin,
    required this.cookies,
    required this.storage,
    this.caveat,
  });

  /// The origin cleared.
  final String origin;

  /// Cookies deleted, or null when the engine cannot count them.
  final int? cookies;

  /// Entries cleared per storage kind (`localStorage`, `sessionStorage`,
  /// `indexedDB`, `caches`).
  final Map<String, int> storage;

  /// What the engine could not clear.
  final String? caveat;
}

/// Clears the page's own storage and counts what it held. Cookies are the
/// engine's job: an HttpOnly cookie is invisible from the page.
const String kBrowserClearStorageScript = '''
(async () => {
  const out = { localStorage: 0, sessionStorage: 0, indexedDB: 0, caches: 0 };
  try { out.localStorage = localStorage.length; localStorage.clear(); } catch (e) {}
  try { out.sessionStorage = sessionStorage.length; sessionStorage.clear(); } catch (e) {}
  try {
    if (indexedDB && indexedDB.databases) {
      for (const d of await indexedDB.databases()) {
        if (d && d.name) { indexedDB.deleteDatabase(d.name); out.indexedDB++; }
      }
    }
  } catch (e) {}
  try {
    if (self.caches) {
      for (const k of await caches.keys()) { await caches.delete(k); out.caches++; }
    }
  } catch (e) {}
  return JSON.stringify({ origin: location.origin, cleared: out });
})()
''';

/// Reads [kBrowserClearStorageScript]'s answer: the origin and the counts.
(String, Map<String, int>) readClearStorageAnswer(Object? value) {
  if (value is! Map) {
    return ('', const {});
  }
  final origin = value['origin'];
  final cleared = value['cleared'];
  return (
    origin is String ? origin : '',
    {
      if (cleared is Map)
        for (final e in cleared.entries)
          if (e.value is int) '${e.key}': e.value as int,
    },
  );
}

/// The page's own record of its requests, for an engine with no network
/// events (WebKit's classic driver): Resource Timing entries plus the
/// navigation. Status only where the browser exposes `responseStatus`.
String browserResourceTimingScript(int limit) =>
    '''
(() => {
  const all = performance.getEntriesByType('navigation').concat(performance.getEntriesByType('resource'));
  const out = all.slice(-$limit).map((e) => ({
    url: String(e.name || ''),
    type: String(e.initiatorType || e.entryType || ''),
    status: typeof e.responseStatus === 'number' && e.responseStatus > 0 ? e.responseStatus : null,
  }));
  return JSON.stringify(out);
})()
''';

/// Reads [browserResourceTimingScript]'s answer.
List<BrowserNetworkEntry> readResourceTimingAnswer(Object? value) => [
  if (value is List)
    for (final e in value)
      if (e is Map && e['url'] is String)
        BrowserNetworkEntry(
          method: '',
          url: browserNetworkUrl(e['url'] as String),
          type: e['type'] is String ? e['type'] as String : null,
          status: e['status'] is int ? e['status'] as int : null,
        ),
];

/// Whether a cookie whose domain is [cookieDomain] is sent to [host].
bool browserCookieDomainMatches(String cookieDomain, String host) {
  final domain = cookieDomain.startsWith('.')
      ? cookieDomain.substring(1)
      : cookieDomain;
  if (domain.isEmpty || host.isEmpty) {
    return false;
  }
  return host == domain || host.endsWith('.$domain');
}

/// The refusal when no site is open to clear.
const String kBrowserNoSiteToClear =
    'No site is open in this tab (it is a blank or internal page), so there '
    'is nothing to clear. Navigate to the site first.';
