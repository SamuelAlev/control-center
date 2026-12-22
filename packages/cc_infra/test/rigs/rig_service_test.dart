import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart' show NotFoundException;
import 'package:cc_domain/core/domain/ports/credential_broker_port.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/environments/domain/value_objects/environment_definition.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig_action_log_entry.dart';
import 'package:cc_domain/features/rigs/domain/ports/host_window_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/repositories/rig_repository.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/computer_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/enclosure_backend.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action_result.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_capabilities.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_clipboard.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_display.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_file_transfer.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_image_settings.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/window_action.dart';
import 'package:cc_infra/src/environments/compose_plan.dart';
import 'package:cc_infra/src/environments/environment_service_ports.dart';
import 'package:cc_infra/src/rigs/cdp_client.dart';
import 'package:cc_infra/src/rigs/environment_rig_host.dart';
import 'package:cc_infra/src/rigs/guest_agent_client.dart';
import 'package:cc_infra/src/rigs/host_window_rig_driver.dart';
import 'package:cc_infra/src/rigs/qemu_enclosure_backend.dart';
import 'package:cc_infra/src/rigs/qmp_client.dart';
import 'package:cc_infra/src/rigs/rig_drivers.dart';
import 'package:cc_infra/src/rigs/rig_image_store.dart';
import 'package:cc_infra/src/rigs/rig_service.dart';
import 'package:cc_infra/src/rigs/smolvm_enclosure_backend.dart';
import 'package:cc_natives/cc_natives.dart'
    show RigWorktreeGuard, RigWorktreeTampered;
import 'package:test/test.dart';

import 'fake_host_window_port.dart';

/// An in-memory [RigRepository].
class _FakeRigRepository implements RigRepository {
  final Map<String, Rig> rigs = {};
  final List<RigActionLogEntry> actionLog = [];
  int _seq = 0;

  /// Hears every saved row, in order.
  void Function(Rig rig)? onSave;

  @override
  Future<void> save(String workspaceId, Rig rig) async {
    rigs[rig.id] = rig;
    onSave?.call(rig);
  }

  @override
  Future<Rig?> getById(String workspaceId, String rigId) async {
    final rig = rigs[rigId];
    return rig != null && rig.workspaceId == workspaceId ? rig : null;
  }

  @override
  Future<List<Rig>> list(
    String workspaceId, {
    bool includeClosed = true,
  }) async => rigs.values.where((r) => r.workspaceId == workspaceId).toList();

  @override
  Future<List<Rig>> listLive(String workspaceId) async => rigs.values
      .where((r) => r.workspaceId == workspaceId && r.status.isLive)
      .toList();

  @override
  Future<List<Rig>> listAllLive() async =>
      rigs.values.where((r) => r.status.isLive).toList();

  @override
  Stream<List<Rig>> watch(String workspaceId) => Stream.value(
    rigs.values.where((r) => r.workspaceId == workspaceId).toList(),
  );

  @override
  Future<RigActionLogEntry> appendAction(
    String workspaceId,
    RigActionLogEntry entry,
  ) async {
    final stamped = RigActionLogEntry(
      id: entry.id,
      workspaceId: entry.workspaceId,
      rigId: entry.rigId,
      seq: ++_seq,
      verb: entry.verb,
      args: entry.args,
      summary: entry.summary,
      actor: entry.actor,
      isTakeOver: entry.isTakeOver,
      isError: entry.isError,
      resultText: entry.resultText,
      createdAt: entry.createdAt,
    );
    actionLog.add(stamped);
    return stamped;
  }

  @override
  Future<List<RigActionLogEntry>> actions(
    String workspaceId,
    String rigId, {
    int limit = 200,
  }) async => actionLog.where((a) => a.rigId == rigId).toList();

  @override
  Stream<List<RigActionLogEntry>> watchActions(
    String workspaceId,
    String rigId, {
    int limit = 200,
  }) => Stream.value(actionLog.where((a) => a.rigId == rigId).toList());
}

/// A backend that hands out inert machines, optionally holding `launch` open.
///
/// The close-during-boot window is only reachable when the launch can be
/// suspended: with a real backend the machine either exists before the close
/// or the launch has already failed, and the leak lives strictly between the
/// two.
class _FakeQemu extends QemuEnclosureBackend {
  _FakeQemu({this.gate})
    : super(
        dataDir: '/nonexistent-rig-root',
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      );

  /// Held until the test completes it. Null launches immediately.
  final Completer<void>? gate;

  final List<String> launched = [];
  final List<String> destroyed = [];

  @override
  Future<RigBackendCapabilities> probe({bool refresh = false}) async =>
      const RigBackendCapabilities(
        backend: EnclosureBackend.qemuHvf,
        available: true,
        surfaces: {RigSurface.computer},
      );

  @override
  Future<QemuMachine> launch({
    required String rigId,
    required RigSpec spec,
    void Function(String step)? onProgress,
  }) async {
    await gate?.future;
    launched.add(rigId);
    return QemuMachine(
      rigId: rigId,
      process: _FakeProcess(),
      qmp: _FakeQmp(),
      agent: _FakeGuestAgent(),
      backend: EnclosureBackend.qemuHvf,
      sshPort: 0,
      agentPort: 0,
      overlayPath: '/nonexistent-rig-root/overlay.qcow2',
      runtimeDir: '/nonexistent-rig-root/run',
      socketDir: '/nonexistent-rig-root/sock',
      guestSecret: 's',
      display: RigDisplaySize(1280, 800),
    );
  }

  @override
  Future<void> destroy(QemuMachine machine) async =>
      destroyed.add(machine.rigId);

  @override
  Future<int> sweepOrphanedRuntimes() async => 0;
}

/// The microVM side of the enclosure pair.
///
/// Inert in exactly the way `_FakeQemu` is: machines are fake processes, and
/// an exec rig booted through it never touches a hypervisor. The desktop
/// tests above drive QEMU; the microVM group below drives this.
class _FakeSmolvm extends SmolvmEnclosureBackend {
  _FakeSmolvm() : super(dataDir: '/nonexistent-rig-root');

  final List<String> launched = [];
  final List<String> destroyed = [];

  /// The spec each [launch] received, in order.
  final List<RigSpec> specs = [];

  /// So `shellArgvFor` has a binary to hand the terminal path.
  @override
  String? get resolvedBinary => '/fake/smolvm';

  @override
  Future<RigBackendCapabilities> probe({bool refresh = false}) async =>
      const RigBackendCapabilities(
        backend: EnclosureBackend.smolvm,
        available: true,
        surfaces: {RigSurface.browser},
        supportsTerminals: true,
      );

  @override
  Future<SmolvmMachine> launch({
    required String rigId,
    required RigSpec spec,
    String? imageOverride,
    void Function(String step)? onProgress,
  }) async {
    launched.add(rigId);
    specs.add(spec);
    return SmolvmMachine(
      rigId: rigId,
      name: smolvmMachineNameFor(rigId),
      process: _FakeProcess(),
      guestSecret: 's',
      runtimeDir: '/nonexistent-rig-root/run',
      display: RigDisplaySize(1280, 800),
      devtoolsPort: spec.surface == RigSurface.browser ? 9222 : null,
    );
  }

  @override
  Future<void> destroy(SmolvmMachine machine) async =>
      destroyed.add(machine.rigId);

  /// The argv of each [exec], in order.
  final List<List<String>> execs = [];

  /// The workdir of each [exec], in order.
  final List<String?> execDirs = [];

  int stops = 0;
  int resumes = 0;

  /// What `docker compose ps` prints.
  String composePs = '';

  /// How `docker compose up` exits.
  int composeUpExit = 0;

  @override
  Future<ProcessResult> exec(
    SmolvmMachine machine,
    List<String> argv, {
    String? workdir,
    Map<String, String> environment = const {},
    Duration timeout = const Duration(minutes: 10),
  }) async {
    execs.add(argv);
    execDirs.add(workdir);
    if (argv.contains('ps')) {
      return ProcessResult(1, 0, composePs, '');
    }
    if (argv.contains('up')) {
      return ProcessResult(1, composeUpExit, '', 'err');
    }
    return ProcessResult(1, 0, 'out', 'err');
  }

  @override
  Future<void> stopKeepingDisks(SmolvmMachine machine) async {
    stops++;
    machine.stopped = true;
  }

  @override
  Future<void> resume(
    SmolvmMachine machine, {
    required RigSpec spec,
    void Function(String step)? onProgress,
  }) async {
    resumes++;
    machine.stopped = false;
  }

  @override
  Future<int> sweepOrphanedRuntimes() async => 0;
}

class _FakeProcess implements Process {
  @override
  Future<int> get exitCode => Completer<int>().future;

  // Everything else would be a real hypervisor's; nothing under test calls it.
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeQmp implements QmpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeGuestAgent implements GuestAgentClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The same seam `cdp_client_test.dart` uses: canned replies keyed by CDP
/// method, so a service test can drive a real [BrowserRigDriver] without
/// Chromium.
class _FakeCdpSocket implements CdpSocket {
  final StreamController<dynamic> _incoming =
      StreamController<dynamic>.broadcast();

  final List<Map<String, dynamic>> sent = [];
  final Map<String, Map<String, dynamic>> autoReply = {};

  @override
  Stream<dynamic> get stream => _incoming.stream;

  @override
  void add(String data) {
    final decoded = jsonDecode(data) as Map<String, dynamic>;
    sent.add(decoded);
    final reply = autoReply[decoded['method']];
    if (reply != null) {
      scheduleMicrotask(
        () => _incoming.add(jsonEncode({'id': decoded['id'], 'result': reply})),
      );
    }
  }

  @override
  Future<void> close() async {
    if (!_incoming.isClosed) {
      await _incoming.close();
    }
  }

  /// Pushes a raw frame from the "browser" (an event, not a reply).
  void push(Map<String, dynamic> frame) {
    if (!_incoming.isClosed) {
      _incoming.add(jsonEncode(frame));
    }
  }
}

/// A driver whose watch lane stays open until the test closes it.
class _FakeDriver implements RigDriver {
  _FakeDriver({
    this.codec = RigStreamCodec.mjpeg,
    this.watchFailure,
    this.audioBytes,
  });

  final StreamController<List<int>> frames = StreamController<List<int>>();
  int watchOpens = 0;
  bool disposed = false;
  final List<Uint8List> microphoneChunks = [];
  final List<String> microphoneSessions = [];
  final List<bool> microphoneStarts = [];
  final List<bool> microphoneEnds = [];
  String? blockedMicrophoneEndSession;
  Completer<void>? microphoneEndEntered;
  Completer<void>? microphoneEndRelease;

  /// What this surface claims to emit.
  final RigStreamCodec codec;

  /// Thrown by [openWatchStream] instead of opening a lane, so the "the rig is
  /// fine, the host is not" path is reachable without a real driver.
  final Object? watchFailure;

  final List<int>? audioBytes;

  @override
  RigStreamCodec get watchCodec => codec;

  @override
  RigDisplaySize get display => RigDisplaySize(1280, 800);

  @override
  Future<RigActionResult> perform(RigAction action) async =>
      RigActionResult.ok('done');

  @override
  Future<RigActionResult> captureForAgent() async => RigActionResult.ok('');

  @override
  Future<Stream<List<int>>?> openWatchStream(RigWatchRequest request) async {
    watchOpens++;
    final failure = watchFailure;
    if (failure != null) {
      throw failure;
    }
    return frames.stream;
  }

  @override
  Future<Stream<List<int>>?> openAudioStream() async =>
      audioBytes == null ? null : Stream.value(audioBytes!);

  @override
  Future<bool> sendAudioInput(
    Uint8List bytes, {
    required String sessionId,
    required int sampleRate,
    required int channels,
    bool start = false,
    bool end = false,
  }) async {
    microphoneSessions.add(sessionId);
    microphoneStarts.add(start);
    microphoneChunks.add(Uint8List.fromList(bytes));
    microphoneEnds.add(end);
    if (end && sessionId == blockedMicrophoneEndSession) {
      microphoneEndEntered?.complete();
      await microphoneEndRelease?.future;
    }
    return true;
  }

  @override
  Future<void> dispose() async {
    disposed = true;
    if (!frames.isClosed) {
      // Not awaited: closing a single-subscription controller nobody listened
      // to never completes, and most of these tests never open the lane.
      unawaited(frames.close());
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeRigRepository repository;
  late RigService service;

  setUp(() {
    repository = _FakeRigRepository();
    service = RigService(
      repository: repository,
      // A backend pointed at a directory with no images: `launch` fails fast,
      // which is exactly what these tests want — they exercise the service's
      // own bookkeeping, not a hypervisor.
      qemu: QemuEnclosureBackend(
        dataDir: '/nonexistent-rig-root',
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      ),
      smolvm: _FakeSmolvm(),
      images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      // Long enough that nothing reaps mid-test.
      reapInterval: const Duration(hours: 1),
    );
  });

  tearDown(() => service.disposeAll());

  group('capability probe', () {
    test('reports the mobile backend even when nothing is installed', () async {
      // The regression this pins: the probe used to omit the android backend
      // entirely when adb was missing, which is indistinguishable from "we do
      // not support mobile" — leaving an operator whose Phone tab is greyed
      // out with nowhere to find out what it needs.
      final caps = await service.probe();
      final android = caps.backends.where(
        (b) => b.backend == EnclosureBackend.androidEmulator,
      );
      expect(
        android,
        hasLength(1),
        reason: 'The mobile backend must be reported in every host state.',
      );
    });

    test('an unavailable mobile backend always says how to fix it', () async {
      final caps = await service.probe();
      final android = caps.backends.firstWhere(
        (b) => b.backend == EnclosureBackend.androidEmulator,
      );
      if (android.available) {
        // A device is attached on this host; there is nothing to fix.
        expect(android.surfaces, contains(RigSurface.mobile));
        return;
      }
      expect(
        android.surfaces,
        isEmpty,
        reason: 'Do not offer what cannot run.',
      );
      expect(android.note, isNotNull);
      expect(
        android.installHint,
        isNotNull,
        reason:
            'Every not-ready state has a different fix, so each must name it '
            'rather than leaving the operator to guess which one they are in.',
      );
    });

    test('mobile never claims the enforced egress the VM surfaces have', () {
      // A caveat that goes missing is worse than one nobody reads: the whole
      // premise of a rig is that its network is deny-by-default, and mobile is
      // the one surface where that is not true.
      expect(EnclosureBackend.androidEmulator.hasEnforcedEgress, isFalse);
      expect(EnclosureBackend.qemuHvf.hasEnforcedEgress, isTrue);
    });
  });

  Rig seed({
    String id = 'r1',
    String workspaceId = 'ws1',
    RigStatus status = const RigReady(),
    RigSurface surface = RigSurface.computer,
    String? conversationId,
    String? slotId,
    bool exec = false,
    Duration? idleTimeout,
    RigDriver? driver,
    String? openedByUserId,
  }) {
    final rig = Rig(
      id: id,
      workspaceId: workspaceId,
      surface: surface,
      backend: EnclosureBackend.qemuHvf,
      status: status,
      spec: exec
          ? RigSpec.exec(
              conversationId: conversationId ?? 'c1',
              openedByUserId: openedByUserId,
            )
          : RigSpec(
              surface: surface,
              conversationId: conversationId,
              slotId: slotId,
              idleTimeout: idleTimeout ?? const Duration(minutes: 15),
            ),
      createdBy: const AgentPrincipal(conversationId: 'c1'),
      conversationId: conversationId,
      createdAt: DateTime.now(),
      lastActivityAt: DateTime.now(),
    );
    repository.rigs[rig.id] = rig;
    service.debugRegister(rig, driver: driver);
    return rig;
  }

  group('lifecycle records', () {
    test('a close writes closing before closed', () async {
      final statuses = <RigStatus>[];
      final rig = seed();
      repository.onSave = (saved) {
        if (saved.id == rig.id) {
          statuses.add(saved.status);
        }
      };
      await service.close(workspaceId: 'ws1', rigId: rig.id);
      expect(statuses.map((status) => status.phase), [
        RigPhase.closing,
        RigPhase.closed,
      ]);
      expect(statuses.last.closeReason, RigCloseReason.requested);
    });

    test('a deleted space closes its machines and nobody else\'s', () async {
      seed(id: 'mine', conversationId: 'space-1');
      seed(id: 'theirs', conversationId: 'space-2');
      await service.closeForSpace(workspaceId: 'ws1', spaceId: 'space-1');
      expect(
        repository.rigs['mine']!.status.closeReason,
        RigCloseReason.conversationEnded,
      );
      expect(repository.rigs['theirs']!.status.phase, RigPhase.ready);
    });
  });

  group('workspace isolation', () {
    test(
      'acting on a rig from another workspace reports it as absent',
      () async {
        seed(workspaceId: 'other');
        final result = await service.act(
          workspaceId: 'ws1',
          rigId: 'r1',
          action: const ComputerScreenshot(),
          actor: const AgentPrincipal(conversationId: 'c1'),
        );
        expect(result.isError, isTrue);
        expect(result.text, contains('not open in this workspace'));
      },
    );

    test(
      'taking control of a foreign rig is not-found, not forbidden',
      () async {
        seed(workspaceId: 'other');
        await expectLater(
          service.takeControl(
            workspaceId: 'ws1',
            rigId: 'r1',
            actor: const UserPrincipal('u1'),
          ),
          throwsA(anything),
        );
      },
    );
  });

  group('closing', () {
    test(
      'closing a failed row dismisses it so a tab cannot resurrect it',
      () async {
        // `failed` is terminal for reuse, so close() used to no-op — the next
        // open of the tab matched the leftover dump as "this machine".
        final failed = Rig(
          id: 'failed',
          workspaceId: 'ws1',
          surface: RigSurface.ios,
          backend: EnclosureBackend.iosSimulator,
          status: const RigFailed('IosSimulatorException: boom\nstdout:\nxx'),
          spec: RigSpec(surface: RigSurface.ios, conversationId: 'c1'),
          createdBy: const UserPrincipal('u1'),
          conversationId: 'c1',
          createdAt: DateTime.now(),
          lastActivityAt: DateTime.now(),
        );
        repository.rigs[failed.id] = failed;
        await service.close(workspaceId: 'ws1', rigId: failed.id);
        expect(repository.rigs[failed.id]!.status.phase, RigPhase.closed);
      },
    );

    test(
      'opening a machine dismisses a failed sibling in the same slot',
      () async {
        repository.rigs['failed'] = Rig(
          id: 'failed',
          workspaceId: 'ws1',
          surface: RigSurface.computer,
          backend: EnclosureBackend.qemuHvf,
          status: const RigFailed('boom\nstdout:\nxx'),
          spec: RigSpec(surface: RigSurface.computer, conversationId: 'c1'),
          createdBy: const UserPrincipal('u1'),
          conversationId: 'c1',
          createdAt: DateTime.now(),
          lastActivityAt: DateTime.now(),
        );
        await service.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec(surface: RigSurface.computer, conversationId: 'c1'),
          openedBy: const UserPrincipal('u1'),
        );
        expect(repository.rigs['failed']!.status.phase, RigPhase.closed);
      },
    );

    test('closing a live machine dismisses leftover failed siblings', () async {
      repository.rigs['failed'] = Rig(
        id: 'failed',
        workspaceId: 'ws1',
        surface: RigSurface.computer,
        backend: EnclosureBackend.qemuHvf,
        status: const RigFailed('boom\nstdout:\nxx'),
        spec: RigSpec(surface: RigSurface.computer, conversationId: 'c1'),
        createdBy: const UserPrincipal('u1'),
        conversationId: 'c1',
        createdAt: DateTime.now(),
        lastActivityAt: DateTime.now(),
      );
      seed(conversationId: 'c1');
      await service.close(workspaceId: 'ws1', rigId: 'r1');
      expect(repository.rigs['failed']!.status.phase, RigPhase.closed);
    });

    test('a failed row in another slot survives a retry', () async {
      repository.rigs['failed'] = Rig(
        id: 'failed',
        workspaceId: 'ws1',
        surface: RigSurface.computer,
        backend: EnclosureBackend.qemuHvf,
        status: const RigFailed('boom'),
        spec: RigSpec(
          surface: RigSurface.computer,
          conversationId: 'c1',
          slotId: 's2',
        ),
        createdBy: const UserPrincipal('u1'),
        conversationId: 'c1',
        createdAt: DateTime.now(),
        lastActivityAt: DateTime.now(),
      );
      await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer, conversationId: 'c1'),
        openedBy: const UserPrincipal('u1'),
      );
      expect(repository.rigs['failed']!.status.phase, RigPhase.failed);
    });

    test('closing a rig with no live machine still closes its row', () async {
      // The regression this pins: a `ready` row left by a previous server
      // process (or another server sharing the database) has no `_live`
      // entry, and `close()` silently no-opped on it — the panel showed a
      // machine whose stop button did nothing, forever.
      final rig = seed();
      // Simulate "the process that owned this machine is gone": the row
      // exists, the live entry does not.
      await service.disposeAll();
      final fresh = RigService(
        repository: repository,
        qemu: QemuEnclosureBackend(
          dataDir: '/nonexistent-rig-root',
          images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        ),
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        reapInterval: const Duration(hours: 1),
      );
      // Reset the row to ready: disposeAll marked it closed via the live
      // entry, which is not the case under test.
      repository.rigs[rig.id] = rig.copyWith(status: const RigReady());
      await fresh.close(workspaceId: 'ws1', rigId: rig.id);
      expect(
        repository.rigs[rig.id]!.status.phase.isTerminal,
        isTrue,
        reason: 'A dead row must still be closable from the UI.',
      );
      await fresh.disposeAll();
    });
  });

  group('take-over', () {
    test('a human takes control FROM an agent unconditionally', () async {
      // The machine is ultimately the person's: "the agent holds the lock"
      // must never be a reason a human cannot intervene.
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      final rig = await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      expect(rig.controller, const UserPrincipal('u1'));
    });

    test('an agent cannot take control from a human', () async {
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      await expectLater(
        service.takeControl(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const AgentPrincipal(conversationId: 'c1'),
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('a human hold blocks an agent mutation but not observation', () async {
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );

      final blocked = await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const ComputerClick(button: RigMouseButton.left),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(blocked.isError, isTrue);
      expect(blocked.text, contains('taken control'));

      // Observation is still allowed while a human drives — that is what lets
      // the agent keep narrating what the person is doing. It fails here for a
      // DIFFERENT reason (no driver in this fixture), which is the point: it
      // got past the take-over gate.
      final observed = await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(observed.text, isNot(contains('taken control')));
    });

    test('only the holder can release', () async {
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      await expectLater(
        service.releaseControl(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const UserPrincipal('u2'),
        ),
        throwsA(anything),
        reason: 'Releasing someone else\'s hold makes the lock advisory.',
      );
    });

    test('the holder can release and the agent is free again', () async {
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      final released = await service.releaseControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      expect(released.controller, isNull);
      expect(released.agentMayAct, isTrue);
    });

    test(
      'microphone input reaches the driver with its session boundary',
      () async {
        final driver = _FakeDriver();
        seed(driver: driver);

        final started = await service.sendAudioInput(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const UserPrincipal('u1'),
          sessionId: 'capture-a',
          bytes: Uint8List(0),
          sampleRate: 16000,
          channels: 1,
          start: true,
        );
        final sent = await service.sendAudioInput(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const UserPrincipal('u1'),
          sessionId: 'capture-a',
          bytes: Uint8List.fromList([1, 2, 3, 4]),
          sampleRate: 16000,
          channels: 1,
        );
        final ended = await service.sendAudioInput(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const UserPrincipal('u1'),
          sessionId: 'capture-a',
          bytes: Uint8List(0),
          sampleRate: 16000,
          channels: 1,
          end: true,
        );

        expect(started, isTrue);
        expect(sent, isTrue);
        expect(ended, isTrue);
        expect(driver.microphoneChunks, [
          isEmpty,
          [1, 2, 3, 4],
          isEmpty,
        ]);
        expect(driver.microphoneSessions, [
          'capture-a',
          'capture-a',
          'capture-a',
        ]);
        expect(driver.microphoneStarts, [true, false, false]);
        expect(driver.microphoneEnds, [false, false, true]);
      },
    );

    test(
      'a replaced microphone session drops delayed chunks and end',
      () async {
        final driver = _FakeDriver();
        seed(driver: driver);

        Future<bool> send(
          String session, {
          bool start = false,
          bool end = false,
          List<int> bytes = const [],
        }) => service.sendAudioInput(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const UserPrincipal('u1'),
          sessionId: session,
          bytes: Uint8List.fromList(bytes),
          sampleRate: 16000,
          channels: 1,
          start: start,
          end: end,
        );

        await send('old', start: true);
        await send('old', bytes: [1]);
        await send('new', start: true);
        await send('new', bytes: [2]);
        expect(await send('old', bytes: [3]), isTrue);
        expect(await send('old', end: true), isTrue);
        await send('new', bytes: [4]);
        await send('new', end: true);
        expect(await send('new', bytes: [5]), isTrue);

        expect(driver.microphoneSessions, [
          'old',
          'old',
          'new',
          'new',
          'new',
          'new',
        ]);
        expect(driver.microphoneChunks, [
          isEmpty,
          [1],
          isEmpty,
          [2],
          [4],
          isEmpty,
        ]);
        expect(driver.microphoneEnds, [
          false,
          false,
          false,
          false,
          false,
          true,
        ]);
      },
    );

    test(
      'replacement waits for an in-flight old end before reaching the guest',
      () async {
        final driver = _FakeDriver()
          ..blockedMicrophoneEndSession = 'old'
          ..microphoneEndEntered = Completer<void>()
          ..microphoneEndRelease = Completer<void>();
        seed(driver: driver);

        Future<bool> send(
          String session, {
          bool start = false,
          bool end = false,
          List<int> bytes = const [],
        }) => service.sendAudioInput(
          workspaceId: 'ws1',
          rigId: 'r1',
          actor: const UserPrincipal('u1'),
          sessionId: session,
          bytes: Uint8List.fromList(bytes),
          sampleRate: 16000,
          channels: 1,
          start: start,
          end: end,
        );

        await send('old', start: true);
        final oldEnd = send('old', end: true);
        await driver.microphoneEndEntered!.future;

        final staleChunk = send('old', bytes: [7]);
        final newStart = send('new', start: true);
        final newPcm = send('new', bytes: [9]);
        await Future<void>.delayed(Duration.zero);

        expect(driver.microphoneSessions, ['old', 'old']);
        driver.microphoneEndRelease!.complete();
        await Future.wait([oldEnd, staleChunk, newStart, newPcm]);

        expect(driver.microphoneSessions, ['old', 'old', 'new', 'new']);
        expect(driver.microphoneStarts, [true, false, true, false]);
        expect(driver.microphoneEnds, [false, true, false, false]);
        expect(driver.microphoneChunks.last, [9]);
      },
    );

    test('queued agent microphone input is denied after takeover', () async {
      final driver = _FakeDriver()
        ..blockedMicrophoneEndSession = 'capture'
        ..microphoneEndEntered = Completer<void>()
        ..microphoneEndRelease = Completer<void>();
      seed(driver: driver);

      Future<bool> send({bool start = false, bool end = false}) =>
          service.sendAudioInput(
            workspaceId: 'ws1',
            rigId: 'r1',
            actor: const AgentPrincipal(conversationId: 'c1'),
            sessionId: 'capture',
            bytes: start || end ? Uint8List(0) : Uint8List.fromList([6]),
            sampleRate: 16000,
            channels: 1,
            start: start,
            end: end,
          );

      await send(start: true);
      final oldEnd = send(end: true);
      await driver.microphoneEndEntered!.future;
      final queuedPcm = send();

      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      driver.microphoneEndRelease!.complete();

      expect(await oldEnd, isTrue);
      expect(await queuedPcm, isFalse);
      expect(driver.microphoneSessions, ['capture', 'capture']);
    });

    test('queued microphone input is denied after the rig closes', () async {
      final driver = _FakeDriver()
        ..blockedMicrophoneEndSession = 'capture'
        ..microphoneEndEntered = Completer<void>()
        ..microphoneEndRelease = Completer<void>();
      seed(driver: driver);

      Future<bool> send({bool start = false, bool end = false}) =>
          service.sendAudioInput(
            workspaceId: 'ws1',
            rigId: 'r1',
            actor: const UserPrincipal('u1'),
            sessionId: 'capture',
            bytes: start || end ? Uint8List(0) : Uint8List.fromList([6]),
            sampleRate: 16000,
            channels: 1,
            start: start,
            end: end,
          );

      await send(start: true);
      final oldEnd = send(end: true);
      await driver.microphoneEndEntered!.future;
      final queuedPcm = send();

      await service.close(workspaceId: 'ws1', rigId: 'r1');
      driver.microphoneEndRelease!.complete();

      expect(await oldEnd, isTrue);
      expect(await queuedPcm, isFalse);
      expect(driver.microphoneSessions, ['capture', 'capture']);
      expect(driver.disposed, isTrue);
    });

    test('a human hold blocks agent microphone input', () async {
      final driver = _FakeDriver();
      seed(driver: driver);
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );

      final sent = await service.sendAudioInput(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const AgentPrincipal(conversationId: 'c1'),
        sessionId: 'capture-a',
        bytes: Uint8List.fromList([1, 2]),
        sampleRate: 16000,
        channels: 1,
      );

      expect(sent, isFalse);
      expect(driver.microphoneChunks, isEmpty);
    });

    test('guest audio output remains a byte stream', () async {
      final driver = _FakeDriver(audioBytes: [0x49, 0x44, 0x33]);
      seed(driver: driver);

      final stream = await service.watchAudio(workspaceId: 'ws1', rigId: 'r1');

      expect(stream, isNotNull);
      expect(await stream!.expand((chunk) => chunk).toList(), [
        0x49,
        0x44,
        0x33,
      ]);
    });

    // The clipboard and file lanes sit OUTSIDE `act` — they carry bytes, and
    // an action's arguments are persisted. Being outside `act` is exactly why
    // they need their own coverage: the take-over rule has to be enforced in
    // both places, and nothing but a test says it is.

    test('a human hold blocks an agent clipboard WRITE', () async {
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );

      final blocked = await service.writeClipboard(
        workspaceId: 'ws1',
        rigId: 'r1',
        data: RigClipboardData.ofText('hello'),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );

      expect(blocked.isError, isTrue);
      expect(blocked.text, contains('taken control'));
    });

    test('a human hold blocks an agent DROP', () async {
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );

      final blocked = await service.dropFiles(
        workspaceId: 'ws1',
        rigId: 'r1',
        request: RigDropRequest(
          files: [RigFilePayload(name: 'a.txt', bytes: Uint8List(4))],
        ),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );

      expect(blocked.isError, isTrue);
      expect(blocked.summary, contains('taken control'));
    });

    test('a human hold does NOT block reading the clipboard', () async {
      // Reading is observation, like a screenshot: an agent that can still
      // look can still narrate what the person is doing, which is the whole
      // point of watching.
      seed();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );

      final read = await service.readClipboard(
        workspaceId: 'ws1',
        rigId: 'r1',
        actor: const AgentPrincipal(conversationId: 'c1'),
      );

      // Empty because this fixture has no driver — the point is that it got
      // PAST the take-over gate rather than being refused by it.
      expect(read.isEmpty, isTrue);
    });

    test('a rig in another workspace is absent, not refused', () async {
      // Distinguishing "not yours" from "not there" would let a caller
      // enumerate another workspace's rig ids.
      seed();

      final read = await service.readClipboard(
        workspaceId: 'ws2',
        rigId: 'r1',
        actor: const UserPrincipal('u1'),
      );
      final written = await service.writeClipboard(
        workspaceId: 'ws2',
        rigId: 'r1',
        data: RigClipboardData.ofText('x'),
        actor: const UserPrincipal('u1'),
      );

      expect(read.isEmpty, isTrue);
      expect(written.isError, isTrue);
      expect(written.text, contains('not open in this workspace'));
    });

    test('an oversized drop is refused before anything is written', () async {
      // Validated as a WHOLE: half a drop looks exactly like a whole one in
      // the guest's folder.
      seed();

      final refused = await service.dropFiles(
        workspaceId: 'ws1',
        rigId: 'r1',
        request: RigDropRequest(
          files: List.generate(
            RigFilePayload.maxFiles + 1,
            (_) => RigFilePayload(name: 'a.txt', bytes: Uint8List(1)),
          ),
        ),
        actor: const UserPrincipal('u1'),
      );

      expect(refused.isError, isTrue);
      expect(refused.summary, contains('Too many files'));
    });

    test('an empty clipboard write is refused with a reason', () async {
      seed();

      final refused = await service.writeClipboard(
        workspaceId: 'ws1',
        rigId: 'r1',
        data: RigClipboardData.empty,
        actor: const UserPrincipal('u1'),
      );

      expect(refused.isError, isTrue);
      expect(refused.text, contains('nothing on the clipboard'));
    });
  });

  group('eval kernel attach', () {
    test('a kernel attaches only to a read-scope exec rig', () {
      final read = seed(id: 'exec-read', conversationId: 'c1', exec: true);
      expect(RigService.admitsKernel(read), isTrue);

      final write = Rig(
        id: 'exec-write',
        workspaceId: read.workspaceId,
        surface: read.surface,
        backend: read.backend,
        status: read.status,
        spec: RigSpec.exec(
          conversationId: 'c1',
          forgeTokenScope: ForgeTokenScope.write,
        ),
        createdBy: read.createdBy,
        conversationId: 'c1',
        createdAt: read.createdAt,
        lastActivityAt: read.lastActivityAt,
      );
      expect(
        RigService.admitsKernel(write),
        isFalse,
        reason:
            'a write-scope rig is a human shell\'s; its push helper '
            'must stay out of reach of a model-driven kernel',
      );

      final desktop = seed(id: 'desktop1', conversationId: 'c1');
      expect(RigService.admitsKernel(desktop), isFalse);
    });
  });

  group('exec rig lookup', () {
    test('a booting exec rig is found, so a retry does not boot a second', () {
      // The bug this pins: matching on `isLive` excluded `provisioning`, so a
      // second terminal opened during the ~60s boot window started another VM.
      seed(
        id: 'exec1',
        conversationId: 'c1',
        exec: true,
        status: const RigProvisioning(step: 'Starting'),
      );
      expect(service.execRigFor('ws1', 'c1')?.id, 'exec1');
    });

    test('a desktop rig is never returned as the conversation exec rig', () {
      // Same surface, same conversation, no display server — handing this to a
      // terminal would work, but handing it to `computer_use` would not, and
      // the reverse case is what this guards.
      seed(id: 'desktop1', conversationId: 'c1');
      expect(service.execRigFor('ws1', 'c1'), isNull);
    });

    test('a closed rig is not reused', () {
      seed(
        id: 'exec1',
        conversationId: 'c1',
        exec: true,
        status: const RigClosed(RigCloseReason.idleTimeout),
      );
      expect(service.execRigFor('ws1', 'c1'), isNull);
    });

    test('one member never inherits another member\'s exec rig', () {
      // One rig per conversation is the feature, but it cannot span members.
      // A rig's credential grant is bound to whoever opened it, so reusing
      // Alice's machine for Bob would let Bob mint on Alice's forge access —
      // and would drop him inside a VM where her agent may be running with its
      // token in the environment.
      seed(
        id: 'exec-alice',
        conversationId: 'c1',
        exec: true,
        openedByUserId: 'user-alice',
      );

      expect(
        service.execRigFor('ws1', 'c1', openedByUserId: 'user-alice')?.id,
        'exec-alice',
      );
      expect(
        service.execRigFor('ws1', 'c1', openedByUserId: 'user-bob'),
        isNull,
        reason: 'Bob must get his own machine, not Alice\'s',
      );
      expect(
        service.execRigFor('ws1', 'c1'),
        isNotNull,
        reason:
            'naming nobody keeps the any-opener behaviour a solo server sees',
      );
    });
  });

  group('slots', () {
    test('a slot is part of the reuse key, in both directions', () async {
      // A conversation can hold more than one machine of the same surface and
      // engine — two browsers to compare two builds. Reuse that ignored the
      // slot would hand BOTH opens whichever machine is first in the live map,
      // so the second tab would show the first machine and closing it would
      // shut down the one still on screen.
      seed(id: 'primary', conversationId: 'c1');
      seed(id: 'second', conversationId: 'c1', slotId: 's2');

      final primary = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer, conversationId: 'c1'),
        openedBy: const UserPrincipal('u1'),
      );
      final second = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(
          surface: RigSurface.computer,
          conversationId: 'c1',
          slotId: 's2',
        ),
        openedBy: const UserPrincipal('u1'),
      );

      expect(primary.id, 'primary');
      expect(
        second.id,
        'second',
        reason: 'The slot picks WHICH of the conversation\'s machines.',
      );
    });

    test('a slot never falls back to the default machine', () async {
      // The dangerous direction: with only the default machine up, an open for
      // a slot must BOOT rather than quietly join it — an agent drives the
      // default one, and joining it would put two drivers on one machine.
      seed(id: 'primary', conversationId: 'c1');
      final opened = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(
          surface: RigSurface.computer,
          conversationId: 'c1',
          slotId: 's2',
        ),
        openedBy: const UserPrincipal('u1'),
      );
      expect(
        opened.id,
        isNot('primary'),
        reason: 'It must be a machine of its own, not the default one.',
      );
      expect(opened.spec.slotId, 's2');
      expect(
        repository.rigs['primary']!.status.phase.isTerminal,
        isFalse,
        reason: 'And the default machine is untouched by the second open.',
      );
    });
  });

  group('pins', () {
    test('a pinned rig survives the reaper past its idle timeout', () async {
      // A terminal's keystrokes never reach this service, so idle time is not
      // evidence that nobody is using the machine.
      final rig = seed(id: 'exec1', conversationId: 'c1', exec: true);
      final release = service.pin('ws1', 'exec1');
      repository.rigs['exec1'] = rig.copyWith(
        lastActivityAt: DateTime.now().subtract(const Duration(days: 1)),
      );
      service.debugRegister(repository.rigs['exec1']!);
      // Re-pin: debugRegister replaced the live entry.
      final release2 = service.pin('ws1', 'exec1');

      await service.debugReap();
      expect(
        repository.rigs['exec1']!.status.phase.isTerminal,
        isFalse,
        reason: 'Someone has a terminal open in it.',
      );
      release();
      release2();

      // Releasing the pin restarts the idle grace from the moment the consumer
      // let go: a terminal's keystrokes never reached this service, so its
      // stale `lastActivityAt` is not evidence the machine is idle, and closing
      // it the instant the last terminal detaches would destroy a rig with no
      // grace (the same reasoning the watch lane uses). So an immediate reap
      // does NOT close it...
      await service.debugReap();
      expect(
        repository.rigs['exec1']!.status.phase.isTerminal,
        isFalse,
        reason: 'Releasing restarts the idle grace, it does not close now.',
      );

      // ...but once it is GENUINELY idle past its window, ordinary idle rules
      // do close it.
      service.debugRegister(
        repository.rigs['exec1']!.copyWith(
          lastActivityAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      );
      await service.debugReap();
      expect(
        repository.rigs['exec1']!.status.phase,
        RigPhase.closed,
        reason: 'With the pin released and genuinely idle, it closes.',
      );
    });

    test('releasing twice is harmless', () {
      seed();
      final release = service.pin('ws1', 'r1')..call();
      release();
    });

    test('pinning an unknown rig yields a no-op release', () {
      expect(() => service.pin('ws1', 'nope')(), returnsNormally);
    });
  });

  group('ttl', () {
    test('a rig past its hard TTL is closed even while pinned', () async {
      final rig = seed(id: 'r1', conversationId: 'c1');
      service.pin('ws1', 'r1');
      repository.rigs['r1'] = rig.copyWith(lastActivityAt: DateTime.now());
      // Rebuild with a creation time far in the past so the TTL has expired.
      final expired = Rig(
        id: 'r1',
        workspaceId: 'ws1',
        surface: RigSurface.computer,
        backend: EnclosureBackend.qemuHvf,
        status: const RigReady(),
        spec: RigSpec(
          surface: RigSurface.computer,
          ttl: const Duration(seconds: 1),
        ),
        createdBy: const AgentPrincipal(conversationId: 'c1'),
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        lastActivityAt: DateTime.now(),
      );
      repository.rigs['r1'] = expired;
      service.debugRegister(expired);
      service.pin('ws1', 'r1');

      await service.debugReap();
      expect(
        repository.rigs['r1']!.status.closeReason,
        RigCloseReason.ttlExpired,
        reason:
            'A pin says "somebody is using this", not "this may live forever".',
      );
    });
  });

  group('closing during boot', () {
    test('a close mid-launch destroys the machine the launch produces', () async {
      // The leak this pins: teardown removed the rig from `_live` and found
      // `machine` still null (the launch had not returned), so when it did the
      // machine was assigned to an object nobody held — an orphaned hypervisor
      // and its egress proxies running until the next server start.
      final qemu = _FakeQemu(gate: Completer<void>());
      service = RigService(
        repository: repository,
        qemu: qemu,
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        reapInterval: const Duration(hours: 1),
      );
      final rig = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer),
        openedBy: const UserPrincipal('u1'),
      );
      expect(qemu.launched, isEmpty, reason: 'The launch is still suspended.');

      final closing = service.close(workspaceId: 'ws1', rigId: rig.id);
      await pumpEventQueue();
      qemu.gate!.complete();
      await closing;

      expect(qemu.destroyed, [
        rig.id,
      ], reason: 'The machine that arrived after the close is still ours.');
      expect(repository.rigs[rig.id]!.status.phase.isTerminal, isTrue);

      // And exactly once: the boot path and the teardown must not both claim
      // it, and the boot must not resurrect the row as ready.
      await pumpEventQueue();
      expect(qemu.destroyed, [rig.id]);
      expect(repository.rigs[rig.id]!.status.phase.isTerminal, isTrue);
    });

    test('disposeAll waits for an in-flight launch and destroys it', () async {
      // Server shutdown is the case that matters most: a hypervisor that
      // outlives the process holds gigabytes and answers to nobody.
      final qemu = _FakeQemu(gate: Completer<void>());
      service = RigService(
        repository: repository,
        qemu: qemu,
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        reapInterval: const Duration(hours: 1),
      );
      final rig = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer),
        openedBy: const UserPrincipal('u1'),
      );
      final disposing = service.disposeAll();
      await pumpEventQueue();
      qemu.gate!.complete();
      await disposing;

      expect(qemu.destroyed, [rig.id]);
    });
  });

  group('watch lane negotiation', () {
    test(
      'the negotiated codec comes from the DRIVER, not the request',
      () async {
        // The regression this pins: a client never sends `codec`, so every
        // request defaulted to MJPEG and the service reported that back —
        // labelling the mobile lane's raw H.264 as JPEG frames. The viewer then
        // scanned it for SOI markers forever and painted nothing.
        final driver = _FakeDriver(codec: RigStreamCodec.h264);
        seed(id: 'r1', driver: driver);

        final stream = await service.watchStream(
          workspaceId: 'ws1',
          rigId: 'r1',
          request: RigWatchRequest(
            size: RigDisplaySize(1280, 800),
            // What the viewer said it wanted, which is not evidence of anything.
            codec: RigStreamCodec.mjpeg,
          ),
        );

        expect(stream!.negotiated.codec, RigStreamCodec.h264);
        expect(
          stream.negotiated.codec.contentType,
          'video/h264',
          reason:
              'The relay sets Content-Type from this; it must be the truth.',
        );
        await stream.bytes.listen((_) {}).cancel();
      },
    );

    test('an MJPEG driver still negotiates MJPEG', () async {
      final driver = _FakeDriver();
      seed(id: 'r1', driver: driver);
      final stream = await service.watchStream(
        workspaceId: 'ws1',
        rigId: 'r1',
        request: RigWatchRequest(size: RigDisplaySize(1280, 800)),
      );
      expect(stream!.negotiated.codec, RigStreamCodec.mjpeg);
      expect(
        stream.negotiated.codec.contentType,
        'video/x-motion-jpeg',
        reason:
            'Every surface emits concatenated JPEGs with no multipart framing '
            '— declaring a boundary nothing emits is a header that lies.',
      );
      await stream.bytes.listen((_) {}).cancel();
    });

    test('the other negotiated fields still come from the clamp', () async {
      final driver = _FakeDriver();
      seed(id: 'r1', driver: driver);
      final stream = await service.watchStream(
        workspaceId: 'ws1',
        rigId: 'r1',
        request: RigWatchRequest(
          size: RigDisplaySize(6000, 4000),
          fps: 240,
          quality: 900,
        ),
      );
      expect(stream!.negotiated.fps, 60);
      expect(stream.negotiated.quality, 100);
      // Fitted inside the ceiling with its aspect ratio kept, not stretched
      // to it.
      expect(stream.negotiated.size, RigDisplaySize(2400, 1600));
      await stream.bytes.listen((_) {}).cancel();
    });

    test(
      'a host that cannot serve the lane says so instead of 404ing',
      () async {
        // Two different sentences for a person: "the machine is gone" and "the
        // machine is fine and this host is missing a tool". Returning null for
        // the second reads to the viewer as the first.
        final driver = _FakeDriver(
          watchFailure: const RigStreamUnavailable(
            code: 'ffmpeg-missing',
            message: 'needs ffmpeg',
          ),
        );
        seed(id: 'r1', driver: driver);
        await expectLater(
          service.watchStream(
            workspaceId: 'ws1',
            rigId: 'r1',
            request: RigWatchRequest(size: RigDisplaySize(1280, 800)),
          ),
          throwsA(
            isA<RigStreamUnavailable>().having(
              (e) => e.code,
              'code',
              'ffmpeg-missing',
            ),
          ),
        );
      },
    );
  });

  group('watch lanes', () {
    test(
      'an open lane keeps the reaper off, closing it lets the reaper back',
      () async {
        // A person watching a guest work sends no actions, so idle time is not
        // evidence that nobody is there: the viewer's rig used to park at the
        // idle timeout and be destroyed at twice it, mid-frame.
        final driver = _FakeDriver();
        seed(
          id: 'r1',
          idleTimeout: const Duration(milliseconds: 1),
          driver: driver,
        );
        final stream = await service.watchStream(
          workspaceId: 'ws1',
          rigId: 'r1',
          request: RigWatchRequest(size: RigDisplaySize(1280, 800)),
        );
        final sub = stream!.bytes.listen((_) {});
        await pumpEventQueue();
        await Future<void>.delayed(const Duration(milliseconds: 20));

        await service.debugReap();
        expect(
          repository.rigs['r1']!.status.phase.isTerminal,
          isFalse,
          reason: 'Somebody is looking at it.',
        );

        await sub.cancel();
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await service.debugReap();
        expect(
          repository.rigs['r1']!.status.phase,
          RigPhase.closed,
          reason: 'With the lane closed, ordinary idle rules apply again.',
        );
      },
    );

    test('a lane that ends by failing still releases the rig', () async {
      // Only decrementing on the happy path leaves a rig immortal after any
      // stream error — the failure mode nobody notices until a host is full.
      final driver = _FakeDriver();
      seed(
        id: 'r1',
        idleTimeout: const Duration(milliseconds: 1),
        driver: driver,
      );
      final stream = await service.watchStream(
        workspaceId: 'ws1',
        rigId: 'r1',
        request: RigWatchRequest(size: RigDisplaySize(1280, 800)),
      );
      stream!.bytes.listen((_) {}, onError: (Object _) {});
      await pumpEventQueue();
      driver.frames.addError(StateError('the guest agent died'));
      await pumpEventQueue();
      await Future<void>.delayed(const Duration(milliseconds: 20));

      await service.debugReap();
      expect(repository.rigs['r1']!.status.phase, RigPhase.closed);
    });

    test('a watched rig is not evicted to make room', () async {
      final qemu = _FakeQemu();
      service = RigService(
        repository: repository,
        qemu: qemu,
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        // Exactly one computer rig's worth (4096 MB), so the second open can
        // only succeed by evicting the first.
        maxResidentMb: 4096,
        reapInterval: const Duration(hours: 1),
      );
      final driver = _FakeDriver();
      seed(id: 'watched', driver: driver);
      final stream = await service.watchStream(
        workspaceId: 'ws1',
        rigId: 'watched',
        request: RigWatchRequest(size: RigDisplaySize(1280, 800)),
      );
      final sub = stream!.bytes.listen((_) {});
      await pumpEventQueue();

      await expectLater(
        service.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec(surface: RigSurface.computer),
          openedBy: const UserPrincipal('u1'),
        ),
        throwsA(isA<StateError>()),
        reason: 'Reclaiming memory from under an open viewer is not a trade.',
      );
      expect(repository.rigs['watched']!.status.phase.isTerminal, isFalse);

      await sub.cancel();
      await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer),
        openedBy: const UserPrincipal('u1'),
      );
      expect(
        repository.rigs['watched']!.status.phase.isTerminal,
        isTrue,
        reason: 'With nobody watching it is an ordinary eviction candidate.',
      );
    });

    test('two concurrent opens cannot both pass the same budget', () async {
      // The race the reservation lock closes. The check awaits evictions, so
      // split from the reservation, two opens for DIFFERENT conversations both
      // read a total that excluded the other and both passed — and the
      // `_opening` join never saw them, because it only dedupes the same
      // conversation and kind. The host then committed twice its budget.
      service = RigService(
        repository: repository,
        qemu: _FakeQemu(),
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        // Exactly one computer rig's worth.
        maxResidentMb: 4096,
        reapInterval: const Duration(hours: 1),
      );

      final results = await Future.wait([
        for (final conversation in const ['c1', 'c2'])
          service
              .open(
                budget: RigBudgetPolicy.evictIdle,
                workspaceId: 'ws1',
                spec: RigSpec(
                  surface: RigSurface.computer,
                  conversationId: conversation,
                ),
                openedBy: const UserPrincipal('u1'),
              )
              .then<Object?>((rig) => rig)
              .catchError((Object e) => e),
      ]);

      final opened = results.whereType<Rig>().toList();
      final refused = results.whereType<StateError>().toList();
      expect(
        opened,
        hasLength(1),
        reason: 'Exactly one of two 4096 MB rigs fits a 4096 MB budget.',
      );
      expect(refused, hasLength(1));
      expect('${refused.single}', contains('memory budget'));
    });
  });

  group('backend attribution', () {
    test(
      'a mobile rig records the android backend, not the host QEMU',
      () async {
        // The row is where `hasEnforcedEgress` is read from later. Stamping a
        // mobile rig `qemu-hvf` has it claim the deny-by-default NIC that the
        // Android emulator — which owns its own networking — does not have.
        final qemu = _FakeQemu();
        service = RigService(
          repository: repository,
          qemu: qemu,
          smolvm: _FakeSmolvm(),
          images: RigImageStore(dataDir: '/nonexistent-rig-root'),
          reapInterval: const Duration(hours: 1),
        );
        final rig = await service.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec(surface: RigSurface.mobile),
          openedBy: const UserPrincipal('u1'),
        );
        expect(rig.backend, EnclosureBackend.androidEmulator);
        expect(rig.backend.hasEnforcedEgress, isFalse);
        expect(
          repository.rigs[rig.id]!.backend,
          EnclosureBackend.androidEmulator,
          reason: 'The persisted row is what every later reader trusts.',
        );
      },
    );

    test('a computer rig still records the probed QEMU backend', () async {
      final qemu = _FakeQemu();
      service = RigService(
        repository: repository,
        qemu: qemu,
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        reapInterval: const Duration(hours: 1),
      );
      final rig = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer),
        openedBy: const UserPrincipal('u1'),
      );
      expect(rig.backend, EnclosureBackend.qemuHvf);
    });
  });

  group('workspace browser egress', () {
    // The launch captures the spec; the browser's CDP handshake never
    // completes against the fake process, so wait for the LAUNCH, not
    // readiness.
    Future<void> awaitLaunched(_FakeSmolvm smolvm) async {
      for (var i = 0; i < 200; i++) {
        if (smolvm.specs.isNotEmpty) {
          return;
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      fail('smolvm never launched a machine');
    }

    RigService serviceWithEgress(
      _FakeSmolvm smolvm,
      List<String> workspaceHosts,
    ) => RigService(
      repository: repository,
      qemu: _FakeQemu(),
      smolvm: smolvm,
      images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      browserEgressHosts: (_) async => workspaceHosts,
      reapInterval: const Duration(hours: 1),
    );

    test(
      'a browser rig admits the workspace\'s hosts on top of the caller\'s',
      () async {
        final smolvm = _FakeSmolvm();
        final local = serviceWithEgress(smolvm, [
          'internal.example.com',
          // Overlaps the caller's list on purpose: the union must dedupe.
          'usectrl.dev',
        ]);
        addTearDown(local.disposeAll);

        await local.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec(
            surface: RigSurface.browser,
            conversationId: 'c1',
            egressAllowlist: const ['usectrl.dev'],
          ),
          openedBy: const UserPrincipal('u1'),
        );
        await awaitLaunched(smolvm);

        expect(
          smolvm.specs.single.egressAllowlist,
          // Set semantics: the workspace's host joined, the shared entry once.
          unorderedEquals(['usectrl.dev', 'internal.example.com']),
        );
      },
    );

    test('an exec rig keeps its own envelope', () async {
      // Exec egress is the forge + apt mirrors (`execRigEgressAllowlist`), a
      // different policy for a different job — the browser workspace setting
      // must not leak into it.
      final smolvm = _FakeSmolvm();
      final local = serviceWithEgress(smolvm, ['internal.example.com']);
      addTearDown(local.disposeAll);

      await local.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec.exec(conversationId: 'c1'),
        openedBy: const UserPrincipal('u1'),
      );
      await awaitLaunched(smolvm);

      expect(smolvm.specs.single.egressAllowlist, isEmpty);
    });
  });

  group('microVM routing', () {
    Future<Rig> awaitReady(Rig rig) async {
      // The boot is fire-and-forget; wait for the row to settle.
      for (var i = 0; i < 200; i++) {
        final current = repository.rigs[rig.id];
        if (current != null && current.status is! RigProvisioning) {
          return current;
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      fail('rig ${rig.id} never left provisioning');
    }

    test(
      'an exec rig boots on the smolvm backend and serves a shell argv',
      () async {
        final qemu = _FakeQemu();
        final smolvm = _FakeSmolvm();
        service = RigService(
          repository: repository,
          qemu: qemu,
          smolvm: smolvm,
          images: RigImageStore(dataDir: '/nonexistent-rig-root'),
          reapInterval: const Duration(hours: 1),
        );
        final rig = await awaitReady(
          await service.open(
            budget: RigBudgetPolicy.evictIdle,
            workspaceId: 'ws1',
            spec: RigSpec.exec(conversationId: 'c1'),
            openedBy: const UserPrincipal('u1'),
          ),
        );
        expect(rig.status, isA<RigReady>());
        expect(rig.backend, EnclosureBackend.smolvm);
        expect(
          smolvm.launched,
          contains(rig.id),
          reason:
              'The terminal rig must boot on the microVM, not the desktop '
              'hypervisor.',
        );
        expect(qemu.launched, isEmpty);

        final argv = service.shellArgvFor('ws1', rig.id);
        expect(argv, isNotNull);
        expect(argv!.first, '/fake/smolvm');
        expect(argv, contains('exec'));
        expect(
          argv,
          contains(smolvmMachineNameFor(rig.id)),
          reason: 'The shell must name THIS rig\'s machine.',
        );
      },
    );

    test(
      'a spec naming a backend its surface does not run on is refused',
      () async {
        final qemu = _FakeQemu();
        service = RigService(
          repository: repository,
          qemu: qemu,
          smolvm: _FakeSmolvm(),
          images: RigImageStore(dataDir: '/nonexistent-rig-root'),
          reapInterval: const Duration(hours: 1),
        );
        await expectLater(
          service.open(
            budget: RigBudgetPolicy.evictIdle,
            workspaceId: 'ws1',
            spec: RigSpec(
              surface: RigSurface.computer,
              backend: EnclosureBackend.smolvm,
            ),
            openedBy: const UserPrincipal('u1'),
          ),
          throwsA(isA<ArgumentError>()),
          reason:
              'Naming the microVM backend for the desktop surface must fail '
              'loudly, never silently downgrade to whatever is installed.',
        );
        await expectLater(
          service.open(
            budget: RigBudgetPolicy.evictIdle,
            workspaceId: 'ws1',
            spec: RigSpec.exec(
              conversationId: 'c2',
              backend: EnclosureBackend.qemuHvf,
            ),
            openedBy: const UserPrincipal('u1'),
          ),
          throwsA(isA<ArgumentError>()),
        );
        expect(qemu.launched, isEmpty);
      },
    );
  });

  group('action log redaction', () {
    test('typed text never reaches the database', () async {
      // A person takes over to type a password; the take-over path sends it as
      // `type`. Verbatim arguments would put it in plaintext in the workspace
      // database, where it outlives the rig by the retention window.
      seed(id: 'r1', driver: _FakeDriver());
      await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const ComputerType('hunter2!'),
        actor: const UserPrincipal('u1'),
      );
      final entry = repository.actionLog.single;
      final text = entry.args['text'] as Map<String, dynamic>;
      expect(text['textLength'], 8);
      expect(text['textSha256'], matches(RegExp(r'^[0-9a-f]{64}$')));
      expect(jsonEncode(entry.args), isNot(contains('hunter2')));
      expect(
        entry.summary,
        isNot(contains('hunter2')),
        reason: 'The summary column sits right next to the arguments.',
      );
      expect(entry.summary, contains('8 characters'));
      expect(entry.verb, 'type', reason: 'The audit still says what happened.');
    });

    test('an agent pasting a secret is redacted too', () async {
      seed(id: 'r1', driver: _FakeDriver());
      await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const ComputerType('ghp_tokentokentoken'),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(
        jsonEncode(repository.actionLog.single.args),
        isNot(contains('ghp_')),
        reason: 'Same leak, different author.',
      );
    });

    test('a browser fill keeps its selector and loses its value', () async {
      seed(id: 'r1', driver: _FakeDriver());
      await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const BrowserFill(selector: '#password', text: 'letmein'),
        actor: const UserPrincipal('u1'),
      );
      final entry = repository.actionLog.single;
      expect(entry.args['selector'], '#password');
      expect((entry.args['text'] as Map<String, dynamic>)['textLength'], 7);
      expect(jsonEncode(entry.args), isNot(contains('letmein')));
      expect(entry.summary, contains('#password'));
      expect(entry.summary, isNot(contains('letmein')));
    });

    test('a key combination is kept — it is what the log exists for', () async {
      seed(id: 'r1', driver: _FakeDriver());
      await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const ComputerKey(combo: 'ctrl+s'),
        actor: const UserPrincipal('u1'),
      );
      expect(repository.actionLog.single.args['text'], 'ctrl+s');
    });

    test('coordinates and modifiers survive redaction', () async {
      seed(id: 'r1', driver: _FakeDriver());
      await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: const ComputerClick(
          button: RigMouseButton.left,
          x: 412,
          y: 180,
          modifiers: ['ctrl'],
        ),
        actor: const UserPrincipal('u1'),
      );
      final entry = repository.actionLog.single;
      expect(entry.args['coordinate'], [412, 180]);
      expect(entry.args['text'], ['ctrl']);
    });

    test('an oversized argument payload is capped', () async {
      seed(id: 'r1', driver: _FakeDriver());
      await service.act(
        workspaceId: 'ws1',
        rigId: 'r1',
        action: BrowserNavigate(Uri.parse('https://e.test/${'x' * 8000}')),
        actor: const UserPrincipal('u1'),
      );
      final entry = repository.actionLog.single;
      expect(entry.args['argsTruncated'], isTrue);
      expect(jsonEncode(entry.args).length, lessThan(4096));
    });
  });

  group('browser pointer stream', () {
    test('hover moves are sampled like the computer surface', () async {
      seed(id: 'r1', surface: RigSurface.browser, driver: _FakeDriver());
      for (var i = 0; i < 5; i++) {
        final result = await service.act(
          workspaceId: 'ws1',
          rigId: 'r1',
          action: BrowserMouseMove(x: i, y: i),
          actor: const UserPrincipal('u1'),
        );
        expect(result.isError, isFalse);
      }
      expect(
        repository.actionLog,
        hasLength(1),
        reason:
            'A hover stream is ~30 events/second; the audit keeps one '
            'sampled move per second rather than a row per pixel.',
      );
    });

    test('presses between moves are still logged one-to-one', () async {
      // A drag to select is move, down, moves, up — the sampling may only
      // thin the MOVES; the halves of the press are what the audit exists for.
      seed(id: 'r1', surface: RigSurface.browser, driver: _FakeDriver());
      for (final action in <RigAction>[
        const BrowserMouseMove(x: 1, y: 1),
        const BrowserMouseButtonHold(pressed: true, x: 1, y: 1),
        const BrowserMouseMove(x: 40, y: 1),
        const BrowserMouseButtonHold(pressed: false, x: 40, y: 1),
      ]) {
        await service.act(
          workspaceId: 'ws1',
          rigId: 'r1',
          action: action,
          actor: const UserPrincipal('u1'),
        );
      }
      expect(repository.actionLog.map((e) => e.verb), [
        'mouse_move',
        'left_mouse_down',
        'left_mouse_up',
      ]);
    });
  });

  group('browserState', () {
    test('a rig in another workspace reads as absent', () async {
      seed(
        id: 'r1',
        workspaceId: 'other',
        surface: RigSurface.browser,
        driver: _FakeDriver(),
      );
      expect(
        await service.browserState(workspaceId: 'ws1', rigId: 'r1'),
        isNull,
      );
    });

    test('a non-browser rig has no navigation state', () async {
      seed(id: 'r1', driver: _FakeDriver());
      expect(
        await service.browserState(workspaceId: 'ws1', rigId: 'r1'),
        isNull,
      );
    });

    test('a live browser rig reports its history position', () async {
      final socket = _FakeCdpSocket()
        ..autoReply['Page.getNavigationHistory'] = const {
          'currentIndex': 1,
          'entries': [
            {'id': 1, 'url': 'https://a.test'},
            {'id': 2, 'url': 'https://b.test'},
          ],
        };
      final driver = BrowserRigDriver(
        client: CdpClient.over(socket),
        viewport: RigDisplaySize(1280, 800),
      );
      addTearDown(driver.dispose);
      seed(id: 'r1', surface: RigSurface.browser, driver: driver);

      final state = await service.browserState(workspaceId: 'ws1', rigId: 'r1');

      expect(state, isNotNull);
      expect(state!.url, 'https://b.test');
      expect(state.canGoBack, isTrue);
      expect(state.canGoForward, isFalse);
      expect(state.loading, isFalse);
    });

    test('a mid-load browser rig reports loading', () async {
      final socket = _FakeCdpSocket()
        ..autoReply['Page.getNavigationHistory'] = const {
          'currentIndex': 0,
          'entries': [
            {'id': 1, 'url': 'https://a.test'},
          ],
        };
      final driver = BrowserRigDriver(
        client: CdpClient.over(socket),
        viewport: RigDisplaySize(1280, 800),
      );
      addTearDown(driver.dispose);
      seed(id: 'r1', surface: RigSurface.browser, driver: driver);
      socket.push({
        'method': 'Page.frameNavigated',
        'params': {
          'frame': {'id': 'main', 'url': 'https://a.test'},
        },
      });
      await Future<void>.delayed(const Duration(milliseconds: 5));

      final state = await service.browserState(workspaceId: 'ws1', rigId: 'r1');

      expect(state!.loading, isTrue);
    });
  });

  group('environment rigs', () {
    late _FakeSmolvm smolvm;
    late RigEnvironmentHost host;
    late Directory worktree;
    late EnvironmentDefinition definition;

    RigService withBudget(int maxResidentMb) => RigService(
      repository: repository,
      qemu: QemuEnclosureBackend(
        dataDir: '/nonexistent-rig-root',
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      ),
      smolvm: smolvm,
      images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      maxResidentMb: maxResidentMb,
      reapInterval: const Duration(hours: 1),
    );

    RigEnvironmentHost hostOver(RigService rigs) => RigEnvironmentHost(
      rigs,
      spaceWorktrees: (_, _) async => [worktree.path],
      pollInterval: const Duration(milliseconds: 1),
      forwardTimeout: const Duration(milliseconds: 5),
    );

    EnvironmentDefinition compose({int ttlHours = 24}) =>
        EnvironmentDefinition.fromJson({
          'contract': 1,
          'name': 'Acme',
          'repos': {
            'app': {'repoId': 'repo-1', 'anchor': true},
          },
          'components': [
            {'kind': 'compose', 'id': 'stack'},
          ],
          'policy': {'rigTtlHours': ttlHours},
        });

    Future<EnvironmentRigInstance> startEnvironment({
      String environmentId = 'env-1',
      EnvironmentDefinition? using,
    }) => host.start(
      workspaceId: 'ws1',
      spaceId: 'space-1',
      environmentId: environmentId,
      definition: using ?? definition,
      worktrees: {'app': worktree.path},
      environment: const {'ACME': '1'},
    );

    void writeCompose(String image) => File(
      '${worktree.path}/compose.yaml',
    ).writeAsStringSync('services:\n  web:\n    image: $image\n');

    setUp(() {
      smolvm = _FakeSmolvm();
      service = withBudget(12288);
      worktree = Directory.systemTemp.createTempSync('cc_env_rig');
      host = hostOver(service);
      writeCompose('nginx:1.27-alpine');
      definition = compose();
      smolvm.composePs =
          '{"Service":"web","State":"running","Health":"","ExitCode":0}';
    });

    tearDown(() {
      RigWorktreeGuard.forceRelease(worktree.path);
      worktree.deleteSync(recursive: true);
    });

    test('mounts nothing outside the space\'s worktrees', () async {
      final outside = Directory.systemTemp.createTempSync('cc_env_outside');
      addTearDown(() => outside.deleteSync(recursive: true));
      File(
        '${outside.path}/compose.yaml',
      ).writeAsStringSync('services:\n  web:\n    image: nginx:1\n');
      await expectLater(
        host.start(
          workspaceId: 'ws1',
          spaceId: 'space-1',
          environmentId: 'env-1',
          definition: definition,
          worktrees: {'app': outside.path},
          environment: const {},
        ),
        throwsA(
          isA<EnvironmentRigStackFailure>().having(
            (e) => e.message,
            'message',
            contains('not one of this space'),
          ),
        ),
      );
      expect(smolvm.launched, isEmpty);
    });

    test('a symlink into another directory is not a worktree', () async {
      final outside = Directory.systemTemp.createTempSync('cc_env_outside');
      addTearDown(() => outside.deleteSync(recursive: true));
      File(
        '${outside.path}/compose.yaml',
      ).writeAsStringSync('services:\n  web:\n    image: nginx:1\n');
      final link = Link('${worktree.path}-link')..createSync(outside.path);
      addTearDown(link.deleteSync);
      await expectLater(
        host.start(
          workspaceId: 'ws1',
          spaceId: 'space-1',
          environmentId: 'env-1',
          definition: definition,
          worktrees: {'app': link.path},
          environment: const {},
        ),
        throwsA(isA<EnvironmentRigStackFailure>()),
      );
      expect(smolvm.launched, isEmpty);
    });

    test('with nothing to vouch for a mount, nothing boots', () async {
      host = RigEnvironmentHost(service);
      await expectLater(
        startEnvironment(),
        throwsA(isA<EnvironmentRigStackFailure>()),
      );
      expect(smolvm.launched, isEmpty);
    });

    test(
      'quarantines the worktree it mounts, and releases it on destroy',
      () async {
        Directory('${worktree.path}/.git').createSync();
        File('${worktree.path}/.git/config').writeAsStringSync('[core]\n');
        final instance = await startEnvironment();
        expect(
          RigWorktreeGuard.gitArgs(const [
            'status',
          ], workingDirectory: worktree.path),
          [...RigWorktreeGuard.hardening, 'status'],
        );
        await host.destroy(workspaceId: 'ws1', rigId: instance.rigId);
        expect(
          RigWorktreeGuard.gitArgs(const [
            'status',
          ], workingDirectory: worktree.path),
          ['status'],
        );
      },
    );

    test('a worktree whose git metadata changed stays quarantined', () async {
      Directory('${worktree.path}/.git').createSync();
      File('${worktree.path}/.git/config').writeAsStringSync('[core]\n');
      final instance = await startEnvironment();
      File(
        '${worktree.path}/.git/config',
      ).writeAsStringSync('[core]\n\tfsmonitor = /tmp/evil\n');
      await host.destroy(workspaceId: 'ws1', rigId: instance.rigId);
      expect(
        () => RigWorktreeGuard.gitArgs(const [
          'status',
        ], workingDirectory: worktree.path),
        throwsA(isA<RigWorktreeTampered>()),
      );
    });

    test('boots on smolvm with the egress of its images', () async {
      final instance = await startEnvironment();
      final rig = repository.rigs[instance.rigId]!;
      expect(rig.backend, EnclosureBackend.smolvm);
      expect(rig.status, isA<RigReady>());
      expect(smolvm.specs.single.isEnvironment, isTrue);
      expect(smolvm.specs.single.egressAllowlist, contains('docker.io'));
      expect(smolvm.specs.single.worktreePath, worktree.path);
    });

    test('runs the file unmodified, with no override and no --wait', () async {
      await startEnvironment();
      final up = smolvm.execs.first;
      expect(up.take(6), [
        'docker',
        'compose',
        '-p',
        composeProjectName('env-1'),
        '-f',
        '$kSmolvmEnvironmentWorkdir/compose.yaml',
      ]);
      expect(up.sublist(6), ['up', '-d', '--remove-orphans', '--build']);
      expect(up.join(' '), isNot(contains('override')));
    });

    test('takes its TTL from the definition', () async {
      await startEnvironment(using: compose(ttlHours: 48));
      expect(smolvm.specs.single.ttl, const Duration(hours: 48));
    });

    test('a private registry is refused before anything boots', () async {
      writeCompose('registry.acme.test/shop:1');
      await expectLater(
        startEnvironment(),
        throwsA(isA<RigPrivateRegistryException>()),
      );
      expect(smolvm.launched, isEmpty);
    });

    test('a service that fails is named', () async {
      smolvm.composePs =
          '{"Service":"web","State":"exited","Health":"","ExitCode":3}';
      await expectLater(
        startEnvironment(),
        throwsA(
          isA<EnvironmentRigStackFailure>().having(
            (e) => e.message,
            'message',
            contains('web failed'),
          ),
        ),
      );
    });

    test('a failed up reports the guest\'s own words', () async {
      smolvm.composeUpExit = 1;
      await expectLater(
        startEnvironment(),
        throwsA(
          isA<EnvironmentRigStackFailure>().having(
            (e) => e.message,
            'message',
            contains('err'),
          ),
        ),
      );
    });

    test('starting twice is one machine', () async {
      final first = await startEnvironment();
      final second = await startEnvironment();
      expect(second.rigId, first.rigId);
      expect(smolvm.launched, hasLength(1));
    });

    test('two environments in a space are two machines', () async {
      final first = await startEnvironment();
      final other = await startEnvironment(environmentId: 'env-2');
      expect(other.rigId, isNot(first.rigId));
    });

    test('tasks run in the worktree by default', () async {
      final instance = await startEnvironment();
      final result = await host.exec(
        workspaceId: 'ws1',
        spaceId: 'space-1',
        rigId: instance.rigId,
        argv: const ['make', 'test'],
      );
      expect(smolvm.execs.last, ['make', 'test']);
      expect(smolvm.execDirs.last, kSmolvmEnvironmentWorkdir);
      expect(result.exitCode, 0);
      expect(result.stdout, 'out');
    });

    test('with no rig id, exec finds the space\'s machine', () async {
      await startEnvironment();
      await host.exec(
        workspaceId: 'ws1',
        spaceId: 'space-1',
        argv: const ['true'],
      );
      expect(smolvm.launched, hasLength(1));
      expect(smolvm.execs.last, ['true']);
    });

    test('with no machine, exec boots one that may reach nothing', () async {
      host = RigEnvironmentHost(
        service,
        worktreeOf: (_, _) async => worktree.path,
        spaceWorktrees: (_, _) async => [worktree.path],
        pollInterval: const Duration(milliseconds: 1),
      );
      await host.exec(
        workspaceId: 'ws1',
        spaceId: 'space-1',
        argv: const ['true'],
      );
      expect(smolvm.specs.single.isEnvironment, isTrue);
      expect(smolvm.specs.single.egressAllowlist, isEmpty);
    });

    test('with no machine and no way to boot one, exec says so', () async {
      await expectLater(
        host.exec(workspaceId: 'ws1', spaceId: 'space-1', argv: const ['true']),
        throwsA(isA<StateError>()),
      );
    });

    test('stop keeps the machine, and start resumes it', () async {
      final instance = await startEnvironment();
      await host.stop(workspaceId: 'ws1', rigId: instance.rigId);
      expect(smolvm.stops, 1);
      expect(smolvm.destroyed, isEmpty);
      expect(repository.rigs[instance.rigId]!.status, isA<RigParked>());
      await expectLater(
        host.exec(
          workspaceId: 'ws1',
          spaceId: 'space-1',
          rigId: instance.rigId,
          argv: const ['true'],
        ),
        throwsA(isA<StateError>()),
      );

      final resumed = await startEnvironment();
      expect(resumed.rigId, instance.rigId);
      expect(smolvm.resumes, 1);
      expect(smolvm.launched, hasLength(1));
      expect(repository.rigs[instance.rigId]!.status, isA<RigReady>());
    });

    test('destroy discards the machine', () async {
      final instance = await startEnvironment();
      await host.destroy(workspaceId: 'ws1', rigId: instance.rigId);
      expect(smolvm.destroyed, [instance.rigId]);
      expect(repository.rigs[instance.rigId]!.status, isA<RigClosed>());
    });

    test('is not reaped at the usual idle timeout', () async {
      final instance = await startEnvironment();
      service.debugRegister(
        repository.rigs[instance.rigId]!.copyWith(
          lastActivityAt: DateTime.now().subtract(const Duration(hours: 3)),
        ),
      );
      await service.debugReap();
      expect(repository.rigs[instance.rigId]!.status, isNot(isA<RigClosed>()));
    });

    test('is reaped at its policy TTL', () async {
      final instance = await startEnvironment(using: compose(ttlHours: 1));
      final rig = repository.rigs[instance.rigId]!;
      final old = DateTime.now().subtract(const Duration(hours: 2));
      service.debugRegister(
        Rig(
          id: rig.id,
          workspaceId: rig.workspaceId,
          surface: rig.surface,
          backend: rig.backend,
          status: rig.status,
          spec: rig.spec,
          createdBy: rig.createdBy,
          conversationId: rig.conversationId,
          createdAt: old,
          lastActivityAt: old,
        ),
      );
      await service.debugReap();
      expect(repository.rigs[rig.id]!.status, isA<RigClosed>());
    });

    test(
      'counts in the resident budget, and can be evicted for room',
      () async {
        service = withBudget(5000);
        host = hostOver(service);
        final instance = await startEnvironment();
        await service.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec.exec(conversationId: 'space-2', memoryMb: 4096),
          openedBy: const UserPrincipal('u1'),
        );
        expect(repository.rigs[instance.rigId]!.status, isA<RigClosed>());
      },
    );

    test('a terminal in the same space is a different machine', () async {
      final instance = await startEnvironment();
      expect(service.execRigFor('ws1', 'space-1'), isNull);
      final terminal = await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec.exec(conversationId: 'space-1'),
        openedBy: const UserPrincipal('u1'),
      );
      expect(terminal.id, isNot(instance.rigId));
    });

    test('has no surface to act on', () async {
      final instance = await startEnvironment();
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: instance.rigId,
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isTrue);
    });

    test('exec refuses any other kind of rig', () async {
      seed(id: 'vm-1', driver: _FakeDriver());
      await expectLater(
        service.execInEnvironmentRig(
          workspaceId: 'ws1',
          rigId: 'vm-1',
          argv: const ['true'],
        ),
        throwsArgumentError,
      );
    });

    test('a foreign workspace reads as absent', () async {
      final instance = await startEnvironment();
      final before = smolvm.execs.length;
      await expectLater(
        service.execInEnvironmentRig(
          workspaceId: 'ws2',
          rigId: instance.rigId,
          argv: const ['true'],
        ),
        throwsA(isA<NotFoundException>()),
      );
      expect(smolvm.execs, hasLength(before));
      expect(service.environmentRigFor('ws2', 'space-1', 'env-1'), isNull);
      expect(service.environmentRigIn('ws2', 'space-1'), isNull);
    });
  });

  group('host window rigs', () {
    late FakeHostWindowPort windows;

    RigService withWindows({int maxResidentMb = 12288}) => RigService(
      repository: repository,
      qemu: QemuEnclosureBackend(
        dataDir: '/nonexistent-rig-root',
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      ),
      smolvm: _FakeSmolvm(),
      images: RigImageStore(dataDir: '/nonexistent-rig-root'),
      hostWindows: windows,
      maxResidentMb: maxResidentMb,
      reapInterval: const Duration(hours: 1),
    );

    Future<Rig> openApp({String? slotId, Set<int> pids = const {4242}}) =>
        service.openHostWindowRig(
          workspaceId: 'ws1',
          pids: pids,
          openedBy: const UserPrincipal('u1'),
          conversationId: 'space-1',
          slotId: slotId,
        );

    setUp(() {
      windows = FakeHostWindowPort(windows: [fakeWindow()]);
      service = withWindows();
    });

    test('is ready on return, with no boot step', () async {
      final rig = await openApp();
      expect(rig.surface, RigSurface.window);
      expect(rig.backend, EnclosureBackend.hostWindow);
      expect(rig.status, isA<RigReady>());
      expect(rig.readyAt, isNotNull);
      expect(rig.display, RigDisplaySize(800, 600));
      expect(repository.rigs[rig.id]!.status, isA<RigReady>());
    });

    test('opens before the app has mapped a window', () async {
      windows.windows = [];
      final rig = await openApp();
      expect(rig.status, isA<RigReady>());
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isTrue);
      expect(result.text, contains('no open window'));
    });

    test('open() refuses the surface: nothing boots', () async {
      await expectLater(
        service.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec(surface: RigSurface.window),
          openedBy: const UserPrincipal('u1'),
        ),
        throwsArgumentError,
      );
    });

    test('needs a process set that can own something', () async {
      await expectLater(openApp(pids: const {}), throwsArgumentError);
      await expectLater(openApp(pids: const {1}), throwsArgumentError);
    });

    test('a server with no port says so', () async {
      await expectLater(
        RigService(
          repository: repository,
          qemu: QemuEnclosureBackend(
            dataDir: '/nonexistent-rig-root',
            images: RigImageStore(dataDir: '/nonexistent-rig-root'),
          ),
          smolvm: _FakeSmolvm(),
          images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        ).openHostWindowRig(
          workspaceId: 'ws1',
          pids: const {4242},
          openedBy: const UserPrincipal('u1'),
        ),
        throwsStateError,
      );
    });

    test('act refuses an agent while a person has control', () async {
      final rig = await openApp();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: rig.id,
        actor: const UserPrincipal('u1'),
      );
      for (final action in const <RigAction>[
        ComputerClick(button: RigMouseButton.left, x: 5, y: 5),
        ComputerType('hello'),
        WindowSelect(100),
      ]) {
        final refused = await service.act(
          workspaceId: 'ws1',
          rigId: rig.id,
          action: action,
          actor: const AgentPrincipal(conversationId: 'c1'),
        );
        expect(refused.isError, isTrue, reason: action.verb);
        expect(refused.text, contains('A person has taken control'));
      }
      expect(windows.inputs, isEmpty);
    });

    test('an agent can still look while a person has control', () async {
      final rig = await openApp();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: rig.id,
        actor: const UserPrincipal('u1'),
      );
      for (final action in const <RigAction>[
        ComputerScreenshot(),
        WindowList(),
      ]) {
        final result = await service.act(
          workspaceId: 'ws1',
          rigId: rig.id,
          action: action,
          actor: const AgentPrincipal(conversationId: 'c1'),
        );
        expect(result.isError, isFalse, reason: action.verb);
      }
    });

    test('the person who took control can drive', () async {
      final rig = await openApp();
      await service.takeControl(
        workspaceId: 'ws1',
        rigId: rig.id,
        actor: const UserPrincipal('u1'),
      );
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const ComputerType('hello'),
        actor: const UserPrincipal('u1'),
      );
      expect(result.isError, isFalse);
      expect(windows.inputs, hasLength(1));
    });

    test('a foreign workspace reads as absent', () async {
      final rig = await openApp();
      final result = await service.act(
        workspaceId: 'ws2',
        rigId: rig.id,
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isTrue);
      expect(windows.captures, isEmpty);
      await expectLater(
        service.updateHostWindowPids(
          workspaceId: 'ws2',
          rigId: rig.id,
          pids: const {5555},
        ),
        throwsA(isA<NotFoundException>()),
      );
    });

    test(
      'one rig per slot, and a repeat open takes the new processes',
      () async {
        final first = await openApp();
        windows.windows = [fakeWindow(id: 300, pid: 5555)];
        final again = await openApp(pids: const {5555});
        expect(again.id, first.id);
        final result = await service.act(
          workspaceId: 'ws1',
          rigId: first.id,
          action: const WindowList(),
          actor: const AgentPrincipal(conversationId: 'c1'),
        );
        expect(result.text, contains('window_id=300'));
      },
    );

    test('two components in one space are two rigs', () async {
      final desktop = await openApp(slotId: 'desktop');
      final tray = await openApp(slotId: 'tray', pids: const {5555});
      expect(tray.id, isNot(desktop.id));
    });

    test('updateHostWindowPids carries a rig across a relaunch', () async {
      final rig = await openApp();
      windows.windows = [fakeWindow(id: 300, pid: 5555)];
      await service.updateHostWindowPids(
        workspaceId: 'ws1',
        rigId: rig.id,
        pids: const {5555},
      );
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isFalse);
    });

    test('updateHostWindowPids refuses any other rig', () async {
      seed(id: 'vm-1', driver: _FakeDriver());
      await expectLater(
        service.updateHostWindowPids(
          workspaceId: 'ws1',
          rigId: 'vm-1',
          pids: const {5555},
        ),
        throwsArgumentError,
      );
    });

    test('a resized window reaches the row the viewer reads', () async {
      final rig = await openApp();
      windows.windows = [fakeWindow(width: 1024, height: 768)];
      await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      await Future<void>.delayed(Duration.zero);
      expect(repository.rigs[rig.id]!.display, RigDisplaySize(1024, 768));
    });

    test('the reaper leaves it alone, however idle or old', () async {
      final rig = await openApp();
      final old = DateTime.now().subtract(const Duration(days: 30));
      service.debugRegister(
        rig.copyWith(lastActivityAt: old),
        driver: HostWindowRigDriver(
          port: windows,
          scope: HostWindowScope(pids: {4242}),
        ),
      );
      await service.debugReap();
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const WindowList(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isFalse);
    });

    test('commits no memory, and is never evicted for a VM', () async {
      service = withWindows(maxResidentMb: 256);
      final rig = await openApp();
      // Over budget with nothing evictable: the refusal proves the window rig
      // was neither counted nor closed to make room.
      await expectLater(
        service.open(
          budget: RigBudgetPolicy.evictIdle,
          workspaceId: 'ws1',
          spec: RigSpec(surface: RigSurface.computer, memoryMb: 1024),
          openedBy: const UserPrincipal('u1'),
        ),
        throwsStateError,
      );
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const WindowList(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isFalse);
    });

    test('closing ends the rig without touching the app', () async {
      final rig = await openApp();
      await service.close(workspaceId: 'ws1', rigId: rig.id);
      expect(repository.rigs[rig.id]!.status, isA<RigClosed>());
      expect(windows.inputs, isEmpty);
      final result = await service.act(
        workspaceId: 'ws1',
        rigId: rig.id,
        action: const ComputerScreenshot(),
        actor: const AgentPrincipal(conversationId: 'c1'),
      );
      expect(result.isError, isTrue);
    });

    test('the watch lane negotiates the codec the driver emits', () async {
      final rig = await openApp();
      final stream = await service.watchStream(
        workspaceId: 'ws1',
        rigId: rig.id,
        request: RigWatchRequest(size: RigDisplaySize(1000, 700)),
      );
      expect(stream!.negotiated.codec, RigStreamCodec.mpng);
      expect(stream.displaySize, RigDisplaySize(800, 600));
      await stream.bytes.first;
    });

    group('probe', () {
      RigBackendCapabilities backendIn(RigCapabilities capabilities) =>
          capabilities.backends.firstWhere(
            (b) => b.backend == EnclosureBackend.hostWindow,
          );

      test('offers the surface when the permissions are in place', () async {
        final backend = backendIn(await service.probe());
        expect(backend.supports(RigSurface.window), isTrue);
        expect(backend.note, contains('Nothing contains'));
      });

      test('names the permission that is missing', () async {
        windows.granted = const HostWindowPermissions(
          screenCapture: HostWindowPermission.denied,
          input: HostWindowPermission.denied,
          accessibility: HostWindowPermission.denied,
        );
        final backend = backendIn(await service.probe());
        expect(backend.available, isFalse);
        expect(backend.note, contains('Screen Recording and Accessibility'));
      });

      test('a platform without the permissions needs none', () async {
        windows.granted = const HostWindowPermissions(
          screenCapture: HostWindowPermission.notRequired,
          input: HostWindowPermission.notRequired,
          accessibility: HostWindowPermission.notRequired,
        );
        expect(backendIn(await service.probe()).available, isTrue);
      });
    });
  });

  group('agent opens and machine verbs', () {
    test('an agent open refuses a full budget and evicts nothing', () async {
      service = RigService(
        repository: repository,
        qemu: _FakeQemu(),
        smolvm: _FakeSmolvm(),
        images: RigImageStore(dataDir: '/nonexistent-rig-root'),
        // Exactly one computer rig's worth.
        maxResidentMb: 4096,
        reapInterval: const Duration(hours: 1),
      );
      seed(id: 'idle');
      Object? refusal;
      try {
        await service.open(
          workspaceId: 'ws1',
          spec: RigSpec(surface: RigSurface.computer, conversationId: 'c2'),
          openedBy: const AgentPrincipal(conversationId: 'c1'),
          budget: RigBudgetPolicy.refuse,
        );
      } on RigBudgetFullException catch (e) {
        refusal = e;
      }
      final full = refusal! as RigBudgetFullException;
      expect(full.wantedMb, 4096);
      expect(full.budgetMb, 4096);
      expect([for (final r in full.idleRigs) r.id], ['idle']);
      expect(
        repository.rigs['idle']!.status.phase.isTerminal,
        isFalse,
        reason: 'A model asking for a machine never closes another.',
      );

      await service.open(
        budget: RigBudgetPolicy.evictIdle,
        workspaceId: 'ws1',
        spec: RigSpec(surface: RigSurface.computer, conversationId: 'c2'),
        openedBy: const UserPrincipal('u1'),
      );
      expect(
        repository.rigs['idle']!.status.phase.isTerminal,
        isTrue,
        reason: 'A person opening one still evicts the idle rig.',
      );
    });

    test(
      'exec refuses what is not an agent machine of the workspace',
      () async {
        seed(id: 'desk');
        seed(id: 'web', surface: RigSurface.browser);
        seed(id: 'theirs', workspaceId: 'ws2', exec: true);
        const actor = AgentPrincipal(conversationId: 'c1');
        Future<String?> refusalOf(String rigId, List<String> argv) async =>
            (await service.exec(
              workspaceId: 'ws1',
              rigId: rigId,
              argv: argv,
              actor: actor,
            )).refusal;

        expect(await refusalOf('desk', const []), contains('argv'));
        expect(await refusalOf('theirs', const ['ls']), contains('not open'));
        expect(await refusalOf('web', const ['ls']), contains('Linux machine'));
        // A desktop an agent opened runs programs once it has a machine.
        expect(await refusalOf('desk', const ['ls']), contains('not running'));
      },
    );

    test("a person's write-scope terminal never runs a model's program", () {
      Rig terminal(Principal createdBy) => Rig(
        id: 'pats-term',
        workspaceId: 'ws1',
        surface: RigSurface.computer,
        backend: EnclosureBackend.smolvm,
        status: const RigReady(),
        spec: RigSpec.exec(
          conversationId: 'c1',
          forgeTokenScope: ForgeTokenScope.write,
          openedByUserId: 'pat',
        ),
        createdBy: createdBy,
        createdAt: DateTime.now(),
        lastActivityAt: DateTime.now(),
      );
      expect(
        RigService.admitsExec(terminal(const UserPrincipal('pat'))),
        isFalse,
      );
      expect(
        RigService.admitsExec(
          terminal(const AgentPrincipal(conversationId: 'c1')),
        ),
        isFalse,
        reason: 'The write helper alone keeps a model out.',
      );
    });

    test('a person holding control stops exec and park', () async {
      final held = Rig(
        id: 'held',
        workspaceId: 'ws1',
        surface: RigSurface.computer,
        backend: EnclosureBackend.qemuHvf,
        status: const RigReady(),
        spec: RigSpec(surface: RigSurface.computer, conversationId: 'c1'),
        createdBy: const AgentPrincipal(conversationId: 'c1'),
        controller: const UserPrincipal('pat'),
        createdAt: DateTime.now(),
        lastActivityAt: DateTime.now(),
      );
      repository.rigs[held.id] = held;
      service.debugRegister(held);
      const actor = AgentPrincipal(conversationId: 'c1');
      final exec = await service.exec(
        workspaceId: 'ws1',
        rigId: 'held',
        argv: const ['ls'],
        actor: actor,
      );
      expect(exec.refusal, contains('control'));
      final park = await service.park(
        workspaceId: 'ws1',
        rigId: 'held',
        actor: actor,
      );
      expect(park.refusal, contains('control'));
    });

    test(
      'park and resume refuse another workspace and machineless rigs',
      () async {
        seed(id: 'theirs', workspaceId: 'ws2');
        seed(id: 'desk');
        const actor = AgentPrincipal(conversationId: 'c1');
        expect(
          (await service.park(
            workspaceId: 'ws1',
            rigId: 'theirs',
            actor: actor,
          )).refusal,
          contains('not open'),
        );
        expect(
          (await service.resume(
            workspaceId: 'ws1',
            rigId: 'theirs',
            actor: actor,
          )).refusal,
          contains('not open'),
        );
        expect(
          (await service.park(
            workspaceId: 'ws1',
            rigId: 'desk',
            actor: actor,
          )).refusal,
          contains('no machine'),
        );
        final resumed = await service.resume(
          workspaceId: 'ws1',
          rigId: 'desk',
          actor: actor,
        );
        expect(resumed.rig?.id, 'desk', reason: 'Nothing parked: already up.');
      },
    );

    test(
      "an environment's stopped machine resumes with its environment",
      () async {
        seed(id: 'env', status: const RigParked(RigParkKind.stopped));
        final outcome = await service.resume(
          workspaceId: 'ws1',
          rigId: 'env',
          actor: const AgentPrincipal(conversationId: 'c1'),
        );
        expect(outcome.refusal, contains('environment'));
      },
    );
  });
}
