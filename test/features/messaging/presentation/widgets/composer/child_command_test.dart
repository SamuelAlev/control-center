import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_slash_commands.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

void main() {
  Future<BuildContext> pumpContext(WidgetTester tester) async {
    late BuildContext captured;
    await tester.pumpWidget(
      testWrap(
        Builder(
          builder: (context) {
            captured = context;
            return const SizedBox();
          },
        ),
      ),
    );
    return captured;
  }

  testWidgets('a child conversation refuses /plan with the child-mode '
      'sentence and keeps the draft', (tester) async {
    final context = await pumpContext(tester);

    expect(childCommandAllowed(context, true, '/plan sketch it'), isFalse);
    await tester.pump();
    expect(
      find.text("A child conversation's mode cannot be changed."),
      findsOneWidget,
    );
  });

  testWidgets('other commands and plain text pass in a child, and /plan '
      'passes in a top-level conversation', (tester) async {
    final context = await pumpContext(tester);

    expect(childCommandAllowed(context, true, '/goal ship it'), isTrue);
    expect(childCommandAllowed(context, true, 'plan the release'), isTrue);
    expect(childCommandAllowed(context, false, '/plan sketch it'), isTrue);
  });
}
