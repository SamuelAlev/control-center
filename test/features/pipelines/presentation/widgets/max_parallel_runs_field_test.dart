import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/max_parallel_runs_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_cost_cap_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_settings_sections.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// What the sections sent to the draft: every cap in order.
class _Sent {
  final caps = <int?>[];
  final costCaps = <int?>[];
}

PipelineDefinition _draft({
  int? maxParallelRuns,
  int? maxCostMicros,
  List<PipelineInput> inputs = const [],
}) => PipelineDefinition(
  pipelineId: 'p1',
  workspaceId: 'ws1',
  name: 'Pipeline',
  steps: const [],
  inputs: inputs,
  maxParallelRuns: maxParallelRuns,
  maxCostMicros: maxCostMicros,
);

Future<_Sent> _pumpSections(
  WidgetTester tester, {
  required int? maxParallelRuns,
  int? maxCostMicros,
  Locale locale = const Locale('en'),
  TextDirection? textDirection,
}) async {
  final sent = _Sent();
  final draft = _draft(
    maxParallelRuns: maxParallelRuns,
    maxCostMicros: maxCostMicros,
  );
  await tester.pumpWidget(
    testWrap(
      PipelineRunSettingsSections(
        showInputs: false,
        draft: draft,
        onEdit: (edit) {
          final next = edit(draft);
          if (next.maxParallelRuns != draft.maxParallelRuns) {
            sent.caps.add(next.maxParallelRuns);
          }
          if (next.maxCostMicros != draft.maxCostMicros) {
            sent.costCaps.add(next.maxCostMicros);
          }
        },
      ),
      locale: locale,
      textDirection: textDirection,
    ),
  );
  await tester.pump();
  return sent;
}

void main() {
  group('parseMaxParallelRuns', () {
    test('a blank field means unlimited, not an error', () {
      expect(parseMaxParallelRuns(''), (value: null, isInvalid: false));
      expect(parseMaxParallelRuns('   '), (value: null, isInvalid: false));
    });

    test('parses a positive whole number', () {
      expect(parseMaxParallelRuns('1'), (value: 1, isInvalid: false));
      expect(parseMaxParallelRuns(' 12 '), (value: 12, isInvalid: false));
    });

    test('rejects zero and negatives rather than coercing them', () {
      // Coercing 0 to "unlimited" would mean the opposite of what was typed.
      expect(parseMaxParallelRuns('0').isInvalid, isTrue);
      expect(parseMaxParallelRuns('-3').isInvalid, isTrue);
    });

    test('rejects text that is not a whole number', () {
      expect(parseMaxParallelRuns('two').isInvalid, isTrue);
      expect(parseMaxParallelRuns('1.5').isInvalid, isTrue);
    });
  });

  group('run settings sections', () {
    testWidgets('shows the current cap and sends an edited one', (
      tester,
    ) async {
      final sent = await _pumpSections(tester, maxParallelRuns: 1);
      expect(find.text('Max parallel runs'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('Inputs'), findsNothing);

      await tester.enterText(find.byType(CcTextField).first, '3');
      await tester.pump();

      expect(sent.caps, [3]);
    });

    testWidgets('an emptied field sends unlimited', (tester) async {
      final sent = await _pumpSections(tester, maxParallelRuns: 2);

      await tester.enterText(find.byType(CcTextField).first, '');
      await tester.pump();

      expect(sent.caps, [
        null,
      ], reason: 'clearing the field is the only way back to unlimited');
    });

    testWidgets('a rejected value shows an error and sends nothing', (
      tester,
    ) async {
      final sent = await _pumpSections(tester, maxParallelRuns: null);

      // The field filters to digits, so 0 is the reachable invalid value.
      await tester.enterText(find.byType(CcTextField).first, '0');
      await tester.pump();

      expect(sent.caps, isEmpty, reason: 'the draft keeps its last valid cap');
      expect(
        find.text(
          'Enter a whole number of 1 or more, or leave it empty for unlimited.',
        ),
        findsOneWidget,
      );

      await tester.enterText(find.byType(CcTextField).first, '4');
      await tester.pump();

      expect(sent.caps, [4]);
      expect(
        find.text(
          'Enter a whole number of 1 or more, or leave it empty for unlimited.',
        ),
        findsNothing,
      );
    });

    testWidgets('the manual trigger also lists and removes inputs', (
      tester,
    ) async {
      List<PipelineInput>? next;
      await tester.pumpWidget(
        testWrap(
          PipelineRunSettingsSections(
            showInputs: true,
            draft: _draft(
              inputs: [
                PipelineInput(key: 'branch', label: 'Branch'),
                PipelineInput(key: 'note', label: 'Note'),
              ],
            ),
            onEdit: (edit) => next = edit(_draft()).inputs,
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Inputs'), findsOneWidget);
      expect(find.text('Add input'), findsOneWidget);
      expect(find.text('Branch'), findsOneWidget);

      await tester.tap(find.byIcon(AppIcons.trash2).first);
      await tester.pump();

      expect(next!.map((i) => i.key), ['note']);
    });
  });

  group('parsePipelineCostCap', () {
    PipelineCostCapParse en(String raw) =>
        parsePipelineCostCap(raw, locale: 'en');

    test('blank means no cap; dollars become micro-dollars exactly', () {
      expect(en(' '), (value: null, isInvalid: false));
      expect(en('25'), (value: 25000000, isInvalid: false));
      expect(en('2.5'), (value: 2500000, isInvalid: false));
      expect(en('1,000'), (value: 1000000000, isInvalid: false));
    });

    test('rejects zero and anything above the server ceiling', () {
      expect(en('0'), (value: null, isInvalid: true));
      expect(en('1000'), (value: 1000000000, isInvalid: false));
      expect(en('1000.01'), (value: null, isInvalid: true));
      expect(en('-5'), (value: null, isInvalid: true));
    });

    test('reads Persian and Arabic digits and the locale separators', () {
      expect(parsePipelineCostCap('۲۵', locale: 'fa'), (
        value: 25000000,
        isInvalid: false,
      ));
      expect(parsePipelineCostCap('٢٥', locale: 'ar'), (
        value: 25000000,
        isInvalid: false,
      ));
      expect(parsePipelineCostCap('۲٫۵', locale: 'fa'), (
        value: 2500000,
        isInvalid: false,
      ));
      expect(parsePipelineCostCap('2,5', locale: 'de'), (
        value: 2500000,
        isInvalid: false,
      ));
      expect(parsePipelineCostCap('1.000', locale: 'de'), (
        value: 1000000000,
        isInvalid: false,
      ));
    });
  });

  group('cost cap field', () {
    testWidgets('shows the cap in dollars and sends micro-dollars', (
      tester,
    ) async {
      final sent = await _pumpSections(
        tester,
        maxParallelRuns: null,
        maxCostMicros: 5000000,
      );
      expect(find.text('Cost cap per run'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);

      await tester.enterText(find.byType(CcTextField).last, '12');
      await tester.pump();
      expect(sent.costCaps, [12000000]);

      await tester.enterText(find.byType(CcTextField).last, '');
      await tester.pump();
      expect(sent.costCaps, [12000000, null]);
    });

    testWidgets('a cap stored as a fraction of a dollar shows as stored, '
        'and a Persian keyboard can type a cap', (tester) async {
      final sent = await _pumpSections(
        tester,
        maxParallelRuns: null,
        maxCostMicros: 2500000,
        locale: const Locale('fa'),
        textDirection: TextDirection.rtl,
      );
      // Two and a half dollars in Persian digits and separator: never 3.
      expect(find.text('۲٫۵'), findsOneWidget);
      expect(sent.costCaps, isEmpty);

      await tester.enterText(find.byType(CcTextField).last, '۱۲');
      await tester.pump();
      expect(sent.costCaps, [12000000]);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a value above the ceiling shows an error and sends nothing', (
      tester,
    ) async {
      final sent = await _pumpSections(tester, maxParallelRuns: null);

      await tester.enterText(find.byType(CcTextField).last, '5000');
      await tester.pump();

      expect(sent.costCaps, isEmpty);
      expect(
        find.text(r'Enter an amount above zero, up to $1,000, or leave it empty.'),
        findsOneWidget,
      );
    });
  });
}
