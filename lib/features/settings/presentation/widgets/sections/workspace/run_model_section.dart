import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/field_placeholder.dart';
import 'package:control_center/features/settings/presentation/widgets/run_settings_field.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which of the workspace's two models a [RunModelSection] edits.
enum RunModelSlot {
  /// `default_run_settings`: what a conversation, pipeline node or schedule
  /// runs with when it names no model.
  standard,

  /// `small_task_run_settings`: titles, summaries and other short tasks.
  /// Unset means automatic: the server picks a fast model of the default's
  /// provider.
  smallTask,
}

/// One card of Settings → Workspace → Models: a model and effort the
/// workspace stores, editable by its admins and read-only for everyone else,
/// with one line saying why.
class RunModelSection extends ConsumerStatefulWidget {
  /// Creates a [RunModelSection].
  const RunModelSection({
    super.key,
    required this.workspaceId,
    required this.slot,
  });

  /// The workspace whose setting this edits.
  final String workspaceId;

  /// Which setting.
  final RunModelSlot slot;

  @override
  ConsumerState<RunModelSection> createState() => _RunModelSectionState();
}

class _RunModelSectionState extends ConsumerState<RunModelSection> {
  bool _saving = false;

  Future<void> _save(RunSettings? settings) async {
    final repository = ref.read(workspaceSettingsRepositoryProvider);
    setState(() => _saving = true);
    try {
      await switch (widget.slot) {
        RunModelSlot.standard => setWorkspaceDefaultRunSettings(
          repository,
          widget.workspaceId,
          settings,
        ),
        RunModelSlot.smallTask => setWorkspaceSmallTaskRunSettings(
          repository,
          widget.workspaceId,
          settings,
        ),
      };
    } on Object catch (error) {
      if (mounted) {
        CcToastScope.of(context).show(
          failureMessage(AppLocalizations.of(context), error),
          variant: CcToastVariant.danger,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final standard = widget.slot == RunModelSlot.standard;
    final isAdmin =
        ref.watch(myWorkspaceRoleProvider(widget.workspaceId))?.isAdmin ??
        false;
    final stored = ref.watch(
      standard
          ? workspaceDefaultRunSettingsProvider(widget.workspaceId)
          : workspaceSmallTaskRunSettingsProvider(widget.workspaceId),
    );
    final note = CcTypography.caption.copyWith(color: t.textTertiary);
    final title = standard
        ? l10n.settingsModelsDefaultTitle
        : l10n.settingsModelsSmallTaskTitle;
    return SectionCard(
      label: title,
      subtitle: Text(
        standard
            ? l10n.settingsModelsDefaultDescription
            : l10n.settingsModelsSmallTaskDescription,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: stored.when(
              loading: () => FieldPlaceholder(
                text: l10n.loadingModels,
                kind: FieldPlaceholderKind.loading,
              ),
              error: (e, _) => FieldPlaceholder(
                text: failureMessage(l10n, e),
                kind: FieldPlaceholderKind.error,
              ),
              data: (value) => RunSettingsField(
                key: ValueKey('run-model-${widget.slot.name}'),
                workspaceId: widget.workspaceId,
                value: value,
                semanticLabel: title,
                unsetLabel: standard
                    ? l10n.settingsModelsDefaultUnset
                    : l10n.settingsModelsSmallTaskAutomatic,
                enabled: isAdmin && !_saving,
                onChanged: _save,
              ),
            ),
          ),
          if (standard && stored.value == null && !stored.isLoading)
            Text(l10n.settingsModelsDefaultMissing, style: note),
          if (!isAdmin) Text(l10n.settingsWorkspaceAdminOnly, style: note),
        ],
      ),
    );
  }
}
