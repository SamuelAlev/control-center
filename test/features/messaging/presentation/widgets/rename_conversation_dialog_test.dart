import 'package:cc_domain/features/messaging/domain/ports/conversation_title_port.dart';
import 'package:control_center/features/messaging/presentation/widgets/rename_conversation_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

void main() {
  const invalid =
      "A child conversation's title must be 1 to 80 characters and cannot be "
      'parent, all or you.';

  test('a child title is checked the way the server checks it', () {
    expect(childTitleValid('Scout'), isTrue);
    expect(childTitleValid('  Scout   the   repo '), isTrue);
    expect(childTitleValid('Parent'), isFalse);
    expect(childTitleValid(' ALL '), isFalse);
    expect(childTitleValid('you'), isFalse);
    expect(childTitleValid('   '), isFalse);
    expect(childTitleValid('x' * 81), isFalse);
  });

  for (final direction in TextDirection.values) {
    testWidgets('a reserved child title is refused in place ($direction)', (
      tester,
    ) async {
      await tester.pumpWidget(
        testWrap(
          RenameConversationDialog(
            initialValue: 'Scout',
            isChild: true,
            suggest: () async => throw StateError('unused'),
          ),
          textDirection: direction,
        ),
      );
      await tester.enterText(find.byType(EditableText), 'parent');
      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(find.text(invalid), findsOneWidget);
    });
  }

  testWidgets('a top-level conversation may be called parent', (tester) async {
    await tester.pumpWidget(
      testWrap(
        RenameConversationDialog(
          initialValue: 'Plan',
          isChild: false,
          suggest: () async => const ConversationTitleSuggestion(),
        ),
      ),
    );
    await tester.enterText(find.byType(EditableText), 'parent');
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text(invalid), findsNothing);
  });
}
