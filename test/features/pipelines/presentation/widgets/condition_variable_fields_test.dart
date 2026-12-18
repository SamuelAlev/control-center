import 'package:control_center/features/pipelines/presentation/widgets/condition_config_editor.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

Future<List<Map<String, dynamic>>> _pump(
  WidgetTester tester,
  Map<String, dynamic> extras,
) async {
  final captured = <Map<String, dynamic>>[];
  await tester.pumpWidget(
    testWrap(
      SingleChildScrollView(
        child: ConditionConfigEditor(
          extras: extras,
          onChanged: (e) => captured.add(Map<String, dynamic>.from(e)),
        ),
      ),
    ),
  );
  await tester.pump();
  return captured;
}

Future<void> _type(WidgetTester tester, Finder field, String text) async {
  await tester.showKeyboard(field);
  tester.testTextInput.updateEditingValue(
    TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    ),
  );
  await tester.pump();
}

void main() {
  const comparison = {
    'predicate': {
      'type': 'comparison',
      'left': 'score',
      'op': 'gte',
      'right': '80',
    },
  };

  testWidgets('a stored key is shown in braces, and opening saves nothing', (
    tester,
  ) async {
    final captured = await _pump(tester, comparison);
    expect(find.text('{{score}}'), findsOneWidget);
    expect(captured, isEmpty);
  });

  testWidgets('a key left as loaded is stored as the key again', (
    tester,
  ) async {
    final captured = await _pump(tester, comparison);
    // The right value is the last field of a comparison.
    await _type(tester, find.byType(EditableText).last, '90');
    final predicate = captured.last['predicate'] as Map;
    expect(predicate['left'], 'score');
    expect(predicate['right'], '90');
  });

  testWidgets('the switch key is stored bare', (tester) async {
    final captured = await _pump(tester, const {
      'switchKey': 'pr_class',
      'cases': ['docs', 'code'],
    });
    expect(find.text('{{pr_class}}'), findsOneWidget);
    await _type(tester, find.byType(EditableText).first, '{{kind}}');
    expect(captured.last['switchKey'], 'kind');
  });

  testWidgets('the base folder is stored bare', (tester) async {
    final captured = await _pump(tester, const {
      'predicate': {
        'type': 'fileExists',
        'paths': ['README.md'],
        'baseKey': 'repo_local_path',
      },
    });
    expect(find.text('{{repo_local_path}}'), findsOneWidget);
    await _type(tester, find.byType(EditableText).first, 'docs/{{name}}.md');
    final predicate = captured.last['predicate'] as Map;
    expect(predicate['baseKey'], 'repo_local_path');
    expect(predicate['paths'], ['docs/{{name}}.md']);
  });
}
