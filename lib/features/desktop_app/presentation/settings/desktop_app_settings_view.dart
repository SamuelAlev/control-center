import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/desktop/desktop_shell.dart';
import 'package:control_center/features/desktop_app/presentation/settings/desktop_dictation_section.dart';
import 'package:control_center/features/desktop_app/presentation/settings/desktop_login_section.dart';
import 'package:control_center/features/desktop_app/providers/desktop_app_preferences.dart';
import 'package:control_center/features/desktop_app/providers/desktop_shell_state_providers.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_hotkey.dart';
import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

bool get _isMac => defaultTargetPlatform == TargetPlatform.macOS;

/// Settings → You → Desktop app: the tray (menu bar) icon, what closing the
/// window does, and opening at login.
class DesktopAppSettingsView extends ConsumerStatefulWidget {
  /// Creates a [DesktopAppSettingsView].
  const DesktopAppSettingsView({super.key});

  @override
  ConsumerState<DesktopAppSettingsView> createState() =>
      _DesktopAppSettingsViewState();
}

class _DesktopAppSettingsViewState
    extends ConsumerState<DesktopAppSettingsView> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // System Settings, Task Manager or a session manager may change the login
    // item while this page is up; coming back to the app is when to look.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(launchAtLoginProvider.notifier).refresh(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsPage(
      title: l10n.navDesktopApp,
      subtitle: l10n.desktopAppSettingsSubtitle,
      // Every value on this page is stored on this device only.
      actions: const [_RestoreDefaults()],
      sections: const [
        _TraySection(),
        _ClosingSection(),
        DesktopLoginSection(),
        DesktopDictationSection(),
      ],
      // Where links from outside the app open, from the feature that owns
      // them.
      slot: SettingsSlot.userLinks,
    );
  }
}

class _TraySection extends ConsumerWidget {
  const _TraySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final host = ref.watch(trayHostStateProvider);
    final wanted = ref.watch(trayIconVisibleProvider);
    return SectionCard(
      label: _isMac ? l10n.desktopSectionMenuBar : l10n.desktopSectionTray,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsToggle(
            icon: AppIcons.appWindow,
            title: _isMac ? l10n.desktopTrayTitleMac : l10n.desktopTrayTitle,
            description: l10n.desktopTraySubtitle,
            value: wanted && host == TrayHostState.available,
            onChanged: host == TrayHostState.available
                ? (value) => unawaited(
                    ref
                        .read(trayIconVisibleProvider.notifier)
                        .set(value: value),
                  )
                : null,
          ),
          if (host == TrayHostState.missing) ...[
            const SizedBox(height: AppSpacing.md),
            CcAlert(
              variant: CcAlertVariant.warning,
              title: l10n.desktopTrayMissingTitle,
              description: Text(l10n.desktopTrayMissingBody),
            ),
          ],
        ],
      ),
    );
  }
}

/// Puts the three preferences this page stores back to a fresh install's.
/// Opening at login is the operating system's record, not a preference here,
/// so it stays as it is.
class _RestoreDefaults extends ConsumerWidget {
  const _RestoreDefaults();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modified =
        !ref.watch(trayIconVisibleProvider) ||
        ref.watch(closeActionProvider) != CloseAction.keepRunning ||
        ref.watch(startHiddenAtLoginProvider) ||
        ref.watch(globalDictationHotkeyProvider).hotkey != null;
    return SettingsRestoreDefaultsButton(
      modified: modified,
      message: AppLocalizations.of(context).desktopRestoreDefaultsMessage,
      onRestore: () async {
        await ref.read(trayIconVisibleProvider.notifier).set(value: true);
        await ref.read(closeActionProvider.notifier).reset();
        await ref.read(startHiddenAtLoginProvider.notifier).set(value: false);
        await ref.read(globalDictationHotkeyProvider.notifier).set(null);
      },
    );
  }
}

class _ClosingSection extends ConsumerWidget {
  const _ClosingSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final possible = ref.watch(canKeepRunningProvider);
    // With nothing left on screen to bring the window back, closing quits
    // whatever was chosen; the choice is kept for when the icon returns.
    final action = possible ? ref.watch(closeActionProvider) : CloseAction.quit;
    return SectionCard(
      label: l10n.desktopSectionClosing,
      child: SettingsField(
        label: l10n.desktopCloseTitle,
        description: switch ((possible, action)) {
          (false, _) => l10n.desktopCloseNeedsTray,
          (true, CloseAction.keepRunning) =>
            _isMac
                ? l10n.desktopCloseKeepRunningSubtitleMac
                : l10n.desktopCloseKeepRunningSubtitle,
          (true, CloseAction.quit) => l10n.desktopCloseQuitSubtitle,
        },
        trailingControl: true,
        controlWidth: 300,
        child: CcSegmentedToggle<CloseAction>(
          value: action,
          semanticLabel: l10n.desktopCloseTitle,
          onChanged: possible
              ? (value) =>
                    unawaited(ref.read(closeActionProvider.notifier).set(value))
              : null,
          fullWidth: true,
          segments: [
            CcSegment(
              value: CloseAction.keepRunning,
              label: l10n.desktopCloseKeepRunning,
            ),
            CcSegment(value: CloseAction.quit, label: l10n.desktopCloseQuit),
          ],
        ),
      ),
    );
  }
}
