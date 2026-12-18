// Drives an enclosed Firefox over WebDriver BiDi.
//
// Firefox's remote agent answers BiDi only — `/json/version` 404s, no CDP
// fallback. One WebSocket of `{id, method, params}` / `{type: event}`,
// addressed to a browsing context.
//
// `Host` must name the port Firefox itself listens on: the host reaches it
// through a socat relay on a different port, and Firefox rejects the upgrade
// with a bare `400` otherwise. `--remote-allow-hosts` does not fix the port
// check. No screencast — live view polls JPEG stills. No "can I go back?" —
// `traverseHistory` errors when empty, so the client tracks its own index.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/rigs/domain/value_objects/browser_url.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_browser_engine.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/rigs/browser_engine_client.dart';
import 'package:cc_infra/src/rigs/browser_permission_host.dart';
import 'package:cc_infra/src/rigs/browser_permission_probe.dart';
import 'package:cc_infra/src/rigs/browser_permission_script.dart';

/// A BiDi command came back as an error.
class BidiException extends BrowserEngineException {
  /// Creates a [BidiException].
  const BidiException(super.message, {this.error}) : super();

  /// BiDi's own error token (`no such history entry`, `no such element`, …),
  /// which is stable across versions and is what callers branch on.
  final String? error;

  @override
  String toString() =>
      'BidiException${error == null ? '' : ' ($error)'}: $message';
}

/// Drives one Firefox browsing context over WebDriver BiDi.
class BidiClient extends ScriptedBrowserEngineClient
    with BrowserPermissionHost {
  BidiClient._(this._socket, {required this.hostAuthority});

  /// The authority (`127.0.0.1:9223`) the remote agent believes it serves.
  ///
  /// Kept for diagnostics: it is the single most common reason an attach
  /// fails, and an error that names it saves the next person the hour this
  /// cost the first time.
  final String hostAuthority;

  final WebSocket _socket;

  StreamSubscription<dynamic>? _sub;
  final Map<int, Completer<Map<String, dynamic>>> _pending = {};
  final StreamController<BrowserPageEvent> _pageEvents =
      StreamController<BrowserPageEvent>.broadcast();

  int _nextId = 1;
  String? _sessionId;
  String? _context;
  bool _closed = false;

  /// The current tab's requests, once [network] has asked for them.
  final BrowserNetworkRecorder _network = BrowserNetworkRecorder();

  /// Whether the `network.*` events are subscribed. Not at start: a busy page
  /// sends a notification per request, so they flow only after a caller asks.
  bool _networkSubscribed = false;

  /// The client's model of the session history.
  ///
  /// BiDi reports neither the history length nor the current index, and the
  /// toolbar has to decide whether to offer back and forward BEFORE anyone
  /// presses them. So navigations push and traversals move an index here, and
  /// the engine stays authoritative at the moment of truth: [goHistory] asks
  /// it to move and believes the answer, correcting this model when the two
  /// disagree.
  int _historyIndex = 0;
  int _historyLength = 1;

  /// Whether a load is in flight, from the navigation events.
  bool _loading = false;

  /// The default per-command deadline. Generous: a BiDi command can be
  /// waiting on a page, not just on the agent.
  static const Duration _commandTimeout = Duration(seconds: 45);

  /// The BiDi events this client needs. Nothing else is subscribed: an
  /// unsubscribed event is never sent, and `network.*` on a busy page is a
  /// notification per request.
  static const List<String> _subscriptions = [
    'browsingContext.navigationStarted',
    'browsingContext.load',
    'browsingContext.fragmentNavigated',
    'log.entryAdded',
    'script.message',
  ];

  @override
  RigBrowserEngine get engine => RigBrowserEngine.firefox;

  @override
  Stream<BrowserPageEvent> get pageEvents => _pageEvents.stream;

  /// The browsing context being driven, once the session exists.
  String? get contextId => _context;

  /// Connects to Firefox's remote agent at [host]:[port] and opens a session.
  ///
  /// [guestPort] is the port the agent listens on INSIDE the guest, which is
  /// not [port] when a relay sits between them. It becomes the `Host` header;
  /// see the library comment for why that is not optional.
  static Future<BidiClient> attach({
    required String host,
    required int port,
    required int guestPort,
    Duration timeout = const Duration(seconds: 60),
  }) async {
    final authority = '$host:$guestPort';
    final deadline = DateTime.now().add(timeout);
    Object? lastError;
    while (DateTime.now().isBefore(deadline)) {
      try {
        // Handed straight to the client, which closes it in `close()`.
        // ignore: close_sinks
        final socket = await WebSocket.connect(
          'ws://$host:$port/session',
          headers: {'Host': authority},
        ).timeout(const Duration(seconds: 15));
        final client = BidiClient._(socket, hostAuthority: authority);
        client._bind();
        await client._start();
        return client;
      } on BidiException catch (e) {
        // Firefox allows ONE BiDi session at a time and ties it to its
        // WebSocket, so this can only mean a previous client's socket is
        // still half-open — a server that restarted while the rig kept
        // running. Retrying cannot clear it, and the fix is to restart the
        // browser, so say that instead of spending the whole budget.
        if (e.error == 'session not created' &&
            e.message.contains('Maximum number of active sessions')) {
          throw BidiException(
            'Firefox already has a WebDriver BiDi session open and allows only '
            'one. Another client is still attached, or a previous one did not '
            'close cleanly. Close and reopen the rig to get a fresh browser.',
            error: e.error,
          );
        }
        lastError = e;
        await Future<void>.delayed(const Duration(milliseconds: 500));
      } on Object catch (e) {
        lastError = e;
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }
    }
    throw BidiException(
      'Firefox did not accept a WebDriver BiDi session on $host:$port '
      '(Host: $authority) within ${timeout.inSeconds}s. Last error: '
      '$lastError',
    );
  }

  void _bind() {
    _sub = _socket.listen(
      _onFrame,
      onDone: _onDone,
      onError: (Object e) => _onDone(),
      cancelOnError: true,
    );
  }

  Future<void> _start() async {
    final session = await _send('session.new', {
      // An empty capability set on purpose. Everything this client needs is a
      // BiDi command, and a requested capability that Firefox cannot match
      // fails the whole session — a rig that refuses to open because of a
      // preference nobody reads is the worst possible trade.
      'capabilities': {'alwaysMatch': <String, dynamic>{}},
    });
    _sessionId = session['sessionId'] as String?;
    await _refreshContext();
    await _send('session.subscribe', {'events': _subscriptions});
    await _installPermissionInterceptor();
  }

  Future<void> _installPermissionInterceptor() async {
    try {
      await _send('script.addPreloadScript', {
        'functionDeclaration': kBrowserPermissionPreloadFunction,
        'arguments': [
          {
            'type': 'channel',
            'value': {
              'channel': kBrowserPermissionChannel,
              'ownership': 'root',
            },
          },
        ],
      });
      await evaluateJson(kBrowserPermissionInstallScript);
    } on Object catch (e) {
      CcInfraLog.debug('rig/bidi: permission interceptor skipped: $e');
    }
  }

  @override
  Future<void> installPermissionInterceptor() =>
      _installPermissionInterceptor();

  @override
  Future<void> resolvePermissionProbe(
    BrowserPermissionProbe probe, {
    required bool allow,
  }) async {
    await evaluateJson(browserPermissionResolveScript(probe.id, allow: allow));
  }

  /// Learns (or re-learns) which browsing context to drive.
  Future<void> _refreshContext() async {
    final tree = await _send('browsingContext.getTree', const {});
    final contexts = tree['contexts'];
    if (contexts is! List || contexts.isEmpty) {
      throw const BidiException(
        'Firefox reported no browsing context to drive',
      );
    }
    final first = contexts.first;
    if (first is! Map || first['context'] is! String) {
      throw const BidiException('Firefox reported a malformed context tree');
    }
    _context = first['context'] as String;
  }

  String get _ctx {
    final context = _context;
    if (context == null) {
      throw const BidiException('The BiDi session has no browsing context');
    }
    return context;
  }

  Future<Map<String, dynamic>> _send(
    String method,
    Map<String, dynamic> params, {
    Duration? timeout,
  }) {
    if (_closed) {
      return Future.error(const BidiException('The BiDi client is closed'));
    }
    final id = _nextId++;
    final completer = Completer<Map<String, dynamic>>();
    _pending[id] = completer;
    _socket.add(jsonEncode({'id': id, 'method': method, 'params': params}));
    return completer.future.timeout(
      timeout ?? _commandTimeout,
      onTimeout: () {
        // The pending entry is dropped here, not left behind: a page that
        // never settles would otherwise pin one completer per attempt for the
        // life of the rig.
        _pending.remove(id);
        throw BidiException('$method timed out');
      },
    );
  }

  void _onFrame(dynamic raw) {
    if (raw is! String) {
      return;
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return;
    }
    if (decoded is! Map) {
      return;
    }
    final message = decoded.cast<String, dynamic>();
    switch (message['type']) {
      case 'success':
        final completer = _pending.remove(message['id'] as int?);
        final result = message['result'];
        completer?.complete(
          result is Map ? result.cast<String, dynamic>() : <String, dynamic>{},
        );
      case 'error':
        final completer = _pending.remove(message['id'] as int?);
        completer?.completeError(
          BidiException(
            '${message['message'] ?? 'the command failed'}',
            error: message['error'] as String?,
          ),
        );
      case 'event':
        _onEvent(
          message['method'] as String? ?? '',
          message['params'] is Map
              ? (message['params'] as Map).cast<String, dynamic>()
              : const <String, dynamic>{},
        );
    }
  }

  void _onEvent(String method, Map<String, dynamic> params) {
    // Every browsing-context event names its context. A subframe's navigation
    // is not the address bar's business, and an ad iframe navigates
    // constantly — filtering here is what keeps the toolbar showing the page
    // a person is actually on.
    final isMainContext = params['context'] == _context;
    switch (method) {
      case 'browsingContext.navigationStarted':
        if (isMainContext) {
          _loading = true;
          _emit(const BrowserPageLoadingChanged(loading: true));
        }
      case 'browsingContext.load':
        if (isMainContext) {
          _loading = false;
          _emit(const BrowserPageLoadingChanged(loading: false));
          final url = params['url'];
          if (url is String) {
            _pushHistory();
            _emitVisibleUrl(url);
          }
        }
      case 'browsingContext.fragmentNavigated':
        if (isMainContext) {
          final url = params['url'];
          if (url is String) {
            _pushHistory();
            _emitVisibleUrl(url);
          }
        }
      case 'log.entryAdded':
        final text = params['text'];
        if (text is String && text.isNotEmpty) {
          recordConsole('[${params['level'] ?? 'log'}] $text');
        }
      case 'network.beforeRequestSent':
        final request = params['request'];
        if ((isMainContext || params['context'] == null) &&
            request is Map &&
            request['request'] is String) {
          final destination = request['destination'];
          final initiator = request['initiatorType'];
          _network.request(
            request['request'] as String,
            method: '${request['method'] ?? ''}',
            url: '${request['url'] ?? ''}',
            type: destination is String && destination.isNotEmpty
                ? destination
                : initiator is String
                ? initiator
                : null,
          );
        }
      case 'network.responseCompleted':
        final request = params['request'];
        final response = params['response'];
        if (request is Map && request['request'] is String) {
          _network.response(
            request['request'] as String,
            status: response is Map && response['status'] is int
                ? response['status'] as int
                : null,
            type: response is Map && response['mimeType'] is String
                ? response['mimeType'] as String
                : null,
          );
        }
      case 'network.fetchError':
        final request = params['request'];
        if (request is Map && request['request'] is String) {
          _network.failed(
            request['request'] as String,
            '${params['errorText'] ?? ''}',
          );
        }
      case 'script.message':
        if (params['channel'] == kBrowserPermissionChannel) {
          final probe = BrowserPermissionProbe.parse(
            _unwrapBidiValue(params['data']),
          );
          if (probe != null) {
            emitPermissionProbe(probe);
          }
        }
    }
  }

  static Object? _unwrapBidiValue(Object? data) {
    if (data is Map && data['value'] != null) {
      return data['value'];
    }
    return data;
  }

  void _emit(BrowserPageEvent event) {
    if (!_pageEvents.isClosed) {
      _pageEvents.add(event);
    }
  }

  void _emitVisibleUrl(String url) {
    final visible = visibleBrowserUrl(url);
    if (visible.isNotEmpty) {
      _emit(BrowserPageUrlChanged(visible));
    }
  }

  /// Records a forward navigation in the history model.
  ///
  /// A new entry truncates whatever was ahead of it, exactly as a browser's
  /// own history does — navigating after going back is what makes "forward"
  /// stop being offered.
  void _pushHistory() {
    if (_traversing) {
      return;
    }
    _historyIndex += 1;
    _historyLength = _historyIndex + 1;
  }

  /// Set across a [goHistory] so the `load` event a traversal produces moves
  /// the index instead of pushing a new entry.
  bool _traversing = false;

  void _onDone() {
    if (_closed) {
      return;
    }
    _closed = true;
    for (final completer in _pending.values) {
      if (!completer.isCompleted) {
        completer.completeError(
          const BidiException('The Firefox BiDi socket closed'),
        );
      }
    }
    _pending.clear();
    if (!_pageEvents.isClosed) {
      unawaited(_pageEvents.close());
    }
    closePermissionHost();
  }

  @override
  Future<Object?> evaluateJson(String expression) async {
    try {
      final result = await _send('script.evaluate', {
        'expression': expression,
        'target': {'context': _ctx},
        // Every shared script is (or may be) an async IIFE — the clipboard
        // ones certainly are — and without this the result is a Promise
        // handle rather than the JSON the caller parses.
        'awaitPromise': true,
      });
      if (result['type'] == 'exception') {
        final detail = result['exceptionDetails'];
        CcInfraLog.debug(
          'rig/bidi: page script threw: '
          '${detail is Map ? detail['text'] : detail}',
        );
        return null;
      }
      final value = result['result'];
      if (value is! Map) {
        return null;
      }
      return ScriptedBrowserEngineClient.decodeScriptResult(value['value']);
    } on BidiException catch (e) {
      CcInfraLog.debug('rig/bidi: script.evaluate failed: $e');
      return null;
    }
  }

  @override
  Future<BrowserScriptOutcome> evaluateOutcome(String expression) async {
    try {
      final result = await _send('script.evaluate', {
        'expression': expression,
        'target': {'context': _ctx},
        'awaitPromise': true,
      });
      if (result['type'] == 'exception') {
        final detail = result['exceptionDetails'];
        return BrowserScriptOutcome.error(
          '${detail is Map ? detail['text'] : detail}',
        );
      }
      final value = result['result'];
      return BrowserScriptOutcome.value(value is Map ? value['value'] : null);
    } on BidiException catch (e) {
      return BrowserScriptOutcome.error(e.message);
    }
  }

  @override
  Future<List<BrowserTab>> tabs() async {
    final tree = await _send('browsingContext.getTree', {'maxDepth': 0});
    final contexts = tree['contexts'];
    final out = <BrowserTab>[];
    if (contexts is! List) {
      return out;
    }
    for (final c in contexts) {
      if (c is! Map || c['context'] is! String) {
        continue;
      }
      final id = c['context'] as String;
      out.add(
        BrowserTab(
          id: id,
          url: c['url'] is String ? visibleBrowserUrl(c['url'] as String) : '',
          title: await _titleOf(id),
          current: id == _context,
        ),
      );
    }
    return out;
  }

  /// The title of [context]'s document; empty when it does not answer.
  Future<String> _titleOf(String context) async {
    try {
      final result = await _send('script.evaluate', {
        'expression': 'document.title',
        'target': {'context': context},
        'awaitPromise': false,
      }, timeout: const Duration(seconds: 3));
      final value = result['result'];
      final title = value is Map ? value['value'] : null;
      return title is String ? title : '';
    } on Object {
      return '';
    }
  }

  @override
  Future<bool> switchTab(String id) async {
    final known = await tabs();
    final target = known.where((t) => t.id == id).firstOrNull;
    if (target == null) {
      return false;
    }
    if (id == _context) {
      return true;
    }
    _context = id;
    // The history model was the old tab's.
    _historyIndex = 0;
    _historyLength = 1;
    _network.clear();
    try {
      await _send('browsingContext.activate', {'context': id});
    } on BidiException catch (e) {
      // Activation only raises the tab; driving it works without.
      CcInfraLog.debug('rig/bidi: activate failed: $e');
    }
    _emitVisibleUrl(target.url);
    return true;
  }

  @override
  Future<BrowserNetworkLog> network(int limit) async {
    if (!_networkSubscribed) {
      await _send('session.subscribe', {
        'events': const [
          'network.beforeRequestSent',
          'network.responseCompleted',
          'network.fetchError',
        ],
      });
      _networkSubscribed = true;
      return const BrowserNetworkLog(
        entries: [],
        caveat:
            'Firefox reports requests only once asked, so recording starts '
            'with this call. Do what you want to watch (reload, click), then '
            'call network again.',
      );
    }
    return BrowserNetworkLog(entries: _network.latest(limit));
  }

  @override
  Future<BrowserSiteDataCleared> clearSiteData() async {
    final (origin, storage) = await clearPageStorage();
    final host = Uri.tryParse(origin)?.host ?? '';
    if (host.isEmpty) {
      throw const BidiException(kBrowserNoSiteToClear);
    }
    final partition = {'type': 'context', 'context': _ctx};
    try {
      final got = await _send('storage.getCookies', {'partition': partition});
      final cookies = got['cookies'];
      var deleted = 0;
      if (cookies is List) {
        for (final c in cookies) {
          if (c is! Map ||
              !browserCookieDomainMatches('${c['domain'] ?? ''}', host)) {
            continue;
          }
          await _send('storage.deleteCookies', {
            'filter': {
              'name': c['name'],
              'domain': c['domain'],
              if (c['path'] is String) 'path': c['path'],
            },
            'partition': partition,
          });
          deleted++;
        }
      }
      return BrowserSiteDataCleared(
        origin: origin,
        cookies: deleted,
        storage: storage,
      );
    } on BidiException catch (e) {
      return BrowserSiteDataCleared(
        origin: origin,
        cookies: null,
        storage: storage,
        caveat: 'Cookies were not cleared: ${e.message}',
      );
    }
  }

  @override
  Future<void> performActions(List<Map<String, dynamic>> sources) async {
    await _send('input.performActions', {'context': _ctx, 'actions': sources});
  }

  @override
  Future<bool> navigate(
    String url, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    try {
      await _send('browsingContext.navigate', {
        'context': _ctx,
        'url': url,
        'wait': 'complete',
      }, timeout: timeout);
      return true;
    } on BidiException {
      // A navigate that did not finish is not a navigate that failed: the
      // page may still be fetching, and what has rendered is usable. The
      // caller says exactly that; throwing here would turn a slow page into
      // an error.
      return false;
    }
  }

  @override
  Future<void> reload({bool ignoreCache = false}) async {
    // `ignoreCache` is in the BiDi spec and Firefox rejects it outright
    // ("Argument \"ignoreCache\" is not supported yet"), which fails the whole
    // command — so a hard reload here is a normal reload, said out loud. It is
    // never sent conditionally either: a flag that works on some pages and
    // errors on others is worse than one that is honestly absent.
    if (ignoreCache) {
      CcInfraLog.debug(
        'rig/bidi: Firefox does not implement BiDi cache-bypassing reload; '
        'reloading normally',
      );
    }
    await _send('browsingContext.reload', {
      'context': _ctx,
      'wait': 'complete',
    });
  }

  @override
  Future<void> stopLoading() async {
    // BiDi has no stop command. `window.stop()` is the page-level equivalent
    // and is what the browser's own stop button ultimately calls.
    await evaluateJson('(() => { window.stop(); return "{}"; })()');
    _loading = false;
    _emit(const BrowserPageLoadingChanged(loading: false));
  }

  @override
  Future<bool> goHistory(int delta) async {
    if (delta == 0) {
      return false;
    }
    _traversing = true;
    try {
      await _send('browsingContext.traverseHistory', {
        'context': _ctx,
        'delta': delta,
      });
      _historyIndex = (_historyIndex + delta).clamp(0, _historyLength - 1);
      return true;
    } on BidiException catch (e) {
      // The engine is authoritative about where the history actually ends.
      // Its refusal also corrects the model, so a toolbar that offered a
      // button one step too far stops offering it.
      if (e.error == 'no such history entry') {
        if (delta < 0) {
          _historyIndex = 0;
        } else {
          _historyLength = _historyIndex + 1;
        }
        return false;
      }
      rethrow;
    } finally {
      // Held briefly past the command: the `load` the traversal causes
      // arrives just after, and it must move the index rather than push.
      Timer(const Duration(milliseconds: 750), () => _traversing = false);
    }
  }

  @override
  Future<BrowserNavigationState> navigationState() async {
    final tree = await _send('browsingContext.getTree', {'root': _ctx});
    final contexts = tree['contexts'];
    var url = '';
    if (contexts is List && contexts.isNotEmpty) {
      final first = contexts.first;
      if (first is Map && first['url'] is String) {
        url = visibleBrowserUrl(first['url'] as String);
      }
    }
    return (
      url: url,
      canGoBack: _historyIndex > 0,
      canGoForward: _historyIndex < _historyLength - 1,
    );
  }

  /// Whether the page is mid-load, from the navigation events.
  bool get loading => _loading;

  @override
  Future<String> captureScreenshot({
    bool fullPage = false,
    int quality = 80,
    int? maxWidth,
    int? maxHeight,
  }) async {
    final result = await _send('browsingContext.captureScreenshot', {
      'context': _ctx,
      'origin': fullPage ? 'document' : 'viewport',
      'format': {
        'type': 'image/jpeg',
        // BiDi takes quality as a 0..1 fraction, unlike CDP's 1..100.
        'quality': (quality.clamp(1, 100)) / 100,
      },
      // The agent ceiling, applied as a CLIP because BiDi cannot scale. The
      // width is left alone (the viewport is already at or under the ceiling)
      // and the height is cut, which is the same trade the CDP path makes:
      // scaling a 20 000 px page until its height fits would leave a
      // legible-to-nobody sliver.
      if (fullPage && maxWidth != null && maxHeight != null)
        'clip': {
          'type': 'box',
          'x': 0,
          'y': 0,
          'width': maxWidth,
          'height': maxHeight * 4,
        },
    });
    final data = result['data'];
    if (data is! String || data.isEmpty) {
      throw const BidiException('Screenshot returned no data');
    }
    return data;
  }

  @override
  Future<void> setViewport({
    required int width,
    required int height,
    bool mobile = false,
    double deviceScaleFactor = 1,
  }) async {
    // BiDi's own knob, and the one thing this surface CAN emulate: the
    // viewport stays in CSS pixels while Firefox paints `ratio` device pixels
    // per CSS pixel, so a screenshot poll returns real resolution instead of
    // something the viewer has to upscale. `mobile` still forces 2 — that is
    // the one part of device emulation BiDi expresses, and a touch device
    // with a 1x screen is not a device anyone has.
    final ratio = mobile ? 2.0 : deviceScaleFactor;
    await _send('browsingContext.setViewport', {
      'context': _ctx,
      'viewport': {'width': width, 'height': height},
      // The rest of `mobile` has no BiDi equivalent — there is no
      // device-emulation surface here at all. The size still applies, which
      // is what the coordinates in every later action depend on; pretending
      // the touch emulation happened would be the lie.
      if (ratio != 1) 'devicePixelRatio': ratio,
    });
  }

  @override
  Future<bool> setFileInputFiles({
    required String selector,
    required List<String> guestPaths,
  }) async {
    try {
      final handle = await _send('script.evaluate', {
        'expression': 'document.querySelector(${browserJsString(selector)})',
        'target': {'context': _ctx},
        'awaitPromise': false,
        // Without a root ownership the node comes back as a bare descriptor
        // with no `sharedId`, and `input.setFiles` has nothing to address.
        'resultOwnership': 'root',
      });
      final value = handle['result'];
      if (value is! Map || value['sharedId'] is! String) {
        return false;
      }
      await _send('input.setFiles', {
        'context': _ctx,
        'element': {'sharedId': value['sharedId']},
        'files': guestPaths,
      });
      return true;
    } on BidiException catch (e) {
      CcInfraLog.debug('rig/bidi: setFiles failed: $e');
      return false;
    }
  }

  @override
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    try {
      if (_sessionId != null) {
        await _send(
          'session.end',
          const {},
          timeout: const Duration(seconds: 5),
        );
      }
    } on Object {
      // The browser may already be gone; the socket close below is what
      // actually matters.
    }
    await _sub?.cancel();
    _sub = null;
    try {
      await _socket.close();
    } on Object {
      // Already gone.
    }
    _onDone();
    closePermissionHost();
  }
}
