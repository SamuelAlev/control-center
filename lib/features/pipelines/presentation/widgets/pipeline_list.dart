import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_actions.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_labels.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The workspace's pipelines.
class PipelineList extends StatelessWidget {
  /// Creates a [PipelineList].
  const PipelineList({super.key, required this.pipelines});

  /// What the server holds.
  final AsyncValue<List<PipelineDefinition>> pipelines;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // A reload keeps the rows on screen instead of flashing the spinner.
    final shown = !pipelines.hasError && pipelines.hasValue
        ? AsyncValue<List<PipelineDefinition>>.data(pipelines.requireValue)
        : pipelines;
    return shown.when(
      loading: () => const Center(child: CcSpinner()),
      error: (error, _) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        child: CcAlert(variant: CcAlertVariant.danger, title: '$error'),
      ),
      data: (records) => records.isEmpty
          ? CcEmptyState(
              icon: AppIcons.workflow,
              message: l10n.pipelinesEmpty,
            )
          : SingleChildScrollView(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.xl,
              ),
              child: SectionCard(
                label: l10n.pipelinesTitle,
                count: records.length,
                padding: EdgeInsets.zero,
                headerPadding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  14,
                  AppSpacing.lg,
                  0,
                ),
                child: SettingsGroup(
                  separator: SettingsGroupSeparator.rule,
                  children: [
                    for (final pipeline in sortPipelines(records))
                      _PipelineRow(
                        key: ValueKey(pipeline.pipelineId),
                        pipeline: pipeline,
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}

/// The order the list reads in: what a member can act on comes first. Within
/// that, what runs is before what is off, and the member's own pipelines are
/// before the built-in ones. Each group is by name.
///
/// 1. enabled, the member's own
/// 2. enabled, built-in
/// 3. disabled, the member's own
/// 4. disabled, built-in
/// 5. built-in that cannot be switched off
List<PipelineDefinition> sortPipelines(
  Iterable<PipelineDefinition> pipelines,
) {
  int group(PipelineDefinition t) => pipelineIsAlwaysOn(t)
      ? 4
      : (t.isEnabled ? 0 : 2) + (t.isBuiltIn ? 1 : 0);
  return pipelines.toList()..sort((a, b) {
    final byGroup = group(a).compareTo(group(b));
    if (byGroup != 0) {
      return byGroup;
    }
    final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    return byName != 0 ? byName : a.pipelineId.compareTo(b.pipelineId);
  });
}

/// Opens the pipeline on a click. The switch stays in view because it shows
/// state, and a row switched off steps back; duplicating and deleting sit in
/// the menu beside it. A built-in has no delete: it can only be switched off.
class _PipelineRow extends ConsumerWidget {
  const _PipelineRow({super.key, required this.pipeline});

  final PipelineDefinition pipeline;

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final toasts = CcToastScope.of(context);
    final repo = ref.read(pipelineRepositoryProvider);
    final ok = await showCcDialog<bool>(
      context: context,
      builder: (ctx) => CcDialog(
        title: l10n.pipelineDeleteConfirmTitle,
        content: Text(l10n.pipelineDeleteConfirmBody(pipeline.name)),
        actions: [
          CcButton(
            onPressed: () => Navigator.pop(ctx, false),
            variant: CcButtonVariant.secondary,
            child: Text(l10n.cancel),
          ),
          CcButton(
            onPressed: () => Navigator.pop(ctx, true),
            variant: CcButtonVariant.destructive,
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true) {
      return;
    }
    try {
      await repo.deleteById(pipeline.workspaceId, pipeline.pipelineId);
    } on Object catch (e) {
      toasts.show(l10n.errorWithDetail('$e'), variant: CcToastVariant.danger);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    return SettingsEntityRow(
      icon: pipeline.isBuiltIn ? AppIcons.boxes : AppIcons.workflow,
      title: pipeline.name,
      subtitle: pipeline.description,
      statusLabel: pipeline.isBuiltIn
          ? l10n.pipelineBuiltInBadge
          : null,
      muted: !pipeline.isEnabled,
      meta: [_PipelineTriggerChips(pipeline: pipeline)],
      onPressed: () => context.go(
        pipelineEditorRoute(pipeline.workspaceId, pipeline.pipelineId),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PipelineSwitch(
            pipeline: pipeline,
            semanticLabel: pipeline.name,
          ),
          const SizedBox(width: AppSpacing.sm),
          CcMenu(
            semanticLabel: l10n.pipelineMoreActions,
            targetAnchor: AlignmentDirectional.bottomEnd,
            followerAnchor: AlignmentDirectional.topEnd,
            items: [
              CcMenuItem(
                label: l10n.pipelineDuplicate,
                icon: AppIcons.copy,
                onSelected: () => unawaited(
                  duplicatePipelineAndOpen(
                    context,
                    ref,
                    workspaceId: pipeline.workspaceId,
                    pipelineId: pipeline.pipelineId,
                  ),
                ),
              ),
              if (!pipeline.isBuiltIn) ...[
                const CcMenuItem.divider(),
                CcMenuItem(
                  label: l10n.delete,
                  icon: AppIcons.trash2,
                  destructive: true,
                  onSelected: () => unawaited(_confirmDelete(context, ref)),
                ),
              ],
            ],
            // Inert target: the menu's own tappable drives it and paints the
            // hover wash.
            washTarget: true,
            target: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: CcIcon(
                AppIcons.moreHorizontal,
                size: 16,
                color: ds.fgSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact, read-only summary of a pipeline's triggers, shown on each pipeline
/// row so the trigger is visible at a glance. Shows *all* configured triggers
/// — enabled ones filled, disabled ones muted/outlined (with their schedule or
/// match detail) so a configured-but-off trigger (e.g. an opt-in cron) is still
/// discoverable.
class _PipelineTriggerChips extends ConsumerWidget {
  const _PipelineTriggerChips({required this.pipeline});

  final PipelineDefinition pipeline;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final triggers =
        ref
            .watch(pipelineTriggersForWorkspaceProvider(pipeline.workspaceId))
            .value
            ?.where((t) => t.pipelineId == pipeline.pipelineId)
            .toList() ??
        const [];
    if (triggers.isEmpty) {
      return Text(
        l10n.triggerSummaryNone,
        style: CcTypography.caption.copyWith(color: ds.textTertiary),
      );
    }
    triggers.sort((a, b) {
      if (a.enabled != b.enabled) {
        return a.enabled ? -1 : 1;
      }
      return a.eventType.compareTo(b.eventType);
    });
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final t in triggers)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs,
            ),
            decoration: BoxDecoration(
              color: t.enabled ? ds.bgSecondary : const Color(0x00000000),
              borderRadius: AppRadii.brSm,
              border: t.enabled ? null : Border.all(color: ds.borderSecondary),
            ),
            child: Text(
              t.enabled
                  ? triggerDetailLabel(l10n, t)
                  : '${triggerDetailLabel(l10n, t)} · ${l10n.triggerDisabledTag}',
              style: CcTypography.caption.copyWith(
                color: t.enabled ? ds.textPrimary : ds.textTertiary,
              ),
            ),
          ),
      ],
    );
  }
}
