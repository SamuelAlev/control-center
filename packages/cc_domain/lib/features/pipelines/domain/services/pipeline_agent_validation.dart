import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';

/// The Agent node rules of [PipelineValidator]: every node that runs an agent
/// names one, links point at Agent nodes, Agent nodes define something and
/// stay out of the flow. Each issue carries a [PipelineIssueKind] so the
/// editor words it; [PipelineIssue.key] holds the ref or skill it is about.
List<PipelineIssue> pipelineAgentIssues(PipelineDefinition def) {
  final issues = <PipelineIssue>[];
  final resourceIds = {
    for (final s in def.steps)
      if (s.kind == StepKind.resource) s.id,
  };
  final linked = <String>{for (final s in def.steps) ...s.config.agentRefs};

  void add(
    PipelineStepDefinition s,
    PipelineIssueKind kind,
    String message, {
    String? key,
    PipelineIssueSeverity severity = PipelineIssueSeverity.error,
  }) {
    issues.add(
      PipelineIssue(
        severity: severity,
        stepId: s.id,
        kind: kind,
        key: key,
        message: 'Step "${s.id}" $message',
      ),
    );
  }

  for (final s in def.steps) {
    final agentNode = isPipelineAgentNode(s);
    if (s.kind == StepKind.resource && !agentNode) {
      add(
        s,
        PipelineIssueKind.agentNodeWired,
        'is a resource step with body "${s.bodyKey}"; only an Agent node '
        '(`${BuiltInBodyKeys.agentDefine}`) can be one.',
      );
    }
    if (s.bodyKey == BuiltInBodyKeys.agentDefine && !agentNode) {
      add(
        s,
        PipelineIssueKind.agentNodeWired,
        'is an Agent node but not a resource step; it must never run.',
      );
    }

    // No flow edge starts or ends at a resource step.
    if (s.kind == StepKind.resource &&
        (s.triggers.isNotEmpty || s.waitForStepIds.isNotEmpty)) {
      add(
        s,
        PipelineIssueKind.agentNodeWired,
        'is an Agent node and has upstream steps. It is never scheduled: link '
        'it to the agent input of the nodes that run it instead.',
      );
    }
    final wiredFrom = {
      for (final t in s.triggers) ...t.sourceStepIds,
      ...s.waitForStepIds,
    }.where(resourceIds.contains);
    for (final source in wiredFrom) {
      add(
        s,
        PipelineIssueKind.agentNodeWired,
        'follows Agent node "$source". An Agent node is never scheduled: '
        'link it to the agent input instead.',
        key: source,
      );
    }

    if (agentNode) {
      final spec = s.config.agent;
      if (spec == null || !spec.definesAnything) {
        add(
          s,
          PipelineIssueKind.agentNodeEmpty,
          'is an Agent node that defines nothing. Give it a prompt, a model '
          'or skills.',
        );
      }
      if (!linked.contains(s.id)) {
        add(
          s,
          PipelineIssueKind.agentNodeUnlinked,
          'is an Agent node no step runs. Link it to a node that runs an '
          'agent, or remove it.',
          severity: PipelineIssueSeverity.warning,
        );
      }
    }

    final runsAgent = pipelineStepRunsAgent(s);
    if (!runsAgent && s.config.agentRefs.isNotEmpty) {
      add(
        s,
        PipelineIssueKind.agentLinkMisplaced,
        'links Agent nodes but runs no agent.',
      );
    }
    if (!runsAgent && !agentNode && s.config.agent != null) {
      add(
        s,
        PipelineIssueKind.agentLinkMisplaced,
        'defines an agent but runs none.',
      );
    }

    if (runsAgent) {
      for (final ref in s.config.agentRefs) {
        final target = def.step(ref);
        if (target == null || !isPipelineAgentNode(target)) {
          add(
            s,
            PipelineIssueKind.agentRefInvalid,
            'links "$ref", which is not an Agent node of this pipeline.',
            key: ref,
          );
        }
      }
      if (!pipelineStepNamesAgent(s)) {
        add(
          s,
          PipelineIssueKind.agentMissing,
          'runs an agent but names none. Link an Agent node or define one '
          'here.',
        );
      }
    }

    if (s.config.agent case final PipelineAgentSpec spec) {
      for (final ref in spec.skills ?? const <String>[]) {
        if (SkillRef.tryParse(ref) == null) {
          add(
            s,
            PipelineIssueKind.agentSkillInvalid,
            'offers "$ref", which is not a skill reference (`slug` or '
            '`repo:<repoId>:<slug>`).',
            key: ref,
          );
        }
      }
      final hasAdapter = spec.adapterId?.trim().isNotEmpty ?? false;
      final hasModel = spec.modelId?.trim().isNotEmpty ?? false;
      final hasEffort = spec.effort?.trim().isNotEmpty ?? false;
      if (hasAdapter != hasModel || (hasEffort && !hasModel)) {
        add(
          s,
          PipelineIssueKind.agentModelIncomplete,
          'names part of a model. Pick the lane and the model together.',
        );
      }
    }
  }
  return issues;
}
