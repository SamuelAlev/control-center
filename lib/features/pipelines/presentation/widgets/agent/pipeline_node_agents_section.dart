import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/pipeline_agent_spec_editor.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The agent a node that runs one uses: the Agent nodes linked to its agent
/// input, in link order (reorder, unlink, open), what that resolves to, and a
/// "Define here" block with the Agent node's fields for an agent of its own.
///
/// Only [step]'s own config changes here ([onConfig]); a link is drawn on
/// the canvas.
class PipelineNodeAgentsSection extends StatelessWidget {
  /// Creates a [PipelineNodeAgentsSection].
  const PipelineNodeAgentsSection({
    super.key,
    required this.workspaceId,
    required this.step,
    required this.definition,
    required this.onConfig,
    required this.onOpenStep,
  });

  /// The workspace whose models and skills are offered.
  final String workspaceId;

  /// The node that runs the agent.
  final PipelineStepDefinition step;

  /// The pipeline [step] belongs to, which holds the linked Agent nodes.
  final PipelineDefinition definition;

  /// Called with [step]'s new config.
  final ValueChanged<PipelineNodeConfig> onConfig;

  /// Selects another node on the canvas.
  final ValueChanged<String> onOpenStep;

  void _setRefs(List<String> refs) =>
      onConfig(step.config.copyWith(agentRefs: List.unmodifiable(refs)));

  void _move(int from, int to) {
    final refs = [...step.config.agentRefs];
    final ref = refs.removeAt(from);
    refs.insert(to, ref);
    _setRefs(refs);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final refs = step.config.agentRefs;
    final resolved = resolvePipelineStepAgent(step, definition);
    final settings = resolved.settings;
    final skills = resolved.skills;
    final caption = CcTypography.caption.copyWith(color: tokens.textTertiary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        if (refs.isEmpty)
          Text(l10n.pipelineAgentsNoneLinked, style: caption)
        else
          for (var i = 0; i < refs.length; i++)
            _LinkedAgentRow(
              key: ValueKey('linked-agent-${refs[i]}'),
              node: definition.step(refs[i]),
              stepId: refs[i],
              onUp: i == 0 ? null : () => _move(i, i - 1),
              onDown: i == refs.length - 1 ? null : () => _move(i, i + 1),
              onUnlink: () => _setRefs([
                for (final ref in refs)
                  if (ref != refs[i]) ref,
              ]),
              onOpen: () => onOpenStep(refs[i]),
            ),
        Text(
          l10n.pipelineAgentsResolved(
            settings == null
                ? l10n.pipelineAgentModelWorkspaceDefault
                : modelRefOf(settings),
            skills == null
                ? l10n.pipelineAgentSkillsAllShort
                : l10n.pipelineAgentSkillsSome(skills.length),
          ),
          style: caption,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
          child: Text(
            l10n.pipelineAgentDefineHere,
            style: CcTypography.label.copyWith(color: tokens.textPrimary),
          ),
        ),
        Text(l10n.pipelineAgentDefineHereHelp, style: caption),
        PipelineAgentSpecEditor(
          key: ValueKey('inline-agent-${step.id}'),
          workspaceId: workspaceId,
          spec: step.config.agent,
          showName: false,
          modelUnsetLabel: refs.isEmpty
              ? l10n.pipelineAgentModelUnsetDefault
              : l10n.pipelineAgentModelUnsetLinked,
          onChanged: (spec) => onConfig(
            _isEmpty(spec)
                ? step.config.copyWith(clearAgent: true)
                : step.config.copyWith(agent: spec),
          ),
        ),
      ],
    );
  }

  bool _isEmpty(PipelineAgentSpec spec) => spec.toJson().isEmpty;
}

class _LinkedAgentRow extends StatelessWidget {
  const _LinkedAgentRow({
    super.key,
    required this.node,
    required this.stepId,
    required this.onUp,
    required this.onDown,
    required this.onUnlink,
    required this.onOpen,
  });

  final PipelineStepDefinition? node;
  final String stepId;
  final VoidCallback? onUp;
  final VoidCallback? onDown;
  final VoidCallback onUnlink;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final agentNode = node != null && isPipelineAgentNode(node!);
    final spec = agentNode ? node!.config.agent : null;
    final name = spec?.label ?? node?.config.label ?? stepId;
    final settings = spec?.settings;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: tokens.borderSecondary),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.sm,
          AppSpacing.xs,
          AppSpacing.xs,
          AppSpacing.xs,
        ),
        child: Row(
          children: [
            Icon(
              agentNode ? AppIcons.bot : AppIcons.circleAlert,
              size: 14,
              color: agentNode ? tokens.textSecondary : tokens.fgErrorPrimary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CcTypography.bodySm.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  Text(
                    !agentNode
                        ? l10n.pipelineAgentsNotAnAgent
                        : settings == null
                        ? l10n.pipelineAgentModelUnsetDefault
                        : modelRefOf(settings),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CcTypography.caption.copyWith(
                      color: tokens.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            CcIconButton(
              icon: AppIcons.arrowUp,
              tooltip: l10n.pipelineAgentsMoveUp,
              size: CcButtonSize.sm,
              onPressed: onUp,
            ),
            CcIconButton(
              icon: AppIcons.arrowDown,
              tooltip: l10n.pipelineAgentsMoveDown,
              size: CcButtonSize.sm,
              onPressed: onDown,
            ),
            if (node != null)
              CcIconButton(
                icon: AppIcons.crosshair,
                tooltip: l10n.pipelineAgentsOpen,
                size: CcButtonSize.sm,
                onPressed: onOpen,
              ),
            CcIconButton(
              icon: AppIcons.unlink,
              tooltip: l10n.pipelineAgentsUnlink,
              size: CcButtonSize.sm,
              onPressed: onUnlink,
            ),
          ],
        ),
      ),
    );
  }
}
