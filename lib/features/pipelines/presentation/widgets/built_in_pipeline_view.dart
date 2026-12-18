import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_actions.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_canvas.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_inspector_split.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_labels.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_node_panel.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// A built-in pipeline, read-only.
///
/// The graph is shown as it ships and nothing on it can be changed: the one
/// switch is whether the pipeline is on. A member who wants a different graph
/// duplicates it, which opens the copy in the editor.
///
/// Its triggers stay adjustable (on or off, a schedule, a filter). Those are
/// this workspace's settings for the pipeline, kept across updates, not part
/// of the pipeline; adding or removing one is an edit, so it is not offered.
class BuiltInPipelineView extends ConsumerStatefulWidget {
  /// Creates a [BuiltInPipelineView].
  const BuiltInPipelineView({super.key, required this.pipeline});

  /// The stored pipeline, as the pipelines stream last gave it.
  final PipelineDefinition pipeline;

  @override
  ConsumerState<BuiltInPipelineView> createState() =>
      _BuiltInPipelineViewState();
}

class _BuiltInPipelineViewState extends ConsumerState<BuiltInPipelineView> {
  String? _triggerId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final pipeline = widget.pipeline;
    final triggers = sortPipelineTriggers(
      ref
              .watch(pipelineTriggersForWorkspaceProvider(pipeline.workspaceId))
              .value
              ?.where((t) => t.pipelineId == pipeline.pipelineId) ??
          const [],
    );
    final selected = triggers.any((t) => t.id == _triggerId)
        ? _triggerId
        : triggers.firstOrNull?.id;

    return PageWrapper(
      title: pipeline.name,
      subtitle: pipeline.description,
      actions: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PipelineSwitch(
              pipeline: pipeline,
              semanticLabel: l10n.enabled,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              l10n.enabled,
              style: CcTypography.body.copyWith(color: ds.textPrimary),
            ),
          ],
        ),
        CcButton(
          onPressed: () => unawaited(
            duplicatePipelineAndOpen(
              context,
              ref,
              workspaceId: pipeline.workspaceId,
              pipelineId: pipeline.pipelineId,
            ),
          ),
          icon: AppIcons.copy,
          size: CcButtonSize.sm,
          variant: CcButtonVariant.primary,
          child: Text(l10n.pipelineDuplicate),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ReadOnlyStrip(
            onBack: () =>
                context.go(settingsPipelinesRoute(pipeline.workspaceId)),
          ),
          Expanded(
            child: PipelineInspectorSplit(
              panel: selected == null
                  ? null
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (triggers.length > 1)
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              AppSpacing.lg,
                              AppSpacing.md,
                              AppSpacing.lg,
                              AppSpacing.sm,
                            ),
                            child: CcSelect<String>(
                              label: l10n.pipelineTriggerLabel,
                              options: [
                                for (final t in triggers)
                                  CcSelectOption(
                                    value: t.id,
                                    label: triggerEventLabel(l10n, t.eventType),
                                  ),
                              ],
                              value: selected,
                              onChanged: (id) =>
                                  setState(() => _triggerId = id),
                            ),
                          ),
                        Expanded(
                          child: TriggerNodePanel(
                            workspaceId: pipeline.workspaceId,
                            pipelineId: pipeline.pipelineId,
                            triggerId: selected,
                            // Inputs and the run cap are the pipeline's own
                            // fields, and so read-only here.
                            runSettings: ({required showInputs}) =>
                                const SizedBox.shrink(),
                          ),
                        ),
                      ],
                    ),
              child: PipelineCanvas(definition: pipeline),
            ),
          ),
        ],
      ),
    );
  }
}

/// The way back, and why nothing here can be edited.
class _ReadOnlyStrip extends StatelessWidget {
  const _ReadOnlyStrip({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    return DecoratedBox(
      decoration: BoxDecoration(
        border: BorderDirectional(
          bottom: BorderSide(color: ds.borderSecondary),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            CcButton(
              onPressed: onBack,
              icon: AppIcons.arrowLeft,
              size: CcButtonSize.sm,
              variant: CcButtonVariant.secondary,
              child: Text(l10n.back),
            ),
            const SizedBox(width: AppSpacing.lg),
            CcIcon(AppIcons.lock, size: 14, color: ds.fgTertiary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                l10n.pipelineReadOnlyNotice,
                style: CcTypography.bodySm.copyWith(color: ds.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
