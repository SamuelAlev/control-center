import 'dart:async';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/computer_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/ios_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/mobile_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/window_action.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// The most frames one `rig_record` call takes.
const int kRigRecordMaxFrames = 20;

/// The longest one `rig_record` call records.
const Duration kRigRecordMaxSpan = Duration(seconds: 30);

/// The shortest gap between two frames.
const Duration kRigRecordMinInterval = Duration(milliseconds: 250);

/// `rig_record` — a short series of screenshots of one machine, to see
/// something change (an animation, a loading state, a transition).
class RigRecordTool extends RigRunTool {
  /// Creates a [RigRecordTool].
  RigRecordTool({required this._rigs});

  final RigPort _rigs;

  @override
  String get name => 'rig_record';

  @override
  String get description =>
      "Takes a series of screenshots of one of this space's machines at a "
      'fixed interval and returns them in order, to see something change '
      'over time: an animation, a spinner, a transition. At most '
      '$kRigRecordMaxFrames frames over at most '
      '${kRigRecordMaxSpan.inSeconds} seconds. It only looks: nothing is '
      'sent to the machine. A terminal machine has no screen.';

  @override
  String get resultNote =>
      'Text "rig <id>: N frames, every <ms> ms" followed by the frames as '
      'images, oldest first.';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.enclosureControl};

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'rig_id': {'type': 'string', 'description': 'The machine to record.'},
      'frames': {
        'type': 'integer',
        'minimum': 2,
        'maximum': kRigRecordMaxFrames,
        'description': 'How many screenshots. Defaults to 5.',
      },
      'interval_ms': {
        'type': 'integer',
        'minimum': kRigRecordMinInterval.inMilliseconds,
        'description':
            'Milliseconds between screenshots. Defaults to 1000. frames times '
            'interval_ms is at most ${kRigRecordMaxSpan.inMilliseconds}.',
      },
    },
    'required': ['workspace_id', 'rig_id'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final frames = rigOptInt(arguments, 'frames') ?? 5;
    if (frames < 2 || frames > kRigRecordMaxFrames) {
      return CallResult.error(
        'Invalid argument: frames (expected 2 to $kRigRecordMaxFrames)',
      );
    }
    final intervalMs = rigOptInt(arguments, 'interval_ms') ?? 1000;
    if (intervalMs < kRigRecordMinInterval.inMilliseconds ||
        frames * intervalMs > kRigRecordMaxSpan.inMilliseconds) {
      return CallResult.error(
        'Invalid argument: interval_ms (at least '
        '${kRigRecordMinInterval.inMilliseconds}, and frames times '
        'interval_ms at most ${kRigRecordMaxSpan.inMilliseconds})',
      );
    }
    final (:rig, :refusal) = await drivableRigOf(
      _rigs,
      call,
      arguments['rig_id'],
    );
    if (rig == null) {
      return refusal!;
    }
    final action = _screenshotFor(rig.surface, exec: rig.spec.isExec);
    if (action == null) {
      return CallResult.error(
        'Rig ${rig.id} has no screen to record: a terminal machine or an '
        'environment is worked with through rig_exec and its logs.',
      );
    }
    var stopped = false;
    abandoned?.then((_) => stopped = true).ignore();
    final images = <({String data, String mimeType})>[];
    final interval = Duration(milliseconds: intervalMs);
    for (var i = 0; i < frames && !stopped; i++) {
      if (i > 0) {
        await Future<void>.delayed(interval);
        if (stopped) {
          break;
        }
      }
      final shot = await _rigs.act(
        workspaceId: call.workspaceId,
        rigId: rig.id,
        action: action,
        actor: call.actor,
      );
      if (shot.isError || !shot.hasImage) {
        if (images.isEmpty) {
          return CallResult.error(
            shot.isError ? shot.text : 'Rig ${rig.id} returned no screenshot.',
          );
        }
        break;
      }
      images.add((
        data: shot.imageBase64!,
        mimeType: shot.imageMediaType ?? 'image/png',
      ));
    }
    return CallResult.withImages(
      'rig ${rig.id}: ${images.length} frames, every $intervalMs ms'
      '${images.length < frames ? ' (stopped early)' : ''}',
      images,
    );
  }

  static RigAction? _screenshotFor(RigSurface surface, {required bool exec}) {
    if (exec) {
      return null;
    }
    final parsed = switch (surface) {
      RigSurface.computer => const RigActionParsed(ComputerScreenshot()),
      RigSurface.browser => const RigActionParsed(BrowserScreenshot()),
      RigSurface.mobile => const RigActionParsed(MobileScreenshot()),
      RigSurface.ios => const RigActionParsed(IosScreenshot()),
      RigSurface.window => WindowAction.parse(const {'action': 'screenshot'}),
      RigSurface.environment => null,
    };
    return parsed is RigActionParsed ? parsed.action : null;
  }
}
