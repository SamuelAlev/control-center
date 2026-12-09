import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/presentation/screens/general_settings_screen.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// You → General holds the newsfeed and the link choices, each under its own
/// heading, each filled by the feature behind it.
void main() {
  Widget card(String id, {double height = 60}) =>
      SizedBox(key: ValueKey(id), height: height, child: Text(id));

  SettingsRegistry registry({bool links = true}) => SettingsRegistry(
    sections: [
      SettingsSectionContribution(
        id: 'newsfeed.reader',
        slot: SettingsSlot.userNewsfeed,
        builder: (_) => card('newsfeed.reader', height: 900),
      ),
      if (links)
        SettingsSectionContribution(
          id: 'repos.link_choices',
          slot: SettingsSlot.userLinks,
          builder: (_) => card('repos.link_choices'),
        ),
    ],
  );

  Future<void> pump(
    WidgetTester tester, {
    String? openAt,
    SettingsRegistry? using,
  }) async {
    tester.view
      ..physicalSize = const Size(1200, 700)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        key: ValueKey(openAt),
        overrides: [
          settingsRegistryProvider.overrideWithValue(using ?? registry()),
        ],
        child: testWrap(GeneralSettingsScreen(openAt: openAt)),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('names each subject above the cards its feature contributes', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('General'), findsOneWidget);
    final heading = tester.getRect(find.text('Newsfeed'));
    final first = tester.getRect(find.byKey(const ValueKey('newsfeed.reader')));
    expect(heading.bottom, lessThan(first.top));
  });

  testWidgets('a link to the links opens the page there', (tester) async {
    await pump(tester);
    expect(find.text('Links').hitTestable(), findsNothing);

    await pump(tester, openAt: 'links');
    expect(find.text('Links').hitTestable(), findsOneWidget);
    expect(
      find.byKey(const ValueKey('repos.link_choices')).hitTestable(),
      findsOneWidget,
    );
  });

  testWidgets('a subject with nothing contributed leaves no heading', (
    tester,
  ) async {
    await pump(tester, using: registry(links: false), openAt: 'links');
    expect(find.text('Links'), findsNothing);
    expect(find.text('Newsfeed'), findsOneWidget);
  });
}
