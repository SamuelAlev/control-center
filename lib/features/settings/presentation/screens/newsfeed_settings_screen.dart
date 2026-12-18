import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Settings → You → Newsfeed: the reader's feeds, how articles open and
/// content blocking.
///
/// Settings owns the page, not the cards: each one is contributed by the
/// `newsfeed` feature to [SettingsSlot.userNewsfeed].
class NewsfeedSettingsScreen extends StatelessWidget {
  /// Creates a [NewsfeedSettingsScreen].
  const NewsfeedSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsPage(
      title: l10n.newsfeedLabel,
      subtitle: l10n.newsfeedSettingsDescription,
      sections: const [],
      slot: SettingsSlot.userNewsfeed,
    );
  }
}
