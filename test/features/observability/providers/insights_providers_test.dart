import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/features/observability/domain/observability_metrics.dart';
import 'package:control_center/features/observability/providers/insights_providers.dart';
import 'package:flutter_test/flutter_test.dart';

AgentRunLog _run({
  required String id,
  String conversationId = 'c',
  required DateTime startedAt,
  RunStatus status = RunStatus.completed,
  String? modelId,
  String? adapter,
  AgentRunRole role = AgentRunRole.main,
  RunCost? cost,
}) {
  return AgentRunLog(
    id: id,
    conversationId: conversationId,
    startedAt: startedAt,
    status: status,
    modelId: modelId,
    adapter: adapter,
    role: role,
    cost: cost,
  );
}

void main() {
  final now = DateTime(2026, 7, 28, 15, 30);

  group('obsRangeStart', () {
    test('subtracts the window; all time is unbounded', () {
      expect(
        obsRangeStart(ObsTimeRange.last24h, now),
        now.subtract(const Duration(hours: 24)),
      );
      expect(
        obsRangeStart(ObsTimeRange.last7d, now),
        now.subtract(const Duration(days: 7)),
      );
      expect(
        obsRangeStart(ObsTimeRange.last30d, now),
        now.subtract(const Duration(days: 30)),
      );
      expect(obsRangeStart(ObsTimeRange.all, now), isNull);
    });
  });

  group('filterRunLogs', () {
    test('a run exactly at the range boundary is included', () {
      final start = now.subtract(const Duration(hours: 24));
      final boundary = _run(id: 'r1', conversationId: 'a', startedAt: start);
      final inside = _run(
        id: 'r2',
        startedAt: start.add(const Duration(seconds: 1)),
      );
      final outside = _run(
        id: 'r3',
        startedAt: start.subtract(const Duration(seconds: 1)),
      );
      final result = filterRunLogs(
        [boundary, inside, outside],
        start: start,
        filters: const ObsRunFilters(),
      );
      expect(result.map((r) => r.id), ['r1', 'r2']);
    });

    test('null start and empty filters pass every run', () {
      final runs = [
        _run(id: 'r1', conversationId: 'a', startedAt: DateTime(2020)),
        _run(id: 'r2', conversationId: 'b', startedAt: now),
      ];
      final result = filterRunLogs(
        runs,
        start: null,
        filters: const ObsRunFilters(),
      );
      expect(result, hasLength(2));
    });

    test('two selected conversations OR together', () {
      final runs = [
        _run(id: 'r1', conversationId: 'a', startedAt: now),
        _run(id: 'r2', conversationId: 'b', startedAt: now),
        _run(id: 'r3', conversationId: 'c', startedAt: now),
      ];
      final result = filterRunLogs(
        runs,
        filters: const ObsRunFilters(conversationIds: {'a', 'b'}),
      );
      expect(result.map((r) => r.id), ['r1', 'r2']);
    });

    test('conversation AND status across categories', () {
      final runs = [
        _run(id: 'r1', conversationId: 'a', startedAt: now),
        _run(id: 'r2', conversationId: 'a', startedAt: now, status: RunStatus.error),
        _run(id: 'r3', conversationId: 'b', startedAt: now, status: RunStatus.error),
      ];
      final result = filterRunLogs(
        runs,
        filters: const ObsRunFilters(
          conversationIds: {'a'},
          statuses: {RunStatus.error},
        ),
      );
      expect(result.map((r) => r.id), ['r2']);
    });

    test('model key falls back to adapter then empty string', () {
      final runs = [
        _run(id: 'r1', conversationId: 'a', startedAt: now, modelId: 'opus'),
        _run(id: 'r2', conversationId: 'a', startedAt: now, adapter: 'claude'),
        _run(id: 'r3', conversationId: 'a', startedAt: now),
      ];
      expect(
        filterRunLogs(
          runs,
          filters: const ObsRunFilters(modelKeys: {'opus'}),
        ).map((r) => r.id),
        ['r1'],
      );
      expect(
        filterRunLogs(
          runs,
          filters: const ObsRunFilters(modelKeys: {'claude'}),
        ).map((r) => r.id),
        ['r2'],
      );
      expect(
        filterRunLogs(
          runs,
          filters: const ObsRunFilters(modelKeys: {''}),
        ).map((r) => r.id),
        ['r3'],
      );
    });

    test('role facet narrows runs', () {
      final runs = [
        _run(id: 'r1', conversationId: 'a', startedAt: now),
        _run(
          id: 'r2',
          startedAt: now,
          role: AgentRunRole.sub,
        ),
      ];
      final result = filterRunLogs(
        runs,
        filters: const ObsRunFilters(roles: {AgentRunRole.sub}),
      );
      expect(result.map((r) => r.id), ['r2']);
    });
  });

  group('foldToWeekly', () {
    test('floors to Monday and sums every field', () {
      // 2026-07-27 is a Monday; 2026-07-29 a Wednesday of the same week.
      final monday = DateTime(2026, 7, 27);
      final wednesday = DateTime(2026, 7, 29);
      final nextWeek = DateTime(2026, 8, 3);
      final folded = foldToWeekly([
        TimeBucket(
          bucketStart: monday,
          runs: 2,
          errors: 1,
          tokens: 100,
          costMicros: 500000,
        ),
        TimeBucket(
          bucketStart: wednesday,
          runs: 3,
          errors: 0,
          tokens: 200,
          costMicros: 700000,
        ),
        TimeBucket(
          bucketStart: nextWeek,
          runs: 1,
          errors: 1,
          tokens: 50,
          costMicros: 100000,
        ),
      ]);
      expect(folded, hasLength(2));
      expect(folded[0].bucketStart, DateTime(2026, 7, 27));
      expect(folded[0].runs, 5);
      expect(folded[0].errors, 1);
      expect(folded[0].tokens, 300);
      expect(folded[0].costMicros, 1200000);
      expect(folded[1].bucketStart, DateTime(2026, 8, 3));
      expect(folded[1].runs, 1);
    });
  });

  group('bucketizeSeries', () {
    const calc = ObservabilityMetricsCalculator();

    test('last 24h buckets hourly, padded to 24 slots', () {
      final result = bucketizeSeries(
        [_run(id: 'r1', conversationId: 'a', startedAt: now)],
        ObsTimeRange.last24h,
        calc,
        now: now,
      );
      expect(result.kind, ObsBucketKind.hour);
      expect(result.buckets, hasLength(24));
      expect(result.buckets.first.bucketStart, DateTime(2026, 7, 27, 16));
      expect(result.buckets.last.bucketStart, DateTime(2026, 7, 28, 15));
      expect(result.buckets.last.runs, 1);
      // The empty hours are present and zeroed, not absent.
      expect(result.buckets.first.runs, 0);
    });

    test('last 7d buckets daily, padded to 7 slots', () {
      final result = bucketizeSeries(
        [_run(id: 'r1', conversationId: 'a', startedAt: now)],
        ObsTimeRange.last7d,
        calc,
        now: now,
      );
      expect(result.kind, ObsBucketKind.day);
      expect(result.buckets, hasLength(7));
      expect(result.buckets.first.bucketStart, DateTime(2026, 7, 22));
      expect(result.buckets.last.bucketStart, DateTime(2026, 7, 28));
      expect(result.buckets.map((b) => b.runs), [0, 0, 0, 0, 0, 0, 1]);
    });

    test('last 30d buckets daily, padded to 30 slots', () {
      final result = bucketizeSeries(
        [_run(id: 'r1', conversationId: 'a', startedAt: now)],
        ObsTimeRange.last30d,
        calc,
        now: now,
      );
      expect(result.kind, ObsBucketKind.day);
      expect(result.buckets, hasLength(30));
      expect(result.buckets.first.bucketStart, DateTime(2026, 6, 29));
    });

    test('a run older than the nominal window is never dropped', () {
      // The 7d filter admits runs back to `now - 7d`, which floors to an
      // eighth calendar day; padding must widen to it rather than cut it.
      final result = bucketizeSeries(
        [
          _run(
            id: 'r1',
            startedAt: now.subtract(const Duration(days: 7)),
          ),
        ],
        ObsTimeRange.last7d,
        calc,
        now: now,
      );
      expect(result.buckets, hasLength(8));
      expect(result.buckets.first.bucketStart, DateTime(2026, 7, 21));
      expect(result.buckets.first.runs, 1);
    });

    test('gaps between two active days are zero-filled', () {
      final result = bucketizeSeries(
        [
          _run(
            id: 'r1',
            startedAt: now.subtract(const Duration(days: 3)),
            cost: const RunCost(costMicros: 1000000),
          ),
          _run(id: 'r2', conversationId: 'a', startedAt: now),
        ],
        ObsTimeRange.last7d,
        calc,
        now: now,
      );
      expect(result.buckets, hasLength(7));
      expect(result.buckets.map((b) => b.runs), [0, 0, 0, 1, 0, 0, 1]);
      expect(result.buckets.map((b) => b.costMicros), [
        0,
        0,
        0,
        1000000,
        0,
        0,
        0,
      ]);
    });

    test('all time folds to weekly beyond 62 days, preserving totals', () {
      // 90 consecutive days of one run each, starting on a Monday.
      final start = DateTime(2026, 4, 27); // a Monday
      final runs = [
        for (var i = 0; i < 90; i++)
          _run(
            id: 'r$i',
            startedAt: start.add(Duration(days: i, hours: 12)),
            cost: const RunCost(costMicros: 100000, outputTokens: 100),
          ),
      ];
      final result = bucketizeSeries(runs, ObsTimeRange.all, calc, now: now);
      expect(result.kind, ObsBucketKind.week);
      expect(result.buckets.length, closeTo(13, 1));
      expect(
        result.buckets.fold<int>(0, (sum, b) => sum + b.costMicros),
        9000000,
      );
      expect(result.buckets.fold<int>(0, (sum, b) => sum + b.runs), 90);
    });

    test('all time with a short history stays daily', () {
      final runs = [
        for (var i = 0; i < 10; i++)
          _run(
            id: 'r$i',
            startedAt: now.subtract(Duration(days: i)),
          ),
      ];
      final result = bucketizeSeries(runs, ObsTimeRange.all, calc, now: now);
      expect(result.kind, ObsBucketKind.day);
      expect(result.buckets, hasLength(10));
    });
  });

  group('obsModelKey and obsConversationLabels', () {
    test('a model key is lane and model', () {
      expect(
        obsModelKey(
          _run(id: 'r', startedAt: now, adapter: 'claude', modelId: 'opus'),
        ),
        'claude/opus',
      );
    });

    test('a repeated space name gains a short conversation id', () {
      final runs = [
        _run(id: 'r1', startedAt: now, conversationId: 'conv-aaaaaaaa'),
        _run(id: 'r2', startedAt: now, conversationId: 'conv-bbbbbbbb'),
      ];
      final labels = obsConversationLabels(runs, const {});
      expect(labels['conv-aaaaaaaa'], '— · conv-a');
      expect(labels['conv-bbbbbbbb'], '— · conv-b');
    });
  });

  group('ObsRunFilters', () {
    test('equality is set-based, not order-based', () {
      const a = ObsRunFilters(conversationIds: {'x', 'y'});
      final b = const ObsRunFilters(
        conversationIds: {'x'},
      ).copyWith(conversationIds: {'y', 'x'});
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('isEmpty only when every facet is empty', () {
      expect(const ObsRunFilters().isEmpty, isTrue);
      expect(const ObsRunFilters(conversationIds: {'a'}).isEmpty, isFalse);
      expect(const ObsRunFilters(statuses: {RunStatus.error}).isEmpty, isFalse);
    });
  });
}
