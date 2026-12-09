import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:cc_connect/src/connect_log.dart';
import 'package:cc_connect/src/secrets.dart';
import 'package:cc_connect/src/upstream_http.dart';

/// How a batch of log lines is written into one request body.
enum LogPushFormat {
  /// One JSON array of the lines' objects (`application/json`).
  json('json'),

  /// One line per object (`application/x-ndjson`).
  ndjson('ndjson');

  const LogPushFormat(this.wire);

  /// The `CONNECT_LOG_PUSH_FORMAT` value.
  final String wire;

  /// The format named [wire], or null.
  static LogPushFormat? fromWire(String wire) {
    for (final format in values) {
      if (format.wire == wire) {
        return format;
      }
    }
    return null;
  }
}

/// The checked `CONNECT_LOG_PUSH_URL`: where log lines are posted.
final class LogPushTarget {
  LogPushTarget._(this.url);

  /// Parses [raw], or null when it is not an absolute `https` URL without
  /// credentials or a fragment. Plain `http` is taken only for a host that
  /// is not on the internet: loopback, or a name under `.internal` (a
  /// platform's private network, which no public resolver answers).
  static LogPushTarget? tryParse(String raw) {
    final uri = Uri.tryParse(raw.trim());
    if (uri == null ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasFragment) {
      return null;
    }
    final host = uri.host.toLowerCase();
    final private =
        host == 'localhost' ||
        host == '127.0.0.1' ||
        host == '::1' ||
        host.endsWith('.internal');
    if (uri.scheme != 'https' && !(uri.scheme == 'http' && private)) {
      return null;
    }
    return LogPushTarget._(uri);
  }

  /// The ingest URL.
  final Uri url;

  /// The host (added to the upstream allowlist under [scheme]).
  String get host => url.host;

  /// `https`, or `http` for a private host.
  String get scheme => url.scheme;
}

/// Posts every log line Connect writes to a log store, in batches, so the
/// lines outlive the platform's own log retention and can be searched.
///
/// Fire-and-forget, like the Sentry reporter: [add] never blocks and never
/// throws, one request is in flight at a time and each is bounded by
/// [timeout]. Lines wait in memory, at most [maxQueued]; when the store is
/// down longer than that holds, the oldest lines are dropped and counted in
/// a `log.push_dropped` line. A failed batch is retried with a doubling
/// wait of up to a minute, except one the store refused as a request (a
/// 4xx other than 408 and 429), which no retry would get through.
final class LogPushSink {
  /// Creates the sink. [flushEvery] of zero starts no timer (tests call
  /// [flush]).
  LogPushSink({
    required this.target,
    required this._http,
    required this._log,
    this.authorization,
    this.format = LogPushFormat.json,
    DateTime Function()? clock,
    Duration flushEvery = const Duration(seconds: 2),
    this.maxBatchLines = 500,
    this.maxBatchBytes = 512 * 1024,
    this.maxQueued = 10000,
    this.timeout = const Duration(seconds: 5),
  }) : _clock = clock ?? DateTime.now {
    if (flushEvery > Duration.zero) {
      _timer = Timer.periodic(flushEvery, (_) => unawaited(flush()));
    }
  }

  /// Where batches go.
  final LogPushTarget target;

  /// The `Authorization` header value (`CONNECT_LOG_PUSH_AUTHORIZATION`).
  final SecretSource? authorization;

  /// The body format.
  final LogPushFormat format;

  /// Lines per request.
  final int maxBatchLines;

  /// Body bytes per request (one line always goes, whatever its size).
  final int maxBatchBytes;

  /// Lines held while the store does not take them.
  final int maxQueued;

  /// Bound on one request.
  final Duration timeout;

  final UpstreamHttp _http;
  final ConnectLog _log;
  final DateTime Function() _clock;
  final Queue<String> _queue = Queue();
  Timer? _timer;
  Future<void>? _sending;
  DateTime? _retryAt;
  int _failures = 0;
  int _dropped = 0;
  bool _closed = false;

  /// Lines waiting to be sent.
  int get queued => _queue.length;

  /// Queues one log [line] ([ConnectLog.pusher]).
  void add(String line) {
    if (_closed) {
      return;
    }
    _queue.add(line);
    _trim();
  }

  void _trim() {
    while (_queue.length > maxQueued) {
      _queue.removeFirst();
      _dropped++;
    }
  }

  /// Sends one batch unless one is in flight or a retry is not due yet.
  Future<void> flush({bool force = false}) {
    final sending = _sending;
    if (sending != null) {
      return sending;
    }
    final retryAt = _retryAt;
    if (_queue.isEmpty ||
        (!force && retryAt != null && _clock().isBefore(retryAt))) {
      return Future.value();
    }
    return _sending = _sendBatch().whenComplete(() => _sending = null);
  }

  Future<void> _sendBatch() async {
    final batch = <String>[];
    var bytes = 0;
    while (_queue.isNotEmpty && batch.length < maxBatchLines) {
      final size = utf8.encode(_queue.first).length + 1;
      if (batch.isNotEmpty && bytes + size > maxBatchBytes) {
        break;
      }
      bytes += size;
      batch.add(_queue.removeFirst());
    }
    final (reason, retry) = await _post(batch);
    if (reason == null) {
      _failures = 0;
      _retryAt = null;
    } else {
      if (retry) {
        // Back at the front, oldest first; the cap then drops the oldest.
        for (final line in batch.reversed) {
          _queue.addFirst(line);
        }
        _trim();
      } else {
        _dropped += batch.length;
      }
      _failures++;
      final wait = Duration(seconds: 1 << _failures.clamp(1, 6));
      _retryAt = _clock().add(
        wait > const Duration(minutes: 1) ? const Duration(minutes: 1) : wait,
      );
      _log.sampled('log.push_failed', '', {'reason': reason});
    }
    if (_dropped > 0 && !_closed) {
      final dropped = _dropped;
      _dropped = 0;
      _log.event('log.push_dropped', {'count': dropped}, ConnectLogLevel.warn);
    }
  }

  /// Posts [batch]: null when the store took it, otherwise why not and
  /// whether sending it again could work.
  Future<(String?, bool)> _post(List<String> batch) async {
    final ndjson = format == LogPushFormat.ndjson;
    final body = ndjson ? '${batch.join('\n')}\n' : '[${batch.join(',')}]';
    final authorization = this.authorization?.value ?? '';
    try {
      final response = await _http
          .send(
            UpstreamRequest(
              'POST',
              target.url,
              headers: {
                'content-type': ndjson
                    ? 'application/x-ndjson'
                    : 'application/json',
                if (authorization.isNotEmpty) 'authorization': authorization,
              },
              body: utf8.encode(body),
            ),
          )
          .timeout(timeout);
      if (response.ok) {
        return (null, false);
      }
      final status = response.status;
      return (
        'status_$status',
        status >= 500 || status == 429 || status == 408,
      );
    } on TimeoutException {
      return ('timeout', true);
    } on UpstreamUnavailable {
      return ('unavailable', true);
    } on Object {
      return ('error', true);
    }
  }

  /// Stops the timer and gives what is queued one last chance, for at most
  /// [grace]. Lines still queued after it are lost with the process.
  Future<void> close({Duration grace = const Duration(seconds: 3)}) async {
    if (_closed) {
      return;
    }
    _closed = true;
    _timer?.cancel();
    final deadline = _clock().add(grace);
    try {
      await (() async {
        await _sending;
        while (_queue.isNotEmpty && _clock().isBefore(deadline)) {
          final before = _queue.length;
          await flush(force: true);
          if (_queue.length >= before) {
            break; // The store is not taking them.
          }
        }
      })().timeout(grace);
    } on Object {
      // Shutting down either way.
    }
  }
}
