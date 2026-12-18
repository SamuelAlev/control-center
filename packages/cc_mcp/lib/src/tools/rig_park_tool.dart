import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_exec.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// How `rig_park` and `rig_resume` report what they did.
CallResult rigParkResult(RigParkOutcome outcome) {
  final rig = outcome.rig;
  if (rig == null) {
    return CallResult.error(outcome.refusal ?? 'Nothing changed.');
  }
  return CallResult.success(
    jsonEncode({'rig_id': rig.id, 'phase': rig.status.phase.wire}),
  );
}

/// `rig_park` — pause one of the space's machines without closing it.
class RigParkTool extends RigRunTool {
  /// Creates a [RigParkTool].
  RigParkTool({required this._rigs});

  final RigPort _rigs;

  @override
  String get name => 'rig_park';

  @override
  String get description =>
      "Parks one of this space's running machines: its processors stop and "
      'it waits as it was, until rig_resume or the next action on it wakes '
      'it. A parked machine keeps its memory, so parking frees no room for '
      'another machine: rig_close does. Not for a machine somebody is using '
      '(a person holding control, an open terminal or viewer), a device or '
      'an app window.';

  @override
  String get resultNote => 'JSON {rig_id, phase}.';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.enclosureControl};

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'rig_id': {'type': 'string', 'description': 'The rig to park.'},
    },
    'required': ['workspace_id', 'rig_id'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final (:rig, :refusal) = await drivableRigOf(
      _rigs,
      call,
      arguments['rig_id'],
    );
    if (rig == null) {
      return refusal!;
    }
    return rigParkResult(
      await _rigs.park(
        workspaceId: call.workspaceId,
        rigId: rig.id,
        actor: call.actor,
      ),
    );
  }
}
