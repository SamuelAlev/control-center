import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_hidden_comment_fold.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

const PrRef _pr = (
  workspaceId: 'w',
  repoFullName: 'acme/shop-ui',
  number: 4,
  forge: null,
);

Widget _fold(PrCommentHiddenReason? reason, {bool framed = true}) =>
    PrHiddenCommentFold(
      prRef: _pr,
      foldKey: 'comment-1',
      reason: reason,
      framed: framed,
      child: const Text('the comment body'),
    );

void main() {
  testWidgets('a comment that is not hidden renders as it is', (tester) async {
    await tester.pumpWidget(testWrap(_fold(null)));
    expect(find.text('the comment body'), findsOneWidget);
    expect(find.text('Show comment'), findsNothing);
  });

  testWidgets('a hidden comment folds to its reason and opens on request', (
    tester,
  ) async {
    await tester.pumpWidget(testWrap(_fold(PrCommentHiddenReason.outdated)));
    expect(find.text('This comment was marked as outdated.'), findsOneWidget);
    expect(find.text('the comment body'), findsNothing);

    await tester.tap(find.text('Show comment'));
    await tester.pump();
    expect(find.text('the comment body'), findsOneWidget);
    expect(find.text('This comment was marked as outdated.'), findsOneWidget);

    await tester.tap(find.text('Hide comment'));
    await tester.pump();
    expect(find.text('the comment body'), findsNothing);
  });

  testWidgets('an opened comment is still open when its row comes back', (
    tester,
  ) async {
    // The feeds are virtualized: the PR's only fold scrolls away and returns.
    final shown = ValueNotifier(true);
    addTearDown(shown.dispose);
    await tester.pumpWidget(
      testWrap(
        ValueListenableBuilder<bool>(
          valueListenable: shown,
          builder: (context, value, _) => value
              ? _fold(PrCommentHiddenReason.spam, framed: false)
              : const SizedBox(),
        ),
      ),
    );
    await tester.tap(find.text('Show comment'));
    await tester.pump();
    expect(find.text('the comment body'), findsOneWidget);

    shown.value = false;
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('the comment body'), findsNothing);

    shown.value = true;
    await tester.pump();
    expect(find.text('the comment body'), findsOneWidget);
  });

  testWidgets('the reason leads and the control trails in RTL', (tester) async {
    await tester.pumpWidget(
      testWrap(
        _fold(PrCommentHiddenReason.outdated),
        textDirection: TextDirection.rtl,
      ),
    );
    final reason = tester.getCenter(
      find.text('This comment was marked as outdated.'),
    );
    final control = tester.getCenter(find.text('Show comment'));
    expect(reason.dx, greaterThan(control.dx));
    expect(tester.takeException(), isNull);
  });
}
