import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_add_feed_form.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// The add-feed dialog's body: name and URL in the open, the User-Agent
/// under Advanced (empty uses the app's own).
void main() {
  Future<List<NewsfeedAddFeedResult>> pump(WidgetTester tester) async {
    final results = <NewsfeedAddFeedResult>[];
    tester.view
      ..physicalSize = const Size(600, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testWrap(
        SizedBox(
          width: 420,
          child: NewsfeedAddFeedForm(
            existingFeeds: const [],
            onSubmit: results.add,
            onCancel: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return results;
  }

  Finder field(String label) => find.descendant(
    of: find.ancestor(
      of: find.text(label),
      matching: find.byType(SettingsField),
    ),
    matching: find.byType(EditableText),
  );

  testWidgets('keeps the User-Agent closed until asked for', (tester) async {
    await pump(tester);
    expect(find.text('Feed URL').hitTestable(), findsOneWidget);
    expect(find.text('Advanced'), findsOneWidget);
    expect(find.text('Changed'), findsNothing);
    expect(find.text('User-Agent').hitTestable(), findsNothing);

    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    expect(find.text('User-Agent').hitTestable(), findsOneWidget);
  });

  testWidgets('badges a typed User-Agent and submits it', (tester) async {
    final results = await pump(tester);
    await tester.enterText(field('Name'), 'Example');
    await tester.enterText(field('Feed URL'), 'https://example.com/feed');
    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    await tester.enterText(field('User-Agent'), 'Bot/1.0');
    await tester.pump();
    expect(find.text('Changed'), findsOneWidget);

    // Closing it keeps the badge: a set value never hides.
    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    expect(find.text('Changed'), findsOneWidget);

    await tester.tap(find.text('Add feed'));
    await tester.pump();
    expect(results.single.userAgent, 'Bot/1.0');
    expect(results.single.url, 'https://example.com/feed');
  });

  testWidgets('asks for a name and URL', (tester) async {
    final results = await pump(tester);
    await tester.tap(find.text('Add feed'));
    await tester.pump();
    expect(find.text('Name and URL required'), findsOneWidget);
    expect(results, isEmpty);
  });
}
