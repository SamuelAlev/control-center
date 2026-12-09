import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → You → Labs: every feature that can be tried before it is
/// finished, in one list.
///
/// Each row is a [SettingsLabsEntry] a feature registered: its name, how far
/// along it is, and what happens to work started with it while it is off. A
/// feature gets a switch here or nowhere, so no ordinary page carries a
/// half-finished option. When nothing is registered the page says so instead
/// of going missing: the reader learns where such features will show up.
class LabsSettingsScreen extends ConsumerWidget {
  /// Creates a [LabsSettingsScreen].
  const LabsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final entries = ref.watch(settingsRegistryProvider).labs;
    return SettingsPage(
      title: l10n.settingsLabs,
      subtitle: l10n.settingsLabsDescription,
      sections: [
        if (entries.isEmpty)
          SectionCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
              child: CcEmptyState(
                icon: AppIcons.flask,
                message: l10n.settingsLabsEmptyTitle,
                description: l10n.settingsLabsEmptyDescription,
                maxWidth: 380,
              ),
            ),
          )
        else
          SectionCard(
            child: SettingsGroup(
              children: [
                for (final entry in entries)
                  SettingsToggle(
                    key: ValueKey(entry.id),
                    title: entry.title(l10n),
                    description: entry.description(l10n),
                    badge: CcBadge(
                      label: switch (entry.stage) {
                        SettingsLabsStage.alpha => l10n.settingsLabsStageAlpha,
                        SettingsLabsStage.beta => l10n.settingsLabsStageBeta,
                      },
                    ),
                    value: entry.watch(ref),
                    onChanged: (enabled) => entry.set(ref, enabled: enabled),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
