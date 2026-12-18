import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/max_parallel_runs_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_settings_sections.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// What the sections sent to the draft: every cap in order.
class _Sent {
  final caps = <int?>[];
}

Future<_Sent> _pumpSections(
  WidgetTester tester, {
  required int? maxParallelRuns,
}) async {
  final sent = _Sent();
  await tester.pumpWidget(
    testWrap(
      PipelineRunSettingsSections(
        showInputs: false,
        inputs: const <PipelineInput>[],
        maxParallelRuns: maxParallelRuns,
        onInputsChanged: (_) {},
        onMaxParallelRunsChanged: sent.caps.add,
      ),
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

      await tester.enterText(find.byType(CcTextField), '3');
      await tester.pump();

      expect(sent.caps, [3]);
    });

    testWidgets('an emptied field sends unlimited', (tester) async {
      final sent = await _pumpSections(tester, maxParallelRuns: 2);

      await tester.enterText(find.byType(CcTextField), '');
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
      await tester.enterText(find.byType(CcTextField), '0');
      await tester.pump();

      expect(sent.caps, isEmpty, reason: 'the draft keeps its last valid cap');
      expect(
        find.text(
          'Enter a whole number of 1 or more, or leave it empty for unlimited.',
        ),
        findsOneWidget,
      );

      await tester.enterText(find.byType(CcTextField), '4');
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
            inputs: [
              PipelineInput(key: 'branch', label: 'Branch'),
              PipelineInput(key: 'note', label: 'Note'),
            ],
            maxParallelRuns: null,
            onInputsChanged: (inputs) => next = inputs,
            onMaxParallelRunsChanged: (_) {},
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
}
