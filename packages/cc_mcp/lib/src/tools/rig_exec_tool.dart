import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_exec.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// The argv a call names, or null when it is not a list of strings.
List<String>? _argvOf(Map<String, dynamic> arguments) {
  final raw = arguments['argv'];
  if (raw is! List || raw.any((e) => e is! String)) {
    return null;
  }
  return raw.cast<String>();
}

/// `rig_exec` — run a program inside an agent's own Linux machine.
class RigExecTool extends RigRunTool {
  /// Creates a [RigExecTool].
  RigExecTool({required this._rigs});

  final RigPort _rigs;

  @override
  String get name => 'rig_exec';

  @override
  String get description =>
      'Runs a program inside a Linux machine this space opened for an agent '
      '(a terminal or a desktop opened with rig_open) and returns its exit '
      'code, stdout and stderr. argv is the program and its arguments, run '
      'as given with no shell: name one (["sh", "-c", "..."]) for pipes or '
      'globs. Each stream comes back cut at 64 KiB; the call is killed at '
      'timeout_seconds (120 by default, 600 at most). It runs in the '
      "machine, never on the server; a person's terminal, a browser, a "
      'device and an app window do not run programs.';

  @override
  String get resultNote =>
      'JSON {rig_id, exit_code: number | null, timed_out: boolean, stdout: '
      'string, stdout_truncated: boolean, stderr: string, stderr_truncated: '
      'boolean}; each stream is cut at 64 KiB.';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.enclosureControl,
    ActionClass.processSpawn,
    ActionClass.packageInstall,
    ActionClass.networkEgress,
  };

  /// The argv, as its JSON list.
  @override
  String? executedContent(Map<String, dynamic> arguments) {
    final argv = _argvOf(arguments);
    return argv == null || argv.isEmpty ? null : jsonEncode(argv);
  }

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'rig_id': {
        'type': 'string',
        'description': 'The machine to run in (rig_open answers its id).',
      },
      'argv': {
        'type': 'array',
        'items': {'type': 'string'},
        'minItems': 1,
        'maxItems': kRigExecMaxArgs,
        'description': 'The program and its arguments.',
      },
      'timeout_seconds': {
        'type': 'integer',
        'minimum': 1,
        'maximum': kRigExecMaxTimeout.inSeconds,
        'description':
            'When to kill it. Defaults to '
            '${kRigExecDefaultTimeout.inSeconds}.',
      },
    },
    'required': ['workspace_id', 'rig_id', 'argv'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final argv = _argvOf(arguments);
    if (argv == null) {
      return CallResult.error(
        'Missing or invalid argument: argv (expected a list of strings)',
      );
    }
    final argvError = rigExecArgvError(argv);
    if (argvError != null) {
      return CallResult.error('Invalid argument: $argvError');
    }
    final seconds = rigOptInt(arguments, 'timeout_seconds');
    if (seconds != null &&
        (seconds < 1 || seconds > kRigExecMaxTimeout.inSeconds)) {
      return CallResult.error(
        'Invalid argument: timeout_seconds (expected 1 to '
        '${kRigExecMaxTimeout.inSeconds})',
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
    final result = await _rigs.exec(
      workspaceId: call.workspaceId,
      rigId: rig.id,
      argv: argv,
      actor: call.actor,
      timeout: seconds == null
          ? kRigExecDefaultTimeout
          : Duration(seconds: seconds),
    );
    if (result.isRefused) {
      return CallResult.error(result.refusal!);
    }
    return CallResult.success(
      jsonEncode({
        'rig_id': rig.id,
        'exit_code': result.exitCode,
        'timed_out': result.timedOut,
        'stdout': result.stdout,
        'stdout_truncated': result.stdoutTruncated,
        'stderr': result.stderr,
        'stderr_truncated': result.stderrTruncated,
      }),
    );
  }
}
