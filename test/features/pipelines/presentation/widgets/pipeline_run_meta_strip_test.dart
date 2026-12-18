import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_run_attempts.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_meta_strip.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

final _definition = PipelineDefinition(
  pipelineId: 'pr_review',
  workspaceId: 'ws-1',
  name: 'PR review',
  steps: [
    PipelineStepDefinition(
      id: 'trigger',
      kind: StepKind.trigger,
      bodyKey: 'pipeline.trigger',
      config: const PipelineNodeConfig(label: 'Trigger'),
    ),
    PipelineStepDefinition(
      id: 'review',
      kind: StepKind.listen,
      bodyKey: 'review',
      config: const PipelineNodeConfig(label: 'Engineer review'),
    ),
  ],
);

/// Attempt 1 failed five hours ago; attempt 2 is running.
PipelineRun _run() {
  final now = DateTime.now();
  return PipelineRun(
    id: 'run-1',
    pipelineId: 'pr_review',
    workspaceId: 'ws-1',
    status: PipelineRunStatus.running,
    startedAt: now.subtract(const Duration(hours: 5)),
    attemptStartedAt: now.subtract(const Duration(minutes: 3)),
    attemptCount: 2,
    activeMs: const Duration(minutes: 16).inMilliseconds,
    lastResumedAt: now.subtract(const Duration(minutes: 3)),
    priorAttempts: [
      PipelineRunAttempt(
        status: PipelineRunStatus.failed,
        startedAt: now.subtract(const Duration(hours: 5)),
        finishedAt: now.subtract(const Duration(hours: 4, minutes: 46)),
        activeMs: const Duration(minutes: 14).inMilliseconds,
        errorMessage: 'review failed',
      ),
    ],
  );
}

Widget _strip(PipelineRun run, {bool earlier = false, TextDirection? dir}) {
  final viewed = earlier
      ? pipelineRunAttemptEntries(run, DateTime.now()).first
      : null;
  return testWrap(
    Builder(
      builder: (context) => PipelineRunMetaStrip(
        run: run,
        definition: _definition,
        stepRuns: [
          PipelineStepRun(
            id: 'sr-review',
            pipelineRunId: 'run-1',
            stepId: 'review',
            status: earlier
                ? PipelineStepStatus.failed
                : PipelineStepStatus.running,
            startedAt: run.startedAt,
          ),
        ],
        tokens: context.designSystem ?? DesignSystemTokens.light(),
        l10n: AppLocalizations.of(context),
        failedStepLabel: earlier ? 'Engineer review' : null,
        failedReason: earlier ? viewed!.errorMessage : null,
        viewedAttempt: viewed,
        onRetry: () {},
        onDelete: () {},
      ),
    ),
    textDirection: dir,
  );
}

String _meta(WidgetTester tester) => tester
    .widgetList<Text>(find.byType(Text))
    .map((t) => t.data ?? '')
    .firstWhere((s) => s.startsWith(' · '));

void main() {
  group('PipelineRunMetaStrip', () {
    testWidgets('reports the attempt the run is on', (tester) async {
      await tester.pumpWidget(_strip(_run()));
      await tester.pumpAndSettle();

      expect(find.text('Rerun 3 min ago'), findsOneWidget);
      expect(_meta(tester), contains('Attempt 2'));
      expect(_meta(tester), contains('first started 5 hours ago'));
      expect(find.text('Latest attempt'), findsNothing);
    });

    testWidgets('an earlier attempt reports itself, not the run', (
      tester,
    ) async {
      await tester.pumpWidget(_strip(_run(), earlier: true));
      await tester.pumpAndSettle();

      // Its own start, its own active time, how it ended.
      expect(find.text('5 hours ago'), findsOneWidget);
      expect(_meta(tester), startsWith(' · 14m 0s · Failed'));
      expect(_meta(tester), contains('Attempt 1 of 2'));
      expect(_meta(tester), isNot(contains('first started')));
      expect(find.textContaining('Engineer review'), findsOneWidget);
      expect(find.text('review failed'), findsOneWidget);
      // A retry would re-open the newest attempt, not this one.
      expect(find.text('Retry'), findsNothing);
      expect(find.text('Latest attempt'), findsOneWidget);
    });

    testWidgets('an earlier attempt lays out under RTL', (tester) async {
      await tester.pumpWidget(
        _strip(_run(), earlier: true, dir: TextDirection.rtl),
      );
      await tester.pumpAndSettle();

      expect(find.text('Latest attempt'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
