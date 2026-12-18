import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_open_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// `rig_open_device` — open (or reuse) the space's Android device or iOS
/// Simulator.
///
/// Its own tool because a device is not enclosed: the Android emulator and
/// the iOS Simulator run on the host, with the host's network, so opening
/// one is host execution and asks by default where an enclosed machine
/// does not.
class RigOpenDeviceTool extends RigRunTool {
  /// Creates a [RigOpenDeviceTool].
  RigOpenDeviceTool({required this._rigs});

  final RigPort _rigs;

  @override
  String get name => 'rig_open_device';

  @override
  String get description =>
      "Opens this space's Android device (\"mobile\", the host's attached "
      'emulator) or a disposable iOS Simulator ("ios", on a Mac server), or '
      'returns the one already open, for mobile_use and ios_use. A device '
      "runs on the server's own machine with its network, not in an "
      'enclosure. Nothing closes to make room: when the host has no memory '
      'left the call fails and names the idle machines of this space that '
      'rig_close would free.';

  @override
  String get resultNote =>
      'JSON {rig_id, surface, phase, detail?, reused: boolean}.';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.enclosureControl,
    ActionClass.networkEgress,
    ActionClass.processSpawn,
    ActionClass.hostExecution,
  };

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'surface': {
        'type': 'string',
        'enum': ['mobile', 'ios'],
        'description':
            'mobile: the Android device, for mobile_use. ios: an iOS '
            'Simulator, for ios_use.',
      },
    },
    'required': ['workspace_id', 'surface'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final surface = switch (rigOptString(arguments, 'surface')) {
      'mobile' => RigSurface.mobile,
      'ios' => RigSurface.ios,
      _ => null,
    };
    if (surface == null) {
      return CallResult.error(
        'Missing or invalid argument: surface (expected mobile or ios). An '
        'enclosed machine opens with rig_open.',
      );
    }
    final (:rig, :reused, :refusal) = await rigOpenOutcome(
      _rigs,
      call,
      spec: agentRigSpec(call, surface: surface),
    );
    if (rig == null) {
      return refusal!;
    }
    return CallResult.success(
      jsonEncode({
        'rig_id': rig.id,
        'surface': rig.surface.wire,
        'phase': rig.status.phase.wire,
        if (rig.status.detail != null) 'detail': rig.status.detail,
        'reused': reused,
      }),
    );
  }
}
