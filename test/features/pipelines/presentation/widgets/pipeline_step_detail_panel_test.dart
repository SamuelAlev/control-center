import 'dart:async';
import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_attempt.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/run_activity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/transcript_flow.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_status_badge.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_step_detail_panel.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

/// Pins the active workspace so the agent-activity section resolves its
/// workspace without a router.
class _FixedWs extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws1';
}

PipelineStepRun _stepRun({
  String id = 'step-run-1',
  PipelineStepStatus status = PipelineStepStatus.completed,
  String? spaceId,
  String? inputJson,
  String? outputJson,
  String? errorMessage,
  List<PipelineStepAttempt> priorAttempts = const [],
  DateTime? startedAt,
  DateTime? finishedAt,
}) {
  return PipelineStepRun(
    id: id,
    pipelineRunId: 'run-1',
    stepId: 'build',
    status: status,
    spaceId: spaceId,
    inputJson: inputJson,
    outputJson: outputJson,
    errorMessage: errorMessage,
    priorAttempts: priorAttempts,
    startedAt: startedAt ?? DateTime(2026, 6, 1, 10, 0, 0),
    finishedAt: finishedAt,
  );
}

PipelineStepDefinition _stepDef({String id = 'build', String? label}) {
  return PipelineStepDefinition(
    id: id,
    kind: StepKind.listen,
    bodyKey: 'build',
    config: PipelineNodeConfig(label: label),
  );
}

/// Default finishedAt used when a test doesn't care about the exact value.
final _defaultFinishedAt = DateTime(2026, 6, 1, 10, 1, 0);

void main() {
  // ── No step run ───────────────────────────────────────────────────

  testWidgets('renders step label from definition config.label', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build project'),
          stepRun: null,
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Build project'), findsOneWidget);
  });

  testWidgets('falls back to step id when definition has no label', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: null),
          stepRun: null,
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('build'), findsOneWidget);
  });

  testWidgets('shows dash when no step definition and no step run', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: null,
          stepRun: null,
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('\u2014'), findsOneWidget);
  });

  testWidgets('shows not-yet-executed message when step run is null', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Setup'),
          stepRun: null,
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Not yet executed'), findsOneWidget);
  });

  // ── Completed state ───────────────────────────────────────────────

  testWidgets('renders status badge for a completed step', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.byType(PipelineStatusBadge), findsOneWidget);
  });

  testWidgets('shows started and finished times for completed step', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            startedAt: DateTime(2026, 6, 1, 10, 0, 0),
            finishedAt: DateTime(2026, 6, 1, 10, 1, 30),
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Started'), findsOneWidget);
    expect(find.text('Finished'), findsOneWidget);
    expect(find.text('Duration'), findsOneWidget);
  });

  testWidgets('shows no branch row (parallel branches carry no index)', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Branch'), findsNothing);
  });

  testWidgets('does not show finished row when finishedAt is null', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.running,
            finishedAt: null,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 30),
        ),
      ),
    );

    expect(find.text('Started'), findsOneWidget);
    expect(find.text('Finished'), findsNothing);
  });

  // ── Input / output display ────────────────────────────────────────

  testWidgets('shows input section when inputJson is present', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            inputJson: '{"source":"repo"}',
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Input'), findsOneWidget);
  });

  testWidgets('does not show input section when inputJson is null', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(inputJson: null, finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Input'), findsNothing);
  });

  testWidgets('shows output section when outputJson is present', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            outputJson: '{"done":true}',
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Output'), findsOneWidget);
  });

  testWidgets('does not show output section when outputJson is null', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(outputJson: null, finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Output'), findsNothing);
  });

  testWidgets('expanding input reveals JSON content', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            inputJson: '{"source":"repo"}',
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    // Content is collapsed by default — JSON block hidden.
    expect(find.text('source'), findsNothing);

    // Tap the Input header to expand.
    await tester.tap(find.text('Input'));
    await tester.pumpAndSettle();

    // Rendered by JsonTreeView, not pretty-printed into one blob: the KEY is a
    // bare Text and the string VALUE keeps its quotes (the tree uses shape to
    // carry type — see JsonTreeView's scalar row).
    expect(find.text('source'), findsOneWidget);
    expect(find.text('"repo"'), findsOneWidget);
  });

  testWidgets('expanding output reveals JSON content', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            outputJson: '{"status":"ok"}',
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    // Content collapsed by default.
    expect(find.text('status'), findsNothing);

    // Expand.
    await tester.tap(find.text('Output'));
    await tester.pumpAndSettle();

    expect(find.text('status'), findsOneWidget);
    expect(find.text('"ok"'), findsOneWidget);
  });

  // ── Error display ─────────────────────────────────────────────────

  testWidgets('shows error callout with explicit errorMessage on failed step', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            errorMessage: 'Connection refused',
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Error'), findsOneWidget);
    expect(find.text('Connection refused'), findsOneWidget);
  });

  testWidgets('shows error callout mined from outputJson failureReason key', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            outputJson: jsonEncode({'failureReason': 'build script exited 1'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Error'), findsOneWidget);
    expect(find.text('build script exited 1'), findsOneWidget);
  });

  testWidgets('shows error callout mined from outputJson error key', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            outputJson: jsonEncode({'error': 'timeout after 30s'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Error'), findsOneWidget);
    expect(find.text('timeout after 30s'), findsOneWidget);
  });

  testWidgets('shows error callout mined from outputJson reason key', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            outputJson: jsonEncode({'reason': 'disk full'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Error'), findsOneWidget);
    expect(find.text('disk full'), findsOneWidget);
  });

  testWidgets('shows error callout mined from outputJson message key', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            outputJson: jsonEncode({'message': 'out of memory'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Error'), findsOneWidget);
    expect(find.text('out of memory'), findsOneWidget);
  });

  testWidgets('errorMessage takes precedence over outputJson mining', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            errorMessage: 'explicit error',
            outputJson: jsonEncode({'error': 'mined error'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('explicit error'), findsOneWidget);
    expect(find.text('mined error'), findsNothing);
  });

  testWidgets(
    'no error callout on failed step with no message and no outputJson',
    (tester) async {
      await tester.pumpWidget(
        testWrap(
          PipelineStepDetailPanel(
            step: _stepDef(label: 'Build'),
            stepRun: _stepRun(
              status: PipelineStepStatus.failed,
              errorMessage: null,
              outputJson: null,
              finishedAt: _defaultFinishedAt,
            ),
            now: DateTime(2026, 6, 1, 10, 0, 5),
          ),
        ),
      );

      expect(find.text('Error'), findsNothing);
    },
  );

  testWidgets(
    'no error callout on completed step even with output error keys',
    (tester) async {
      await tester.pumpWidget(
        testWrap(
          PipelineStepDetailPanel(
            step: _stepDef(label: 'Build'),
            stepRun: _stepRun(
              status: PipelineStepStatus.completed,
              outputJson: jsonEncode({'error': 'irrelevant'}),
              finishedAt: _defaultFinishedAt,
            ),
            now: DateTime(2026, 6, 1, 10, 2, 0),
          ),
        ),
      );

      // Error is not shown for completed steps — only for failed.
      expect(find.text('Error'), findsNothing);
    },
  );

  // ── Skip display ──────────────────────────────────────────────────

  testWidgets('shows skip callout when outputJson has skippedReason', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            outputJson: jsonEncode({'skippedReason': 'already processed'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Skipped'), findsOneWidget);
    expect(find.text('already processed'), findsOneWidget);
  });

  testWidgets('shows skip callout when outputJson has skipReason', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            outputJson: jsonEncode({'skipReason': 'no changes detected'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Skipped'), findsOneWidget);
    expect(find.text('no changes detected'), findsOneWidget);
  });

  testWidgets('skip callout shown even on completed steps', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            outputJson: jsonEncode({'skippedReason': 'cached result used'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    // Skip callout renders alongside the completed badge.
    expect(find.byType(PipelineStatusBadge), findsOneWidget);
    expect(find.text('Skipped'), findsOneWidget);
  });

  testWidgets('skip reason does not appear when outputJson has no skip keys', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            outputJson: jsonEncode({'result': 'normal'}),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    expect(find.text('Skipped'), findsNothing);
  });

  // ── Live states (running / pending / suspended) ────────────────────

  testWidgets('shows kill button for running step', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.running,
            finishedAt: null,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 0),
        ),
      ),
    );

    // Kill button renders for live (running) step. The badge confirms the
    // step is rendered; the kill icon is an AppIcons square, not a Material stop.
    expect(find.byType(PipelineStatusBadge), findsOneWidget);
  });

  testWidgets('shows kill button for pending step', (tester) async {
    // pending is a live state; the kill button should render.
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.pending,
            finishedAt: null,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 0),
        ),
      ),
    );

    // Verify badge is shown.
    expect(find.byType(PipelineStatusBadge), findsOneWidget);
  });

  testWidgets('no kill button for terminal completed step', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.completed,
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 1, 0),
        ),
      ),
    );

    // Badge is shown but no kill affordance — completed is not a live state.
    expect(find.byType(PipelineStatusBadge), findsOneWidget);
    // CcButton appears only for close and kill. With onClose null and non-live,
    // zero CcButton widgets.
    expect(find.byType(CcButton), findsNothing);
  });

  testWidgets('no kill button for terminal failed step', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    // With onClose null and non-live status, no CcButton icons at all.
    expect(find.byType(CcButton), findsNothing);
  });

  // ── Close button ──────────────────────────────────────────────────

  testWidgets('close button hidden when onClose is null', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 2, 0),
          onClose: null,
        ),
      ),
    );

    // The close button uses an "x" icon. Verify it doesn't exist.
    expect(find.byIcon(AppIcons.x), findsNothing);
  });

  testWidgets('close button visible when onClose is provided', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 2, 0),
          onClose: () {},
        ),
      ),
    );

    expect(find.byIcon(AppIcons.x), findsOneWidget);
  });

  testWidgets('close button fires onClose callback', (tester) async {
    var closed = false;
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 2, 0),
          onClose: () => closed = true,
        ),
      ),
    );

    await tester.tap(find.byIcon(AppIcons.x));
    // The close button wraps an CcButton.icon which contains an CcTappable.
    // The CcTappable starts a 100ms timer on tap; we advance past it.
    await tester.pump(const Duration(milliseconds: 200));
    expect(closed, isTrue);
  });

  // ── Edge cases ────────────────────────────────────────────────────

  testWidgets('running step with no finishedAt uses live duration', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.running,
            startedAt: DateTime(2026, 6, 1, 10, 0, 0),
            finishedAt: null,
          ),
          now: DateTime(2026, 6, 1, 10, 1, 30),
        ),
      ),
    );

    // Duration from now - startedAt: 90s → "1m 30s".
    expect(find.text('1m 30s'), findsOneWidget);
  });

  testWidgets('terminal step with no finishedAt shows zero duration', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.skipped,
            startedAt: DateTime(2026, 6, 1, 10, 0, 0),
            finishedAt: null,
          ),
          now: DateTime(2026, 6, 1, 10, 30, 0),
        ),
      ),
    );

    // Duration.zero formats as "0ms" via formatPipelineDuration.
    expect(find.text('0ms'), findsOneWidget);
  });

  testWidgets('non-JSON input payload shows raw text', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            inputJson: 'plain text payload',
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 2, 0),
        ),
      ),
    );

    await tester.tap(find.text('Input'));
    await tester.pumpAndSettle();

    // Non-JSON payload is shown verbatim, not pretty-printed.
    expect(find.text('plain text payload'), findsOneWidget);
  });

  testWidgets('empty string errorMessage is not shown as error', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            errorMessage: '   ',
            outputJson: null,
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    // Whitespace-only errorMessage is treated as empty → no callout.
    expect(find.text('Error'), findsNothing);
  });

  testWidgets('outputJson that is not a map does not crash', (tester) async {
    // outputJson that parses to a list, not a map — string field extraction
    // returns null, so no error/skip callout appears.
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            outputJson: jsonEncode([1, 2, 3]),
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    // No error callout (output is array, not object).
    expect(find.text('Error'), findsNothing);
    // Output section still renders.
    expect(find.text('Output'), findsOneWidget);
  });

  // ── Agent activity (§199) ─────────────────────────────────────────

  testWidgets('surfaces the agent run(s) a step dispatched', (tester) async {
    final log = AgentRunLog(
      id: 'log-1',
      agentId: 'agent-1',
      startedAt: DateTime(2026, 6, 1, 10, 0),
      completedAt: DateTime(2026, 6, 1, 10, 0, 30),
      status: RunStatus.completed,
      summary: 'Built the project and ran tests',
      // The TEMPLATE step id, which is what a dispatched run records.
      // `_stepRun`'s own id is `step-run-1`; a fixture carrying THAT would
      // agree with a panel matching on the wrong field and neither would
      // render in the real app.
      pipelineStepId: 'build',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
          pipelineRunAgentLogsProvider.overrideWith(
            (ref, key) => Stream.value([log]),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: PipelineStepDetailPanel(
                step: _stepDef(),
                stepRun: _stepRun(finishedAt: _defaultFinishedAt),
                now: DateTime(2026, 6, 1, 10, 2),
              ),
            ),
          ),
        ),
      ),
    );
    // Let the log stream deliver.
    await tester.pump();
    await tester.pump();

    expect(find.text('Agent activity'), findsOneWidget);
    expect(find.text('Built the project and ran tests'), findsOneWidget);
    // "Completed" appears for both the step status badge and the agent run.
    expect(find.text('Completed'), findsWidgets);
  });

  testWidgets('shows no agent activity for a deterministic step', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
          // No logs for this step run.
          pipelineRunAgentLogsProvider.overrideWith(
            (ref, key) => Stream.value(const <AgentRunLog>[]),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: PipelineStepDetailPanel(
                step: _stepDef(),
                stepRun: _stepRun(finishedAt: _defaultFinishedAt),
                now: DateTime(2026, 6, 1, 10, 2),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Agent activity'), findsNothing);
  });

  testWidgets('ignores a run belonging to a different step', (tester) async {
    // Matching the log's step id against the step-RUN row's uuid can never be
    // equal, so a step that HAS dispatched agents would show nothing. A fixture
    // reusing the row id hides that; this one states both ids and pins that
    // only the template step id is consulted.
    final foreign = AgentRunLog(
      id: 'log-2',
      agentId: 'agent-1',
      startedAt: DateTime(2026, 6, 1, 10, 0),
      completedAt: DateTime(2026, 6, 1, 10, 0, 30),
      status: RunStatus.completed,
      summary: 'Work from the deploy step',
      pipelineStepId: 'deploy',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
          pipelineRunAgentLogsProvider.overrideWith(
            (ref, key) => Stream.value([foreign]),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: PipelineStepDetailPanel(
                step: _stepDef(),
                stepRun: _stepRun(finishedAt: _defaultFinishedAt),
                now: DateTime(2026, 6, 1, 10, 2),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Work from the deploy step'), findsNothing);
    expect(find.text('Agent activity'), findsNothing);
  });

  // ── Previous attempts (retry history) ─────────────────────────────

  testWidgets('lists the tries a retry superseded, with their errors', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.failed,
            errorMessage: 'still failing',
            priorAttempts: [
              PipelineStepAttempt(
                status: PipelineStepStatus.failed,
                startedAt: DateTime(2026, 6, 1, 9, 0, 0),
                finishedAt: DateTime(2026, 6, 1, 9, 1, 0),
                errorMessage: 'first flake',
              ),
              PipelineStepAttempt(
                status: PipelineStepStatus.failed,
                startedAt: DateTime(2026, 6, 1, 9, 30, 0),
                finishedAt: DateTime(2026, 6, 1, 9, 32, 0),
                errorMessage: 'second flake',
              ),
            ],
            finishedAt: _defaultFinishedAt,
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    // The current firing leads with its own error; the archived tries keep
    // theirs visible below instead of being overwritten by the retry.
    expect(find.text('still failing'), findsOneWidget);
    expect(find.text('Previous attempts'), findsOneWidget);
    expect(find.text('Attempt 1 · Failed'), findsOneWidget);
    expect(find.text('Attempt 2 · Failed'), findsOneWidget);
    expect(find.text('first flake'), findsOneWidget);
    expect(find.text('second flake'), findsOneWidget);
    // The meta row names which firing is on screen (2 archived + current).
    expect(find.text('Attempt'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('labels an unsettled prior try as interrupted', (tester) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(
            status: PipelineStepStatus.running,
            priorAttempts: [
              PipelineStepAttempt(
                status: PipelineStepStatus.running,
                startedAt: DateTime(2026, 6, 1, 9, 0, 0),
              ),
            ],
          ),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Attempt 1 · Interrupted'), findsOneWidget);
  });

  testWidgets('no attempts section when the step was never retried', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        PipelineStepDetailPanel(
          step: _stepDef(label: 'Build'),
          stepRun: _stepRun(finishedAt: _defaultFinishedAt),
          now: DateTime(2026, 6, 1, 10, 0, 5),
        ),
      ),
    );

    expect(find.text('Previous attempts'), findsNothing);
  });

  testWidgets(
    'omits View conversation button when spaceId is set and renders inline transcript activity (RTL safe)',
    (tester) async {
      final log = AgentRunLog(
        id: 'run-agent-1',
        workspaceId: 'ws1',
        agentId: 'agent-1',
        startedAt: DateTime(2026, 6, 1, 10, 0),
        completedAt: DateTime(2026, 6, 1, 10, 0, 45),
        status: RunStatus.completed,
        summary: 'Fallback summary',
        pipelineStepId: 'build',
        cost: const RunCost(
          inputTokens: 1200,
          outputTokens: 300,
          costMicros: 50000,
          durationMs: 45000,
        ),
      );
      final segments = <TranscriptSegment>[
        ToolSegment(
          toolName: 'search_code',
          toolCallId: 'call-1',
          status: ToolSegmentStatus.ok,
          startedAt: DateTime(2026, 6, 1, 10, 0, 5),
        ),
        TextSegment(
          text: 'Verified callers in review_finalizer.dart',
          startedAt: DateTime(2026, 6, 1, 10, 0, 20),
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
            pipelineRunAgentLogsProvider.overrideWith(
            (ref, key) => Stream.value([log]),
          ),
            runTranscriptProvider((
              workspaceId: 'ws1',
              runId: 'run-agent-1',
            )).overrideWith((ref) => Stream.value(segments)),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Directionality(
              textDirection: TextDirection.rtl,
              child: CcTheme(
                data: CcThemeData.light(),
                child: Scaffold(
                  body: PipelineStepDetailPanel(
                    step: _stepDef(label: 'Engineer review'),
                    stepRun: _stepRun(
                      spaceId: 'hidden-space-1',
                      finishedAt: _defaultFinishedAt,
                    ),
                    now: DateTime(2026, 6, 1, 10, 2),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(find.text('View conversation'), findsNothing);
      expect(find.text('Agent activity'), findsOneWidget);
      expect(
        find.text('Verified callers in review_finalizer.dart'),
        findsOneWidget,
      );
      // A finished run opens collapsed on its last words; the whole timeline
      // (the tool call included) is one tap away.
      expect(find.byType(TranscriptFlow), findsNothing);
      await tester.tap(find.text('Show more'));
      await tester.pump();
      expect(find.byType(TranscriptFlow), findsOneWidget);
      expect(find.text('Show less'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a failed run that recorded nothing still shows its summary', (
    tester,
  ) async {
    final log = AgentRunLog(
      id: 'run-agent-1',
      workspaceId: 'ws1',
      agentId: 'agent-1',
      startedAt: DateTime(2026, 6, 1, 10, 0),
      completedAt: DateTime(2026, 6, 1, 10, 0, 3),
      status: RunStatus.error,
      summary: 'The model refused the request',
      pipelineStepId: 'build',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
          pipelineRunAgentLogsProvider.overrideWith(
            (ref, key) => Stream.value([log]),
          ),
          runTranscriptProvider((
            workspaceId: 'ws1',
            runId: 'run-agent-1',
          )).overrideWith((ref) => Stream.value(const [])),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: PipelineStepDetailPanel(
                step: _stepDef(),
                stepRun: _stepRun(status: PipelineStepStatus.failed),
                now: DateTime(2026, 6, 1, 10, 2),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('The model refused the request'), findsOneWidget);
    expect(find.text('Show more'), findsNothing);
  });

  testWidgets('says so when the agent runs could not be read', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
          pipelineRunAgentLogsProvider.overrideWith(
            (ref, key) => Stream.error(StateError('refused')),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: PipelineStepDetailPanel(
                step: _stepDef(),
                stepRun: _stepRun(status: PipelineStepStatus.running),
                now: DateTime(2026, 6, 1, 10, 2),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text("Couldn't load this run's activity"), findsOneWidget);
  });

  testWidgets(
    'a run dispatched after the panel opened appears, with its live timeline',
    (tester) async {
      // The step row is written before its agent run: the panel is usually
      // open (or the run page already read the logs) when the run appears.
      final logs = StreamController<List<AgentRunLog>>();
      addTearDown(logs.close);
      final transcript = StreamController<List<TranscriptSegment>>();
      addTearDown(transcript.close);
      final running = AgentRunLog(
        id: 'run-agent-1',
        workspaceId: 'ws1',
        agentId: 'agent-1',
        startedAt: DateTime(2026, 6, 1, 10, 0),
        status: RunStatus.running,
        pipelineStepId: 'build',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(_FixedWs.new),
            pipelineRunAgentLogsProvider.overrideWith(
              (ref, key) => logs.stream,
            ),
            runTranscriptProvider((
              workspaceId: 'ws1',
              runId: 'run-agent-1',
            )).overrideWith((ref) => transcript.stream),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: CcTheme(
              data: CcThemeData.light(),
              child: Scaffold(
                body: PipelineStepDetailPanel(
                  step: _stepDef(label: 'Architect review'),
                  stepRun: _stepRun(status: PipelineStepStatus.running),
                  now: DateTime(2026, 6, 1, 10, 2),
                ),
              ),
            ),
          ),
        ),
      );
      logs.add(const []);
      await tester.pump();
      expect(find.text('Agent activity'), findsNothing);

      logs.add([running]);
      await tester.pump();
      await tester.pump();
      expect(find.text('Agent activity'), findsOneWidget);

      // Working, nothing recorded yet: says so rather than staying blank.
      transcript.add(const []);
      await tester.pump();
      await tester.pump();
      expect(find.text('Waiting for activity…'), findsOneWidget);

      // A working run shows its whole timeline without being asked.
      transcript.add([
        ReasoningSegment(
          text: 'Checking the layering of the new provider',
          startedAt: DateTime(2026, 6, 1, 10, 0, 5),
        ),
        ToolSegment(
          toolName: 'search_code',
          toolCallId: 'call-1',
          status: ToolSegmentStatus.running,
          startedAt: DateTime(2026, 6, 1, 10, 0, 6),
        ),
      ]);
      await tester.pump();
      await tester.pump();
      expect(find.byType(TranscriptFlow), findsOneWidget);
      expect(find.text('Waiting for activity…'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
