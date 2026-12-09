import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:cc_rpc/cc_rpc.dart'
    show
        LocalResourceProxy,
        RemoteResources,
        RemoteResourceResponse,
        RemoteResourceSocket;

/// Opens a capability-scoped loopback facade for the current encrypted session.
Future<LocalResourceProxy> createLocalResourceProxy(
  RemoteResources Function() resources,
) async {
  final listener = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  final random = Random.secure();
  final nonce = base64UrlEncode(
    List<int>.generate(32, (_) => random.nextInt(256)),
  ).replaceAll('=', '');
  final proxy = _LoopbackResourceProxy(
    listener,
    '/_cc_resource/$nonce/',
    resources,
  );
  proxy.start();
  return proxy;
}

// Served only from the session capability and inserted before code-server JS.
// Native WebSocket uses the local listener; this translates root-relative
// code-server sockets to that listener, never to a remote host.
const _nativeWebSocketShim = r'''
(() => {
  const Native = window.WebSocket;
  const root = location.pathname.match(/^(.*\/proxy\/vscode\/[^/]+\/)/)?.[1];
  if (!root) return;
  const cap = root.substring(0, root.indexOf('/proxy/vscode/') + 1);
  window.WebSocket = class extends Native {
    constructor(input, protocols) {
      const uri = new URL(String(input), location.href);
      if (uri.host !== location.host ||
          !['ws:', 'wss:', 'http:', 'https:'].includes(uri.protocol)) {
        throw new DOMException('Only local encrypted resources are available', 'SecurityError');
      }
      const path = uri.pathname.startsWith('/proxy/vscode/')
        ? cap + uri.pathname.substring(1)
        : uri.pathname.startsWith(root)
          ? uri.pathname
          : root + uri.pathname.replace(/^\//, '');
      if (!path.startsWith(root)) {
        throw new DOMException('Socket outside code-server session', 'SecurityError');
      }
      uri.pathname = path;
      uri.protocol = location.protocol === 'https:' ? 'wss:' : 'ws:';
      super(uri.href, protocols);
    }
  };
})();
''';

/// Dart's local WebSocket reports 1005 when its peer closes without a status
/// and 1006 for an abnormal disconnect. Neither is a legal close frame.
/// Retain application codes (including code-server's 4001/4002) verbatim.
int _nativeResourceCloseCode(int? code) => switch (code) {
  null || 1005 => WebSocketStatus.normalClosure,
  1006 || 1015 => WebSocketStatus.internalServerError,
  _ => code,
};

const int _maxStaticCacheBytes = 64 * 1024 * 1024;
const int _maxStaticCacheEntryBytes = 16 * 1024 * 1024;

final RegExp _staticAssetPath = RegExp(
  r'^/proxy/vscode/([^/]+)/((?:(?:stable-[0-9a-fA-F]+/)?static/|_static/).+)$',
);

({String sid, String assetKey})? _codeServerStaticAsset(Uri uri) {
  final match = _staticAssetPath.firstMatch(uri.path);
  if (match == null) {
    return null;
  }
  final sid = match.group(1)!;
  final subpath = match.group(2)!;
  final assetKey = uri.hasQuery ? '$subpath?${uri.query}' : subpath;
  return (sid: sid, assetKey: assetKey);
}

class _CachedStaticAsset {
  const _CachedStaticAsset({
    required this.bytes,
    this.contentType,
    this.contentEncoding,
    this.etag,
  });

  final Uint8List bytes;
  final String? contentType;
  final String? contentEncoding;
  final String? etag;
}

class _LoopbackResourceProxy implements LocalResourceProxy {
  _LoopbackResourceProxy(this._listener, this._prefix, this._resources);

  final HttpServer _listener;
  final String _prefix;
  final RemoteResources Function() _resources;
  final Set<RemoteResourceResponse> _responses = {};
  final Map<RemoteResourceSocket, Future<void> Function()> _sockets = {};
  final Set<Socket> _httpSockets = {};
  final Set<String> _authorizedCodeServerSessions = {};
  final LinkedHashMap<String, _CachedStaticAsset> _staticCache =
      LinkedHashMap();
  int _staticCacheBytes = 0;
  late final StreamSubscription<HttpRequest> _subscription;
  bool _closed = false;

  @override
  Uri get baseUri => Uri(
    scheme: 'http',
    host: '127.0.0.1',
    port: _listener.port,
    path: _prefix,
  );

  void start() {
    _subscription = _listener.listen((request) => unawaited(_serve(request)));
  }

  @override
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    await _subscription.cancel();
    await _listener.close(force: true);
    // Detached HTTP responses are no longer owned by HttpServer.close().
    for (final socket in _httpSockets.toList()) {
      socket.destroy();
    }
    await Future.wait([
      for (final response in _responses) response.close(),
      for (final closeSocket in _sockets.values) closeSocket(),
    ]);
    _responses.clear();
    _sockets.clear();
    _httpSockets.clear();
    _authorizedCodeServerSessions.clear();
    _staticCache.clear();
    _staticCacheBytes = 0;
  }

  _CachedStaticAsset? _touchStaticCache(String key) {
    final entry = _staticCache.remove(key);
    if (entry != null) {
      _staticCache[key] = entry;
    }
    return entry;
  }

  void _putStaticCache(String key, _CachedStaticAsset entry) {
    if (entry.bytes.length > _maxStaticCacheEntryBytes) {
      return;
    }
    final existing = _staticCache.remove(key);
    if (existing != null) {
      _staticCacheBytes -= existing.bytes.length;
    }
    _staticCache[key] = entry;
    _staticCacheBytes += entry.bytes.length;
    while (_staticCacheBytes > _maxStaticCacheBytes && _staticCache.isNotEmpty) {
      final oldestKey = _staticCache.keys.first;
      final removed = _staticCache.remove(oldestKey)!;
      _staticCacheBytes -= removed.bytes.length;
    }
  }

  String? _headerValue(Map<String, List<String>> headers, String name) =>
      headers.entries
          .where((entry) => entry.key.toLowerCase() == name)
          .firstOrNull
          ?.value
          .firstOrNull;

  Future<void> _serve(HttpRequest request) async {
    final expectedHost = '127.0.0.1:${_listener.port}';
    final raw = request.uri.toString();
    final origin = request.headers.value('origin');
    if (_closed ||
        request.connectionInfo?.remoteAddress.address != '127.0.0.1' ||
        request.headers.value(HttpHeaders.hostHeader) != expectedHost ||
        (origin != null && origin != baseUri.origin)) {
      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
      return;
    }
    if (raw == '${_prefix}_cc_native_ws_shim.js') {
      request.response.headers.contentType = ContentType(
        'application',
        'javascript',
      );
      request.response.headers.set(HttpHeaders.cacheControlHeader, 'no-store');
      request.response.write(_nativeWebSocketShim);
      await request.response.close();
      return;
    }
    final route = _resourceRoute(request, raw);
    if (route == null) {
      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
      return;
    }
    final uri = Uri.parse('/$route');
    final headers = <String, List<String>>{};
    request.headers.forEach((name, values) {
      if (!const {
        'host',
        'connection',
        'upgrade',
        'transfer-encoding',
        'content-length',
        'proxy-authorization',
        'proxy-authenticate',
      }.contains(name.toLowerCase())) {
        headers[name] = values;
      }
    });
    if (WebSocketTransformer.isUpgradeRequest(request)) {
      await _serveSocket(request, uri, headers);
      return;
    }
    final staticAsset = request.method == 'GET'
        ? _codeServerStaticAsset(uri)
        : null;
    if (staticAsset != null &&
        _authorizedCodeServerSessions.contains(staticAsset.sid)) {
      final cached = _touchStaticCache(staticAsset.assetKey);
      if (cached != null) {
        final res = request.response;
        res.statusCode = HttpStatus.ok;
        res.headers.set(
          HttpHeaders.cacheControlHeader,
          'private, max-age=86400, immutable',
        );
        if (cached.contentType != null) {
          res.headers.set(HttpHeaders.contentTypeHeader, cached.contentType!);
        }
        if (cached.contentEncoding != null) {
          res.headers.set(
            HttpHeaders.contentEncodingHeader,
            cached.contentEncoding!,
          );
        }
        if (cached.etag != null) {
          res.headers.set(HttpHeaders.etagHeader, cached.etag!);
        }
        res.contentLength = cached.bytes.length;
        res.add(cached.bytes);
        await res.close();
        return;
      }
    }
    RemoteResourceResponse? upstream;
    Future<void>? closing;
    Future<void> closeUpstream() =>
        closing ??= upstream?.close() ?? Future<void>.value();
    var responseStarted = false;
    try {
      upstream = await _resources().request(
        request.method,
        uri,
        headers: headers,
        body: request,
      );
      if (_closed) {
        await upstream.close();
        request.response.statusCode = HttpStatus.serviceUnavailable;
        responseStarted = true;
        await request.response.close();
        return;
      }
      _responses.add(upstream);
      final contentType = _headerValue(upstream.headers, 'content-type') ?? '';
      final inject =
          uri.path.startsWith('/proxy/vscode/') &&
          contentType.toLowerCase().startsWith('text/html') &&
          request.method != 'HEAD' &&
          upstream.statusCode == 200;
      if (uri.path.startsWith('/proxy/vscode/') && uri.pathSegments.length >= 3) {
        final sid = uri.pathSegments[2];
        if (inject) {
          _authorizedCodeServerSessions.add(sid);
        } else if (upstream.statusCode == HttpStatus.unauthorized ||
            upstream.statusCode == HttpStatus.forbidden) {
          _authorizedCodeServerSessions.remove(sid);
        }
      }
      final location = _headerValue(upstream.headers, 'location');
      final redirect = location == null ? null : _redirect(location, uri);
      if (location != null && redirect == null) {
        request.response.statusCode = HttpStatus.badGateway;
        responseStarted = true;
        await request.response.close();
        return;
      }
      request.response.statusCode = upstream.statusCode;
      for (final entry in upstream.headers.entries) {
        final lower = entry.key.toLowerCase();
        if (const {
              'connection',
              'upgrade',
              'transfer-encoding',
              'content-length',
              'keep-alive',
              'proxy-authenticate',
              'proxy-authorization',
              'te',
              'trailers',
              'location',
            }.contains(lower) ||
            (inject && lower == 'content-encoding') ||
            lower == 'cache-control') {
          continue;
        }
        for (final value in entry.value) {
          request.response.headers.add(entry.key, value);
        }
      }
      if (inject) {
        // dart:io adds X-Frame-Options: SAMEORIGIN to every HttpResponse.
        // The server already stripped the editor's frame restriction; remove
        // the local default too, or its nested extension-host iframe is blocked
        // when the app shell and this loopback facade use different ports.
        request.response.headers.removeAll('x-frame-options');
      }
      if (redirect != null) {
        request.response.headers.set('location', redirect);
      }
      final cacheImmutableStatic =
          staticAsset != null &&
          upstream.statusCode == HttpStatus.ok &&
          !inject &&
          !contentType.toLowerCase().startsWith('text/html');
      request.response.headers.set(
        HttpHeaders.cacheControlHeader,
        cacheImmutableStatic
            ? 'private, max-age=86400, immutable'
            : 'no-store',
      );
      final length = _headerValue(upstream.headers, 'content-length');
      final parsedLength = length == null ? null : int.tryParse(length);
      if (!inject && parsedLength != null && parsedLength >= 0) {
        request.response.contentLength = parsedLength;
      }
      final hasBody =
          request.method != 'HEAD' &&
          upstream.statusCode >= 200 &&
          upstream.statusCode != HttpStatus.noContent &&
          upstream.statusCode != HttpStatus.notModified;
      if (hasBody &&
          cacheImmutableStatic &&
          (parsedLength == null || parsedLength <= _maxStaticCacheEntryBytes)) {
        final builder = BytesBuilder(copy: false);
        final iterator = StreamIterator(upstream.body);
        var overflowed = false;
        while (await iterator.moveNext()) {
          builder.add(iterator.current);
          if (builder.length > _maxStaticCacheEntryBytes) {
            overflowed = true;
            break;
          }
        }
        if (!overflowed) {
          final bytes = builder.takeBytes();
          _authorizedCodeServerSessions.add(staticAsset.sid);
          _putStaticCache(
            staticAsset.assetKey,
            _CachedStaticAsset(
              bytes: bytes,
              contentType: contentType.isEmpty ? null : contentType,
              contentEncoding: _headerValue(
                upstream.headers,
                'content-encoding',
              ),
              etag: _headerValue(upstream.headers, 'etag'),
            ),
          );
          request.response.contentLength = bytes.length;
          responseStarted = true;
          request.response.add(bytes);
          await request.response.close();
          await iterator.cancel();
          return;
        }
        request.response.headers.chunkedTransferEncoding =
            request.response.headers.contentLength < 0;
        request.response.persistentConnection = false;
        responseStarted = true;
        await _streamDetached(
          request.response,
          _resumeStream(builder.takeBytes(), iterator),
          closeUpstream,
        );
        return;
      }
      // A detached socket lets us observe the browser's FIN while an upstream
      // body is idle. HttpResponse.done/addStream cannot observe that FIN until
      // the producer finishes, leaking the encrypted resource lane otherwise.
      // A terminal chunk is required for unknown lengths: close-delimited HTTP
      // would turn an interrupted encrypted download into apparent success.
      request.response.headers.chunkedTransferEncoding =
          hasBody && request.response.headers.contentLength < 0;
      request.response.persistentConnection = false;
      responseStarted = true;
      await _streamDetached(
        request.response,
        !hasBody
            ? const Stream<List<int>>.empty()
            : inject
            ? _htmlWithShim(
                upstream.body,
                cspNonce: _nonceFromPolicy(upstream.headers),
              )
            : upstream.body,
        closeUpstream,
      );
    } catch (_) {
      if (!responseStarted) {
        try {
          request.response.statusCode = HttpStatus.badGateway;
          await request.response.close();
        } catch (_) {}
      }
    } finally {
      if (upstream != null) {
        _responses.remove(upstream);
        await closeUpstream();
      }
    }
  }

  Future<void> _streamDetached(
    HttpResponse response,
    Stream<List<int>> body,
    Future<void> Function() abortUpstream,
  ) async {
    final encoded = response.headers.chunkedTransferEncoding
        ? _chunkedBody(body)
        : body;
    final socket = await response.detachSocket();
    _httpSockets.add(socket);
    final disconnected = Completer<void>();
    void signalDisconnect() {
      if (!disconnected.isCompleted) {
        disconnected.complete();
      }
    }

    final incoming = socket.listen(
      (_) {},
      onDone: signalDisconnect,
      onError: (Object _) => signalDisconnect(),
      cancelOnError: true,
    );
    try {
      if (_closed) {
        return;
      }
      await Future.any<void>([
        socket.addStream(encoded),
        disconnected.future.then((_) => abortUpstream()),
      ]);
      if (!disconnected.isCompleted) {
        await socket.flush();
        await socket.close();
      }
    } finally {
      _httpSockets.remove(socket);
      socket.destroy();
      await incoming.cancel();
    }
  }

  Stream<List<int>> _resumeStream(
    Uint8List prefix,
    StreamIterator<Uint8List> iterator,
  ) async* {
    try {
      if (prefix.isNotEmpty) {
        yield prefix;
      }
      while (await iterator.moveNext()) {
        yield iterator.current;
      }
    } finally {
      await iterator.cancel();
    }
  }

  Stream<List<int>> _chunkedBody(Stream<List<int>> source) async* {
    await for (final chunk in source) {
      if (chunk.isEmpty) {
        continue;
      }
      yield ascii.encode('${chunk.length.toRadixString(16)}\r\n');
      yield chunk;
      yield const [13, 10];
    }
    // Only successful upstream completion emits the HTTP end marker.
    yield const [48, 13, 10, 13, 10];
  }

  String? _resourceRoute(HttpRequest request, String raw) {
    if (raw.startsWith(_prefix)) {
      final route = raw.substring(_prefix.length);
      return route.isEmpty ||
              route.startsWith('/') ||
              route.contains('#') ||
              route.startsWith('_cc_resource/')
          ? null
          : route;
    }
    // code-server uses root-relative assets. A same-origin iframe's Referer
    // carries the unguessable capability and its session; never grant this
    // branch to unrelated browser pages or an uncapable direct HTTP request.
    final referer = Uri.tryParse(
      request.headers.value(HttpHeaders.refererHeader) ?? '',
    );
    if (referer == null ||
        referer.scheme != 'http' ||
        referer.host != '127.0.0.1' ||
        referer.port != _listener.port ||
        !referer.path.startsWith('${_prefix}proxy/vscode/')) {
      return null;
    }
    final session = referer.path
        .substring('${_prefix}proxy/vscode/'.length)
        .split('/')
        .first;
    if (session.isEmpty || raw.startsWith('//') || raw.contains('#')) {
      return null;
    }
    final sessionRoot = 'proxy/vscode/$session/';
    if (raw.startsWith('/proxy/vscode/')) {
      return raw.startsWith('/$sessionRoot') ? raw.substring(1) : null;
    }
    return '$sessionRoot${raw.startsWith('/') ? raw.substring(1) : raw}';
  }

  String? _redirect(String value, Uri requested) {
    final parsed = Uri.tryParse(value);
    if (parsed == null || parsed.hasScheme || parsed.hasAuthority) {
      return null;
    }
    if (parsed.path.startsWith('/')) {
      final root = requested.path.startsWith('/proxy/vscode/')
          ? 'proxy/vscode/${requested.pathSegments[2]}/'
          : '';
      final target = parsed.path.startsWith('/proxy/vscode/')
          ? parsed.path.substring(1)
          : '$root${parsed.path.substring(1)}';
      return baseUri
          .replace(
            path: '$_prefix$target',
            query: parsed.hasQuery ? parsed.query : null,
            fragment: parsed.hasFragment ? parsed.fragment : null,
          )
          .toString();
    }
    final resolved = baseUri
        .resolveUri(Uri.parse(requested.toString().substring(1)))
        .resolveUri(parsed);
    return resolved.path.startsWith(_prefix) ? resolved.toString() : null;
  }

  // A CSP nonce is an untrusted header value until its base64 alphabet has
  // been checked. The resulting value is safe in a quoted HTML attribute.
  String? _nonceFromPolicy(Map<String, List<String>> headers) {
    final policy =
        headers.entries
            .where(
              (entry) => entry.key.toLowerCase() == 'content-security-policy',
            )
            .firstOrNull
            ?.value
            .join(';') ??
        '';
    final directives = policy
        .split(_cspDirectiveSeparator)
        .map((s) => s.trim());
    String? script;
    String? scriptElement;
    for (final directive in directives) {
      if (directive.startsWith('script-src-elem ')) {
        scriptElement = directive;
      }
      if (directive.startsWith('script-src ')) {
        script = directive;
      }
    }
    final effective = scriptElement ?? script;
    return effective == null
        ? null
        : _cspNonce.firstMatch(effective)?.group(1);
  }

  String? _nonceFromHtml(String scriptTag) {
    final match = _scriptNonceAttribute.firstMatch(scriptTag);
    return match?.group(1) ?? match?.group(2) ?? match?.group(3);
  }

  Stream<List<int>> _htmlWithShim(
    Stream<Uint8List> source, {
    String? cspNonce,
  }) async* {
    final initial = BytesBuilder(copy: false);
    final iterator = StreamIterator(source);
    try {
      while (await iterator.moveNext()) {
        initial.add(iterator.current);
        if (initial.length > 65536) {
          throw const FormatException('Code-server HTML head too large');
        }
        final bytes = initial.toBytes();
        final html = utf8.decode(bytes, allowMalformed: true);
        final match = _headOpen.firstMatch(html);
        if (match == null) {
          continue;
        }
        final afterHead = html.substring(match.end);
        final firstScript = _scriptOpen.firstMatch(afterHead);
        final headEnd = _headClose.firstMatch(afterHead);
        if (cspNonce == null && firstScript == null && headEnd == null) {
          continue;
        }
        final nonce =
            cspNonce ??
            (firstScript == null
                ? null
                : _nonceFromHtml(firstScript.group(0)!));
        final attribute = nonce == null ? '' : ' nonce="$nonce"';
        final offset = utf8.encode(html.substring(0, match.end)).length;
        yield Uint8List.sublistView(bytes, 0, offset);
        yield utf8.encode(
          '<script$attribute src="${_prefix}_cc_native_ws_shim.js"></script>',
        );
        yield Uint8List.sublistView(bytes, offset);
        while (await iterator.moveNext()) {
          yield iterator.current;
        }
        return;
      }
      throw const FormatException('Code-server HTML has no head');
    } finally {
      await iterator.cancel();
    }
  }

  Future<void> _serveSocket(
    HttpRequest request,
    Uri uri,
    Map<String, List<String>> headers,
  ) async {
    RemoteResourceSocket? remote;
    WebSocket? local;
    Future<void>? closingRemote;
    Future<void> closeRemote([
      int code = WebSocketStatus.normalClosure,
      String reason = '',
    ]) {
      // RemoteResourceSocket.close delegates directly to its callback; it
      // does not coalesce repeated closes.
      return closingRemote ??= remote!.close(code, reason);
    }

    try {
      final protocols =
          request.headers['sec-websocket-protocol']
              ?.expand((value) => value.split(','))
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty)
              .toList() ??
          const <String>[];
      remote = await _resources().connectWebSocket(
        uri,
        headers: headers,
        protocols: protocols,
      );
      if (remote.protocol.isNotEmpty && !protocols.contains(remote.protocol)) {
        throw const FormatException('Unrequested websocket protocol');
      }
      _sockets[remote] = closeRemote;
      local = await WebSocketTransformer.upgrade(
        request,
        protocolSelector: (requested) =>
            remote!.protocol.isEmpty ? null : remote.protocol,
      );
      final socket = local;
      final peer = remote;
      var transferFailed = false;
      void closeFromLocal(int code, String reason) {
        unawaited(closeRemote(code, reason).catchError((Object _) {}));
      }

      final inbound = socket
          .asyncMap((message) => peer.send(message as Object))
          .listen(
            (_) {},
            onDone: () => closeFromLocal(
              _nativeResourceCloseCode(socket.closeCode),
              socket.closeReason ?? '',
            ),
            onError: (Object _) {
              transferFailed = true;
              closeFromLocal(
                WebSocketStatus.internalServerError,
                'Encrypted resource transfer failed',
              );
            },
          );
      var remoteEnded = false;
      try {
        await for (final message in peer.incoming) {
          await socket.addStream(Stream<Object>.value(message));
        }
        remoteEnded = true;
      } catch (_) {
        transferFailed = true;
      } finally {
        await inbound.cancel();
        // An upstream EOF is already a close; sending a default close back
        // would race the original local close (and can affect the next socket).
        if (!remoteEnded && closingRemote == null) {
          await closeRemote(
            transferFailed
                ? WebSocketStatus.internalServerError
                : _nativeResourceCloseCode(socket.closeCode),
            transferFailed
                ? 'Encrypted resource transfer failed'
                : socket.closeReason ?? '',
          );
        }
        if (closingRemote != null) {
          await closingRemote;
        }
        await socket.close(
          transferFailed
              ? WebSocketStatus.internalServerError
              : _nativeResourceCloseCode(peer.closeCode),
          transferFailed
              ? 'Encrypted resource transfer failed'
              : peer.closeReason ?? '',
        );
      }
    } catch (_) {
      if (local == null) {
        request.response.statusCode = HttpStatus.badGateway;
        try {
          await request.response.close();
        } catch (_) {}
      } else {
        await local.close(WebSocketStatus.internalServerError);
      }
    } finally {
      if (remote != null) {
        _sockets.remove(remote);
        if (local == null) {
          await closeRemote();
        }
      }
    }
  }
}

// Compiled once: the shim scans every chunk of a proxied HTML head and the
// nonce lookups run per request.
final RegExp _cspDirectiveSeparator = RegExp('[;,]');
final RegExp _cspNonce = RegExp(r"'nonce-([A-Za-z0-9+/_=-]+)'");
final RegExp _scriptNonceAttribute = RegExp(
  r'''(?:^|\s)nonce\s*=\s*(?:\"([A-Za-z0-9+/_=-]+)\"|'([A-Za-z0-9+/_=-]+)'|([A-Za-z0-9+/_=-]+))''',
  caseSensitive: false,
);
final RegExp _headOpen = RegExp(r'<head(?:\s[^>]*)?>', caseSensitive: false);
final RegExp _scriptOpen = RegExp(r'<script\b[^>]*>', caseSensitive: false);
final RegExp _headClose = RegExp(r'</head\s*>', caseSensitive: false);
