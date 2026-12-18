import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/presentation/screens/newsfeed_settings_screen.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// You → Newsfeed is named for what it holds and is filled by the feature
/// behind it; the link choices are not on it.
void main() {
  Widget card(String id) =>
      SizedBox(key: ValueKey(id), height: 60, child: Text(id));

  testWidgets('shows the newsfeed cards under one title, and no links', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRegistryProvider.overrideWithValue(
            SettingsRegistry(
              sections: [
                SettingsSectionContribution(
                  id: 'newsfeed.reader',
                  slot: SettingsSlot.userNewsfeed,
                  builder: (_) => card('newsfeed.reader'),
                ),
                SettingsSectionContribution(
                  id: 'repos.link_choices',
                  slot: SettingsSlot.userLinks,
                  builder: (_) => card('repos.link_choices'),
                ),
              ],
            ),
          ),
        ],
        child: testWrap(const NewsfeedSettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    // The page title, once: no second heading repeats it.
    expect(find.text('Newsfeed'), findsOneWidget);
    expect(find.text('General'), findsNothing);
    expect(find.byKey(const ValueKey('newsfeed.reader')), findsOneWidget);
    expect(find.byKey(const ValueKey('repos.link_choices')), findsNothing);
  });
}
