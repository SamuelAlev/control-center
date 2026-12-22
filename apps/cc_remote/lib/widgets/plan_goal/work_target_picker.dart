import 'package:cc_domain/cc_domain.dart' show SpaceDto;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/widgets/run_settings/run_settings_sheet.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The space (when no conversation is given) and the model a new goal or
/// schedule runs on. Only the workspace's visible spaces show; the model is
/// the conversation's own until the person picks one, which is then written
/// to the conversation before the work starts.
class WorkTargetPicker extends ConsumerWidget {
  const WorkTargetPicker({
    super.key,
    required this.workspaceId,
    required this.askSpace,
    required this.spaceId,
    required this.conversationId,
    required this.model,
    required this.onSpace,
    required this.onModel,
    this.enabled = true,
  });

  final String workspaceId;
  final bool askSpace;
  final String? spaceId;

  /// The conversation the work goes to, when known; its model is shown
  /// until the person picks another.
  final String? conversationId;

  /// The picked model; null keeps the conversation's.
  final RunSettings? model;
  final ValueChanged<String> onSpace;
  final ValueChanged<RunSettings?> onModel;
  final bool enabled;

  Future<void> _pickModel(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final pick = await showRunSettingsSheet(
      context,
      workspaceId: workspaceId,
      current: model,
      fallbackLabel: l10n.workModelConversation,
      fallbackDetail: l10n.workModelConversationDetail,
      offerFallback: true,
    );
    switch (pick) {
      case RunSettingsPicked(:final settings):
        onModel(settings);
      case RunSettingsFallback():
        onModel(null);
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final spaces = ref.watch(spacesProvider);
    final items = (spaces.value ?? const <SpaceDto>[])
        .where(
          (s) =>
              s.workspaceId == workspaceId &&
              !s.isHidden &&
              s.archivedAt == null,
        )
        .toList();
    final options = ref.watch(phoneRunModelsProvider(workspaceId)).value;
    final picked = model;
    final conversationId = this.conversationId;
    final current =
        (conversationId == null
            ? null
            : ref
                  .watch(
                    phoneConversationOwnRunSettingsProvider((
                      workspaceId: workspaceId,
                      conversationId: conversationId,
                    )),
                  )
                  .value) ??
        ref.watch(phoneWorkspaceDefaultRunSettingsProvider(workspaceId)).value;
    final secondary = CcTypography.bodySm.copyWith(color: t.textSecondary);
    final danger = CcTypography.bodySm.copyWith(color: t.textErrorPrimary);
    Widget choice(String label, bool selected, VoidCallback onPressed) =>
        CcButton(
          size: CcButtonSize.lg,
          variant: selected
              ? CcButtonVariant.primary
              : CcButtonVariant.secondary,
          onPressed: onPressed,
          child: Text(label),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (askSpace) ...[
          Text(l10n.mobileGoalChooseSpace, style: secondary),
          const SizedBox(height: 6),
          if (spaces.isLoading) const Center(child: CcSpinner(size: 20)),
          if (spaces.hasError) Text(spaces.error.toString(), style: danger),
          if (spaces.hasValue && items.isEmpty)
            Text(l10n.mobileGoalNoSpaces, style: secondary),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final space in items)
                choice(
                  spaceId == space.id
                      ? l10n.mobileGoalSelectedSpace(space.name)
                      : space.name,
                  spaceId == space.id,
                  () => onSpace(space.id),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Text(l10n.workModel, style: secondary),
        const SizedBox(height: 6),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: CcButton(
            size: CcButtonSize.lg,
            variant: CcButtonVariant.secondary,
            onPressed: enabled ? () => _pickModel(context) : null,
            child: Text(
              picked != null
                  ? runSettingsLabel(picked, options)
                  : current != null
                  ? runSettingsLabel(current, options)
                  : l10n.workModelConversation,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
