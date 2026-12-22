import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart'
    show NodeType;
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_agent_issues.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_agent_spec_editor.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_header.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The inspector of an Agent node (`agent.definition`): its name, prompt,
/// model and effort and skill checklist, and the nodes it is linked to.
///
/// An Agent node never runs, so it has none of the data, flow or failure
/// sections of a step.
class PipelineAgentNodeInspector extends StatelessWidget {
  /// Creates a [PipelineAgentNodeInspector].
  const PipelineAgentNodeInspector({
    super.key,
    required this.workspaceId,
    required this.step,
    required this.nodeType,
    required this.definition,
    required this.issues,
    required this.onChange,
    required this.onUnlink,
    required this.onOpenStep,
    required this.onDelete,
  });

  /// The workspace whose models and skills are offered.
  final String workspaceId;

  /// The Agent node.
  final PipelineStepDefinition step;

  /// The library entry the node was made from, for its title and help.
  final NodeType? nodeType;

  /// The pipeline, for the nodes that link [step].
  final PipelineDefinition definition;

  /// [step]'s validation issues.
  final List<PipelineIssue> issues;

  /// Called with the edited node.
  final ValueChanged<PipelineStepDefinition> onChange;

  /// Removes the link from [step] to the node with the given id.
  final ValueChanged<String> onUnlink;

  /// Selects another node.
  final ValueChanged<String> onOpenStep;

  /// Deletes [step].
  final VoidCallback onDelete;

  String _nameOf(String id) => definition.step(id)?.config.label ?? id;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final users = [
      for (final s in definition.steps)
        if (s.config.agentRefs.contains(step.id)) s,
    ];
    return ColoredBox(
      color: tokens.bgPrimary,
      child: ListView(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.xl),
        children: [
          NodeConfigHeader(
            key: ValueKey('header-${step.id}'),
            title: nodeType?.displayName ?? l10n.pipelineAgentNodeTitle,
            stepId: step.id,
            description: nodeType?.description,
            onDelete: onDelete,
          ),
          PipelineNodeIssues(issues: issues, nameOf: _nameOf),
          Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
            child: PipelineAgentSpecEditor(
              key: ValueKey('agent-node-${step.id}'),
              workspaceId: workspaceId,
              spec: step.config.agent,
              modelUnsetLabel: l10n.pipelineAgentModelUnsetDefault,
              onChanged: (spec) => onChange(
                PipelineStepDefinition(
                  id: step.id,
                  kind: step.kind,
                  bodyKey: step.bodyKey,
                  config: step.config.copyWith(
                    agent: spec,
                    label: spec.label ?? step.config.label,
                  ),
                  x: step.x,
                  y: step.y,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  l10n.pipelineAgentUsedBy,
                  style: CcTypography.label.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                if (users.isEmpty)
                  Text(
                    l10n.pipelineAgentUsedByNone,
                    style: CcTypography.caption.copyWith(
                      color: tokens.textTertiary,
                    ),
                  ),
                for (final user in users)
                  Row(
                    key: ValueKey('agent-user-${user.id}'),
                    children: [
                      Expanded(
                        child: Text(
                          user.config.label ?? user.id,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CcTypography.bodySm.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      CcIconButton(
                        icon: AppIcons.crosshair,
                        tooltip: l10n.pipelineAgentsOpen,
                        size: CcButtonSize.sm,
                        onPressed: () => onOpenStep(user.id),
                      ),
                      CcIconButton(
                        icon: AppIcons.unlink,
                        tooltip: l10n.pipelineAgentsUnlink,
                        size: CcButtonSize.sm,
                        onPressed: () => onUnlink(user.id),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
