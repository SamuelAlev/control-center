import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:control_center/shared/widgets/github_login_label.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

/// [label] in a row [width] wide, the way a list row hosts a name.
Widget _row(
  Widget label, {
  double width = 400,
  TextDirection? textDirection,
  List<String>? fetched,
}) => testWrap(
  ProviderScope(
    overrides: [
      githubUserProfileProvider.overrideWith((ref, login) async {
        fetched?.add(login);
        return null;
      }),
    ],
    child: Align(
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(
        width: width,
        child: Row(children: [Flexible(child: label)]),
      ),
    ),
  ),
  textDirection: textDirection,
);

void main() {
  testWidgets('a person is their login, with the caller\'s prefix', (
    tester,
  ) async {
    await tester.pumpWidget(
      _row(const GitHubLoginLabel(login: 'ada', prefix: '@')),
    );
    expect(find.text('@ada'), findsOneWidget);
    expect(find.byType(CcBadge), findsNothing);
  });

  testWidgets('a `[bot]` login drops the suffix and gains a Bot badge', (
    tester,
  ) async {
    await tester.pumpWidget(
      _row(const GitHubLoginLabel(login: 'review-helper[bot]', prefix: '@')),
    );
    expect(find.text('review-helper'), findsOneWidget);
    expect(find.text('Bot'), findsOneWidget);
    expect(find.textContaining('[bot]'), findsNothing);
    expect(find.textContaining('@'), findsNothing, reason: 'not a handle');
  });

  testWidgets('the forge\'s bot flag badges a bare slug', (tester) async {
    await tester.pumpWidget(
      _row(const GitHubLoginLabel(login: 'review-helper', isBot: true)),
    );
    expect(find.text('review-helper'), findsOneWidget);
    expect(find.text('Bot'), findsOneWidget);
  });

  testWidgets('the name ellipsizes and the badge stays whole', (tester) async {
    await tester.pumpWidget(
      _row(
        const GitHubLoginLabel(login: 'review-helper-for-everything[bot]'),
        width: 90,
      ),
    );
    expect(tester.takeException(), isNull);
    final badge = tester.getRect(find.byType(CcBadge));
    expect(badge.right, lessThanOrEqualTo(90));
    expect(find.text('Bot'), findsOneWidget);
    final name = tester.widget<Text>(
      find.text('review-helper-for-everything'),
    );
    expect(name.overflow, TextOverflow.ellipsis);
  });

  testWidgets('screen readers hear "name, Bot"', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      _row(const GitHubLoginLabel(login: 'review-helper[bot]')),
    );
    expect(find.bySemanticsLabel('review-helper, Bot'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('mirrors under RTL', (tester) async {
    await tester.pumpWidget(
      _row(
        const GitHubLoginLabel(login: 'review-helper[bot]'),
        textDirection: TextDirection.rtl,
      ),
    );
    final name = tester.getRect(find.text('review-helper'));
    final badge = tester.getRect(find.byType(CcBadge));
    expect(badge.right, lessThan(name.left));
  });

  testWidgets('a label never fetches the App name itself', (tester) async {
    final fetched = <String>[];
    await tester.pumpWidget(
      _row(
        const GitHubLoginLabel(login: 'review-helper[bot]'),
        fetched: fetched,
      ),
    );
    await tester.pump();
    expect(fetched, isEmpty);
    expect(find.text('review-helper'), findsOneWidget);
  });

  test('plain-text names drop the suffix and keep a person\'s login', () {
    expect(githubAccountName('ada'), 'ada');
    expect(githubAccountName('renovate[bot]'), 'renovate');
    expect(githubAccountName('review-helper', isBot: true), 'review-helper');
  });
}
