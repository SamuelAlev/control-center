import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_park_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// `rig_resume` — wake a parked machine of the space.
class RigResumeTool extends RigRunTool {
  /// Creates a [RigResumeTool].
  RigResumeTool({required this._rigs});

  final RigPort _rigs;

  @override
  String get name => 'rig_resume';

  @override
  String get description =>
      "Wakes one of this space's parked machines (parked with rig_park, or "
      'by itself after sitting idle), as it was. Any action on a parked '
      'machine wakes it too; this is for waking it ahead of time. A machine '
      'stopped with its environment starts only with that environment.';

  @override
  String get resultNote => 'JSON {rig_id, phase}.';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.enclosureControl};

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'rig_id': {'type': 'string', 'description': 'The rig to wake.'},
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
      await _rigs.resume(
        workspaceId: call.workspaceId,
        rigId: rig.id,
        actor: call.actor,
      ),
    );
  }
}
