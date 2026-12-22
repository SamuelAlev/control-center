import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart'
    show kGoalPursueBodyKey;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:collection/collection.dart';

/// The body keys of the nodes that run an agent: they take [agentRefs] and
/// an inline agent block, and open the step's conversation with what
/// [resolvePipelineStepAgent] returns.
///
/// [agentRefs]: PipelineNodeConfig.agentRefs
const Set<String> kAgentRunningBodyKeys = {
  BuiltInBodyKeys.promptAgent,
  BuiltInBodyKeys.forEach,
  BuiltInBodyKeys.humanGate,
  kGoalPursueBodyKey,
};

/// Whether [step] is an Agent node: a [StepKind.resource] step bound to
/// [BuiltInBodyKeys.agentDefine].
bool isPipelineAgentNode(PipelineStepDefinition step) =>
    step.kind == StepKind.resource &&
    step.bodyKey == BuiltInBodyKeys.agentDefine;

/// Whether [step] runs an agent (see [kAgentRunningBodyKeys]).
bool pipelineStepRunsAgent(PipelineStepDefinition step) =>
    step.kind.doesWork && kAgentRunningBodyKeys.contains(step.bodyKey);

/// Whether [step] names the agent it runs: it links an Agent node or its
/// inline block defines something ([PipelineAgentSpec.definesAnything]).
bool pipelineStepNamesAgent(PipelineStepDefinition step) =>
    step.config.agentRefs.isNotEmpty ||
    (step.config.agent?.definesAnything ?? false);

/// Whether the editor may draw a link from [source]'s output to [target].
///
/// [toAgentInput] says the link lands on [target]'s agent input port rather
/// than its flow input. An Agent node's output connects only to the agent
/// input of a node that runs an agent, once per pair, and nothing else
/// connects to an agent input. No flow link starts or ends at an Agent node,
/// and no node links to itself.
bool pipelineLinkAllowed({
  required PipelineStepDefinition source,
  required PipelineStepDefinition target,
  required bool toAgentInput,
}) {
  if (source.id == target.id) {
    return false;
  }
  if (isPipelineAgentNode(source)) {
    return toAgentInput &&
        pipelineStepRunsAgent(target) &&
        !target.config.agentRefs.contains(source.id);
  }
  return !toAgentInput &&
      source.kind != StepKind.resource &&
      target.kind != StepKind.resource;
}

/// [definition] with Agent node [agentStepId] linked to [targetStepId] (added
/// last in the target's link order). Unchanged when [pipelineLinkAllowed]
/// refuses the link or either step is missing.
PipelineDefinition linkPipelineAgent(
  PipelineDefinition definition, {
  required String agentStepId,
  required String targetStepId,
}) {
  final source = definition.step(agentStepId);
  final target = definition.step(targetStepId);
  if (source == null ||
      target == null ||
      !pipelineLinkAllowed(
        source: source,
        target: target,
        toAgentInput: true,
      )) {
    return definition;
  }
  return _withRefs(definition, targetStepId, [
    ...target.config.agentRefs,
    agentStepId,
  ]);
}

/// [definition] without the link from Agent node [agentStepId] to
/// [targetStepId].
PipelineDefinition unlinkPipelineAgent(
  PipelineDefinition definition, {
  required String agentStepId,
  required String targetStepId,
}) {
  final target = definition.step(targetStepId);
  if (target == null || !target.config.agentRefs.contains(agentStepId)) {
    return definition;
  }
  return _withRefs(definition, targetStepId, [
    for (final ref in target.config.agentRefs)
      if (ref != agentStepId) ref,
  ]);
}

/// [definition] with every link to the steps [removedIds] dropped: what the
/// editor applies after deleting an Agent node.
PipelineDefinition stripPipelineAgentRefs(
  PipelineDefinition definition,
  Set<String> removedIds,
) {
  if (!definition.steps.any(
    (step) => step.config.agentRefs.any(removedIds.contains),
  )) {
    return definition;
  }
  return definition.copyWith(
    steps: List.unmodifiable([
      for (final step in definition.steps)
        if (step.config.agentRefs.any(removedIds.contains))
          _copyStep(
            step,
            refs: [
              for (final ref in step.config.agentRefs)
                if (!removedIds.contains(ref)) ref,
            ],
          )
        else
          step,
    ]),
  );
}

PipelineDefinition _withRefs(
  PipelineDefinition definition,
  String stepId,
  List<String> refs,
) => definition.copyWith(
  steps: List.unmodifiable([
    for (final step in definition.steps)
      if (step.id == stepId) _copyStep(step, refs: refs) else step,
  ]),
);

PipelineStepDefinition _copyStep(
  PipelineStepDefinition step, {
  required List<String> refs,
}) => PipelineStepDefinition(
  id: step.id,
  kind: step.kind,
  bodyKey: step.bodyKey,
  triggers: step.triggers,
  waitForStepIds: step.waitForStepIds,
  config: step.config.copyWith(agentRefs: List.unmodifiable(refs)),
  x: step.x,
  y: step.y,
);

/// What a node that runs an agent opens its conversation with.
class ResolvedStepAgent {
  /// Creates a [ResolvedStepAgent].
  const ResolvedStepAgent({this.instructions, this.skills, this.settings});

  /// System prompt text: the linked Agent nodes' prompts in link order, then
  /// the inline prompt, separated by a blank line. Null when none is set.
  final String? instructions;

  /// The skill refs offered: the union, in first-seen order, of every list
  /// the linked nodes and the inline block state. Null when none states a
  /// list (every skill stays offered).
  final List<String>? skills;

  /// The inline block's run settings, else those of the first linked node
  /// that sets them; null means the workspace default applies.
  final RunSettings? settings;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResolvedStepAgent &&
          instructions == other.instructions &&
          const ListEquality<String>().equals(skills, other.skills) &&
          settings == other.settings;

  @override
  int get hashCode => Object.hash(
    instructions,
    skills == null ? null : const ListEquality<String>().hash(skills),
    settings,
  );

  @override
  String toString() =>
      'ResolvedStepAgent(settings: $settings, skills: $skills, '
      'instructions: ${instructions?.length ?? 0} chars)';
}

/// The agent [step] of [definition] runs: its linked Agent nodes
/// ([PipelineNodeConfig.agentRefs], in link order) combined with its inline
/// block ([PipelineNodeConfig.agent]). See [ResolvedStepAgent] for the rule
/// per field. A ref that names no Agent node contributes nothing; the
/// validator refuses such a definition before it runs.
///
/// [PipelineNodeConfig.agentRefs]: PipelineNodeConfig.agentRefs
/// [PipelineNodeConfig.agent]: PipelineNodeConfig.agent
ResolvedStepAgent resolvePipelineStepAgent(
  PipelineStepDefinition step,
  PipelineDefinition definition,
) {
  final linked = <PipelineAgentSpec>[
    for (final ref in step.config.agentRefs)
      if (definition.step(ref) case final node?
          when isPipelineAgentNode(node) && node.config.agent != null)
        node.config.agent!,
  ];
  final inline = step.config.agent;
  final sources = [...linked, ?inline];

  final prompts = [
    for (final spec in sources)
      if (spec.promptText case final String text) text,
  ];

  List<String>? skills;
  for (final spec in sources) {
    final stated = spec.skills;
    if (stated == null) {
      continue;
    }
    final union = skills ??= <String>[];
    for (final ref in stated) {
      final trimmed = ref.trim();
      if (trimmed.isNotEmpty && !union.contains(trimmed)) {
        union.add(trimmed);
      }
    }
  }

  RunSettings? settings = inline?.settings;
  if (settings == null) {
    for (final spec in linked) {
      if (spec.settings case final RunSettings found) {
        settings = found;
        break;
      }
    }
  }

  return ResolvedStepAgent(
    instructions: prompts.isEmpty ? null : prompts.join('\n\n'),
    skills: skills == null ? null : List.unmodifiable(skills),
    settings: settings,
  );
}
