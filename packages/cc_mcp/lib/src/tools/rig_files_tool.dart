import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_file_transfer.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/cc_infra.dart'
    show RigRunFiles, RigRunWorkdir, kRigPulledFilesFolder, kRigRunFileMaxBytes;
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// The largest pulled image also shown inline.
const int _inlineImageMaxBytes = 4 * 1024 * 1024;

/// `rig_files` — move a file between the run's working directory and one of
/// the space's machines.
class RigFilesTool extends RigRunTool {
  /// Creates a [RigFilesTool]. `workdirOf` finds the calling run's working
  /// directory: what a push reads from and where a pull lands.
  RigFilesTool({
    required this._rigs,
    required this._workdirOf,
    this._files = const RigRunFiles(),
  });

  final RigPort _rigs;
  final RigRunWorkdir _workdirOf;
  final RigRunFiles _files;

  @override
  String get name => 'rig_files';

  @override
  String get description =>
      "Moves one file between this run's working directory and one of the "
      "space's machines. push copies a file of the working directory into "
      "the machine's drop folder and answers where it landed; pull copies a "
      'file out of the machine into $kRigPulledFilesFolder/ in the working '
      'directory, never overwriting, and answers its path (an image also '
      'comes back to look at). Files are at most '
      '${kRigRunFileMaxBytes ~/ (1024 * 1024)} MB.';

  @override
  String get resultNote =>
      'JSON {rig_id, direction: "push", guest_paths: string[], summary} or '
      '{rig_id, direction: "pull", path, size_bytes, media_type?}; path is '
      'relative to the working directory.';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.enclosureControl};

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'rig_id': {'type': 'string', 'description': 'The machine.'},
      'direction': {
        'type': 'string',
        'enum': ['push', 'pull'],
        'description':
            'push: from the working directory into the machine. pull: out '
            'of the machine into the working directory.',
      },
      'path': {
        'type': 'string',
        'description':
            'push: the file, relative to the working directory. pull: the '
            "file's absolute path inside the machine.",
      },
    },
    'required': ['workspace_id', 'rig_id', 'direction', 'path'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final direction = rigOptString(arguments, 'direction');
    if (direction != 'push' && direction != 'pull') {
      return CallResult.error(
        'Missing or invalid argument: direction (expected push or pull)',
      );
    }
    final path = rigOptString(arguments, 'path');
    if (path == null) {
      return CallResult.error('Missing or invalid argument: path');
    }
    final (:rig, :refusal) = await drivableRigOf(
      _rigs,
      call,
      arguments['rig_id'],
    );
    if (rig == null) {
      return refusal!;
    }
    final agentId = call.agentId;
    final workdir = agentId == null
        ? null
        : _workdirOf(
            workspaceId: call.workspaceId,
            agentId: agentId,
            spaceId: call.spaceId,
            conversationId: call.conversationId,
          );
    if (workdir == null) {
      return CallResult.error(
        'The server knows no working directory for this run, so no file can '
        'move.',
      );
    }
    if (direction == 'push') {
      final read = await _files.readForPush(workdir: workdir, path: path);
      final payload = read.value;
      if (payload == null) {
        return CallResult.error(read.refusal!);
      }
      final dropped = await _rigs.dropFiles(
        workspaceId: call.workspaceId,
        rigId: rig.id,
        request: RigDropRequest(files: [payload]),
        actor: call.actor,
      );
      if (dropped.isError) {
        return CallResult.error(dropped.summary);
      }
      return CallResult.success(
        jsonEncode({
          'rig_id': rig.id,
          'direction': 'push',
          'guest_paths': [for (final f in dropped.files) f.guestPath],
          'summary': dropped.summary,
        }),
      );
    }
    final file = await _rigs.readFile(
      workspaceId: call.workspaceId,
      rigId: rig.id,
      guestPath: path,
      actor: call.actor,
    );
    if (file == null) {
      return CallResult.error(
        'Could not read $path out of the machine: it is not a readable '
        'regular file there, or the machine is not running.',
      );
    }
    final saved = await _files.savePulled(
      workdir: workdir,
      name: file.name,
      bytes: file.bytes,
    );
    final relative = saved.value;
    if (relative == null) {
      return CallResult.error(saved.refusal!);
    }
    final text = jsonEncode({
      'rig_id': rig.id,
      'direction': 'pull',
      'path': relative,
      'size_bytes': file.bytes.length,
      if (file.mediaType != null) 'media_type': file.mediaType,
    });
    final mediaType = file.mediaType;
    if (mediaType != null &&
        mediaType.startsWith('image/') &&
        file.bytes.length <= _inlineImageMaxBytes) {
      return CallResult.withImages(text, [
        (data: base64Encode(file.bytes), mimeType: mediaType),
      ]);
    }
    return CallResult.success(text);
  }
}
