/// @docImport 'package:cc_infra/src/sandboxing/terminal_session_service.dart';
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Process, ProcessResult;
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart' show NotFoundException;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart'
    show SpaceDeleted;
import 'package:cc_domain/core/domain/events/rig_events.dart';
import 'package:cc_domain/core/domain/ports/credential_broker_port.dart'
    show ForgeTokenScope;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig_action_log_entry.dart';
import 'package:cc_domain/features/rigs/domain/ports/host_window_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_ports_port.dart';
import 'package:cc_domain/features/rigs/domain/repositories/rig_repository.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/computer_action.dart'
    show ComputerMouseMove, ComputerSetDisplay;
import 'package:cc_domain/features/rigs/domain/value_objects/enclosure_backend.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action_result.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_browser_state.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_capabilities.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_clipboard.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_display.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_exec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_file_transfer.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_slot_key.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/process/child_process.dart';
import 'package:cc_infra/src/rigs/adb_client.dart';
import 'package:cc_infra/src/rigs/browser_engine_attach.dart';
import 'package:cc_infra/src/rigs/browser_engine_client.dart';
import 'package:cc_infra/src/rigs/environment_rig_quarantine.dart'
    show releaseEnvironmentRigMounts;
import 'package:cc_infra/src/rigs/guest_agent_client.dart';
import 'package:cc_infra/src/rigs/guest_credential_service.dart';
import 'package:cc_infra/src/rigs/host_window_rig_driver.dart';
import 'package:cc_infra/src/rigs/ios_rig_driver.dart';
import 'package:cc_infra/src/rigs/ios_simulator_backend.dart';
import 'package:cc_infra/src/rigs/qemu_enclosure_backend.dart';
import 'package:cc_infra/src/rigs/rig_action_audit.dart';
import 'package:cc_infra/src/rigs/rig_dev_tls.dart';
import 'package:cc_infra/src/rigs/rig_drivers.dart';
import 'package:cc_infra/src/rigs/rig_file_transfer.dart';
import 'package:cc_infra/src/rigs/rig_guest_exec.dart';
import 'package:cc_infra/src/rigs/rig_image_store.dart';
import 'package:cc_infra/src/rigs/rig_machine.dart';
import 'package:cc_infra/src/rigs/rig_port_service.dart';
import 'package:cc_infra/src/rigs/rig_ports.dart' show kEnvironmentRouterPort;
import 'package:cc_infra/src/rigs/smolvm_enclosure_backend.dart';
import 'package:cc_infra/src/rigs/worktree_sync.dart';
import 'package:crypto/crypto.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

part 'rig_service_boot.dart';
part 'rig_service_budget.dart';
part 'rig_service_environments.dart';
part 'rig_service_host_windows.dart';
part 'rig_service_live_rig.dart';
part 'smolvm_browser_microphone.dart';

/// Releases a pin taken with [RigService.pin]. Idempotent.
typedef RigPinRelease = void Function();

/// Resolves a workspace's custom image reference for a smolvm surface, or
/// null for the pinned default. `exec` distinguishes the Terminal (VM) image
/// from the Browser (VM) one.
///
/// A callback rather than a repository dependency: the setting lives in the
/// workspace settings store, which belongs to the composition root — this
/// service must not grow a database.
typedef RigSmolvmImageResolver =
    Future<String?> Function(String workspaceId, {required bool exec});

/// Resolves the extra egress hosts a workspace configured for its browser
/// rigs (the `rigs.browser.egressHosts` workspace setting, already validated
/// by the resolver). Unioned into the spec's allowlist at open.
typedef RigBrowserEgressResolver =
    Future<List<String>> Function(String workspaceId);

/// The server-side [RigPort]: boots enclosures, drives them, reaps them.
///
/// One instance per server. It owns every live machine, so it is also what
/// makes `disposeAll` meaningful — an orphaned hypervisor process outlives the
/// server, holds gigabytes and answers to nobody.
///
/// Also the server-side [RigPortsPort]: the machines and their forwarded
/// ports share one lifecycle, so the plumbing attaches at boot and dies at
/// teardown without a second registry to keep in sync.
class RigService implements RigPort, RigPortsPort {
  /// Creates a [RigService].
  RigService({
    required this._repository,
    required this._qemu,
    required this._smolvm,
    required this._images,
    this._ios,
    this._hostWindows,
    this._credentials,
    this._eventBus,
    String? dataDir,
    this._smolvmImageOverride,
    this._browserEgressHosts,
    this._maxResidentMb = 12288,
    this._reapInterval = const Duration(seconds: 30),
  }) : _dataDir = dataDir,
       _devTls = dataDir == null ? null : RigDevTlsMaterial(dataDir: dataDir);

  final RigRepository _repository;
  final QemuEnclosureBackend _qemu;
  final SmolvmEnclosureBackend _smolvm;
  final RigImageStore _images;
  final IosSimulatorBackend? _ios;

  /// OS window access for desktop apps, or null when the host wired none.
  final HostWindowPort? _hostWindows;
  final GuestCredentialService? _credentials;
  final DomainEventBus? _eventBus;

  /// The server's data directory, or null when the host did not name one.
  ///
  /// Only the mobile surface reads it, and only as an `install_apk`
  /// confinement root: every workspace's working directories live under it, so
  /// it is the one tree an agent's build output can honestly be expected in.
  /// Null leaves the rig with only its worktree, and a rig with neither
  /// installs nothing — fail-closed, because "unconfigured" must not read as
  /// "the whole filesystem".
  final String? _dataDir;

  /// The workspace's custom-image lookup, or null when the host wired none
  /// (every rig then boots the pinned defaults).
  final RigSmolvmImageResolver? _smolvmImageOverride;

  /// The workspace's extra egress hosts for browser rigs, or null when the
  /// host wired none (a browser rig then admits only its defaults). Read at
  /// OPEN, not at boot: smolvm pins `--allow-host` IPs when the machine is
  /// created, so editing the setting never retro-applies to a live machine —
  /// the next rig gets it.
  final RigBrowserEgressResolver? _browserEgressHosts;

  /// The dev-domain TLS material (a local CA + one wildcard leaf), or null on
  /// a host with no data dir to keep keys in. Minted lazily in [start]; its
  /// keys never enter a guest — only the leaf's public-key fingerprint does.
  final RigDevTlsMaterial? _devTls;
  final int _maxResidentMb;
  final Duration _reapInterval;

  final Map<String, _LiveRig> _live = {};

  /// Port discovery + forwarding for smolvm rigs and host-shell terminals
  /// (see `rig_port_service.dart`).
  ///
  /// Late so it can close over the resolved smolvm binary, which does not
  /// exist until the first probe. Every guest touch goes through `machine
  /// exec`, so a host with no smolvm simply never constructs a space. The
  /// composition root also injects this into [TerminalSessionService] so
  /// host-shell PTYs publish without `cc_infra` terminals importing this
  /// service.
  RigPortsService get ports => _ports;

  late final RigPortsService _ports = RigPortsService(
    routerPort: kEnvironmentRouterPort,
    runInGuest: (machineName, command) async {
      final binary = _smolvm.resolvedBinary;
      if (binary == null) {
        throw StateError('smolvm is not resolved on this host.');
      }
      return ChildProcess.run(binary, [
        'machine',
        'exec',
        '--name',
        machineName,
        '--timeout',
        '20s',
        '--',
        'sh',
        '-c',
        command,
      ]);
    },
    startInGuest: (machineName, guestArgv) async {
      final binary = _smolvm.resolvedBinary;
      if (binary == null) {
        throw StateError('smolvm is not resolved on this host.');
      }
      return ChildProcess.start(binary, [
        'machine',
        'exec',
        '--name',
        machineName,
        '-i',
        '--',
        ...guestArgv,
      ]);
    },
    tlsContext: () => _devTls?.securityContext(),
  );

  /// Opens in flight, keyed by the slot they fill (see [RigSlotKey]).
  ///
  /// `open()` awaits several times before it registers in [_live], so two
  /// concurrent calls for one conversation both saw an empty map and both
  /// booted. Parallel tool calls in a single assistant turn make that
  /// reachable without any adversary. Callers now join the first attempt.
  final Map<RigSlotKey, Future<Rig>> _opening = {};

  /// Memory committed to opens that have not registered yet, so the budget
  /// check cannot be passed by six simultaneous callers each seeing the same
  /// pre-open total.
  int _reservedMb = 0;

  final Uuid _uuid = const Uuid();
  Timer? _reaper;
  bool _disposed = false;

  /// Whether a reaper pass is running. A pass can outlast the interval (a
  /// teardown waits up to 30 s on a launch), and two passes over one entry
  /// would park a machine the other is closing.
  bool _reaping = false;

  StreamSubscription<SpaceDeleted>? _spaceDeletions;

  /// Starts the idle/TTL reaper and sweeps anything a previous process left.
  ///
  /// Called AFTER the server's ready banner, like code-graph indexing: a
  /// hypervisor probe and a directory sweep have no business on the path to
  /// the banner the desktop parses with a 20-second timeout.
  Future<void> start() async {
    await _qemu.sweepOrphanedRuntimes();
    await _smolvm.sweepOrphanedRuntimes();
    try {
      await _ios?.sweepOrphanedDevices();
    } on Object catch (e) {
      // Fail-closed iOS registry errors must not skip the reaper or leave
      // QEMU/smolvm unarmed. Leftover simulators stay in the registry for
      // the next boot.
      CcInfraLog.warning('rig: iOS orphan sweep failed: $e');
    }
    await _markStrandedSessionsFailed();
    // Dev-domain TLS: mint (or load) the local CA + leaf, then hand the
    // leaf's PUBLIC-key fingerprint to the browser workload builder so the
    // enclosed browser treats our certs as valid. Best-effort by design —
    // `ensure` never throws, and without it dev domains stay plain HTTP.
    final tls = _devTls;
    if (tls != null) {
      await tls.ensure();
      _smolvm.devTlsSpkiFingerprint = tls.spkiFingerprint;
    }
    _reaper ??= Timer.periodic(_reapInterval, (_) => unawaited(_reap()));
    // A space's machines go with it. Without this they ran to their TTL.
    _spaceDeletions ??= _eventBus?.on<SpaceDeleted>().listen(
      (event) => unawaited(
        closeForSpace(
          workspaceId: event.workspaceId,
          spaceId: event.spaceId,
        ).catchError((Object e) {
          CcInfraLog.warning('rig: closing space ${event.spaceId} failed: $e');
        }),
      ),
    );
    CcInfraLog.info(
      'rig: service armed (reap every ${_reapInterval.inSeconds}s)',
    );
  }

  /// The cached Android probe and when it was taken.
  ///
  /// Probe calls sit on user-facing open/settings paths, so a burst of them
  /// shares one answer. It expires after [_androidProbeTtl] because nothing
  /// tells the server when a device is attached or an emulator is started:
  /// clients offer the mobile surface only while this probe says it is
  /// available, so an answer kept for the server's whole life would hide a
  /// phone plugged in after the first look.
  RigBackendCapabilities? _androidProbe;
  final Stopwatch _androidProbeAge = Stopwatch();
  static const Duration _androidProbeTtl = Duration(seconds: 10);

  Future<RigBackendCapabilities> _cachedAndroidProbe() async {
    final cached = _androidProbe;
    if (cached != null && _androidProbeAge.elapsed < _androidProbeTtl) {
      return cached;
    }
    final fresh = await _probeAndroid();
    _androidProbe = fresh;
    _androidProbeAge
      ..reset()
      ..start();
    return fresh;
  }

  @override
  Future<RigCapabilities> probe() async {
    final ios = _ios;
    final backends = <RigBackendCapabilities>[
      await _smolvm.probe(),
      await _qemu.probe(),
      await _cachedAndroidProbe(),
      if (ios != null) await ios.probe(),
      if (_hostWindows != null) await _probeHostWindows(_hostWindows),
    ];
    return RigCapabilities(backends: backends);
  }

  @override
  Future<void> installBackendSetup(RigBackendSetupAction action) async {
    switch (action) {
      case RigBackendSetupAction.iosAutomation:
        final ios = _ios;
        if (ios == null) {
          throw StateError('iOS Simulator is not configured on this server.');
        }
        final capability = await ios.probe(refresh: true);
        if (capability.available) {
          return;
        }
        if (capability.setupAction != action) {
          throw StateError(
            capability.installHint ??
                capability.note ??
                'iOS Simulator prerequisites are incomplete.',
          );
        }
        await ios.automationStore.install();
        await ios.probe(refresh: true);
    }
  }

  /// Drops every cached probe, so the next [probe] re-reads the host.
  Future<void> refreshProbe() async {
    _androidProbe = null;
    final ios = _ios;
    await Future.wait([
      _qemu.probe(refresh: true),
      if (ios != null) ios.probe(refresh: true),
    ]);
  }

  /// Probes the mobile surface.
  ///
  /// Android does not boot one of our base images: it drives the host's own
  /// Android emulator over adb, so "is it ready" is a question about SDK
  /// tooling rather than about a download. The four ways it can be not-ready
  /// have four different fixes, so each is reported as itself — a single
  /// "unavailable" would send an operator who merely has no AVD off to
  /// reinstall an SDK they already have.
  ///
  /// It is always reported, including when nothing is installed. A backend
  /// that vanishes from the list when it is missing is indistinguishable from
  /// one we do not support, and the operator is left with no way to find out
  /// what the mobile tab needs.
  Future<RigBackendCapabilities> _probeAndroid() async {
    const backend = EnclosureBackend.androidEmulator;
    // Stated on every branch: the mobile surface is genuinely less contained
    // than the VM ones, and that is a property of the emulator, not of how
    // far setup got.
    const egressCaveat =
        'Note: the emulator manages its own networking, so this surface does '
        'NOT get the deny-by-default NIC the VM surfaces do. Full egress '
        'enforcement needs a Linux worker.';

    final adbPath = await AdbClient.locate();
    final emulatorPath = await AdbClient.locateEmulator();
    if (adbPath == null || emulatorPath == null) {
      final sdk = AdbClient.sdkRoot();
      return RigBackendCapabilities.unavailable(
        backend,
        requiresInstall: true,
        installHint:
            'Install Android Studio, then create a device in its Device '
            'Manager',
        note: sdk == null
            ? 'No Android SDK found. The mobile surface drives a real Android '
                  'emulator, so it needs the Android SDK with an emulator and '
                  'a virtual device.'
            : 'An Android SDK is present at $sdk but '
                  '${adbPath == null ? 'adb (platform-tools)' : 'the emulator'}'
                  ' is missing from it. Install the missing package from the '
                  'SDK Manager.',
      );
    }

    final devices = await AdbClient.devices(adbPath);
    if (devices.isNotEmpty) {
      return RigBackendCapabilities(
        backend: backend,
        available: true,
        surfaces: const {RigSurface.mobile},
        note: 'Android via adb (${devices.length} device(s)). $egressCaveat',
      );
    }

    final avds = await AdbClient.avds(emulatorPath);
    if (avds.isEmpty) {
      return RigBackendCapabilities.unavailable(
        backend,
        requiresInstall: true,
        installHint:
            'Create a virtual device in Android Studio\'s Device Manager',
        note:
            'The Android SDK is installed but has no virtual device to '
            'start.',
      );
    }
    return RigBackendCapabilities.unavailable(
      backend,
      // Nothing to install — the device just is not running yet, and saying
      // "install" here would be a lie that costs a 3 GB re-download.
      installHint: 'Start "${avds.first}" from the Device Manager',
      note:
          'No device is attached. Start "${avds.first}" and the mobile '
          'surface becomes available. $egressCaveat',
    );
  }

  @override
  Future<Rig> open({
    required String workspaceId,
    required RigSpec spec,
    required Principal openedBy,
    required RigBudgetPolicy budget,
  }) async {
    if (_disposed) {
      throw StateError('The rig service is shutting down.');
    }
    if (spec.surface == RigSurface.window) {
      throw ArgumentError.value(
        spec.surface.wire,
        'spec.surface',
        'A window rig has nothing to boot. It opens against running processes '
            'through openHostWindowRig.',
      );
    }
    // The workspace's own egress hosts join the caller's allowlist HERE, at
    // the one chokepoint every open path (RPC op, `browser_use` tool, internal
    // callers) funnels through — a caller that forgets them cannot strip a
    // workspace's policy, and the envelope stays the server's to choose.
    // Browser rigs only: exec rigs carry their own forge/apt envelope.
    final egressResolver = _browserEgressHosts;
    if (spec.surface == RigSurface.browser && egressResolver != null) {
      final workspaceHosts = await egressResolver(workspaceId);
      if (workspaceHosts.isNotEmpty) {
        spec = spec.copyWith(
          egressAllowlist: {
            ...spec.egressAllowlist,
            ...workspaceHosts,
          }.toList(growable: false),
        );
      }
    }
    // One exec rig per conversation: a second `terminal.spawn` in the same
    // conversation joins the machine that is already there rather than booting
    // a second copy of the same worktree.
    final reusable = _reusableFor(workspaceId, spec);
    if (reusable != null) {
      await _touch(reusable);
      return reusable.rig;
    }

    // Join an open already in flight for the same conversation+kind rather
    // than starting a second one. Without this the reuse check above is a
    // check-then-act race across the awaits below.
    // The same key the reuse match above uses, for the same reason: without
    // the slot in it, a second slot opened while the default is still
    // booting joins that boot and the caller gets one machine where it asked
    // for two.
    final key = RigSlotKey.of(workspaceId, spec);
    if (key == null) {
      return _open(workspaceId, spec, openedBy, budget);
    }
    final inFlight = _opening[key];
    if (inFlight != null) {
      return inFlight;
    }
    final pending = _open(workspaceId, spec, openedBy, budget);
    _opening[key] = pending;
    try {
      return await pending;
    } finally {
      // `Map.remove` returns the removed value — here the very future this
      // call already awaited — so the discard is deliberate rather than a
      // dropped future.
      // ignore: unawaited_futures
      _opening.remove(key);
    }
  }

  /// Resolves and validates the one backend owned by [spec]'s surface.
  Future<EnclosureBackend> _backendFor(RigSpec spec) async {
    final routed = switch (spec.surface) {
      RigSurface.mobile => EnclosureBackend.androidEmulator,
      RigSurface.ios => EnclosureBackend.iosSimulator,
      RigSurface.window => EnclosureBackend.hostWindow,
      RigSurface.browser => EnclosureBackend.smolvm,
      RigSurface.environment => EnclosureBackend.smolvm,
      RigSurface.computer when spec.isExec => EnclosureBackend.smolvm,
      RigSurface.computer => (await _qemu.probe()).backend,
    };
    if (routed == EnclosureBackend.iosSimulator && _ios == null) {
      throw StateError('iOS Simulator is not configured on this server.');
    }
    final requested = spec.backend;
    if (requested != null && requested != routed) {
      throw ArgumentError.value(
        requested.wire,
        'spec.backend',
        'This surface boots on ${routed.wire}; naming another backend is an '
            'error, not a downgrade. Open the surface without one, or ask for '
            'the surface that backend hosts.',
      );
    }
    return routed;
  }

  Future<Rig> _open(
    String workspaceId,
    RigSpec spec,
    Principal openedBy,
    RigBudgetPolicy budget,
  ) async {
    // Check AND reserve under one lock, then hold the reservation across the
    // awaits below so a concurrent open cannot read a total that does not yet
    // include this machine. `_register` hands the accounting over to `_live`
    // before this returns.
    await _reserveResident(spec.memoryMb, budget);
    try {
      return await _register(workspaceId, spec, openedBy);
    } finally {
      _reservedMb -= spec.memoryMb;
    }
  }

  Future<Rig> _register(
    String workspaceId,
    RigSpec spec,
    Principal openedBy,
  ) async {
    // Re-checked HERE, after the budget wait. `disposeAll` can land in the
    // gap between the check at the top of `open` and this point (the budget
    // gate awaits evictions), and a row saved after shutdown is a
    // `provisioning` entry nothing will ever advance: `_boot` aborts at its
    // first `_bootAborted`, and the row sits there until the next server
    // start reconciles it into `failed`.
    if (_disposed) {
      throw StateError(
        'The rig service is shutting down, so no new machine was opened.',
      );
    }
    // A failed boot leaves a terminal `failed` row on purpose so the tab
    // that started it can show why. Those rows must not outlive a retry:
    // `watchSessions` still streams them, and the tab treated the newest
    // non-closed row as "this machine", so a later successful start-and-stop
    // resurrected the old dump.
    await _dismissFailedSiblings(workspaceId, spec);
    final now = DateTime.now();
    final rig = Rig(
      id: _uuid.v4(),
      workspaceId: workspaceId,
      surface: spec.surface,
      // The backend is a property of the SURFACE, not of what happens to be
      // installed — see _backendFor.
      backend: await _backendFor(spec),
      status: const RigProvisioning(step: 'Starting'),
      spec: spec,
      createdBy: openedBy,
      conversationId: spec.conversationId,
      agentId: spec.agentId,
      createdAt: now,
      lastActivityAt: now,
    );
    await _repository.save(workspaceId, rig);
    final live = _LiveRig(rig: rig);
    _live[rig.id] = live;

    // Boot in the background: the caller gets a session id immediately and
    // watches the status change, because a two-minute blocking call looks
    // identical to a hang from the other side of an RPC.
    unawaited(_boot(live));
    return rig;
  }

  @override
  Future<List<Rig>> list(String workspaceId) => _repository.list(workspaceId);

  @override
  Future<Rig?> get(String workspaceId, String rigId) =>
      _repository.getById(workspaceId, rigId);

  @override
  Stream<List<Rig>> watch(String workspaceId) => _repository.watch(workspaceId);

  @override
  Future<RigActionResult> act({
    required String workspaceId,
    required String rigId,
    required RigAction action,
    required Principal actor,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      // A foreign or unknown id must read the same: absent. Distinguishing
      // them would let a caller enumerate another workspace's rigs.
      return RigActionResult.error('Rig $rigId is not open in this workspace.');
    }

    // Mutual exclusion is enforced HERE, in the one place every action passes
    // through, rather than by asking a model to behave. Observation stays
    // allowed while a human drives: an agent that can still look can still
    // narrate what the human is doing, which is the point of watching.
    if (action.mutatesGuest && !live.rig.admitsInput(actor)) {
      return _heldBy(live.rig.controller!, screenshots: true);
    }

    final driver = live.driver;
    if (driver == null) {
      return RigActionResult.error(switch (live.rig.status) {
        RigFailed() => 'This rig failed to start: ${live.rig.status.detail}',
        RigReady() =>
          'This rig hosts an enclosed terminal, not a drivable surface — '
              'work in it through the terminal instead.',
        _ =>
          'This rig is still starting — '
              '${live.rig.status.detail ?? 'booting'}.',
      });
    }

    await _wakeMachine(live);

    final started = DateTime.now();
    final result = await driver.perform(action);
    final elapsed = DateTime.now().difference(started);

    // A streamed pointer position (fluid human mouse) is ~30 events/second;
    // bookkeeping each one through SQLite would put a write per wiggle on the
    // shared connection. Moves update the in-memory activity clock always,
    // but hit the database at most once a second — and the audit keeps one
    // sampled move per second rather than a row per pixel. Everything with a
    // consequence (clicks, keys, scroll, drags) is still logged one-to-one.
    final isPointerStream =
        action is ComputerMouseMove || action is BrowserMouseMove;
    final now = DateTime.now();
    if (isPointerStream) {
      if (_isCurrent(live)) {
        live.rig = live.rig.copyWith(lastActivityAt: now);
        if (now.difference(live.lastTouchWrite) > const Duration(seconds: 1)) {
          live.lastTouchWrite = now;
          await _repository.save(live.rig.workspaceId, live.rig);
        }
      }
      if (now.difference(live.lastMoveLog) < const Duration(seconds: 1)) {
        return result;
      }
      live.lastMoveLog = now;
    } else {
      // A mode change alters the coordinate space every later click maps
      // through, and the row is where the viewer reads the guest size from —
      // leaving it stale means take-over clicks land translated through the
      // OLD dimensions. The browser's viewport is the same fact with a
      // different verb.
      if ((action is ComputerSetDisplay || action is BrowserSetViewport) &&
          !result.isError &&
          _isCurrent(live) &&
          live.driver != null) {
        live.rig = live.rig.copyWith(display: live.driver!.display);
      }
      await _touch(live);
    }
    await _logAction(
      live: live,
      action: action,
      actor: actor,
      result: result,
      durationMs: elapsed.inMilliseconds,
    );
    return result;
  }

  /// Whether a model may run a program in [rig] with [exec]: a Linux
  /// machine an agent opened (an exec terminal or a desktop) whose forge
  /// token is [ForgeTokenScope.read]. A person's terminal keeps its write
  /// helper to the shell it was opened for, the same rule [admitsKernel]
  /// applies to a kernel; a browser, a device or an app window has no shell
  /// to run in.
  static bool admitsExec(Rig rig) =>
      rig.createdBy.isAgent &&
      rig.spec.forgeTokenScope == ForgeTokenScope.read &&
      (rig.spec.isExec || rig.surface == RigSurface.computer);

  @override
  Future<RigExecResult> exec({
    required String workspaceId,
    required String rigId,
    required List<String> argv,
    required Principal actor,
    Duration timeout = kRigExecDefaultTimeout,
  }) async {
    final argvError = rigExecArgvError(argv);
    if (argvError != null) {
      return RigExecResult.refused(argvError);
    }
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return RigExecResult.refused('Rig $rigId is not open in this workspace.');
    }
    if (!admitsExec(live.rig)) {
      return const RigExecResult.refused(
        'Programs run only in a Linux machine an agent opened (a terminal or '
        'a desktop opened with rig_open). A person\'s terminal, a browser, a '
        'device and an app window do not run them.',
      );
    }
    if (!live.rig.admitsInput(actor)) {
      return RigExecResult.refused(
        _heldBy(live.rig.controller!, screenshots: false).text,
      );
    }
    final machine = live.machine;
    if (machine == null || !live.rig.status.phase.holdsMachine) {
      return RigExecResult.refused(
        'This rig is not running yet: '
        '${live.rig.status.detail ?? live.rig.status.phase.wire}.',
      );
    }
    final transport = _transportFor(machine);
    if (transport == null) {
      return const RigExecResult.refused(
        'This rig\'s guest cannot be reached from the server right now.',
      );
    }
    await _wakeMachine(live);
    await _touch(live);
    final bounded = timeout > kRigExecMaxTimeout ? kRigExecMaxTimeout : timeout;
    final started = DateTime.now();
    final result = await runGuestArgv(transport, argv, timeout: bounded);
    await _logRaw(
      live: live,
      verb: 'exec',
      args: {'argv': argv},
      summary: 'Ran ${argv.first}',
      actor: actor,
      resultText: result.isRefused
          ? result.refusal!
          : result.timedOut
          ? 'killed at ${bounded.inSeconds}s'
          : 'exit ${result.exitCode}',
      isError: result.isRefused || result.timedOut || result.exitCode != 0,
      durationMs: DateTime.now().difference(started).inMilliseconds,
    );
    return result;
  }

  @override
  Future<RigParkOutcome> park({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return RigParkOutcome.refused(
        'Rig $rigId is not open in this workspace.',
      );
    }
    final rig = live.rig;
    if (!rig.admitsInput(actor)) {
      return RigParkOutcome.refused(
        _heldBy(rig.controller!, screenshots: false).text,
      );
    }
    final machine = live.machine;
    if (machine == null || rig.surface == RigSurface.environment) {
      return const RigParkOutcome.refused(
        'This rig has no machine of its own to park: an app window, a device '
        'and an environment\'s machine are run by what they belong to.',
      );
    }
    if (machine.parked) {
      return RigParkOutcome.done(rig);
    }
    if (rig.status is! RigReady) {
      return RigParkOutcome.refused(
        'This rig is not running: ${rig.status.detail ?? rig.status.phase.wire}.',
      );
    }
    if (live.isInUse) {
      return const RigParkOutcome.refused(
        'Someone is using this rig (a terminal, a kernel or a viewer is '
        'attached), so it keeps running.',
      );
    }
    await _parkMachine(machine);
    await _updateStatus(live, const RigParked(RigParkKind.idle));
    // Parking is the last thing done with it: the reaper's close clock runs
    // from here.
    await _touch(live);
    await _logRaw(
      live: live,
      verb: 'park',
      args: const {},
      summary: 'Parked',
      actor: actor,
      resultText: 'parked',
      isError: false,
      durationMs: 0,
    );
    return RigParkOutcome.done(live.rig);
  }

  @override
  Future<RigParkOutcome> resume({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return RigParkOutcome.refused(
        'Rig $rigId is not open in this workspace.',
      );
    }
    final status = live.rig.status;
    if (status is RigParked && status.kind == RigParkKind.stopped) {
      return const RigParkOutcome.refused(
        'This machine was stopped with its environment; starting the '
        'environment brings it back.',
      );
    }
    final machine = live.machine;
    if (machine == null || !machine.parked) {
      return RigParkOutcome.done(live.rig);
    }
    // Waking changes nothing in the guest, so a person holding control does
    // not stop it: looking at a rig wakes it the same way.
    await _wakeMachine(live);
    await _touch(live);
    await _logRaw(
      live: live,
      verb: 'resume',
      args: const {},
      summary: 'Resumed',
      actor: actor,
      resultText: 'running',
      isError: false,
      durationMs: 0,
    );
    return RigParkOutcome.done(live.rig);
  }

  // Clipboard and file lanes: same chokepoint as [act] via [_admit]; the log
  // records byte counts only, never the bytes.

  @override
  Future<RigClipboardData> readClipboard({
    required String workspaceId,
    required String rigId,
    required Principal actor,
    RigClipboardSelection selection = RigClipboardSelection.clipboard,
  }) async {
    final live = _admit(workspaceId, rigId, mutating: false, actor: actor);
    if (live == null) {
      return RigClipboardData.empty;
    }
    final driver = live.driver;
    if (driver == null) {
      // An exec rig. Its "clipboard" is the host's, mediated by the terminal
      // widget the person is typing into — there is no X server and no
      // browser inside to hold one. Empty is the honest answer, and the
      // terminal never asks.
      return RigClipboardData.empty;
    }
    await _wakeMachine(live);
    final started = DateTime.now();
    try {
      final data = await driver.readClipboard(selection);
      await _touch(live);
      await _logRaw(
        live: live,
        verb: 'clipboard_read',
        args: {'selection': selection.wire},
        summary: 'Read ${data.summary} off the ${selection.wire} selection',
        actor: actor,
        // The SHAPE, never the content: this is a clipboard, which is exactly
        // where credentials are for a few seconds at a time.
        resultText: data.summary,
        isError: false,
        durationMs: DateTime.now().difference(started).inMilliseconds,
      );
      return data;
    } on Object catch (e) {
      CcInfraLog.warning('rig/$rigId: clipboard read failed: $e');
      return RigClipboardData.empty;
    }
  }

  @override
  Future<RigActionResult> writeClipboard({
    required String workspaceId,
    required String rigId,
    required RigClipboardData data,
    required Principal actor,
  }) async {
    if (data.isEmpty) {
      return RigActionResult.error(
        'There is nothing on the clipboard to send.',
      );
    }
    final live = _admit(workspaceId, rigId, mutating: true, actor: actor);
    if (live == null) {
      return _absentOrHeld(workspaceId, rigId, actor);
    }
    final driver = live.driver;
    if (driver == null) {
      return RigActionResult.error(
        'This rig hosts an enclosed terminal, which has no clipboard of its '
        'own — paste into the terminal instead.',
      );
    }
    await _wakeMachine(live);
    final started = DateTime.now();
    final result = await _guarded(() async {
      await driver.writeClipboard(data);
      return RigActionResult.ok('Put ${data.summary} on the clipboard.');
    }, verb: 'clipboard_write');
    await _touch(live);
    await _logRaw(
      live: live,
      verb: 'clipboard_write',
      args: {
        'shape': data.summary,
        if (data.text != null) 'textLength': data.text!.length,
        if (data.hasImage) 'hasImage': true,
      },
      summary: 'Put ${data.summary} on the clipboard',
      actor: actor,
      resultText: result.text,
      isError: result.isError,
      durationMs: DateTime.now().difference(started).inMilliseconds,
    );
    return result;
  }

  @override
  Future<RigDropResult> dropFiles({
    required String workspaceId,
    required String rigId,
    required RigDropRequest request,
    required Principal actor,
  }) async {
    // Validated as a WHOLE before anything is written: half a drop looks
    // exactly like a whole one in the guest's folder.
    final rejection = request.rejection;
    if (rejection != null) {
      return RigDropResult.error(rejection);
    }
    final live = _admit(workspaceId, rigId, mutating: true, actor: actor);
    if (live == null) {
      final refusal = _absentOrHeld(workspaceId, rigId, actor);
      return RigDropResult.error(refusal.text);
    }
    final transfer = _fileTransferFor(live);
    if (transfer == null) {
      return RigDropResult.error(
        'This machine has no channel to copy files through yet — it may still '
        'be starting.',
      );
    }
    await _wakeMachine(live);
    final started = DateTime.now();
    RigDropResult result;
    try {
      final landed = await transfer.put(request.files);
      // The bytes are in. Offering them to the guest is a separate, weaker
      // promise, so a failure there must not report the copy as failed —
      // the files really are in the machine either way.
      final driver = live.driver;
      result = driver == null
          ? RigDropResult(
              files: landed,
              summary: landed.length == 1
                  ? 'Copied "${landed.single.name}" into '
                        '${transfer.dropDirectory} in the machine.'
                  : 'Copied ${landed.length} files into '
                        '${transfer.dropDirectory} in the machine.',
            )
          : await driver.offerDroppedFiles(landed, request);
    } on RigFileTransferException catch (e) {
      result = RigDropResult.error(e.message);
    } on Object catch (e) {
      CcInfraLog.error('rig/$rigId: drop failed: $e', e);
      result = RigDropResult.error('The files could not be copied in: $e');
    }
    await _touch(live);
    await _logRaw(
      live: live,
      verb: 'drop_files',
      args: {
        'fileCount': request.files.length,
        'totalBytes': request.totalBytes,
        if (request.hasPoint) 'coordinate': [request.x, request.y],
      },
      summary: result.summary,
      actor: actor,
      resultText: result.summary,
      isError: result.isError,
      durationMs: DateTime.now().difference(started).inMilliseconds,
    );
    return result;
  }

  @override
  Future<RigFileBytes?> readFile({
    required String workspaceId,
    required String rigId,
    required String guestPath,
    required Principal actor,
  }) async {
    // Reading a file OUT is observation, like a screenshot: it is allowed
    // while a person holds control, because the agent narrating what they are
    // doing is the point of watching.
    final live = _admit(workspaceId, rigId, mutating: false, actor: actor);
    if (live == null) {
      return null;
    }
    final transfer = _fileTransferFor(live);
    if (transfer == null) {
      return null;
    }
    await _wakeMachine(live);
    final started = DateTime.now();
    RigFileBytes? bytes;
    String? failure;
    try {
      bytes = await transfer.get(guestPath);
    } on RigFileTransferException catch (e) {
      failure = e.message;
    }
    await _touch(live);
    await _logRaw(
      live: live,
      verb: 'read_file',
      // The PATH is recorded and the contents are not. A path is the
      // reviewable half ("what left this machine?"); the bytes are the half
      // an audit table has no business holding.
      args: {'guestPath': guestPath},
      summary: bytes == null
          ? 'Could not read $guestPath out of the machine'
          : 'Read ${bytes.name} (${bytes.bytes.length} bytes) out of the '
                'machine',
      actor: actor,
      resultText: failure ?? (bytes == null ? 'not readable' : bytes.name),
      isError: bytes == null,
      durationMs: DateTime.now().difference(started).inMilliseconds,
    );
    if (failure != null) {
      throw RigFileTransferException(failure);
    }
    return bytes;
  }

  /// Resolves a live rig in [workspaceId] and applies the take-over rule.
  ///
  /// Null means "you may not do this here", collapsing three cases that must
  /// all look the same from outside: no such rig, a rig in another workspace
  /// (distinguishing it would let ids be enumerated) and a rig somebody else
  /// is driving. Callers that need to SAY which use [_absentOrHeld].
  _LiveRig? _admit(
    String workspaceId,
    String rigId, {
    required bool mutating,
    required Principal actor,
  }) {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return null;
    }
    if (mutating && !live.rig.admitsInput(actor)) {
      return null;
    }
    return live;
  }

  /// The refusal sentence for a rig that could not be admitted.
  RigActionResult _absentOrHeld(
    String workspaceId,
    String rigId,
    Principal actor,
  ) {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return RigActionResult.error('Rig $rigId is not open in this workspace.');
    }
    if (!live.rig.admitsInput(actor)) {
      return _heldBy(live.rig.controller!, screenshots: false);
    }
    return RigActionResult.error('Rig $rigId cannot be driven right now.');
  }

  /// The refusal for input while [controller] holds the rig.
  static RigActionResult _heldBy(
    Principal controller, {
    required bool screenshots,
  }) => RigActionResult.error(
    controller.isUser
        ? 'A person has taken control of this rig. You can still '
              '${screenshots ? 'take screenshots and ' : ''}read state, but '
              'input is theirs until they hand it back.'
        : 'Another agent holds control of this rig.',
  );

  /// Runs [body], turning a surface's refusal into a result rather than an
  /// exception. A caller of the clipboard lane has to say something to a
  /// person either way; a thrown object gives it nothing to say.
  Future<RigActionResult> _guarded(
    Future<RigActionResult> Function() body, {
    required String verb,
  }) async {
    try {
      return await body();
    } on RigSurfaceUnsupported catch (e) {
      return RigActionResult.error(e.message);
    } on GuestAgentTooOld {
      return RigActionResult.error(
        'This machine\'s base image predates clipboard support. Rebuild it '
        'with scripts/rigs/build_image.sh and re-import it in '
        'Settings → Server → Enclosures.',
      );
    } on Object catch (e) {
      return rigDriverFailure(verb, e);
    }
  }

  /// The file carrier for [live]'s machine, or null when one cannot be built.
  RigFileTransfer? _fileTransferFor(_LiveRig live) {
    final machine = live.machine;
    if (machine == null) {
      return null;
    }
    final transport = _transportFor(machine);
    if (transport == null) {
      return null;
    }
    return RigFileTransfer(
      transport: transport,
      dropDirectory: rigDropDirectory(
        surface: live.rig.surface,
        exec: live.rig.spec.isExec,
      ),
    );
  }

  /// Whether an agent `eval` kernel may run in [rig]: an exec rig whose forge
  /// token is [ForgeTokenScope.read]. A rig granted [ForgeTokenScope.write]
  /// (a human's terminal rig) keeps its write helper to the shell it was
  /// opened for; a kernel a model drives there could reach it.
  static bool admitsKernel(Rig rig) =>
      rig.spec.isExec && rig.spec.forgeTokenScope == ForgeTokenScope.read;

  /// The guest carrier for the RUNNING exec rig of [conversationId], or null
  /// when there is none.
  ///
  /// **Deliberately does not start one.** A rig never auto-starts — three VMs
  /// booting because someone opened a tab is an expensive surprise, and the
  /// same rule holds here: an `eval` cell must not silently boot a microVM. A
  /// null answer means the caller falls back to running on the host, which is
  /// a decision the composition root makes in the open, not a hidden boot.
  ///
  /// Only a rig that [admitsKernel] is considered: a kernel never attaches
  /// to a machine holding a push-capable token.
  WorktreeTransport? execTransportFor({
    required String workspaceId,
    required String conversationId,
  }) {
    for (final live in _live.values) {
      if (live.rig.workspaceId != workspaceId ||
          live.rig.conversationId != conversationId ||
          !admitsKernel(live.rig) ||
          !live.rig.status.phase.holdsMachine) {
        continue;
      }
      final machine = live.machine;
      if (machine == null) {
        continue;
      }
      return _transportFor(machine);
    }
    return null;
  }

  /// The guest carrier for [machine], or null when it cannot be built yet.
  ///
  /// The same split [_worktreeSyncFor] makes, exposed one level lower: the
  /// file lane needs the transport itself, not a worktree sync built on it.
  Future<Stream<List<int>>?> _openSmolvmBrowserAudio(
    SmolvmMachine machine,
  ) async {
    final binary = _smolvm.resolvedBinary;
    if (binary == null) {
      return null;
    }
    const command =
        'PULSE_SERVER=unix:/tmp/cc-pulse/native '
        'exec ffmpeg -nostdin -hide_banner -loglevel error '
        '-f pulse -i ccout.monitor -vn -ac 2 -ar 44100 '
        '-b:a 128k -f mp3 pipe:1';
    final process = await ChildProcess.start(binary, [
      'machine',
      'exec',
      '--name',
      machine.name,
      '--',
      'sh',
      '-c',
      command,
    ]);
    late StreamController<List<int>> controller;
    StreamSubscription<List<int>>? output;
    StreamSubscription<String>? errors;
    controller = StreamController<List<int>>(
      onListen: () {
        output = process.stdout.listen(
          controller.add,
          onError: controller.addError,
          onDone: controller.close,
        );
        errors = process.stderr
            .transform(utf8.decoder)
            .transform(const LineSplitter())
            .listen(
              (line) =>
                  CcInfraLog.debug('rig/${machine.rigId} browser audio: $line'),
            );
      },
      onCancel: () async {
        await output?.cancel();
        await errors?.cancel();
        process.kill();
      },
    );
    return controller.stream;
  }

  WorktreeTransport? _transportFor(RigMachine machine) {
    if (machine is QemuMachine) {
      return SshWorktreeTransport(
        sshPort: machine.sshPort,
        privateKeyPath: machine.privateKeyPath,
      );
    }
    if (machine is SmolvmMachine) {
      final binary = _smolvm.resolvedBinary;
      if (binary != null) {
        return SmolvmWorktreeTransport(
          smolvmPath: binary,
          machineName: machine.name,
        );
      }
    }
    return null;
  }

  @override
  Future<RigStream?> watchStream({
    required String workspaceId,
    required String rigId,
    required RigWatchRequest request,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return null;
    }
    final driver = live.driver;
    if (driver == null) {
      return null;
    }
    await _wakeMachine(live);
    await _touch(live);
    final clamped = request.clamped();
    final bytes = await driver.openWatchStream(clamped);
    if (bytes == null) {
      return null;
    }
    return RigStream(
      bytes: _trackedLane(live, bytes),
      // The codec comes from the DRIVER, not from the request. A client never
      // sends `codec`, so every request defaults to MJPEG and echoing it back
      // had the relay label a raw H.264 lane as JPEG frames — the mobile
      // viewer then scanned it for markers that were never coming.
      negotiated: clamped.withCodec(driver.watchCodec),
      displaySize: driver.display,
    );
  }

  /// Wraps a watch lane so the rig knows somebody is on the other end of it.
  ///
  /// The count is what the reaper and the memory budget read: the single
  /// `_touch` at open is one timestamp, and an hour of passive watching is
  /// indistinguishable from an hour of nothing to a clock. Every exit is
  /// counted — cancel, done AND error — because a lane that ends by failing
  /// leaves a rig immortal if only the happy path decrements.
  Stream<List<int>> _trackedLane(_LiveRig live, Stream<List<int>> source) {
    late StreamController<List<int>> controller;
    // Cancelled in onCancel below; the closure indirection is past the lint's
    // reach.
    // ignore: cancel_subscriptions
    StreamSubscription<List<int>>? sub;
    var counted = false;
    void release() {
      if (!counted) {
        return;
      }
      counted = false;
      if (live.watchers > 0) {
        live.watchers--;
      }
      // The watch held the idle reaper off, but it did not advance the
      // activity clock — an hour-long watch leaves `lastActivityAt` an hour
      // stale, so without this the rig is already past 2x its idle timeout
      // the moment the viewer disconnects and is destroyed with no grace.
      if (_isCurrent(live)) {
        live.rig = live.rig.copyWith(lastActivityAt: DateTime.now());
      }
    }

    controller = StreamController<List<int>>(
      onListen: () {
        counted = true;
        live.watchers++;
        sub = source.listen(
          controller.add,
          onError: (Object e, StackTrace st) {
            controller.addError(e, st);
            release();
            unawaited(controller.close());
          },
          onDone: () {
            release();
            unawaited(controller.close());
          },
        );
      },
      onPause: () => sub?.pause(),
      onResume: () => sub?.resume(),
      onCancel: () async {
        release();
        final open = sub;
        sub = null;
        await open?.cancel();
      },
    );
    return controller.stream;
  }

  /// The guest's audio lane for [rigId] (encoded bytes), or null when the rig
  /// is not live or its surface has no audio.
  ///
  /// Same posture as [watchStream]: opening it is activity, a parked machine
  /// wakes, and the server relays without decoding.
  Future<Stream<List<int>>?> watchAudio({
    required String workspaceId,
    required String rigId,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return null;
    }
    final driver = live.driver;
    if (driver == null) {
      return null;
    }
    await _wakeMachine(live);
    await _touch(live);
    try {
      final audio = await driver.openAudioStream();
      return audio == null ? null : _trackedLane(live, audio);
    } on Object catch (e) {
      CcInfraLog.warning('rig/$rigId: audio lane failed to open: $e');
      return null;
    }
  }

  /// Sends microphone PCM into a live computer or browser rig.
  ///
  /// This is mutating input, so it passes the same take-over chokepoint as
  /// keyboard and pointer input. [start] replaces the active [sessionId]
  /// before any asynchronous work; chunks and [end] from older sessions are
  /// acknowledged but never forwarded to the guest.
  ///
  /// Chunks are intentionally not action-logged: their contents are private
  /// audio and their cadence is high. Activity is persisted at most once per
  /// second, matching streamed pointer movement.
  Future<bool> sendAudioInput({
    required String workspaceId,
    required String rigId,
    required Principal actor,
    required String sessionId,
    required Uint8List bytes,
    required int sampleRate,
    required int channels,
    bool start = false,
    bool end = false,
  }) async {
    final live = _admit(workspaceId, rigId, mutating: true, actor: actor);
    final driver = live?.driver;
    if (live == null || driver == null) {
      return false;
    }
    if (start) {
      live.microphoneSessionId = sessionId;
    }
    bool stillAdmitted() =>
        !live.closing &&
        identical(live.driver, driver) &&
        identical(
          _admit(workspaceId, rigId, mutating: true, actor: actor),
          live,
        );
    return live.serializeMicrophone(() async {
      // Both session ownership and authorization can change while this waits
      // behind an in-flight guest write. The exact live rig and driver must
      // still be current; a captured driver is not authority after takeover
      // or teardown.
      if (!stillAdmitted()) {
        return false;
      }
      if (live.microphoneSessionId != sessionId) {
        return true;
      }
      await _wakeMachine(live);
      // Waking a parked VM is asynchronous. Close, takeover, replacement, or
      // driver disposal may land while it resumes, so no bytes cross the
      // boundary until every condition is checked again.
      if (!stillAdmitted()) {
        return false;
      }
      if (live.microphoneSessionId != sessionId) {
        return true;
      }
      final accepted = await driver.sendAudioInput(
        bytes,
        sessionId: sessionId,
        sampleRate: sampleRate,
        channels: channels,
        start: start,
        end: end,
      );
      if (!accepted && start && live.microphoneSessionId == sessionId) {
        live.microphoneSessionId = null;
      } else if (accepted && end && live.microphoneSessionId == sessionId) {
        live.microphoneSessionId = null;
      }
      if (!accepted || !_isCurrent(live)) {
        return accepted;
      }
      final now = DateTime.now();
      live.rig = live.rig.copyWith(lastActivityAt: now);
      if (end ||
          now.difference(live.lastTouchWrite) > const Duration(seconds: 1)) {
        live.lastTouchWrite = now;
        await _repository.save(workspaceId, live.rig);
      }
      return true;
    });
  }

  @override
  Future<Rig> takeControl({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async {
    final live = _requireLive(workspaceId, rigId);
    if (!live.rig.mayTakeControl(actor)) {
      throw StateError(
        'Control of this rig is already held by '
        '${live.rig.controller!.wire}.',
      );
    }
    live.rig = live.rig.copyWith(
      controller: actor,
      controlHeldSince: DateTime.now(),
    );
    await _repository.save(workspaceId, live.rig);
    _eventBus?.publish(
      RigControlChanged(
        workspaceId: workspaceId,
        rigId: rigId,
        controller: actor,
        occurredAt: DateTime.now(),
      ),
    );
    return live.rig;
  }

  @override
  Future<Rig> releaseControl({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async {
    final live = _requireLive(workspaceId, rigId);
    final held = live.rig.controller;
    if (held == null) {
      return live.rig;
    }
    if (held.wire != actor.wire) {
      // Releasing someone else's hold would make the lock advisory, which is
      // the same as not having one.
      throw StateError(
        'Control is held by ${held.wire}; only they can release it.',
      );
    }
    live.rig = live.rig.releaseControl();
    await _repository.save(workspaceId, live.rig);
    _eventBus?.publish(
      RigControlChanged(
        workspaceId: workspaceId,
        rigId: rigId,
        controller: null,
        occurredAt: DateTime.now(),
      ),
    );
    return live.rig;
  }

  @override
  Future<void> close({
    required String workspaceId,
    required String rigId,
    RigCloseReason? reason,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      // No live machine — but the ROW may still claim one: a session from a
      // previous server process, or another server sharing the database.
      // Closing a dead row must still close it, or the panel shows a machine
      // with a stop button that silently does nothing, forever.
      final stale = await _repository.getById(workspaceId, rigId);
      // `failed` is terminal for reuse (no machine to tear down) but the
      // row is still what the tab renders as "why this didn't start".
      // Closing it is how a person dismisses that dump — including when
      // they close the tab or stop a later successful machine.
      if (stale != null && stale.status.phase != RigPhase.closed) {
        await _repository.save(
          workspaceId,
          stale.copyWith(
            status: RigClosed(reason ?? RigCloseReason.requested),
            closedAt: DateTime.now(),
          ),
        );
      }
      if (stale != null) {
        releaseEnvironmentRigMounts(stale);
      }
      return;
    }
    // An explicit reason from the caller beats the default. "The conversation
    // ended" and "you pressed close" are different answers to "where did my
    // machine go", and the row is the only place that answer survives.
    await _teardown(live, reason ?? RigCloseReason.requested);
  }

  @override
  Future<void> disposeAll() async {
    _disposed = true;
    _reaper?.cancel();
    _reaper = null;
    await _spaceDeletions?.cancel();
    _spaceDeletions = null;
    final all = _live.values.toList();
    for (final live in all) {
      try {
        await _teardown(live, RigCloseReason.serverShutdown);
      } on Object catch (e) {
        CcInfraLog.warning('rig: teardown of ${live.rig.id} failed: $e');
      }
    }
    await _ports.dispose();
    await _credentials?.stop();
  }

  /// Closes every machine of [spaceId], because the space went away.
  ///
  /// Window rigs too: closing one leaves the app running, and there is no
  /// space left to show it in.
  Future<void> closeForSpace({
    required String workspaceId,
    required String spaceId,
  }) async {
    for (final live in _live.values.toList()) {
      if (live.rig.workspaceId == workspaceId &&
          live.rig.conversationId == spaceId) {
        await _teardown(live, RigCloseReason.conversationEnded);
      }
    }
  }

  /// Carries commits made inside [rigId] back to the host worktree.
  ///
  /// Not part of [RigPort] because it is specific to a rig that has a
  /// worktree: the port describes driving a machine, this describes what a
  /// developer does with one afterwards.
  Future<WorktreeSyncResult> writeBackWorktree({
    required String workspaceId,
    required String rigId,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return const WorktreeSyncResult(
        ok: false,
        message: 'That rig is not open in this workspace.',
      );
    }
    final hostPath = live.rig.spec.worktreePath;
    final machine = live.machine;
    final sync = machine == null ? null : _worktreeSyncFor(machine);
    if (hostPath == null || sync == null) {
      return const WorktreeSyncResult(
        ok: false,
        message: 'This rig has no worktree, so there is nothing to carry back.',
      );
    }
    return sync.writeBack(hostPath: hostPath, rigId: rigId);
  }

  /// The rig's uncommitted diff, for the UI to show before anything is applied.
  Future<String> worktreeDiff({
    required String workspaceId,
    required String rigId,
  }) async {
    final live = _live[rigId];
    final machine = live?.machine;
    if (live == null ||
        machine == null ||
        live.rig.workspaceId != workspaceId) {
      return '';
    }
    final sync = _worktreeSyncFor(machine);
    if (live.rig.spec.worktreePath == null || sync == null) {
      return '';
    }
    return sync.diffOut();
  }

  /// The carrier for [machine]'s guest, or null when it cannot be built
  /// (a smolvm rig whose binary resolution has not run yet).
  WorktreeSync? _worktreeSyncFor(RigMachine machine) {
    if (machine is QemuMachine) {
      return WorktreeSync(
        sshPort: machine.sshPort,
        privateKeyPath: machine.privateKeyPath,
      );
    }
    if (machine is SmolvmMachine) {
      final binary = _smolvm.resolvedBinary;
      if (binary != null) {
        return WorktreeSync.smolvm(
          smolvmPath: binary,
          machineName: machine.name,
        );
      }
    }
    return null;
  }

  /// Marks a consumer as attached to [rigId] and returns its release.
  ///
  /// While at least one is attached the rig is neither parked nor idle-reaped.
  /// Its hard TTL still applies: a pin says "somebody is using this", not
  /// "this may live forever".
  RigPinRelease pin(String workspaceId, String rigId) {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return () {};
    }
    live.pins++;
    var released = false;
    return () {
      if (released) {
        return;
      }
      released = true;
      if (live.pins > 0) {
        live.pins--;
      }
      // Same as a watch lane's release: the pin held the reaper off without
      // advancing the activity clock, so restart the idle grace from the
      // moment the consumer let go rather than from the last keystroke that
      // happened to reach this service.
      if (_isCurrent(live)) {
        live.rig = live.rig.copyWith(lastActivityAt: DateTime.now());
      }
    };
  }

  /// The argv for an interactive shell into [rigId], or null when the rig is
  /// not live. Used by the terminal path.
  List<String>? shellArgvFor(String workspaceId, String rigId) {
    final live = _live[rigId];
    final machine = live?.machine;
    if (live == null ||
        machine == null ||
        live.rig.workspaceId != workspaceId) {
      return null;
    }
    // Terminals are served by smolvm exec rigs; a desktop machine answering
    // here would be handed a shell path it no longer has.
    if (machine is! SmolvmMachine) {
      return null;
    }
    final binary = _smolvm.resolvedBinary;
    if (binary == null) {
      return null;
    }
    // Opening a shell IS activity, and it is the last signal this service
    // gets until the user runs something that reaches it.
    unawaited(_touch(live));
    return WorktreeSync.smolvm(
      smolvmPath: binary,
      machineName: machine.name,
    ).interactiveShellArgv(
      workingDirectory: live.rig.spec.worktreePath == null
          ? null
          : kSmolvmGuestWorkdir,
    );
  }

  /// The live EXEC rig serving [conversationId], or null.
  ///
  /// Exec specifically: a conversation can have a desktop rig open at the same
  /// time, and a terminal must not be dropped into it.
  ///
  /// [openedByUserId] scopes the reuse to rigs THIS member opened. One rig per
  /// conversation is the feature, but it cannot span members: a rig's
  /// credential grant is bound to whoever opened it, so handing a second member
  /// somebody else's machine would let them mint on that person's forge access
  /// — and would put them inside a VM where another member's agent may be
  /// running with its token in the environment. Passing null keeps the old
  /// any-opener behaviour, which is what a single-operator server sees.
  Rig? execRigFor(
    String workspaceId,
    String conversationId, {
    String? openedByUserId,
  }) {
    for (final live in _live.values) {
      if (live.rig.workspaceId == workspaceId &&
          live.rig.conversationId == conversationId &&
          live.rig.spec.isExec &&
          live.rig.status.phase.holdsMachine &&
          (openedByUserId == null ||
              live.rig.spec.openedByUserId == openedByUserId)) {
        return live.rig;
      }
    }
    return null;
  }

  @override
  Stream<Map<String, dynamic>> watchPorts(String workspaceId, String rigId) =>
      _ports.watch(workspaceId, rigId).map((s) => s.toWire());

  @override
  Map<String, dynamic>? portsOf(String workspaceId, String rigId) =>
      _ports.snapshotFor(workspaceId, rigId)?.toWire();

  @override
  Stream<Map<String, dynamic>> watchTerminalPorts(
    String workspaceId,
    String sessionId, {
    required String spaceId,
  }) => _ports
      .watch(workspaceId, sessionId, spaceId: spaceId)
      .map((s) => s.toWire());

  @override
  Future<bool> setPortsAutoForward(
    String workspaceId,
    String rigId, {
    required bool enabled,
  }) => _ports.setAutoForward(workspaceId, rigId, enabled: enabled);

  @override
  Future<bool> setTerminalPortsAutoForward(
    String workspaceId,
    String sessionId, {
    required String spaceId,
    required bool enabled,
  }) => _ports.setAutoForward(
    workspaceId,
    sessionId,
    spaceId: spaceId,
    enabled: enabled,
  );

  @override
  Future<bool> addPortForward(
    String workspaceId,
    String rigId,
    int guestPort, {
    int? hostPort,
  }) async {
    final ok = await _ports.addForward(
      workspaceId,
      rigId,
      guestPort,
      hostPort: hostPort,
    );
    if (ok) {
      await _touchById(rigId, workspaceId);
    }
    return ok;
  }

  @override
  Future<bool> addTerminalPortForward(
    String workspaceId,
    String sessionId, {
    required String spaceId,
    required int guestPort,
    int? hostPort,
  }) => _ports.addForward(
    workspaceId,
    sessionId,
    guestPort,
    spaceId: spaceId,
    hostPort: hostPort,
  );

  @override
  Future<bool> removePortForward(
    String workspaceId,
    String rigId,
    int guestPort,
  ) => _ports.removeForward(workspaceId, rigId, guestPort);

  @override
  Future<bool> removeTerminalPortForward(
    String workspaceId,
    String sessionId, {
    required String spaceId,
    required int guestPort,
  }) =>
      _ports.removeForward(workspaceId, sessionId, guestPort, spaceId: spaceId);

  @override
  Future<bool> setPortLanExposed(
    String workspaceId,
    String rigId,
    int guestPort, {
    required bool exposed,
  }) => _ports.setLanExposed(workspaceId, rigId, guestPort, exposed: exposed);

  @override
  Future<bool> setTerminalPortLanExposed(
    String workspaceId,
    String sessionId, {
    required String spaceId,
    required int guestPort,
    required bool exposed,
  }) => _ports.setLanExposed(
    workspaceId,
    sessionId,
    guestPort,
    spaceId: spaceId,
    exposed: exposed,
  );

  @override
  Future<bool> setPortDomain(
    String workspaceId,
    String rigId,
    int guestPort,
    String? domain,
  ) => _ports.setDomain(workspaceId, rigId, guestPort, domain);

  @override
  Future<bool> setTerminalPortDomain(
    String workspaceId,
    String sessionId, {
    required String spaceId,
    required int guestPort,
    String? domain,
  }) => _ports.setDomain(
    workspaceId,
    sessionId,
    guestPort,
    domain,
    spaceId: spaceId,
  );

  Future<void> _touchById(String rigId, String workspaceId) async {
    final live = _live[rigId];
    if (live != null && live.rig.workspaceId == workspaceId) {
      await _touch(live);
    }
  }

  _LiveRig _requireLive(String workspaceId, String rigId) {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      // NotFound, not Forbidden, and the two cases are deliberately
      // indistinguishable: telling a caller that a rig exists but belongs to
      // someone else is enough to enumerate another workspace's machines. The
      // RPC layer maps this to `notFound`, which clients treat as terminal.
      throw NotFoundException('Rig $rigId is not open in this workspace.');
    }
    return live;
  }

  /// The live rig filling [spec]'s slot, or null. See [RigSlotKey] for what
  /// makes two machines different.
  _LiveRig? _reusableFor(String workspaceId, RigSpec spec) {
    final key = RigSlotKey.of(workspaceId, spec);
    if (key == null) {
      return null;
    }
    for (final live in _live.values) {
      if (RigSlotKey.ofRig(live.rig) == key &&
          // `holdsMachine`, not `isLive`: a rig that is still booting already
          // owns a VM, and matching only live ones makes every "still
          // starting, try again" retry boot another one.
          live.rig.status.phase.holdsMachine) {
        return live;
      }
    }
    return null;
  }

  /// Closes leftover `failed` rows that occupy the same tab slot as [spec].
  ///
  /// A failed boot is terminal for reuse but still visible to the tab: the
  /// watch includes every phase, and the tab treats the newest non-closed
  /// row as "this machine". Without this, retrying — or stopping a later
  /// successful machine — resurrected the dump from the attempt that died.
  Future<void> _dismissFailedSiblings(String workspaceId, RigSpec spec) async {
    final key = RigSlotKey.of(workspaceId, spec);
    if (key == null) {
      return;
    }
    final now = DateTime.now();
    for (final row in await _repository.list(workspaceId)) {
      if (row.status.phase != RigPhase.failed || RigSlotKey.ofRig(row) != key) {
        continue;
      }
      await _repository.save(
        workspaceId,
        row.copyWith(
          status: const RigClosed(RigCloseReason.requested),
          closedAt: now,
        ),
      );
    }
  }

  /// Whether [live] is still the registered session for its id.
  ///
  /// Teardown removes from `_live` FIRST and then awaits several teardown
  /// steps, so an in-flight `act()` or boot step can still be holding this
  /// object. Writing its status after that point would save `ready` over the
  /// `closed` row teardown just wrote, leaving a rig the UI shows as running
  /// forever with no machine, no `_live` entry and no way to act on it —
  /// until the next server start reconciles it.
  bool _isCurrent(_LiveRig live) => identical(_live[live.rig.id], live);

  /// Every status write but teardown's goes through here, and is dropped
  /// once [live] is no longer the registered session.
  Future<void> _updateStatus(_LiveRig live, RigStatus status) async {
    if (!_isCurrent(live)) {
      return;
    }
    live.rig = live.rig.copyWith(status: status);
    await _repository.save(live.rig.workspaceId, live.rig);
  }

  /// A boot's last step: the rig is ready, at [display].
  ///
  /// Checked like [_updateStatus], and against the boot's own abort: a close
  /// that landed mid-boot already wrote the closed row, and saving `ready`
  /// over it would resurrect a rig nothing can act on.
  Future<void> _markReady(_LiveRig live, RigDisplaySize? display) async {
    if (_bootAborted(live)) {
      return;
    }
    final now = DateTime.now();
    live.rig = live.rig.copyWith(
      status: const RigReady(),
      display: display,
      readyAt: now,
      lastActivityAt: now,
    );
    await _repository.save(live.rig.workspaceId, live.rig);
  }

  /// Teardown's writes: [live] has left `_live` by then, so [_updateStatus]
  /// would drop them.
  Future<void> _writeTerminal(
    _LiveRig live,
    RigStatus status, {
    DateTime? closedAt,
  }) async {
    live.rig = live.rig.copyWith(status: status, closedAt: closedAt);
    await _repository.save(live.rig.workspaceId, live.rig);
  }

  /// The launch step every booting backend shares.
  ///
  /// [live]'s `launched` is published BEFORE the first await, so a teardown
  /// landing at any point has something to wait on, and it completes on
  /// every exit, a throw included, so that wait can't hang a close. A product
  /// that arrives after a close belongs to nobody: [discard] releases it and
  /// this returns null. Otherwise [adopt] hands it to [live] in the same turn
  /// as the check, so exactly one side owns it.
  Future<T?> _launch<T>(
    _LiveRig live,
    Future<T> Function() launch, {
    required Future<void> Function(T product) discard,
    required void Function(T product) adopt,
  }) async {
    final launched = Completer<void>();
    live.launched = launched.future;
    try {
      final product = await launch();
      if (_bootAborted(live)) {
        await discard(product);
        return null;
      }
      adopt(product);
      return product;
    } finally {
      if (!launched.isCompleted) {
        launched.complete();
      }
    }
  }

  Future<void> _touch(_LiveRig live) async {
    if (!_isCurrent(live)) {
      return;
    }
    live.rig = live.rig.copyWith(lastActivityAt: DateTime.now());
    await _repository.save(live.rig.workspaceId, live.rig);
  }

  Future<void> _logAction({
    required _LiveRig live,
    required RigAction action,
    required Principal actor,
    required RigActionResult result,
    required int durationMs,
  }) async {
    // The image bytes are NOT stored — a hash is, so a retained agent-lane
    // still can be joined back to the action that produced it without the
    // audit table carrying megabytes of base64 per row.
    final imageHash = result.imageBase64 == null
        ? null
        : sha256.convert(utf8.encode(result.imageBase64!)).toString();
    final audit = rigAuditPayload(action);
    await _logRaw(
      live: live,
      verb: action.verb,
      args: audit.args,
      summary: audit.summary,
      actor: actor,
      resultText: result.text,
      isError: result.isError,
      imageHash: imageHash,
      durationMs: durationMs,
    );
  }

  /// Appends one audit row.
  ///
  /// Takes the already-redacted pieces rather than a [RigAction], because the
  /// clipboard and file lanes have no action to derive them from — an exec
  /// rig has no verb vocabulary at all, and the bytes those lanes carry must
  /// never reach [rigAuditPayload]'s argument map in the first place. Their
  /// callers pass a SHAPE ("2 files", "48 characters"); this writes it down.
  Future<void> _logRaw({
    required _LiveRig live,
    required String verb,
    required Map<String, dynamic> args,
    required String summary,
    required Principal actor,
    required String resultText,
    required bool isError,
    required int durationMs,
    String? imageHash,
  }) async {
    try {
      await _repository.appendAction(
        live.rig.workspaceId,
        RigActionLogEntry(
          id: _uuid.v4(),
          workspaceId: live.rig.workspaceId,
          rigId: live.rig.id,
          seq: 0, // Allocated inside the repository's transaction.
          verb: verb,
          args: capRigAuditArgs(args, verb),
          summary: summary,
          actor: actor,
          isTakeOver: actor.isUser && live.rig.controller?.wire == actor.wire,
          isError: isError,
          resultText: resultText.length > 500
              ? '${resultText.substring(0, 500)}…'
              : resultText,
          imageHash: imageHash,
          durationMs: durationMs,
          createdAt: DateTime.now(),
        ),
      );
    } on Object catch (e) {
      // An audit write that fails must not fail the action the user already
      // performed, but it must be loud: an unlogged action is exactly what the
      // log exists to prevent.
      CcInfraLog.error('rig/${live.rig.id}: action log write failed: $e', e);
    }
  }

  /// Destroys a machine that finished booting into a rig nobody holds.
  Future<void> _discardMachine(String rigId, RigMachine machine) async {
    CcInfraLog.warning(
      'rig/$rigId: closed while booting — destroying the machine that arrived '
      'after it',
    );
    try {
      await _destroyMachine(machine);
    } on Object catch (e) {
      CcInfraLog.warning(
        'rig/$rigId: destroy of an orphaned machine failed: $e',
      );
    }
  }

  /// Destroys [machine], whichever hypervisor owns it.
  Future<void> _destroyMachine(RigMachine machine) async {
    switch (machine) {
      case QemuMachine():
        await _qemu.destroy(machine);
      case SmolvmMachine():
        await _smolvm.destroy(machine);
    }
  }

  /// Parks [machine], whichever hypervisor owns it.
  Future<void> _parkMachine(RigMachine machine) async {
    switch (machine) {
      case QemuMachine():
        await _qemu.park(machine);
      case SmolvmMachine():
        await _smolvm.park(machine);
    }
  }

  /// Wakes a parked machine, whichever hypervisor owns it, and marks the rig
  /// ready again. A no-op when nothing is parked.
  Future<void> _wakeMachine(_LiveRig live) async {
    final machine = live.machine;
    if (machine == null || !machine.parked) {
      return;
    }
    switch (machine) {
      case QemuMachine():
        await _qemu.wake(machine);
      case SmolvmMachine():
        await _smolvm.wake(machine);
    }
    await _updateStatus(live, const RigReady());
  }

  /// How often a browser rig's URL may be written to its row.
  ///
  /// The same 1 s discipline pointer moves already use, and for the same
  /// reason: a redirect chain (or a page that rewrites its own hash on scroll)
  /// fires several navigations in a few hundred milliseconds, and every one of
  /// them was a write on the server's ONE shared database connection with
  /// every RPC read queued behind it.
  static const Duration _urlWriteInterval = Duration(seconds: 1);

  /// Persists a browser rig's current URL as the page itself reports it.
  ///
  /// The push matters more than the row: `rig.watchSessions` re-emits on the
  /// save, which is how the address bar learns about a link the PERSON
  /// clicked in the canvas — no act() call carries that navigation.
  Future<void> _browserNavigated(_LiveRig live, String url) async {
    if (!_isCurrent(live) || live.rig.currentUrl == url) {
      return;
    }
    // The in-memory row updates immediately — `browserState` and the panel
    // read it, and being a second stale there would be worse than the write
    // cost. Only the PERSIST is throttled.
    live.rig = live.rig.copyWith(currentUrl: url);
    live.pendingUrlWrite = true;
    final now = DateTime.now();
    if (now.difference(live.lastUrlWrite) < _urlWriteInterval) {
      // Land the final URL of a burst even if nothing navigates again.
      live.urlWriteTimer ??= Timer(_urlWriteInterval, () {
        live.urlWriteTimer = null;
        unawaited(_flushUrl(live));
      });
      return;
    }
    await _flushUrl(live);
  }

  Future<void> _flushUrl(_LiveRig live) async {
    if (!_isCurrent(live) || !live.pendingUrlWrite) {
      return;
    }
    live.pendingUrlWrite = false;
    live.lastUrlWrite = DateTime.now();
    try {
      await _repository.save(live.rig.workspaceId, live.rig);
    } on Object catch (e) {
      CcInfraLog.warning(
        'rig/${live.rig.id}: could not record the page URL: $e',
      );
    }
  }

  @override
  Future<RigBrowserState?> browserState({
    required String workspaceId,
    required String rigId,
  }) async {
    final live = _live[rigId];
    if (live == null || live.rig.workspaceId != workspaceId) {
      return null;
    }
    final driver = live.driver;
    if (driver is! BrowserRigDriver) {
      return null;
    }
    // A parked machine's vCPUs are stopped: a CDP read against it would hang
    // the caller until the socket's timeout. The parked page is not moving,
    // so the last known URL IS the state — back/forward stay unavailable
    // until an action wakes the machine.
    if (live.machine?.parked ?? false) {
      return RigBrowserState(
        url: live.rig.currentUrl ?? '',
        canGoBack: false,
        canGoForward: false,
      );
    }
    return driver.navState();
  }

  Future<void> _teardown(
    _LiveRig live,
    RigCloseReason reason, {
    bool alreadyFailed = false,
  }) async {
    if (live.closing) {
      // Exactly once. `close()` racing the hypervisor-exit watcher, or a
      // second reaper pass over an entry the first one is still tearing down,
      // must not destroy a machine twice or publish a second close event.
      return;
    }
    // Set before the first await: it is what tells an in-flight boot that the
    // machine it is about to produce belongs to nobody.
    live.closing = true;
    // A pending URL write must not outlive the rig: its timer would fire
    // against a row this teardown is about to close.
    live.urlWriteTimer?.cancel();
    live.urlWriteTimer = null;
    live.pendingUrlWrite = false;
    _live.remove(live.rig.id);
    // From here this teardown is the row's only writer: `_isCurrent` is
    // false, so every other status write is dropped.
    if (!alreadyFailed) {
      await _writeTerminal(live, const RigClosing());
    }
    // A close that lands mid-boot has nothing to destroy YET. Wait for the
    // launch to hand its machine over — bounded, because a launch can take
    // minutes and an RPC caller cannot. On expiry the machine is still not
    // orphaned: the boot path re-reads `closing` and destroys it itself. Only
    // this call's knowledge of it is lost.
    final launched = live.launched;
    if (launched != null) {
      try {
        await launched.timeout(const Duration(seconds: 30));
      } on Object catch (e) {
        CcInfraLog.warning(
          'rig/${live.rig.id}: boot did not settle before teardown ($e); the '
          'boot path will destroy the machine when it lands',
        );
      }
    }
    try {
      await live.driver?.dispose();
    } on Object catch (e) {
      // A driver that throws on dispose must not keep the hypervisor below it
      // alive: the machine is the expensive half.
      CcInfraLog.warning('rig/${live.rig.id}: driver dispose failed: $e');
    }
    try {
      // Bridges, reverse tunnels and domain routes die with the rig. A host
      // listener whose guest is gone is a port that answers with nothing.
      await _ports.detach(live.rig.id);
    } on Object catch (e) {
      CcInfraLog.warning('rig/${live.rig.id}: ports detach failed: $e');
    }
    await _credentials?.unregisterRig(live.rig.id);
    final machine = live.machine;
    if (machine != null) {
      try {
        await _destroyMachine(machine);
      } on Object catch (e) {
        CcInfraLog.warning('rig/${live.rig.id}: destroy failed: $e');
      }
    }
    final iosSession = live.iosSession;
    if (iosSession != null) {
      try {
        await _ios?.close(iosSession);
      } on Object catch (e) {
        CcInfraLog.warning('rig/${live.rig.id}: iOS teardown failed: $e');
      }
    }
    releaseEnvironmentRigMounts(live.rig);
    if (!alreadyFailed) {
      await _writeTerminal(live, RigClosed(reason), closedAt: DateTime.now());
      await _dismissFailedSiblings(live.rig.workspaceId, live.rig.spec);
    }
    _eventBus?.publish(
      RigClosedEvent(
        workspaceId: live.rig.workspaceId,
        rigId: live.rig.id,
        reason: reason,
        occurredAt: DateTime.now(),
      ),
    );
    CcInfraLog.info('rig/${live.rig.id}: closed (${reason.wire})');
  }

  /// Serialises budget check + reservation. See [_reserveResident].
  Future<void> _budgetGate = Future<void>.value();

  /// Marks sessions the previous process left behind as failed.
  ///
  /// Their machines died with that process, so a row still saying `ready` is a
  /// promise nothing can keep — and the panel would spin forever waiting for a
  /// VM that does not exist.
  Future<void> _markStrandedSessionsFailed() async {
    try {
      final stranded = await _repository.listAllLive();
      for (final rig in stranded) {
        // Its machine died with that process, so whatever it mounted can't
        // be touched from the guest any more.
        releaseEnvironmentRigMounts(rig);
        await _repository.save(
          rig.workspaceId,
          rig.copyWith(
            status: const RigFailed(
              'The server restarted while this rig was running, so the machine '
              'is gone. Open a new one.',
            ),
            closedAt: DateTime.now(),
          ),
        );
      }
      if (stranded.isNotEmpty) {
        CcInfraLog.info(
          'rig: marked ${stranded.length} stranded session(s) failed after '
          'restart',
        );
      }
    } on Object catch (e) {
      CcInfraLog.warning('rig: could not reconcile stranded sessions: $e');
    }
  }

  /// The image store, exposed for the settings surface.
  RigImageStore get images => _images;

  @override
  List<Map<String, dynamic>> imageStatuses() => _images.statusesToJson();

  /// Downloads in flight, keyed by image id, so a second request joins the
  /// first instead of racing it onto the same `.part` file.
  final Map<String, Future<void>> _downloads = {};

  /// Imports and removals in flight. They write the same paths as downloads,
  /// so accepting either operation concurrently would race the image store's
  /// `.part` file or delete a file another operation is about to install.
  final Set<String> _imageChanges = {};

  @override
  Future<void> downloadImage(String imageId) async {
    final spec = _images.byId(imageId);
    if (spec == null) {
      throw RigImageException('No base image "$imageId" is catalogued.');
    }
    if (_imageChanges.contains(imageId)) {
      throw RigImageException(
        'The base image "$imageId" is already being changed. Wait for that '
        'operation to finish.',
      );
    }
    // Kicked off and NOT awaited. A base image is ~590 MB, so this runs for
    // minutes; awaiting it here held the caller's RPC call open for the whole
    // download, which is what the drain below was written to avoid and did
    // not. Progress is observable through `rig.images` (the partial size on
    // disk), which is how the settings UI already renders it.
    _downloads[imageId] ??= _runDownload(imageId, spec).whenComplete(() {
      _downloads.remove(imageId);
    });
  }

  Future<void> _runDownload(String imageId, RigImageSpec spec) async {
    try {
      await for (final progress in _images.download(spec)) {
        if (progress.stage == 'verifying') {
          CcInfraLog.info('rig/images: verifying $imageId');
        }
      }
      // A new image can change which surfaces are offered, so the cached probe
      // is now stale.
      await refreshProbe();
      CcInfraLog.info('rig/images: $imageId is installed');
    } on Object catch (e) {
      // Nobody is awaiting this any more, so an unreported failure would be a
      // download that simply never appears. The store discards a failed
      // download's `.part`, so `rig.images` goes back to "not downloaded" and
      // the log says why.
      CcInfraLog.warning('rig/images: download of $imageId failed: $e');
    }
  }

  @override
  Future<void> importImage({
    required String imageId,
    required String sourcePath,
  }) async {
    final spec = _images.byId(imageId);
    if (spec == null) {
      throw RigImageException('No base image "$imageId" is catalogued.');
    }
    _beginImageChange(imageId);
    try {
      await _images.importFrom(spec, sourcePath).drain<void>();
      await refreshProbe();
    } finally {
      _imageChanges.remove(imageId);
    }
  }

  @override
  Future<void> removeImage(String imageId) async {
    _beginImageChange(imageId);
    try {
      await _images.removeById(imageId);
      await refreshProbe();
    } finally {
      _imageChanges.remove(imageId);
    }
  }

  void _beginImageChange(String imageId) {
    if (_downloads.containsKey(imageId) || !_imageChanges.add(imageId)) {
      throw RigImageException(
        'The base image "$imageId" is already being changed. Wait for that '
        'operation to finish.',
      );
    }
  }

  /// Registers [rig] as live WITHOUT booting a machine.
  ///
  /// The bookkeeping this class does — reuse matching, take-over exclusion,
  /// pins, the reaper — is where its bugs live, and none of it needs a
  /// hypervisor. Without this seam those paths can only be exercised by
  /// booting a real VM, which is why they had no tests and why several of
  /// them were wrong.
  ///
  /// [driver] is what makes the paths BEHIND the driver check reachable: the
  /// action log and the watch lane both return early without one, so the
  /// redaction and the lane counting are otherwise untestable.
  @visibleForTesting
  void debugRegister(Rig rig, {RigDriver? driver}) {
    _live[rig.id] = _LiveRig(rig: rig)..driver = driver;
  }

  /// Runs one reaper pass immediately.
  @visibleForTesting
  Future<void> debugReap() => _reap();
}
