import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_reader.dart';
import 'package:control_center/features/pipelines/providers/pipeline_run_agent_logs.dart';
import 'package:flutter_test/flutter_test.dart';

/// A reader whose stored rows and unfinished-runs stream the test drives.
class _Reader implements AgentRunLogReader {
  List<AgentRunLog> stored = [];
  final live = StreamController<List<AgentRunLog>>.broadcast();
  int reads = 0;
  Object? readError;

  @override
  Future<List<AgentRunLog>> forPipelineRun(
    String workspaceId,
    String pipelineRunId,
  ) async {
    reads++;
    if (readError case final error?) {
      throw error;
    }
    return [
      for (final l in stored)
        if (l.pipelineRunId == pipelineRunId) l,
    ];
  }

  @override
  Stream<List<AgentRunLog>> watchNonTerminalForWorkspace(String workspaceId) =>
      live.stream;

  Future<void> close() => live.close();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AgentRunLog _log(
  String id, {
  RunStatus status = RunStatus.running,
  String pipelineRunId = 'run-1',
  String? summary,
}) => AgentRunLog(
  id: id,
  workspaceId: 'ws1',
  agentId: 'agent-1',
  startedAt: DateTime(2026, 6, 1, 10),
  completedAt: status == RunStatus.completed
      ? DateTime(2026, 6, 1, 10, 1)
      : null,
  status: status,
  summary: summary,
  pipelineRunId: pipelineRunId,
  pipelineStepId: 'build',
);

void main() {
  late _Reader reader;
  late List<List<AgentRunLog>> frames;
  late StreamSubscription<List<AgentRunLog>> sub;

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  void listen({Stream<Object?> stepChanges = const Stream.empty()}) {
    frames = [];
    sub = watchPipelineRunAgentLogs(
      reader: reader,
      workspaceId: 'ws1',
      pipelineRunId: 'run-1',
      stepChanges: stepChanges,
    ).listen(frames.add);
  }

  setUp(() => reader = _Reader());
  tearDown(() async {
    await sub.cancel();
    await reader.close();
  });

  test('a run dispatched after the first read appears', () async {
    listen();
    await settle();
    expect(frames.last, isEmpty);

    // The step's agent run is written after the panel already read the logs.
    reader.stored = [_log('a')];
    reader.live.add([_log('a')]);
    await settle();

    expect(frames.last.map((l) => l.id), ['a']);
  });

  test('a finished run is re-read with its terminal state', () async {
    reader.stored = [_log('a')];
    listen();
    reader.live.add([_log('a')]);
    await settle();
    expect(frames.last.single.status, RunStatus.running);

    reader.stored = [_log('a', status: RunStatus.completed)];
    reader.live.add(const []);
    await settle();

    expect(frames.last.single.status, RunStatus.completed);
  });

  test('an unfinished run follows the live row without a re-read', () async {
    reader.stored = [_log('a')];
    listen();
    reader.live.add([_log('a')]);
    await settle();
    final reads = reader.reads;

    reader.live.add([_log('a', summary: 'reading the diff')]);
    await settle();

    expect(frames.last.single.summary, 'reading the diff');
    expect(reader.reads, reads);
  });

  test("another pipeline run's runs are left out", () async {
    listen();
    await settle();
    final reads = reader.reads;

    reader.live.add([_log('other', pipelineRunId: 'run-2')]);
    await settle();

    expect(frames.last, isEmpty);
    expect(reader.reads, reads);
  });

  test('a step change re-reads', () async {
    final steps = StreamController<Object?>();
    addTearDown(steps.close);
    listen(stepChanges: steps.stream);
    await settle();

    reader.stored = [_log('a', status: RunStatus.completed)];
    steps.add('build:completed');
    await settle();

    expect(frames.last.map((l) => l.id), ['a']);
  });

  test('a failed re-read keeps the last good list', () async {
    reader.stored = [_log('a')];
    final errors = <Object>[];
    frames = [];
    sub = watchPipelineRunAgentLogs(
      reader: reader,
      workspaceId: 'ws1',
      pipelineRunId: 'run-1',
    ).listen(frames.add, onError: errors.add);
    reader.live.add([_log('a')]);
    await settle();

    reader.readError = StateError('offline');
    reader.live.add(const []);
    await settle();

    expect(errors, isEmpty);
    expect(frames.last.map((l) => l.id), ['a']);
  });
}
