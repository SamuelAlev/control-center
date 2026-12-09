import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/desktop/desktop_shell.dart';
import 'package:control_center/features/desktop_app/providers/desktop_app_preferences.dart';
import 'package:control_center/features/desktop_app/providers/desktop_shell_state_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// System Settings → General → Login Items, where macOS asks the operator to
/// approve an app that registered itself.
const String _macLoginItemsUrl =
    'x-apple.systempreferences:com.apple.LoginItems-Settings.extension';

bool get _isMac => defaultTargetPlatform == TargetPlatform.macOS;

/// Settings → You → Desktop app → Login: opening at login, and starting in
/// the background, which hangs under it.
class DesktopLoginSection extends ConsumerWidget {
  /// Creates a [DesktopLoginSection].
  const DesktopLoginSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final login = ref.watch(launchAtLoginProvider);
    final supported = login.state != LaunchAtLoginState.unsupported;
    // Starting hidden needs a way back: the Dock on macOS, the tray icon
    // elsewhere. Without one the app opens its window as usual.
    final canStartHidden = _isMac || ref.watch(trayIconShownProvider);
    final startHidden = ref.watch(startHiddenAtLoginProvider);
    return SectionCard(
      label: l10n.desktopSectionLogin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsToggle(
            icon: AppIcons.power,
            title: l10n.desktopLoginTitle,
            description: supported
                ? l10n.desktopLoginSubtitle
                : l10n.desktopLoginUnsupported,
            value: login.enabled,
            onChanged: supported
                ? (value) => ref
                      .read(launchAtLoginProvider.notifier)
                      .set(enabled: value)
                : null,
          ),
          if (login.refused) ...[
            const SizedBox(height: AppSpacing.md),
            CcAlert(
              variant: CcAlertVariant.warning,
              title: _isMac
                  ? l10n.desktopLoginNeedsApproval
                  : l10n.desktopLoginRefused,
              action: _isMac
                  ? CcButton(
                      variant: CcButtonVariant.secondary,
                      size: CcButtonSize.sm,
                      icon: AppIcons.externalLink,
                      onPressed: () => openExternalUrl(_macLoginItemsUrl),
                      child: Text(l10n.desktopLoginOpenLoginItems),
                    )
                  : null,
            ),
          ],
          // Starting hidden only means something when the app opens at login,
          // so it hangs under that switch and stays in view, disabled, while
          // the switch is off.
          const SizedBox(height: AppSpacing.xs),
          SettingsDependents(
            children: [
              SettingsToggle(
                icon: AppIcons.layers,
                title: l10n.desktopLoginStartHiddenTitle,
                description: canStartHidden
                    ? (_isMac
                          ? l10n.desktopLoginStartHiddenSubtitleMac
                          : l10n.desktopLoginStartHiddenSubtitle)
                    : l10n.desktopLoginStartHiddenNeedsTray,
                value: startHidden && login.enabled && canStartHidden,
                onChanged: login.enabled && canStartHidden
                    ? (value) => unawaited(
                        ref
                            .read(startHiddenAtLoginProvider.notifier)
                            .set(value: value),
                      )
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
