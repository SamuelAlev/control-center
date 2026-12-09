import 'dart:async';
import 'dart:math';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_remote/debug_log.dart';
import 'package:cc_remote/media_proxy.dart';
import 'package:cc_remote/pairing/pairing_store.dart';
import 'package:cc_remote/push/push_unpair.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Coarse connection status the UI binds to the connection chip / connect screen.
enum RemoteStatus {
  /// No pairing record — show "Scan the QR code from Control Center".
  notPaired,

  /// Resolving the best path + authenticating (or auto-reconnecting).
  connecting,

  /// A path is live and authenticated — RPC works.
  connected,

  /// Repeated connect failures. The auto-loop keeps retrying; the UI offers a
  /// manual retry and a same-network hint.
  connectionFailed,

  /// The server presented a different identity than the pinned fingerprint —
  /// terminal until the user re-pairs. There is no "continue anyway".
  identityMismatch,

  /// A pairing offer arrived via the URL fragment and is awaiting explicit
  /// user confirmation before it is saved / connected (it used to auto-pair,
  /// a one-click MITM vector — VULN-004).
  pendingPairing,
}

/// Why a connection attempt failed. The UI maps each case to localized copy —
/// the session layer has no [BuildContext], so it never produces user-facing
/// strings itself.
enum RemoteFailureReason {
  /// No pairing record exists.
  notPaired,

  /// No path reached the server.
  unreachable,

  /// The server's identity no longer matches the pinned fingerprint.
  identityChanged,

  /// The server rejected this device's credential.
  authRejected,

  /// Anything the classifier could not name.
  unknown,
}

/// [RemoteStatus] plus a machine-readable failure [reason].
class RemoteUiState {
  const RemoteUiState._(this.status, {this.reason, this.debugDetail});

  /// Not paired.
  const RemoteUiState.notPaired()
    : this._(RemoteStatus.notPaired, reason: null);

  /// Connecting.
  const RemoteUiState.connecting()
    : this._(RemoteStatus.connecting, reason: null);

  /// Connected.
  const RemoteUiState.connected()
    : this._(RemoteStatus.connected, reason: null);

  /// Connection failed with a classified [reason].
  const RemoteUiState.connectionFailed(
    RemoteFailureReason reason, {
    String? debugDetail,
  }) : this._(
         RemoteStatus.connectionFailed,
         reason: reason,
         debugDetail: debugDetail,
       );

  /// The server's identity no longer matches the pinned fingerprint.
  const RemoteUiState.identityMismatch()
    : this._(RemoteStatus.identityMismatch, reason: null);

  /// A fragment-delivered pairing offer is awaiting confirmation.
  const RemoteUiState.pendingPairing()
    : this._(RemoteStatus.pendingPairing, reason: null);

  /// The status.
  final RemoteStatus status;

  /// Why the connection failed (set for [RemoteStatus.connectionFailed]).
  final RemoteFailureReason? reason;

  /// The raw error, debug builds only — shown beside the localized reason so
  /// the cause is visible without opening DevTools. Null in release.
  final String? debugDetail;

  /// Convenience for the UI.
  bool get isNotPaired => status == RemoteStatus.notPaired;
  bool get isConnected => status == RemoteStatus.connected;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RemoteUiState &&
          status == other.status &&
          reason == other.reason &&
          debugDetail == other.debugDetail;

  @override
  int get hashCode => Object.hash(status, reason, debugDetail);
}

/// Builds the connection supervisor for a stored pairing [record]. The two
/// callbacks persist what the server re-publishes over a live path.
typedef RemoteSupervisorFactory =
    ServerConnectionSupervisor Function(
      PairingRecord record, {
      required void Function(ConnectionDescriptor descriptor)
      onDescriptorUpdated,
      required void Function(String fingerprint) onFingerprintPinned,
    });

/// Opens the browser's local resource facade over [resources].
typedef RemoteResourceProxyFactory =
    Future<LocalResourceProxy> Function(RemoteResources Function() resources);

/// The production [RemoteSupervisorFactory]: dials [record]'s descriptor with
/// its device credential and enforces its TOFU pin once one is set.
ServerConnectionSupervisor pairedSupervisor(
  PairingRecord record, {
  required void Function(ConnectionDescriptor descriptor) onDescriptorUpdated,
  required void Function(String fingerprint) onFingerprintPinned,
}) => ServerConnectionSupervisor(
  descriptor: record.descriptor,
  deviceId: record.deviceId,
  psk: record.psk,
  pinnedFingerprint: record.pinnedFingerprint.isEmpty
      ? null
      : record.pinnedFingerprint,
  onDescriptorUpdated: onDescriptorUpdated,
  onFingerprintPinned: onFingerprintPinned,
);

/// SharedPreferences key for the last-used workspace id. Survives a refresh so
/// the phone reopens in the same workspace; if it no longer exists the session
/// falls back to the first available workspace.
const String kActiveWorkspaceIdPref = 'active_workspace_id';

/// Phone→server connection lifecycle as a [RemoteUiState] stream plus one
/// stable [RemoteRpcClient].
///
/// Supervisor (cc_rpc) probes paths, authenticates with device PSK, TOFU-
/// verifies fingerprint, reconnects; [ResilientRpcClient] keeps subscriptions
/// across reconnects ([clientStream] emits once per pairing). This adds
/// pairing store, VULN-004 confirm gate, initial-connect retry, descriptor/
/// fingerprint persistence, and active-workspace selection.
class RemoteSession {
  /// Creates a [RemoteSession] that dials through [openSupervisor] and serves
  /// signed resources through [openResourceProxy].
  RemoteSession({
    required this._openSupervisor,
    required this._openResourceProxy,
  });

  final RemoteSupervisorFactory _openSupervisor;
  final RemoteResourceProxyFactory _openResourceProxy;

  static const int _failureThreshold = 2;

  final PairingStore _store = PairingStore();
  SharedPreferences? _prefs;

  ServerConnectionSupervisor? _supervisor;
  StreamSubscription<ServerConnectionStatus>? _statusSub;

  // The one stable RPC client (null until the first successful connect of this
  // pairing session). It survives reconnects — the supervisor swaps transports
  // underneath it — so it is emitted on [clientStream] exactly once.
  ResilientRpcClient? _client;
  final StreamController<RemoteRpcClient> _clientController =
      StreamController<RemoteRpcClient>.broadcast();

  final StreamController<RemoteUiState> _uiState =
      StreamController<RemoteUiState>.broadcast();

  // The active workspace id. Persisted so a refresh reopens the same workspace;
  // seeded onto the client as `activeWorkspaceId` (the stateless server has no
  // session binding — each request carries it as `workspace_id`).
  String? _activeWorkspaceId;
  final StreamController<String?> _workspaceController =
      StreamController<String?>.broadcast();

  // The in-memory copy of the stored pairing record; updated (and re-saved)
  // when the server re-publishes its descriptor or the fingerprint is pinned.
  PairingRecord? _record;

  // One local capability survives transport failover; the resource callback
  // selects the currently authenticated secure RPC channel for each request.
  LocalResourceProxy? _resourceProxy;
  RemoteMediaEndpoint? _mediaEndpoint;
  final StreamController<RemoteMediaEndpoint?> _mediaController =
      StreamController<RemoteMediaEndpoint?>.broadcast();

  bool _paired = false;
  bool _started = false;
  bool _disposed = false;
  bool _everConnected = false;
  bool _connecting = false;
  int _failures = 0;
  Completer<void>? _retryWake;
  final Random _jitter = Random();
  Object? _lastError;
  RemoteUiState _state = const RemoteUiState.notPaired();

  /// An unconfirmed pairing offer decoded from the boot URL fragment. Held
  /// until the user confirms or declines on the connect screen — never
  /// auto-saved (VULN-004).
  PairingRecord? _pendingFragment;

  /// The pending fragment-delivered pairing offer awaiting confirmation, or
  /// null. The connect screen reads this to show the server name in its gate.
  PairingRecord? get pendingPairingRecord => _pendingFragment;

  /// The stable JSON-RPC client, or `null` before the first successful connect
  /// of this pairing session. It survives reconnects, so holding it is safe;
  /// screens watch [clientStream] (via `rpcClientProvider`) to obtain it.
  RemoteRpcClient? get client => _client;

  /// Emits the stable [RemoteRpcClient] once per pairing session (it survives
  /// reconnects — subscriptions re-register transparently underneath it).
  Stream<RemoteRpcClient> get clientStream => _clientController.stream;

  /// The UI connection state, plus subsequent transitions.
  Stream<RemoteUiState> get uiState => _uiState.stream;

  /// The latest UI state.
  RemoteUiState get currentUiState => _state;

  /// Whether the session has been [RemoteStatus.connected] at least once. The
  /// router uses this to keep the full-screen status flow only for the *initial*
  /// connection; later transient drops are surfaced in-app.
  bool get hasEverConnected => _everConnected;

  /// The active workspace id (persisted), plus subsequent changes.
  String? get activeWorkspaceId => _activeWorkspaceId;
  Stream<String?> get activeWorkspaceStream => _workspaceController.stream;

  /// Signed resources on this session's local encrypted facade.
  RemoteMediaEndpoint? get mediaEndpoint => _mediaEndpoint;

  /// [mediaEndpoint], plus subsequent changes (connect, failover, drop).
  Stream<RemoteMediaEndpoint?> get mediaEndpointStream =>
      _mediaController.stream;

  /// Boot: consume the URL fragment (first scan), load prefs, then connect.
  Future<void> start() async {
    if (_started) {
      return;
    }
    _started = true;
    _prefs = await SharedPreferences.getInstance();
    _activeWorkspaceId = _prefs?.getString(kActiveWorkspaceIdPref);
    rlog('boot', 'session starting (workspace=$_activeWorkspaceId)');

    // Decode first so the secret leaves this tab's URL even when the offer
    // repeats a credential we have already confirmed.
    final offer = await _store.decodeFragmentOffer();
    final stored = await _store.load();
    if (offer != null &&
        (stored == null || !stored.matchesConfirmedOffer(offer))) {
      // VULN-004: any new or changed fragment-delivered trust context must
      // still pass the explicit confirmation gate. Do not persist it or dial
      // the paths supplied by an unconfirmed fragment.
      _pendingFragment = offer;
      rlog(
        'boot',
        'pairing offer from URL fragment — awaiting confirmation: '
            '$offer',
      );
      _setState(const RemoteUiState.pendingPairing());
      return;
    }
    // A repeated offer is not a replacement pairing. Keep the saved
    // descriptor and fingerprint (which may have been refreshed since the QR
    // was made) and resume normally, including after offer expiry.
    if (offer != null) {
      rlog('boot', 'ignoring already-confirmed pairing offer');
    }
    _paired = stored != null;
    rlog(
      'boot',
      stored != null
          ? 'paired from stored record: $stored'
          : 'no pairing record — staying on connect screen',
    );

    if (!_paired) {
      _setState(const RemoteUiState.notPaired());
      return;
    }
    // Fire and forget: outcomes arrive over [uiState] / [clientStream].
    unawaited(_connectAndBind());
  }

  /// Manual retry from the connection-failed state: resets the failure counter
  /// so the UI flips back to "connecting" and wakes the initial-connect loop
  /// (post-first-connect reconnects are supervisor-owned and already running).
  Future<void> retry() async {
    _failures = 0;
    _lastError = null;
    if (_paired) {
      _setState(const RemoteUiState.connecting());
    }
    final wake = _retryWake;
    if (wake != null && !wake.isCompleted) {
      wake.complete();
      return;
    }
    if (_client == null && _supervisor == null && !_connecting) {
      unawaited(_connectAndBind());
    }
  }

  /// Confirms the pending fragment-delivered pairing: saves it (replacing any
  /// existing record) and connects. Must be triggered by the user from the
  /// connect screen's confirmation gate — a fragment offer is never auto-saved
  /// (VULN-004).
  Future<void> confirmPendingPairing() async {
    final offer = _pendingFragment;
    if (offer == null) {
      return;
    }
    _pendingFragment = null;
    // Replacing a pairing replaces the whole trust context, including any
    // previously pinned fingerprint and live connection.
    await unsubscribeBeforeRemoteUnpair(_client);
    await _teardownConnection();
    await _store.save(offer);
    _paired = true;
    _everConnected = false;
    _failures = 0;
    _lastError = null;
    rlog('boot', 'confirmed fragment pairing: $offer');
    if (!_disposed) {
      unawaited(_connectAndBind());
    }
  }

  /// Declines the pending fragment-delivered pairing: discards the offer and
  /// falls back to any previously-stored record (or stays not-paired).
  Future<void> declinePendingPairing() async {
    _pendingFragment = null;
    final stored = await _store.load();
    _paired = stored != null;
    rlog('boot', 'declined fragment pairing; stored=${stored != null}');
    if (!_paired) {
      _setState(const RemoteUiState.notPaired());
      return;
    }
    if (!_disposed && _client == null && !_connecting) {
      _setState(const RemoteUiState.connecting());
      unawaited(_connectAndBind());
    }
  }

  /// Drops the pairing record and disconnects — returns to the connect screen.
  /// Also the escape hatch from [RemoteStatus.identityMismatch]: forgetting
  /// the pairing clears the stale pin so the user can re-pair from a fresh QR.
  Future<void> unpair() async {
    await unsubscribeBeforeRemoteUnpair(_client);
    await _teardownConnection();
    await _store.clear();
    _record = null;
    _paired = false;
    _everConnected = false;
    _failures = 0;
    _lastError = null;
    _setState(const RemoteUiState.notPaired());
  }

  /// Points the session at [workspaceId]: persists it (survives refresh), seeds
  /// the client and notifies workspace observers. Picking is local — the
  /// stateless server has no binding to set.
  Future<void> setActiveWorkspace(String workspaceId) async {
    if (_activeWorkspaceId == workspaceId) {
      return;
    }
    _activeWorkspaceId = workspaceId;
    _client?.activeWorkspaceId = workspaceId;
    await _prefs?.setString(kActiveWorkspaceIdPref, workspaceId);
    if (!_workspaceController.isClosed) {
      _workspaceController.add(workspaceId);
    }
  }

  /// Releases all resources.
  Future<void> dispose() async {
    _disposed = true;
    // retry() may already have woken the loop before it resumed.
    final wake = _retryWake;
    if (wake != null && !wake.isCompleted) {
      wake.complete();
    }
    await _teardownConnection();
    if (!_uiState.isClosed) {
      await _uiState.close();
    }
    if (!_clientController.isClosed) {
      await _clientController.close();
    }
    if (!_workspaceController.isClosed) {
      await _workspaceController.close();
    }
    if (!_mediaController.isClosed) {
      await _mediaController.close();
    }
  }

  // --- The connect lifecycle ---------------------------------------------

  /// Builds the supervisor from the stored record, runs the initial-connect
  /// retry loop (the supervisor throws on FIRST failure; once it has connected
  /// it auto-reconnects forever), then wraps it in the one stable
  /// [ResilientRpcClient] and emits it.
  Future<void> _connectAndBind() async {
    if (_disposed || _connecting || _client != null) {
      return;
    }
    _connecting = true;
    try {
      final record = await _store.load();
      if (record == null) {
        rlog('connect', 'no pairing record on load — not paired');
        _paired = false;
        _setState(const RemoteUiState.notPaired());
        return;
      }
      _record = record;
      rlog(
        'connect',
        'starting supervisor: ${record.descriptor} '
            '(pin=${record.pinnedFingerprint.isEmpty ? 'none' : 'set'}, '
            'expired=${record.isExpired})',
      );

      final supervisor = _openSupervisor(
        record,
        onDescriptorUpdated: _persistDescriptor,
        onFingerprintPinned: _persistPinnedFingerprint,
      );
      _supervisor = supervisor;
      _statusSub = supervisor.status.listen(_onSupervisorStatus);
      _setState(const RemoteUiState.connecting());

      // Initial-connect retry loop with exponential backoff + jitter. The
      // supervisor owns reconnects only AFTER its first success.
      var backoffStep = 0;
      while (!_disposed && _paired) {
        try {
          await supervisor.start();
          break;
        } on ServerIdentityMismatchException catch (e, s) {
          rlog(
            'connect',
            'server identity mismatch — terminal',
            error: e,
            stack: s,
          );
          _setState(const RemoteUiState.identityMismatch());
          await _teardownConnection(keepState: true);
          // Idempotent: covers an unpair() racing this attempt, where the
          // teardown above no longer holds this supervisor.
          await supervisor.close();
          return;
        } catch (e, s) {
          rlog('connect', 'attempt failed', error: e, stack: s);
          _lastError = e;
          _failures++;
          if (_failures >= _failureThreshold) {
            _setState(
              RemoteUiState.connectionFailed(
                _failureReason(e),
                debugDetail: _debugDetail(e),
              ),
            );
          }
        }
        final base = (1000 * (1 << backoffStep.clamp(0, 5))).clamp(1000, 30000);
        backoffStep++;
        final delay = Duration(
          milliseconds: base + _jitter.nextInt((base * 0.3).round() + 1),
        );
        rlog('connect', 'retry scheduled in ${delay.inMilliseconds}ms');
        final wake = Completer<void>();
        _retryWake = wake;
        await Future.any(<Future<void>>[
          Future<void>.delayed(delay),
          wake.future,
        ]);
        _retryWake = null;
      }
      if (_disposed || !_paired) {
        await _teardownConnection();
        // An unpair()/dispose() that raced a succeeding start() already tore
        // the session fields down — close the locally adopted supervisor too
        // (idempotent when the teardown above got it).
        await supervisor.close();
        return;
      }

      _failures = 0;
      _lastError = null;
      final client = ResilientRpcClient(supervisor);
      _client = client;
      try {
        final proxy = await _openResourceProxy(() => client.resources);
        _resourceProxy = proxy;
        if (_disposed || !_paired) {
          await _teardownConnection();
          return;
        }
        _setMediaEndpoint(_endpointFor(proxy.baseUri));
        await _resolveActiveWorkspace(client);
        client.activeWorkspaceId = _activeWorkspaceId;
        if (!_clientController.isClosed) {
          _clientController.add(client);
        }
        rlog('rpc', 'client ready (workspace=$_activeWorkspaceId)');
      } catch (e, s) {
        // The path is up but no client reached the screens: show the failure
        // on the connect screen (its Retry re-enters this bind) rather than a
        // connected app with nothing behind it.
        rlog('connect', 'bind after connect failed', error: e, stack: s);
        await _teardownConnection();
        if (_disposed || !_paired) {
          return;
        }
        _everConnected = false;
        _lastError = e;
        _setState(
          RemoteUiState.connectionFailed(
            _failureReason(e),
            debugDetail: _debugDetail(e),
          ),
        );
      }
    } finally {
      _connecting = false;
    }
  }

  /// Maps the supervisor's connection phases onto the phone's UI states.
  void _onSupervisorStatus(ServerConnectionStatus status) {
    if (_disposed || !_paired) {
      return;
    }
    switch (status.phase) {
      case ServerConnectionPhase.connecting:
        // Keep showing "failed" during background retries past the threshold
        // (each retry re-enters connecting; flapping the banner helps no one).
        if (_failures < _failureThreshold) {
          _setState(const RemoteUiState.connecting());
        }
      case ServerConnectionPhase.connected:
        _everConnected = true;
        _failures = 0;
        _lastError = null;
        final path = status.path;
        rlog(
          'rpc',
          'connected via ${path?.toJson()['t']} '
              '(relayed=${status.relayed}, latency=${status.latency?.inMilliseconds}ms)',
        );
        _setMediaEndpoint(
          _resourceProxy == null ? null : _endpointFor(_resourceProxy!.baseUri),
        );
        _setState(const RemoteUiState.connected());
      case ServerConnectionPhase.reconnecting:
        if (status.attempt >= _failureThreshold) {
          final error = _lastError ?? status.error;
          _setState(
            RemoteUiState.connectionFailed(
              _failureReason(error),
              debugDetail: _debugDetail(error),
            ),
          );
        } else {
          _setState(const RemoteUiState.connecting());
        }
      case ServerConnectionPhase.identityMismatch:
        rlog(
          'rpc',
          'server identity mismatch on reconnect — terminal '
              '(${status.error})',
        );
        _setState(const RemoteUiState.identityMismatch());
      case ServerConnectionPhase.closed:
        // We initiate closes (unpair / re-pair / dispose) and set the state
        // on those paths.
        break;
    }
  }

  /// A stable local URL remains valid through direct/relay path changes.
  RemoteMediaEndpoint? _endpointFor(Uri localBase) {
    final record = _record;
    if (record == null || record.deviceId.isEmpty || record.psk.isEmpty) {
      return null;
    }
    return RemoteMediaEndpoint(
      httpBase: localBase,
      deviceId: record.deviceId,
      psk: record.psk,
    );
  }

  void _setMediaEndpoint(RemoteMediaEndpoint? next) {
    if (_disposed || _mediaEndpoint == next) {
      return;
    }
    _mediaEndpoint = next;
    if (!_mediaController.isClosed) {
      _mediaController.add(next);
    }
  }

  /// The server re-published its descriptor over a live path (rotated tunnel
  /// URL, moved LAN IP) — persist it so the next boot dials current addresses.
  void _persistDescriptor(ConnectionDescriptor descriptor) {
    final updated = _record?.copyWith(descriptor: descriptor);
    if (updated == null) {
      return;
    }
    _record = updated;
    rlog('pairing', 'descriptor refreshed: $descriptor');
    unawaited(_store.save(updated));
  }

  /// First verified connect pinned the server's identity (TOFU) — persist it
  /// so every later connect enforces the pin.
  void _persistPinnedFingerprint(String fingerprint) {
    final updated = _record?.copyWith(pinnedFingerprint: fingerprint);
    if (updated == null) {
      return;
    }
    _record = updated;
    rlog('pairing', 'server fingerprint pinned');
    unawaited(_store.save(updated));
  }

  /// Tears down the client + supervisor (the client owns the supervisor once
  /// built). [keepState] preserves a terminal UI state (identity mismatch).
  Future<void> _teardownConnection({bool keepState = false}) async {
    await _statusSub?.cancel();
    _statusSub = null;
    _setMediaEndpoint(null);
    final proxy = _resourceProxy;
    _resourceProxy = null;
    await proxy?.close();
    final client = _client;
    final supervisor = _supervisor;
    _client = null;
    _supervisor = null;
    if (client != null) {
      await client.close();
    } else if (supervisor != null) {
      await supervisor.close();
    }
    // Callers set the follow-up state; nothing to do here even when
    // [keepState] is false.
  }

  /// Resolves the active workspace against the live list: keeps the persisted
  /// id when it still exists, otherwise falls back to the first workspace (and
  /// persists that). No-op when there are no workspaces yet.
  Future<void> _resolveActiveWorkspace(RemoteRpcClient client) async {
    try {
      final rows = await client.listWorkspaces();
      final ids = rows.map((w) => w['id']).whereType<String>().toSet();
      final current = _activeWorkspaceId;
      if (current != null && ids.contains(current)) {
        return;
      }
      if (ids.isEmpty) {
        return;
      }
      final first = rows.first['id'];
      if (first is String) {
        _activeWorkspaceId = first;
        await _prefs?.setString(kActiveWorkspaceIdPref, first);
        if (!_workspaceController.isClosed) {
          _workspaceController.add(first);
        }
      }
    } catch (e) {
      rlog('rpc', 'workspace resolve failed: $e');
    }
  }

  void _setState(RemoteUiState next) {
    if (_disposed || next == _state) {
      return;
    }
    rlog(
      'state',
      '${_state.status.name} → ${next.status.name}'
          '${next.reason != null ? ' (${next.reason!.name})' : ''}'
          ' [failures=$_failures]',
    );
    _state = next;
    if (!_uiState.isClosed) {
      _uiState.add(next);
    }
  }

  RemoteFailureReason _failureReason(Object? error) {
    if (error != null) {
      switch (classifyConnectionError(error)) {
        case ConnectionFailureKind.unreachable:
          return RemoteFailureReason.unreachable;
        case ConnectionFailureKind.identityMismatch:
          return RemoteFailureReason.identityChanged;
        case ConnectionFailureKind.authRejected:
          return RemoteFailureReason.authRejected;
        case ConnectionFailureKind.unknown:
          break;
      }
    }
    return RemoteFailureReason.unknown;
  }

  /// In debug builds, the raw error travels with the state so the connect
  /// screen can show the cause without DevTools. Stripped from release.
  String? _debugDetail(Object? error) {
    if (kDebugMode && error != null) {
      return '${error.runtimeType}: $error';
    }
    return null;
  }
}
