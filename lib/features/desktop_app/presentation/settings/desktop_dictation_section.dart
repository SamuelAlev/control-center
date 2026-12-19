import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/providers/system_dictation_host_provider.dart';
import 'package:control_center/features/desktop_app/presentation/settings/hotkey_recorder.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_hotkey.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether dictated text can be typed into other apps. Read again whenever
/// the app returns to the front: the permission is granted in the system's
/// settings, not here.
final systemPasteAccessProvider = FutureProvider.autoDispose<SystemPasteAccess>(
  (ref) => ref.watch(systemDictationHostProvider).pasteAccess(),
);

/// Settings → You → Desktop app → Dictate anywhere: the system-wide shortcut
/// that opens the floating dictation window, and what stands between the
/// words and the other app's caret.
class DesktopDictationSection extends ConsumerStatefulWidget {
  /// Creates a [DesktopDictationSection].
  const DesktopDictationSection({super.key});

  @override
  ConsumerState<DesktopDictationSection> createState() =>
      _DesktopDictationSectionState();
}

class _DesktopDictationSectionState
    extends ConsumerState<DesktopDictationSection> {
  late final AppLifecycleListener _lifecycle;
  HotkeyRejection? _rejected;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(systemPasteAccessProvider),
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
    final hotkey = ref.watch(globalDictationHotkeyProvider);
    final access = ref.watch(systemPasteAccessProvider).value;
    final supported = hotkey.status != GlobalDictationHotkeyStatus.unsupported;
    final label = hotkey.hotkey?.label(defaultTargetPlatform) ?? '';
    return SectionCard(
      label: l10n.desktopSectionDictation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsField(
            label: l10n.desktopDictationShortcutTitle,
            description: supported
                ? l10n.desktopDictationShortcutSubtitle
                : l10n.desktopDictationUnsupported,
            error: switch (_rejected) {
              HotkeyRejection.invalid => l10n.desktopDictationInvalid,
              HotkeyRejection.reserved => l10n.desktopDictationReserved,
              null => null,
            },
            trailingControl: true,
            controlWidth: 240,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: HotkeyRecorder(
                value: hotkey.hotkey,
                enabled: supported,
                onChanged: (value) => unawaited(
                  ref.read(globalDictationHotkeyProvider.notifier).set(value),
                ),
                onRejected: (rejected) {
                  if (rejected != _rejected) {
                    setState(() => _rejected = rejected);
                  }
                },
              ),
            ),
          ),
          if (hotkey.status == GlobalDictationHotkeyStatus.taken) ...[
            const SizedBox(height: AppSpacing.md),
            CcAlert(
              variant: CcAlertVariant.warning,
              title: l10n.desktopDictationTaken(label),
            ),
          ],
          if (supported && access == SystemPasteAccess.needsPermission) ...[
            const SizedBox(height: AppSpacing.md),
            CcAlert(
              variant: CcAlertVariant.warning,
              title: l10n.desktopDictationPermissionTitle,
              description: Text(l10n.desktopDictationPermissionBody),
              action: CcButton(
                variant: CcButtonVariant.secondary,
                size: CcButtonSize.sm,
                icon: AppIcons.externalLink,
                onPressed: () => unawaited(
                  ref.read(systemDictationHostProvider).requestPasteAccess(),
                ),
                child: Text(l10n.desktopDictationPermissionAction),
              ),
            ),
          ],
          if (supported && access == SystemPasteAccess.unsupported) ...[
            const SizedBox(height: AppSpacing.md),
            CcAlert(
              variant: CcAlertVariant.info,
              title: l10n.desktopDictationCopyOnly,
            ),
          ],
        ],
      ),
    );
  }
}
