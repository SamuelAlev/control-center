import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/telemetry/telemetry.dart';
import 'package:cc_server_core/src/telemetry/server_analytics.dart';
import 'package:test/test.dart';

void main() {
  late DomainEventBus bus;
  late _RunLogs runLogs;
  late List<AnalyticsEnvelope> recorded;
  late ServerAnalytics analytics;

  setUp(() async {
    bus = DomainEventBus();
    runLogs = _RunLogs();
    recorded = [];
    analytics = ServerAnalytics(
      eventBus: bus,
      config: _Config(),
      runLogs: runLogs,
      pipelineRuns: _PipelineRuns(),
      sinkFactory: (_, _) => _Sink(recorded),
      isDemo: false,
      log: (_) {},
      environment: const {},
      collectionAllowed: true,
    )..start();
    await _settle();
  });

  List<Map<String, Object>> runEvents() => [
    for (final e in recorded)
      if (e.name == 'agent_run_completed') e.properties,
  ];

  AgentRunLog row(RunStatus status) => AgentRunLog(
    id: 'run-1',
    workspaceId: 'ws-1',
    startedAt: DateTime.utc(2026, 1, 1),
    completedAt: status == RunStatus.running
        ? null
        : DateTime.utc(2026, 1, 1, 0, 1),
    status: status,
  );

  /// A run's real end: the process finishes (AgentRunCompleted) before the
  /// terminal row is written, and the settlement follows that write.
  Future<void> endRun(RunStatus terminal, RunEndReason endReason) async {
    runLogs.rows['run-1'] = row(RunStatus.running);
    bus.publish(
      AgentRunCompleted(
        workspaceId: 'ws-1',
        conversationId: null,
        role: RunRole.agent,
        runId: 'run-1',
        occurredAt: DateTime.utc(2026, 1, 1, 0, 1),
      ),
    );
    await _settle();
    runLogs.rows['run-1'] = row(terminal);
    bus.publish(
      AgentRunSettled(
        workspaceId: 'ws-1',
        spaceId: null,
        conversationId: null,
        role: RunRole.agent,
        runId: 'run-1',
        status: terminal,
        endReason: endReason,
        costMicros: 0,
        limitResetsAt: null,
        wakeIds: const [],
        requestedByUserId: null,
        wakeReason: null,
        occurredAt: DateTime.utc(2026, 1, 1, 0, 1),
      ),
    );
    await _settle();
  }

  test('a finished run reports its terminal status once', () async {
    await endRun(RunStatus.completed, RunEndReason.completed);

    expect(runEvents(), hasLength(1));
    expect(runEvents().single['status'], 'completed');
    expect(runEvents().single['duration_ms'], 60000);
  });

  test('a failed run reports the error status', () async {
    await endRun(RunStatus.error, RunEndReason.error);

    expect(runEvents(), hasLength(1));
    expect(runEvents().single['status'], 'error');
  });

  test('a run the server stopped is not reported as an error', () async {
    await endRun(RunStatus.error, RunEndReason.serverStopped);

    expect(runEvents(), hasLength(1));
    expect(runEvents().single.containsKey('status'), isFalse);
  });

  tearDown(() => analytics.dispose());
}

Future<void> _settle() async {
  for (var i = 0; i < 6; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

class _Config implements TelemetryConfigRepository {
  @override
  Stream<TelemetryConfig> watch() => Stream.value(
    TelemetryConfig(
      usageAnalyticsEnabled: true,
      installId: 'install-1',
      pseudonymSalt: 'salt-salt-salt-salt',
    ),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RunLogs implements AgentRunLogRepository {
  final rows = <String, AgentRunLog>{};

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async => rows[id];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PipelineRuns implements PipelineRunRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sink implements AnalyticsSink {
  _Sink(this._recorded);

  final List<AnalyticsEnvelope> _recorded;

  @override
  void record(AnalyticsEnvelope envelope) => _recorded.add(envelope);

  @override
  Future<void> flush() async {}

  @override
  Future<void> close({bool flush = true}) async {}
}
