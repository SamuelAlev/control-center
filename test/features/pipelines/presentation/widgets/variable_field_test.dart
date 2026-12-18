import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/pipeline_variable_scope.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_hover_tracker.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_info_card.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_suggestion_panel.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

final _steps = [
  PipelineStepDefinition(
    id: 'start',
    kind: StepKind.trigger,
    bodyKey: BuiltInBodyKeys.trigger,
    config: const PipelineNodeConfig(extras: {'eventType': 'schedule'}),
  ),
  PipelineStepDefinition(
    id: 'backup',
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.backupWorkspace,
    triggers: const [
      StepTrigger(sourceStepIds: ['start']),
    ],
    config: const PipelineNodeConfig(
      label: 'Back up workspace',
      outputKey: 'backup_path',
    ),
  ),
  PipelineStepDefinition(
    id: 'prune',
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.deleteOldBackups,
    triggers: const [
      StepTrigger(sourceStepIds: ['backup']),
    ],
  ),
  PipelineStepDefinition(
    id: 'later',
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.bashScript,
    triggers: const [
      StepTrigger(sourceStepIds: ['prune']),
    ],
    config: const PipelineNodeConfig(label: 'Report', outputKey: 'report'),
  ),
];

Future<TemplateTextController> _pump(
  WidgetTester tester, {
  String text = '',
  TextDirection textDirection = TextDirection.ltr,
  double? width,
}) async {
  final controller = TemplateTextController(text: text);
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    testWrap(
      textDirection: textDirection,
      Builder(
        builder: (context) => PipelineVariableScope.forNode(
          context,
          steps: _steps,
          inputs: const [],
          stepId: 'prune',
          // A width docks the field at the window's right edge, where the
          // node panel puts it.
          child: Align(
            alignment: Alignment.topRight,
            child: SizedBox(
              width: width,
              child: Column(
                children: [VariableField.area(controller: controller)],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  return controller;
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.showKeyboard(find.byType(EditableText));
  tester.testTextInput.updateEditingValue(
    TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('typing two braces lists what the node can read', (tester) async {
    final controller = await _pump(tester);
    await _type(tester, 'cp {{');
    expect(find.byType(VariableSuggestionPanel), findsOneWidget);
    expect(find.text('{{backup_path}}'), findsOneWidget);
    expect(find.text('{{planned_at}}'), findsOneWidget);
    // Its own output and a later step's are not offered.
    expect(find.text('{{report}}'), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(controller.text, 'cp {{backup_path}}');
    expect(find.byType(VariableSuggestionPanel), findsNothing);
  });

  testWidgets('the list narrows as the name is typed, and Escape closes it', (
    tester,
  ) async {
    final controller = await _pump(tester);
    await _type(tester, '{{plan');
    expect(find.text('{{planned_at}}'), findsOneWidget);
    expect(find.text('{{backup_path}}'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(find.byType(VariableSuggestionPanel), findsNothing);
    expect(controller.text, '{{plan');
  });

  testWidgets('a pick replaces braces already closed after the caret', (
    tester,
  ) async {
    final controller = await _pump(tester);
    await tester.showKeyboard(find.byType(EditableText));
    tester.testTextInput.updateEditingValue(
      const TextEditingValue(
        text: 'a {{ba}} b',
        selection: TextSelection.collapsed(offset: 6),
      ),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(controller.text, 'a {{backup_path}} b');
  });

  testWidgets('a reference nothing provides is named under the field', (
    tester,
  ) async {
    final controller = await _pump(tester, text: '{{backup_path}} {{ghost}}');
    expect(find.text('Not available here: {{ghost}}'), findsOneWidget);
    expect(controller.references.map((r) => r.status), [
      VariableReferenceStatus.known,
      VariableReferenceStatus.unknown,
    ]);
  });

  testWidgets('a key written by a later step says so', (tester) async {
    final controller = await _pump(tester, text: '{{report}}');
    final reference = controller.references.single;
    expect(reference.status, VariableReferenceStatus.notUpstream);
    expect(reference.writer!.sourceLabel, 'Report');
  });

  testWidgets('the suggestions list each source, in RTL too', (tester) async {
    await _pump(tester, textDirection: TextDirection.rtl);
    await _type(tester, '{{');
    expect(find.byType(VariableSuggestionPanel), findsOneWidget);
    expect(find.text('Step outputs'), findsOneWidget);
    expect(find.text('{{backup_path}}'), findsOneWidget);
    expect(find.text('{{workspace_id}}'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the card of a reference near the edge stays in the window', (
    tester,
  ) async {
    for (final direction in TextDirection.values) {
      await _pump(
        tester,
        text: 'one two three {{ghost}}',
        width: 220,
        textDirection: direction,
      );
      final editable = tester.allRenderObjects
          .whereType<RenderEditable>()
          .single;
      final box = editable
          .getBoxesForSelection(
            const TextSelection(baseOffset: 14, extentOffset: 23),
          )
          .first
          .toRect();
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(editable.localToGlobal(box.center));
      await tester.pump(VariableHoverTracker.dwell);
      await tester.pump();

      final card = tester.getRect(find.byType(VariableInfoCard));
      final window = tester.getRect(find.byType(Overlay).first);
      expect(card.right, lessThanOrEqualTo(window.right - 8));
      expect(card.left, greaterThanOrEqualTo(8));
      expect(card.top, editable.localToGlobal(box.bottomLeft).dy + 4);
      await mouse.removePointer();
      await tester.pump();
    }
  });

  testWidgets('the list opens under the line being typed, over the field', (
    tester,
  ) async {
    await _pump(tester, width: 300);
    await tester.showKeyboard(find.byType(EditableText));
    tester.testTextInput.updateEditingValue(
      const TextEditingValue(
        text: 'run {{\nb\nc\nd\ne\nf',
        selection: TextSelection.collapsed(offset: 6),
      ),
    );
    await tester.pump();

    final editable = tester.allRenderObjects.whereType<RenderEditable>().single;
    final line = editable.localToGlobal(
      editable
          .getEndpointsForSelection(const TextSelection.collapsed(offset: 4))
          .first
          .point,
    );
    final field = tester.getRect(find.byType(VariableField));
    final list = tester.getRect(find.byType(VariableSuggestionPanel));
    expect(list.top, line.dy + 4);
    expect(list.top, lessThan(field.bottom - 40));
    expect(list.left, greaterThanOrEqualTo(field.left));
    expect(list.right, lessThanOrEqualTo(field.right));
  });

  testWidgets('the open list follows its line when the text scrolls', (
    tester,
  ) async {
    final controller = TemplateTextController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      testWrap(
        VariableField.area(controller: controller, minLines: 4, maxLines: 4),
      ),
    );
    await tester.showKeyboard(find.byType(EditableText));
    tester.testTextInput.updateEditingValue(
      TextEditingValue(
        text: 'a\nb\nrun {{\n${List.filled(12, 'line').join('\n')}',
        selection: const TextSelection.collapsed(offset: 10),
      ),
    );
    await tester.pump();
    double gap() {
      final editable = tester.allRenderObjects
          .whereType<RenderEditable>()
          .single;
      final line = editable.localToGlobal(
        editable
            .getEndpointsForSelection(const TextSelection.collapsed(offset: 8))
            .first
            .point,
      );
      return tester.getRect(find.byType(VariableSuggestionPanel)).top - line.dy;
    }

    expect(gap(), 4);
    final before = tester.getRect(find.byType(VariableSuggestionPanel)).top;
    final position = tester
        .state<ScrollableState>(
          find.descendant(
            of: find.byType(EditableText),
            matching: find.byType(Scrollable),
          ),
        )
        .position;
    position.jumpTo(position.pixels + 18);
    await tester.pump();
    expect(
      tester.getRect(find.byType(VariableSuggestionPanel)).top,
      before - 18,
    );
    expect(gap(), 4);
  });

  testWidgets('the list opens above a line at the foot of the window', (
    tester,
  ) async {
    final lines = List.filled(24, 'line').join('\n');
    await _pump(tester, width: 300);
    await _type(tester, '$lines {{');
    final editable = tester.allRenderObjects.whereType<RenderEditable>().single;
    final line = editable.localToGlobal(
      editable
          .getEndpointsForSelection(
            TextSelection.collapsed(offset: lines.length + 1),
          )
          .first
          .point,
    );
    final list = tester.getRect(find.byType(VariableSuggestionPanel));
    expect(
      list.bottom,
      lessThanOrEqualTo(line.dy - editable.preferredLineHeight),
    );
    expect(list.top, greaterThanOrEqualTo(8));
    expect(tester.takeException(), isNull);
  });

  test('a key field shows braces and stores the key', () {
    expect(variableAsReference('repo_local_path'), '{{repo_local_path}}');
    expect(variableAsReference('{{a}}/x'), '{{a}}/x');
    expect(variableAsKey('{{ repo_local_path }}'), 'repo_local_path');
    expect(variableAsKey('plain'), 'plain');
    expect(variableAsKey('{{a}} and {{b}}'), '{{a}} and {{b}}');
    expect(variablesAsReferences(['a', 'b']), '{{a}}, {{b}}');
    expect(variablesAsKeys('{{a}}, b {{c}}'), ['a', 'b', 'c']);
  });
}
