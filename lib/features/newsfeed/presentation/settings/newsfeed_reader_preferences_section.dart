import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → You → Newsfeed: how the user reads articles — in-app webview
/// vs system browser, and content blocking, which only the desktop app's
/// reader can do.
class NewsfeedReaderPreferencesSection extends ConsumerWidget {
  /// Creates a [NewsfeedReaderPreferencesSection].
  const NewsfeedReaderPreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final openMode = ref.watch(articleOpenModeProvider);
    final blockContent = ref.watch(contentBlockingProvider);
    final inBrowser = ref.watch(runsInBrowserProvider);
    final readerAvailable = ref.watch(inAppReaderAvailableProvider);
    final l10n = AppLocalizations.of(context);

    return SectionCard(
      label: l10n.readerPreferences,
      padding: const EdgeInsets.fromLTRB(0, AppSpacing.md, 0, 6),
      headerPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _PreferenceTile(
            icon: AppIcons.appWindow,
            title: l10n.openArticlesInApp,
            subtitle: l10n.openArticlesInAppDescription,
            // No built-in reader on Linux or in the browser: the switch stays
            // in view, off and disabled, saying where articles open instead.
            reason: readerAvailable ? null : l10n.newsfeedReaderUnavailableHere,
            trailing: CcSwitch(
              value: readerAvailable && openMode == ArticleOpenMode.inApp,
              semanticLabel: l10n.openArticlesInApp,
              onChanged: readerAvailable
                  ? (v) => ref
                        .read(articleOpenModeProvider.notifier)
                        .set(
                          v
                              ? ArticleOpenMode.inApp
                              : ArticleOpenMode.externalBrowser,
                        )
                  : null,
            ),
          ),
          const CcDivider(),
          // Content blocking (and its filter lists / trusted sites) drives
          // the DESKTOP in-app ad-blocking webview. In the browser the
          // browser is the reader, so the switch stays in view, off and
          // disabled, saying where it works.
          _PreferenceTile(
            icon: AppIcons.shield,
            title: l10n.blockAdsTrackers,
            subtitle: l10n.blockAdsTrackersDescription,
            reason: inBrowser ? l10n.newsfeedContentBlockingDesktopOnly : null,
            trailing: CcSwitch(
              value: blockContent && !inBrowser,
              semanticLabel: l10n.blockAdsTrackers,
              onChanged: inBrowser
                  ? null
                  : (v) => ref
                        .read(contentBlockingProvider.notifier)
                        .set(enabled: v),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({
    required this.icon,
    required this.title,
    required this.trailing,
    this.subtitle,
    this.reason,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget trailing;

  /// Why [trailing] cannot be used here; null when it can.
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final tokens = context.designSystem;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: t.fgTertiary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: CcTypography.body.copyWith(
                    color: reason == null
                        ? tokens?.textPrimary
                        : t.textDisabled,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: CcTypography.caption.copyWith(
                      color: reason == null ? t.textTertiary : t.textDisabled,
                      height: 1.4,
                    ),
                  ),
                ],
                if (reason case final reason?) ...[
                  const SizedBox(height: AppSpacing.xs),
                  SettingsReason(reason),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          trailing,
        ],
      ),
    );
  }
}
