import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/space_run_tools.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026);

AgentRunLog _run(
  String id, {
  String? person,
  RunRole role = RunRole.agent,
  String? modelId = 'sonnet',
}) => AgentRunLog(
  id: id,
  runRole: role,
  adapter: modelId == null ? null : 'claude',
  modelId: modelId,
  workspaceId: 'ws1',
  conversationId: 'c1',
  spaceId: 's1',
  startedAt: _t,
  status: RunStatus.running,
  requestedByUserId: person,
);

class _Runs implements RunControlPort {
  final calls = <String>[];
  final runs = <String, AgentRunLog>{'r1': _run('r1', person: 'bob')};
  bool pausable = true;

  @override
  Future<List<AgentRunLog>> activeRuns({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    if (spaceId != 's1') {
      throw const WorkspaceMismatchException('elsewhere');
    }
    return runs.values.toList();
  }

  @override
  Future<int> activeRunCount({
    required String workspaceId,
    required String spaceId,
  }) async => runs.length;

  @override
  Future<AgentRunLog> readableRun({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async =>
      (workspaceId == 'ws1' ? runs[runId] : null) ??
      (throw const WorkspaceMismatchException('elsewhere'));

  @override
  Future<void> stop({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async => calls.add('stop $runId as $userId');

  @override
  Future<bool> pause({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    calls.add('pause $runId');
    return pausable;
  }

  @override
  Future<bool> resume({
    required String workspaceId,
    required String userId,
    required String runId,
  }) async {
    calls.add('resume $runId');
    return true;
  }
}

const _alice = McpCallScope(
  workspaceId: 'ws1',
  runRole: RunRole.agent,
  conversationId: 'c-own',
  spaceId: 's-own',
  attested: true,
  runLogId: 'r-own',
  actingUserId: 'alice',
);
const _nobody = McpCallScope(
  workspaceId: 'ws1',
  runRole: RunRole.agent,
  attested: true,
  runLogId: 'r-own',
);

Future<CallResult> _call(
  McpTool tool,
  Map<String, dynamic> args, {
  McpCallScope scope = _alice,
}) => tool.callForRun({'workspace_id': 'ws1', ...args}, scope);

String _text(CallResult result) => result.content.first.text;
Map<String, dynamic> _json(CallResult result) {
  expect(result.isError, isFalse, reason: _text(result));
  return jsonDecode(_text(result)) as Map<String, dynamic>;
}

void main() {
  late _Runs runs;
  setUp(() => runs = _Runs());

  test(
    'classes: stopping and pausing change, resuming and messaging start',
    () {
      expect(StopRunTool(runs: runs).actionClasses, {
        ActionClass.controlPlaneWrite,
      });
      expect(PauseRunTool(runs: runs).actionClasses, {
        ActionClass.controlPlaneWrite,
      });
      expect(ResumeRunTool(runs: runs).actionClasses, {ActionClass.runStart});
      expect(ResumeRunTool(runs: runs).scriptCallable, isFalse);
      expect(ListRunsTool(runs: runs).actionClasses, isEmpty);
    },
  );

  test(
    'list_runs shows the runs of a readable space, never who asked',
    () async {
      final out = _json(
        await _call(ListRunsTool(runs: runs), {'space_id': 's1'}),
      );
      final run = (out['runs'] as List).single as Map;
      expect(run['run_id'], 'r1');
      expect(run['started_by_person'], isTrue);
      expect(jsonEncode(out), isNot(contains('bob')));
    },
  );

  test('list_runs filters by run role and by model', () async {
    runs.runs['r2'] = _run('r2', role: RunRole.checker, modelId: 'opus');
    Future<List<Object?>> ids(Map<String, dynamic> filter) async => [
      for (final run
          in _json(
                await _call(ListRunsTool(runs: runs), {
                  'space_id': 's1',
                  ...filter,
                }),
              )['runs']
              as List)
        (run as Map)['run_id'],
    ];
    expect(await ids({'run_role': 'agent'}), ['r1']);
    expect(await ids({'model': 'claude/opus'}), ['r2']);
    expect(
      await ids({'run_role': 'checker', 'model': 'claude/sonnet'}),
      isEmpty,
    );
    final bad = await _call(ListRunsTool(runs: runs), {
      'space_id': 's1',
      'model': 'opus',
    });
    expect(bad.isError, isTrue);
  });

  test('list_runs on an unreadable space reads as a missing one', () async {
    final result = await _call(ListRunsTool(runs: runs), {'space_id': 'x'});
    expect(_text(result), 'No space "x" in this workspace.');
  });

  test('stop, pause and resume act as the person', () async {
    _json(await _call(StopRunTool(runs: runs), {'run_id': 'r1'}));
    expect(
      _json(await _call(PauseRunTool(runs: runs), {'run_id': 'r1'}))['paused'],
      isTrue,
    );
    expect(
      _json(
        await _call(ResumeRunTool(runs: runs), {'run_id': 'r1'}),
      )['resumed'],
      isTrue,
    );
    expect(runs.calls, ['stop r1 as alice', 'pause r1', 'resume r1']);
  });

  test('a run that cannot pause says to stop it instead', () async {
    runs.pausable = false;
    final out = _json(await _call(PauseRunTool(runs: runs), {'run_id': 'r1'}));
    expect(out['paused'], isFalse);
    expect(out['note'], contains('stop_run'));
  });

  test('never the run that is calling', () async {
    runs.runs['r-own'] = _run('r-own');
    for (final tool in <McpTool>[
      StopRunTool(runs: runs),
      PauseRunTool(runs: runs),
      ResumeRunTool(runs: runs),
    ]) {
      expect((await _call(tool, {'run_id': 'r-own'})).isError, isTrue);
    }
    expect(runs.calls, isEmpty);
  });

  test(
    'an unknown or foreign run reads as missing; nobody is refused',
    () async {
      final missing = await _call(StopRunTool(runs: runs), {'run_id': 'nope'});
      expect(_text(missing), 'No run "nope" in this workspace.');
      final nobody = await _call(StopRunTool(runs: runs), {
        'run_id': 'r1',
      }, scope: _nobody);
      expect(_text(nobody), ActionGuardService.kRequesterRequiredReason);
      expect(runs.calls, isEmpty);
    },
  );

  test('the stop card names the run and what stopping means', () async {
    final card = await StopRunTool(
      runs: runs,
    ).describeForApproval({'workspace_id': 'ws1', 'run_id': 'r1'}, _alice);
    expect(card!.title, 'Stop the agent run on claude/sonnet?');
    expect(card.isDestructive, isTrue);
    expect(
      await StopRunTool(
        runs: runs,
      ).describeForApproval({'workspace_id': 'ws1', 'run_id': 'nope'}, _alice),
      isNull,
    );
  });

  // Mode is part of the port's surface the fakes stand in for.
  test(
    'modes parse by name',
    () => expect(Mode.values.asNameMap()['chat'], Mode.chat),
  );
}
