import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_participant_row.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_autonomy_provider.dart';
import 'package:control_center/features/messaging/providers/space_checker_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_chip.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_choice.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Dialog for managing a space: the people in it, the model that checks its
/// completed runs, and how freely its runs act.
class ManageSpaceDialog extends ConsumerWidget {
  /// Creates a new [ManageSpaceDialog].
  const ManageSpaceDialog({super.key, required this.spaceId});

  /// Space to manage.
  final String spaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final participants =
        ref.watch(spaceParticipantsProvider(spaceId)).value ?? const [];
    final caption = CcTypography.caption.copyWith(color: t.textTertiary);

    return CcDialog(
      title: l10n.manageParticipants,
      maxWidth: 400,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (participants.isNotEmpty) ...[
            Text(l10n.currentParticipants, style: caption),
            const SizedBox(height: AppSpacing.sm),
            for (final p in participants)
              SpaceParticipantRow(
                participant: p,
                onRemove: () =>
                    unawaited(_remove(context, ref, workspaceId, p.userId)),
              ),
          ],
          if (workspaceId != null) ...[
            const SizedBox(height: 24, child: Center(child: CcDivider())),
            _CheckerSection(
              space: (workspaceId: workspaceId, spaceId: spaceId),
            ),
            const SizedBox(height: AppSpacing.lg),
            _AutonomySection(
              space: (workspaceId: workspaceId, spaceId: spaceId),
            ),
          ],
        ],
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.secondary,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.close),
        ),
      ],
    );
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    String? workspaceId,
    String userId,
  ) async {
    if (workspaceId == null) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final toast = CcToastScope.maybeOf(context);
    try {
      await ref
          .read(messagingServiceProvider)
          .removeParticipant(workspaceId, spaceId, userId);
    } on Object catch (e) {
      toast?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    }
  }
}

/// The space's checker (PRD 16 §13): a model picked with the run settings
/// dialog, or none.
class _CheckerSection extends ConsumerWidget {
  const _CheckerSection({required this.space});

  final SpaceKey space;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final checker = ref.watch(spaceCheckerProvider(space)).value;
    final options = ref
        .watch(runModelOptionsProvider(space.workspaceId))
        .asData
        ?.value;

    Future<void> pick() async {
      final toast = CcToastScope.maybeOf(context);
      final choice = await showRunSettingsDialog(
        context: context,
        workspaceId: space.workspaceId,
        current: checker,
        defaultRow: (title: l10n.checkerNone, detail: l10n.checkerCaption),
      );
      if (choice == null) {
        return;
      }
      final repo = ref.read(spaceCheckerRepositoryProvider);
      try {
        switch (choice) {
          case RunSettingsPicked(:final settings):
            await repo.setChecker(space.workspaceId, space.spaceId, settings);
          case RunSettingsUseDefault():
            await repo.clearChecker(space.workspaceId, space.spaceId);
        }
      } on Object catch (e) {
        toast?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
      }
      if (context.mounted) {
        ref.invalidate(spaceCheckerProvider(space));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.checkerLabel, style: CcTypography.label),
        const SizedBox(height: AppSpacing.xs),
        if (checker == null)
          CcButton(
            variant: CcButtonVariant.secondary,
            size: CcButtonSize.sm,
            onPressed: () => unawaited(pick()),
            child: Text(l10n.checkerNone),
          )
        else
          RunSettingsChip(
            settings: checker,
            options: options,
            onPressed: () => unawaited(pick()),
          ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.checkerCaption,
          style: CcTypography.caption.copyWith(color: t.textTertiary),
        ),
      ],
    );
  }
}

/// How freely the space's runs act. It decides whether risky effects are
/// pre-approved, so it carries the same admin floor as the guardrail matrix
/// it would otherwise neutralize (the server enforces it; this keeps the
/// control honest rather than offering an action that will be refused).
class _AutonomySection extends ConsumerWidget {
  const _AutonomySection({required this.space});

  final SpaceKey space;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final level = ref.watch(spaceAutonomyProvider(space)).value;
    final isAdmin =
        ref.watch(myWorkspaceRoleProvider(space.workspaceId))?.isAdmin ?? false;
    return CcSelect<AutonomyLevel?>(
      label: l10n.autonomyDialLabel,
      enabled: isAdmin,
      options: [
        CcSelectOption(value: null, label: l10n.autonomyDefaultOption),
        CcSelectOption(
          value: AutonomyLevel.proposeOnly,
          label: l10n.autonomyProposeOnly,
        ),
        CcSelectOption(
          value: AutonomyLevel.actWithApproval,
          label: l10n.autonomyActWithApproval,
        ),
        CcSelectOption(
          value: AutonomyLevel.actFreely,
          label: l10n.autonomyActFreely,
        ),
      ],
      value: level,
      onChanged: (next) async {
        final toast = CcToastScope.maybeOf(context);
        try {
          await ref
              .read(spaceAutonomyRepositoryProvider)
              .set(
                workspaceId: space.workspaceId,
                spaceId: space.spaceId,
                level: next,
              );
        } on Object catch (e) {
          toast?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
        }
      },
    );
  }
}
