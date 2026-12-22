import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_chip.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_choice.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Picks the model that verifies a goal, with the run settings dialog: any
/// listed model, or no separate checker (the weaker choice, and said so). One
/// sentence recommends a model on a different lane from the goal's own
/// ([goalSettings]), so the same model does not grade its own work.
class GoalCheckerPicker extends ConsumerWidget {
  /// Creates the picker.
  const GoalCheckerPicker({
    super.key,
    required this.workspaceId,
    required this.goalSettings,
    required this.value,
    required this.onChanged,
  });

  /// The workspace whose models are listed.
  final String workspaceId;

  /// What the goal itself runs on, when known.
  final RunSettings? goalSettings;

  /// The chosen checker, or null for none.
  final RunSettings? value;

  /// Called with the new choice.
  final ValueChanged<RunSettings?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ds = context.ds;
    final options = ref.watch(runModelOptionsProvider(workspaceId)).asData?.value;
    final own = goalSettings;
    final recommended = own == null
        ? null
        : options?.where((o) => o.adapterId != own.adapterId).firstOrNull;
    Future<void> pick() async {
      final choice = await showRunSettingsDialog(
        context: context,
        workspaceId: workspaceId,
        current: value,
        defaultRow: (
          title: l10n.goalCheckerNone,
          detail: l10n.goalCheckerNoneWeaker,
        ),
      );
      switch (choice) {
        case RunSettingsPicked(:final settings):
          onChanged(settings);
        case RunSettingsUseDefault():
          onChanged(null);
        case null:
          break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.goalCheckerLabel, style: CcTypography.label),
        const SizedBox(height: AppSpacing.xs),
        if (value == null)
          CcButton(
            variant: CcButtonVariant.secondary,
            size: CcButtonSize.sm,
            onPressed: () => unawaited(pick()),
            child: Text(l10n.goalCheckerNone),
          )
        else
          RunSettingsChip(
            settings: value,
            options: options,
            onPressed: () => unawaited(pick()),
          ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value == null
              ? l10n.goalCheckerNoneWeaker
              : recommended == null
              ? l10n.goalCheckerRecommendGeneric
              : l10n.goalCheckerRecommend(recommended.name),
          style: CcTypography.caption.copyWith(color: ds.textSecondary),
        ),
      ],
    );
  }
}
