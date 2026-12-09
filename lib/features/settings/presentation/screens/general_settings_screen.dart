import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_page_heading.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Settings → You → General: the personal preferences that are too small for
/// a page each. Today the newsfeed (feeds, how articles open, content
/// blocking) and where links from outside Control Center open.
///
/// Settings owns the page and its headings, not the cards: each one is
/// contributed by the feature behind it, to [SettingsSlot.userNewsfeed] or
/// [SettingsSlot.userLinks]. The subject ids match `you.general`'s
/// `SettingsNavItem.sections`.
class GeneralSettingsScreen extends StatelessWidget {
  /// Creates a [GeneralSettingsScreen].
  const GeneralSettingsScreen({super.key, this.openAt});

  /// The subject a link asked for, or null for the top of the page.
  final String? openAt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsPage.subjects(
      title: l10n.settingsUserGeneral,
      subtitle: l10n.settingsUserGeneralDescription,
      openAt: openAt,
      subjects: [
        SettingsSubject(
          id: 'newsfeed',
          heading: SettingsPageHeading(
            title: l10n.newsfeedLabel,
            description: l10n.newsfeedSettingsDescription,
          ),
          slot: SettingsSlot.userNewsfeed,
        ),
        SettingsSubject(
          id: 'links',
          heading: SettingsPageHeading(
            title: l10n.settingsLinks,
            description: l10n.linksSettingsDescription,
          ),
          slot: SettingsSlot.userLinks,
        ),
      ],
    );
  }
}
