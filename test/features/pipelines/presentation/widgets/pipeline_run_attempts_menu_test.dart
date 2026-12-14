import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_attempts_menu.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/test_wrap.dart';

PipelineRun _run({int attempts = 3}) {
  final now = DateTime.now();
  return PipelineRun(
    id: 'run-1',
    templateId: 'pr_review',
    workspaceId: 'ws-1',
    status: PipelineRunStatus.running,
    startedAt: now.subtract(const Duration(hours: 5)),
    attemptStartedAt: attempts == 1
        ? null
        : now.subtract(const Duration(minutes: 2)),
    attemptCount: attempts,
    activeMs: const Duration(minutes: 20).inMilliseconds,
    priorAttempts: [
      if (attempts > 1)
        PipelineRunAttempt(
          status: PipelineRunStatus.failed,
          startedAt: now.subtract(const Duration(hours: 5)),
          finishedAt: now.subtract(const Duration(hours: 4, minutes: 46)),
          activeMs: const Duration(minutes: 14).inMilliseconds,
          errorMessage: 'boom',
        ),
      if (attempts > 2)
        // Still open when the server restarted underneath it.
        PipelineRunAttempt(
          status: PipelineRunStatus.running,
          startedAt: now.subtract(const Duration(hours: 2)),
          activeMs: const Duration(minutes: 6).inMilliseconds,
        ),
    ],
  );
}

GoRouter _router(PipelineRun run, {int? viewed, TextDirection? direction}) {
  Widget page(Widget child) => direction == null
      ? child
      : Directionality(textDirection: direction, child: child);
  return GoRouter(
    initialLocation: '/menu',
    routes: [
      GoRoute(
        path: '/menu',
        builder: (_, _) => page(
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: PipelineRunAttemptsMenu(run: run, viewedNumber: viewed),
          ),
        ),
      ),
      GoRoute(
        path: '/workspaces/:ws/pipelines/:runId',
        builder: (_, state) =>
            Text('opened attempt=${state.uri.queryParameters['attempt']}'),
      ),
    ],
  );
}

void main() {
  group('PipelineRunAttemptsMenu', () {
    testWidgets('lists the attempts of this run, newest first', (tester) async {
      await tester.pumpWidget(testRouterWrap(_router(_run())));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CcTooltip));
      await tester.pumpAndSettle();

      final labels = tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data ?? '')
          .where((s) => s.contains(' · '))
          .toList();
      expect(labels, hasLength(3));
      expect(labels[0], startsWith('Attempt 3 · Running · 2 min ago'));
      // An attempt replaced before it settled is not "running".
      expect(labels[1], 'Attempt 2 · Interrupted · 2 hours ago · 6m 0s');
      expect(labels[2], 'Attempt 1 · Failed · 5 hours ago · 14m 0s');
    });

    testWidgets('an earlier attempt opens the page on that attempt', (
      tester,
    ) async {
      await tester.pumpWidget(testRouterWrap(_router(_run())));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CcTooltip));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Attempt 1 · Failed'));
      await tester.pumpAndSettle();

      expect(find.text('opened attempt=1'), findsOneWidget);
    });

    testWidgets('the newest attempt opens the run as it is', (tester) async {
      await tester.pumpWidget(testRouterWrap(_router(_run(), viewed: 1)));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CcTooltip));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Attempt 3 · Running'));
      await tester.pumpAndSettle();

      expect(find.text('opened attempt=null'), findsOneWidget);
    });

    testWidgets('draws nothing for a run on its first attempt', (tester) async {
      await tester.pumpWidget(testRouterWrap(_router(_run(attempts: 1))));
      await tester.pumpAndSettle();

      expect(find.byType(CcTooltip), findsNothing);
      expect(find.byType(CcMenu), findsNothing);
    });

    testWidgets('opens under RTL', (tester) async {
      await tester.pumpWidget(
        testRouterWrap(_router(_run(), direction: TextDirection.rtl)),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CcTooltip));
      await tester.pumpAndSettle();

      expect(find.textContaining('Attempt 1 · Failed'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
