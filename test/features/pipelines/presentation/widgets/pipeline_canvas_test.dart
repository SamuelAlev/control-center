import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_canvas.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_step_detail_panel.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod/misc.dart';

import '../../../../helpers/test_wrap.dart';

// ---------------------------------------------------------------------------
// Test helpers
// ---------------------------------------------------------------------------

PipelineStepDefinition _step({
  required String id,
  required StepKind kind,
  String? label,
  double? x,
  double? y,
}) {
  return PipelineStepDefinition(
    id: id,
    kind: kind,
    bodyKey: 'body_$id',
    config: PipelineNodeConfig(label: label),
    x: x,
    y: y,
  );
}

PipelineDefinition _definition(List<PipelineStepDefinition> steps) {
  return PipelineDefinition(
    templateId: 'tmpl-test',
    workspaceId: 'ws-test',
    name: 'Test Pipeline',
    steps: steps,
  );
}

PipelineStepRun _stepRun({
  required String stepId,
  required PipelineStepStatus status,
  DateTime? startedAt,
  DateTime? finishedAt,
}) {
  final start = startedAt ?? DateTime(2026, 1, 1, 12, 0, 0);
  return PipelineStepRun(
    id: 'run_$stepId',
    pipelineRunId: 'run-1',
    stepId: stepId,
    status: status,
    startedAt: start,
    finishedAt: finishedAt,
  );
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  /// Pumps a [PipelineCanvas] with the given overrides.
  Future<void> pumpCanvas(
    WidgetTester tester,
    PipelineDefinition definition, {
    String? runId,
    String? initialSelectedStepId,
    List<Override> overrides = const [],
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          pipelineClockProvider.overrideWith((_) => Stream.value(0)),
          ...overrides,
        ],
        child: testWrap(
          PipelineCanvas(
            definition: definition,
            runId: runId,
            initialSelectedStepId: initialSelectedStepId,
          ),
        ),
      ),
    );
    // Let autofocus and AnimatedContainer settle.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('zoom and node picking survive docking and closing details', (
    tester,
  ) async {
    final def = _definition([
      _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
    ]);
    await pumpCanvas(
      tester,
      def,
      runId: 'run-1',
      overrides: [
        pipelineStepRunsForRunProvider(
          'run-1',
        ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
      ],
    );
    final zoomIn = find.byWidgetPredicate(
      (widget) => widget is CcIconButton && widget.tooltip == l10n.zoomIn,
    );
    await tester.tap(zoomIn);
    await tester.pump(const Duration(milliseconds: 200));
    final label = find.text('Start');
    double labelWidth() =>
        tester.getBottomRight(label).dx - tester.getTopLeft(label).dx;
    final zoomedWidth = labelWidth();
    await tester.tap(label);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(PipelineStepDetailPanel), findsOneWidget);
    final canvasLabel = find.descendant(
      of: find.byType(InteractiveViewer),
      matching: find.text('Start'),
    );
    expect(
      tester.getBottomRight(canvasLabel).dx - tester.getTopLeft(canvasLabel).dx,
      closeTo(zoomedWidth, 0.01),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(PipelineStepDetailPanel), findsNothing);
    expect(labelWidth(), closeTo(zoomedWidth, 0.01));
    await tester.tap(label);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(PipelineStepDetailPanel), findsOneWidget);
  });

  testWidgets('Tab moves between the canvas controls, never onto a stop '
      'spanning the whole canvas', (tester) async {
    final def = _definition([
      _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
    ]);
    await pumpCanvas(
      tester,
      def,
      runId: 'run-1',
      overrides: [
        pipelineStepRunsForRunProvider(
          'run-1',
        ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
      ],
    );
    final canvas = tester.getRect(find.byType(PipelineCanvas));
    for (var i = 0; i < 6; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final rect = FocusManager.instance.primaryFocus!.rect;
      expect(
        rect.width < canvas.width / 2,
        isTrue,
        reason: 'stop ${i + 1} is a control, not the canvas ($rect)',
      );
    }
  });

  // -- Empty canvas ---------------------------------------------------------

  group('empty canvas', () {
    testWidgets('shows placeholder when definition has no steps', (
      tester,
    ) async {
      final def = _definition([]);
      await pumpCanvas(tester, def);
      expect(find.text(l10n.pipelinesNoSteps), findsOneWidget);
    });

    testWidgets('shows placeholder when all steps are terminal', (
      tester,
    ) async {
      final def = _definition([_step(id: 'end', kind: StepKind.terminal)]);
      await pumpCanvas(tester, def);
      expect(find.text(l10n.pipelinesNoSteps), findsOneWidget);
    });
  });

  // -- Nodes ----------------------------------------------------------------

  group('nodes', () {
    testWidgets('renders a single trigger node label', (tester) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
      ]);
      await pumpCanvas(tester, def);
      expect(find.text('Start'), findsOneWidget);
    });

    testWidgets('renders node label from config, falling back to id', (
      tester,
    ) async {
      final def = _definition([
        _step(id: 'setup', kind: StepKind.listen, label: 'Setup'),
        _step(id: 'fetch', kind: StepKind.listen),
      ]);
      await pumpCanvas(tester, def);
      expect(find.text('Setup'), findsOneWidget);
      expect(find.text('fetch'), findsOneWidget);
    });
  });

  // -- Interaction without runId --------------------------------------------

  group('interaction without runId', () {
    testWidgets('tapping a node does not open detail panel', (tester) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
      ]);
      await pumpCanvas(tester, def);

      await tester.tap(find.text('Start'));
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(PipelineStepDetailPanel), findsNothing);
    });

    testWidgets('detail panel sidebar is absent when runId is null', (
      tester,
    ) async {
      final def = _definition([_step(id: 'start', kind: StepKind.trigger)]);
      await pumpCanvas(tester, def);
      expect(find.byType(PipelineStepDetailPanel), findsNothing);
      // Without a panel there is no seam to drag, so the graph is not split.
      expect(find.byType(CcResizable), findsNothing);
    });
  });

  // -- Interaction with runId -----------------------------------------------

  group('interaction with runId', () {
    testWidgets('tapping a node selects it and shows detail panel', (
      tester,
    ) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
        _step(id: 'stepA', kind: StepKind.listen, label: 'A'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider(
            'run-1',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
        ],
      );

      // Tap the Start node
      await tester.tap(find.text('Start'));
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(PipelineStepDetailPanel), findsOneWidget);
      // The panel docks as a resizable region, not a fixed-width slab.
      expect(find.byType(CcResizable), findsOneWidget);
    });

    testWidgets('initialSelectedStepId pre-opens detail panel', (tester) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
        _step(id: 'stepA', kind: StepKind.listen, label: 'A'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        initialSelectedStepId: 'stepA',
        overrides: [
          pipelineStepRunsForRunProvider(
            'run-1',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
        ],
      );

      expect(find.byType(PipelineStepDetailPanel), findsOneWidget);
    });

    testWidgets('nodes show status colors when step runs are present', (
      tester,
    ) async {
      const stepId = 'stepA';
      final def = _definition([
        _step(id: 'trigger', kind: StepKind.trigger, label: 'T'),
        _step(id: stepId, kind: StepKind.listen, label: 'A'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider('run-1').overrideWith(
            (_) => Stream.value([
              _stepRun(
                stepId: stepId,
                status: PipelineStepStatus.completed,
                startedAt: DateTime(2026, 1, 1, 12, 0, 0),
                finishedAt: DateTime(2026, 1, 1, 12, 0, 5),
              ),
            ]),
          ),
        ],
      );

      expect(find.text(l10n.pipelineStatusCompleted), findsOneWidget);
    });

    testWidgets('running step shows spinner', (tester) async {
      final def = _definition([
        _step(id: 'trigger', kind: StepKind.trigger, label: 'T'),
        _step(id: 'r', kind: StepKind.listen, label: 'R'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider('run-1').overrideWith(
            (_) => Stream.value([
              _stepRun(
                stepId: 'r',
                status: PipelineStepStatus.running,
                startedAt: DateTime.now().subtract(const Duration(minutes: 1)),
              ),
            ]),
          ),
        ],
      );

      // A running step renders a CcSpinner as its glyph
      expect(find.byType(CcSpinner), findsOneWidget);
    });

    testWidgets('a finished run draws no step as running', (tester) async {
      // The step stream paints its cached answer first, so a run that has
      // ended can still arrive with a row saying its last step is running.
      final def = _definition([
        _step(id: 'trigger', kind: StepKind.trigger, label: 'T'),
        _step(id: 'r', kind: StepKind.listen, label: 'R'),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            pipelineClockProvider.overrideWith((_) => Stream.value(0)),
            pipelineStepRunsForRunProvider('run-1').overrideWith(
              (_) => Stream.value([
                _stepRun(
                  stepId: 'r',
                  status: PipelineStepStatus.running,
                  startedAt: DateTime.now().subtract(
                    const Duration(minutes: 7),
                  ),
                ),
              ]),
            ),
            pipelineRunProvider(
              'run-1',
            ).overrideWith((_) => const Stream<PipelineRun?>.empty()),
          ],
          child: testWrap(
            PipelineCanvas(
              definition: def,
              runId: 'run-1',
              runStatus: PipelineRunStatus.completed,
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(CcSpinner), findsNothing);
      expect(find.textContaining('7m'), findsNothing);
    });

    testWidgets('failed step shows error status text', (tester) async {
      final def = _definition([
        _step(id: 'trigger', kind: StepKind.trigger, label: 'T'),
        _step(id: 'f', kind: StepKind.listen, label: 'F'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider('run-1').overrideWith(
            (_) => Stream.value([
              _stepRun(
                stepId: 'f',
                status: PipelineStepStatus.failed,
                startedAt: DateTime(2026, 1, 1, 12, 0, 0),
                finishedAt: DateTime(2026, 1, 1, 12, 0, 3),
              ),
            ]),
          ),
        ],
      );

      expect(find.text(l10n.pipelineStatusFailed), findsOneWidget);
    });
  });

  // -- didUpdateWidget ------------------------------------------------------

  group('didUpdateWidget', () {
    testWidgets('resets selected step when runId changes', (tester) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
        _step(id: 'stepA', kind: StepKind.listen, label: 'A'),
      ]);

      // Provide overrides for both run IDs up front.
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider(
            'run-1',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
          pipelineStepRunsForRunProvider(
            'run-2',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
        ],
      );

      // Select 'A' node
      await tester.tap(find.text('A'));
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(PipelineStepDetailPanel), findsOneWidget);

      // Re-pump with a different runId in the same ProviderScope.
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            pipelineClockProvider.overrideWith((_) => Stream.value(0)),
            pipelineStepRunsForRunProvider(
              'run-1',
            ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
            pipelineStepRunsForRunProvider(
              'run-2',
            ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
          ],
          child: testWrap(PipelineCanvas(definition: def, runId: 'run-2')),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(PipelineStepDetailPanel), findsNothing);
    });

    testWidgets('uses initialSelectedStepId when provided with new runId', (
      tester,
    ) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
        _step(id: 'stepA', kind: StepKind.listen, label: 'A'),
      ]);

      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider(
            'run-1',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
          pipelineStepRunsForRunProvider(
            'run-2',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
        ],
      );

      // Re-pump with run-2 and initialSelectedStepId.
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            pipelineClockProvider.overrideWith((_) => Stream.value(0)),
            pipelineStepRunsForRunProvider(
              'run-1',
            ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
            pipelineStepRunsForRunProvider(
              'run-2',
            ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
          ],
          child: testWrap(
            PipelineCanvas(
              definition: def,
              runId: 'run-2',
              initialSelectedStepId: 'stepA',
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(PipelineStepDetailPanel), findsOneWidget);
    });
  });

  // -- Semantics ------------------------------------------------------------

  group('semantics', () {
    testWidgets('nodes have button semantics when runId is set', (
      tester,
    ) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider(
            'run-1',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
        ],
      );

      // Several Semantics widgets have button:true (node + CcTappable).
      // At least the node's Semantics with label 'Start' should exist.
      final nodeSemantics = find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            w.properties.button == true &&
            w.properties.label == 'Start',
      );
      expect(nodeSemantics, findsOneWidget);
    });

    testWidgets('selected node has selected=true semantics', (tester) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Start'),
      ]);
      await pumpCanvas(
        tester,
        def,
        runId: 'run-1',
        overrides: [
          pipelineStepRunsForRunProvider(
            'run-1',
          ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
        ],
      );

      await tester.tap(find.text('Start'));
      await tester.pump(const Duration(milliseconds: 200));

      final selectedSemantics = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.selected == true,
      );
      // The selected node and potentially its CcTappable wrapper both have selected=true
      expect(selectedSemantics, findsAtLeastNWidgets(1));
    });
  });

  // -- Multiple nodes -------------------------------------------------------

  group('multiple nodes', () {
    testWidgets('renders all non-terminal steps', (tester) async {
      final def = _definition([
        _step(id: 'trigger', kind: StepKind.trigger, label: 'T'),
        _step(id: 'a', kind: StepKind.listen, label: 'A'),
        _step(id: 'b', kind: StepKind.listen, label: 'B'),
        _step(id: 'join', kind: StepKind.join, label: 'J'),
        _step(id: 'router', kind: StepKind.router, label: 'R'),
      ]);
      await pumpCanvas(tester, def);

      expect(find.text('T'), findsOneWidget);
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
      expect(find.text('J'), findsOneWidget);
      expect(find.text('R'), findsOneWidget);
    });

    testWidgets('terminal steps are filtered out', (tester) async {
      final def = _definition([
        _step(id: 'trigger', kind: StepKind.trigger, label: 'T'),
        _step(id: 'end1', kind: StepKind.terminal, label: 'End'),
        _step(id: 'end2', kind: StepKind.terminal, label: 'End2'),
      ]);
      await pumpCanvas(tester, def);

      expect(find.text('T'), findsOneWidget);
      expect(find.text('End'), findsNothing);
      expect(find.text('End2'), findsNothing);
    });
  });

  group('node labels', () {
    testWidgets('resolves a label template against the run', (tester) async {
      // Node labels are authored as templates. A run's canvas has the values,
      // so it shows the step's name — not the braces.
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Trigger'),
        _step(
          id: 'space',
          kind: StepKind.listen,
          label: 'Code analysis · {{repo_name}}',
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            pipelineClockProvider.overrideWith((_) => Stream.value(0)),
            pipelineStepRunsForRunProvider(
              'run-1',
            ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
            pipelineRunProvider('run-1').overrideWith(
              (_) => Stream.value(
                PipelineRun(
                  id: 'run-1',
                  templateId: 'index_code',
                  workspaceId: 'ws-1',
                  status: PipelineRunStatus.running,
                  state: const {'repo_name': 'shop-ui'},
                  startedAt: DateTime(2026),
                ),
              ),
            ),
          ],
          child: testWrap(PipelineCanvas(definition: def, runId: 'run-1')),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Code analysis · shop-ui'), findsOneWidget);
      expect(find.textContaining('{{'), findsNothing);
    });

    testWidgets('drops the separator when the value is absent', (tester) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Trigger'),
        _step(
          id: 'space',
          kind: StepKind.listen,
          label: 'Code analysis · {{repo_name}}',
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            pipelineClockProvider.overrideWith((_) => Stream.value(0)),
            pipelineStepRunsForRunProvider(
              'run-1',
            ).overrideWith((_) => Stream.value(const <PipelineStepRun>[])),
            pipelineRunProvider(
              'run-1',
            ).overrideWith((_) => Stream.value(null)),
          ],
          child: testWrap(PipelineCanvas(definition: def, runId: 'run-1')),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Code analysis'), findsOneWidget);
    });
  });

  group('step cost', () {
    PipelineRun run() => PipelineRun(
      id: 'run-1',
      templateId: 'tmpl-test',
      workspaceId: 'ws-test',
      status: PipelineRunStatus.running,
      startedAt: DateTime(2026, 1, 1, 12),
    );

    Future<void> pumpWithCost(
      WidgetTester tester,
      Map<String, int> cost, {
      TextDirection textDirection = TextDirection.ltr,
    }) async {
      final def = _definition([
        _step(id: 'start', kind: StepKind.trigger, label: 'Trigger'),
        _step(id: 'review', kind: StepKind.listen, label: 'Engineer review'),
        _step(id: 'index', kind: StepKind.listen, label: 'Index branch'),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            pipelineClockProvider.overrideWith((_) => Stream.value(0)),
            pipelineStepRunsForRunProvider('run-1').overrideWith(
              (_) => Stream.value([
                _stepRun(
                  stepId: 'review',
                  status: PipelineStepStatus.running,
                  startedAt: DateTime.now(),
                ),
                _stepRun(
                  stepId: 'index',
                  status: PipelineStepStatus.completed,
                  finishedAt: DateTime(2026, 1, 1, 12, 0, 41),
                ),
              ]),
            ),
            pipelineRunProvider(
              'run-1',
            ).overrideWith((_) => Stream.value(run())),
            pipelineStepCostProvider((
              workspaceId: 'ws-test',
              runId: 'run-1',
            )).overrideWith((_) => cost),
          ],
          child: testWrap(
            PipelineCanvas(definition: def, runId: 'run-1'),
            textDirection: textDirection,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('a step that spent shows its cost under the duration', (
      tester,
    ) async {
      await pumpWithCost(tester, {'index': 1530000, 'review': 0});

      expect(find.text(r'$1.53'), findsOneWidget);
      // A step that dispatched no agent, or spent nothing, prints no cost.
      expect(find.text(r'$0.00'), findsNothing);
      final duration = tester.getRect(find.text('41s'));
      final cost = tester.getRect(find.text(r'$1.53'));
      expect(cost.top, greaterThanOrEqualTo(duration.bottom));
      expect(cost.right, moreOrLessEquals(duration.right, epsilon: 0.5));
      expect(
        tester.getSemantics(find.bySemanticsLabel('Index branch')).value,
        contains(r'$1.53'),
      );
    });

    testWidgets('the cost stays inside its node under RTL', (tester) async {
      await pumpWithCost(tester, {
        'review': 1530000,
      }, textDirection: TextDirection.rtl);

      expect(find.text(r'$1.53'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
