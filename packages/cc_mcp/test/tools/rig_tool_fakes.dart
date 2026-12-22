// Shared fakes for the rig tool tests: a RigPort that answers from a fixture
// set and records what reached it, a RigPortsPort over an in-memory table,
// and a way to call a tool as a run with an attested scope.

import 'dart:typed_data';

import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_ports_port.dart';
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
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';

/// A rig fixture.
Rig testRig({
  required String id,
  required String workspaceId,
  RigSurface surface = RigSurface.computer,
  RigStatus status = const RigReady(),
  String? conversationId = 'c1',
  RigSpec? spec,
  Principal createdBy = const AgentPrincipal(
    conversationId: 'conv-1',
  ),
  Principal? controller,
  DateTime? createdAt,
}) => Rig(
  id: id,
  workspaceId: workspaceId,
  surface: spec?.surface ?? surface,
  backend: EnclosureBackend.qemuHvf,
  status: status,
  spec: spec ?? RigSpec(surface: surface, conversationId: conversationId),
  createdBy: createdBy,
  controller: controller,
  controlHeldSince: controller == null ? null : DateTime.utc(2026),
  conversationId: conversationId,
  createdAt: createdAt ?? DateTime.utc(2026),
  lastActivityAt: createdAt ?? DateTime.utc(2026),
);

/// A [RigPort] that records what it was asked and answers from a fixture
/// set.
class FakeRigPort implements RigPort {
  /// Creates a [FakeRigPort] over [rigs].
  FakeRigPort({List<Rig>? rigs}) : rigs = rigs ?? [];

  /// The fixture set; opens add to it and closes remove from it.
  final List<Rig> rigs;

  /// Actions that reached the port, in order.
  final List<({String workspaceId, String rigId, RigAction action})> acted = [];

  /// The actors of [acted], in order.
  final List<Principal> actors = [];

  /// Specs that were opened.
  final List<RigSpec> opened = [];

  /// The budget policy of each open.
  final List<RigBudgetPolicy> budgets = [];

  /// What an open throws instead of opening, when set.
  Object? openFails;

  /// The status a new rig starts in.
  RigStatus openedStatus = const RigReady();

  /// What `act` answers with.
  RigActionResult response = RigActionResult.ok('done');

  /// Argv that reached [exec], in order.
  final List<List<String>> execs = [];

  /// What [exec] answers with.
  RigExecResult execResult = const RigExecResult(
    exitCode: 0,
    stdout: 'ok\n',
    stderr: '',
  );

  /// Rigs parked or resumed, in order.
  final List<String> parked = [];

  /// Rigs resumed, in order.
  final List<String> resumed = [];

  /// What [park] and [resume] refuse with, when set.
  String? parkRefusal;

  /// Drops that reached the port.
  final List<RigDropRequest> drops = [];

  /// Files [readFile] answers, by guest path.
  final Map<String, RigFileBytes> guestFiles = {};

  @override
  Future<RigActionResult> act({
    required String workspaceId,
    required String rigId,
    required RigAction action,
    required Principal actor,
  }) async {
    acted.add((workspaceId: workspaceId, rigId: rigId, action: action));
    actors.add(actor);
    return response;
  }

  @override
  Future<RigExecResult> exec({
    required String workspaceId,
    required String rigId,
    required List<String> argv,
    required Principal actor,
    Duration timeout = kRigExecDefaultTimeout,
  }) async {
    execs.add(argv);
    actors.add(actor);
    return execResult;
  }

  @override
  Future<RigParkOutcome> park({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async {
    final refusal = parkRefusal;
    if (refusal != null) {
      return RigParkOutcome.refused(refusal);
    }
    parked.add(rigId);
    final rig = (await get(
      workspaceId,
      rigId,
    ))!.copyWith(status: const RigParked());
    _replace(rig);
    return RigParkOutcome.done(rig);
  }

  @override
  Future<RigParkOutcome> resume({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async {
    final refusal = parkRefusal;
    if (refusal != null) {
      return RigParkOutcome.refused(refusal);
    }
    resumed.add(rigId);
    final rig = (await get(
      workspaceId,
      rigId,
    ))!.copyWith(status: const RigReady());
    _replace(rig);
    return RigParkOutcome.done(rig);
  }

  void _replace(Rig rig) {
    final i = rigs.indexWhere((r) => r.id == rig.id);
    rigs[i] = rig;
  }

  @override
  Future<RigBrowserState?> browserState({
    required String workspaceId,
    required String rigId,
  }) async => null;

  @override
  Future<RigClipboardData> readClipboard({
    required String workspaceId,
    required String rigId,
    required Principal actor,
    RigClipboardSelection selection = RigClipboardSelection.clipboard,
  }) async => RigClipboardData.empty;

  @override
  Future<RigActionResult> writeClipboard({
    required String workspaceId,
    required String rigId,
    required RigClipboardData data,
    required Principal actor,
  }) async => RigActionResult.ok('written');

  @override
  Future<RigDropResult> dropFiles({
    required String workspaceId,
    required String rigId,
    required RigDropRequest request,
    required Principal actor,
  }) async {
    drops.add(request);
    actors.add(actor);
    return RigDropResult(
      files: [
        for (final f in request.files)
          RigGuestFile(name: f.name, guestPath: '/home/cc/Drop/${f.name}'),
      ],
      summary: 'Dropped ${request.files.length} file',
    );
  }

  @override
  Future<RigFileBytes?> readFile({
    required String workspaceId,
    required String rigId,
    required String guestPath,
    required Principal actor,
  }) async => guestFiles[guestPath];

  @override
  Future<void> close({
    required String workspaceId,
    required String rigId,
    RigCloseReason? reason,
  }) async {
    rigs.removeWhere((r) => r.id == rigId && r.workspaceId == workspaceId);
  }

  @override
  Future<void> disposeAll() async {}

  @override
  Future<Rig?> get(String workspaceId, String rigId) async {
    for (final rig in rigs) {
      // Scoped by workspace on purpose: an id alone never identifies a rig.
      if (rig.id == rigId && rig.workspaceId == workspaceId) {
        return rig;
      }
    }
    return null;
  }

  @override
  Future<List<Rig>> list(String workspaceId) async =>
      rigs.where((r) => r.workspaceId == workspaceId).toList();

  @override
  Future<Rig> open({
    required String workspaceId,
    required RigSpec spec,
    required Principal openedBy,
    required RigBudgetPolicy budget,
  }) async {
    final fails = openFails;
    if (fails != null) {
      // ignore: only_throw_errors
      throw fails;
    }
    opened.add(spec);
    budgets.add(budget);
    final rig = testRig(
      id: 'opened-${opened.length}',
      workspaceId: workspaceId,
      spec: spec,
      status: openedStatus,
      conversationId: spec.conversationId,
      createdBy: openedBy,
    );
    rigs.add(rig);
    return rig;
  }

  @override
  Future<RigStream?> watchStream({
    required String workspaceId,
    required String rigId,
    required RigWatchRequest request,
  }) async => null;

  @override
  Future<Rig> releaseControl({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async => (await get(workspaceId, rigId))!;

  @override
  Future<Rig> takeControl({
    required String workspaceId,
    required String rigId,
    required Principal actor,
  }) async => (await get(workspaceId, rigId))!;

  @override
  Future<RigCapabilities> probe() async => RigCapabilities.none;

  @override
  Future<void> installBackendSetup(RigBackendSetupAction action) async {}

  @override
  List<Map<String, dynamic>> imageStatuses() => const [];

  @override
  Future<void> downloadImage(String imageId) async {}

  @override
  Future<void> importImage({
    required String imageId,
    required String sourcePath,
  }) async {}

  @override
  Future<void> removeImage(String imageId) async {}

  @override
  Stream<List<Rig>> watch(String workspaceId) =>
      Stream.value(rigs.where((r) => r.workspaceId == workspaceId).toList());
}

/// A [RigPortsPort] over an in-memory table of forwards per rig. A rig
/// absent from [forwards] forwards nothing, as a non-terminal rig does.
class FakeRigPorts implements RigPortsPort {
  /// Forwards per rig id: guest port to its row.
  final Map<String, Map<int, Map<String, dynamic>>> forwards = {};

  /// The workspace every rig in [forwards] belongs to.
  String workspaceId = 'ws1';

  bool _known(String ws, String rigId) =>
      ws == workspaceId && forwards.containsKey(rigId);

  @override
  Map<String, dynamic>? portsOf(String workspaceId, String rigId) {
    if (!_known(workspaceId, rigId)) {
      return null;
    }
    return {
      'rig_id': rigId,
      'auto_forward': true,
      'ports': forwards[rigId]!.values.toList(),
    };
  }

  @override
  Future<bool> addPortForward(
    String workspaceId,
    String rigId,
    int guestPort, {
    int? hostPort,
  }) async {
    if (!_known(workspaceId, rigId)) {
      return false;
    }
    forwards[rigId]![guestPort] = {
      'guest_port': guestPort,
      'host_port': 40000 + guestPort,
      'origin': 'manual',
      'active': false,
    };
    return true;
  }

  @override
  Future<bool> removePortForward(
    String workspaceId,
    String rigId,
    int guestPort,
  ) async =>
      _known(workspaceId, rigId) && forwards[rigId]!.remove(guestPort) != null;

  @override
  Future<bool> setPortDomain(
    String workspaceId,
    String rigId,
    int guestPort,
    String? domain,
  ) async {
    if (domain != null && !domain.endsWith('.test')) {
      throw ArgumentError.value(domain, 'domain', 'must end in .test');
    }
    final row = _known(workspaceId, rigId) ? forwards[rigId]![guestPort] : null;
    if (row == null) {
      return false;
    }
    if (domain == null) {
      row.remove('domain');
    } else {
      row['domain'] = domain;
    }
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Calls [tool] as a run of [space] in [workspace] acting for [person], with
/// the run's own scope forced onto the arguments the way both transports
/// force it.
Future<CallResult> callAsRun(
  McpTool tool,
  Map<String, dynamic> arguments, {
  String workspace = 'ws1',
  String space = 'c1',
  String handle = 'main',
  String? conversation = 'conv-1',
  String? person,
}) {
  final scope = McpCallScope(
    workspaceId: workspace,
    runRole: RunRole.agent,
    spaceId: space,
    conversationId: conversation,
    attested: true,
    actingUserId: person,
  );
  final scoped = scope.apply(
    {'workspace_id': workspace, ...arguments},
    tool.inputSchema,
    force: tool.forcedScopeKeys,
  );
  return tool.callForRun(scoped, scope);
}

/// The text of a result's first content piece.
String textOf(CallResult result) => result.content.first.text;

/// A file's bytes, for fixtures.
Uint8List bytesOf(String text) => Uint8List.fromList(text.codeUnits);
