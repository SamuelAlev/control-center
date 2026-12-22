import 'package:cc_domain/core/domain/ports/schema_validator_port.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys, kPipelineSpaceStateKey;
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/condition_operators.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_agent_validation.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart'
    show PipelineBodyRegistry;
import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart'
    show kPipelineStartEventTypeKey;
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart'
    show kAgentRunningBodyKeys;
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_references.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable_catalog.dart';
import 'package:cc_domain/features/pipelines/domain/services/state_reducer.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';

/// Severity of a [PipelineIssue].
enum PipelineIssueSeverity {
  /// Blocks saving / running the pipeline.
  error,

  /// Surfaced to the author but does not block (e.g. a key that might come
  /// from the trigger payload at runtime).
  warning,
}

/// The issues a client can word itself, from [PipelineIssue.key].
enum PipelineIssueKind {
  /// Nothing listed before the step provides the variable it reads.
  unknownVariable,

  /// A step writes the variable, but does not run before the reader.
  variableNotUpstream,

  /// A node that runs an agent links no Agent node and defines none inline.
  agentMissing,

  /// A node links a step ([PipelineIssue.key]) that is not an Agent node.
  agentRefInvalid,

  /// An Agent node sets no prompt, no model and no skill.
  agentNodeEmpty,

  /// No step links this Agent node (a warning).
  agentNodeUnlinked,

  /// A node that runs no agent links Agent nodes or defines one.
  agentLinkMisplaced,

  /// A flow edge starts or ends at an Agent node, or a resource step is not
  /// an Agent node.
  agentNodeWired,

  /// A skill entry ([PipelineIssue.key]) is not a skill ref.
  agentSkillInvalid,

  /// An agent names a lane without a model, a model without a lane, or an
  /// effort without either.
  agentModelIncomplete,
}

/// A single problem found by [PipelineValidator].
class PipelineIssue {
  /// Creates a [PipelineIssue].
  const PipelineIssue({
    required this.severity,
    required this.message,
    this.stepId,
    this.kind,
    this.key,
  });

  /// How serious the issue is.
  final PipelineIssueSeverity severity;

  /// Human-readable description (raw — the UI re-phrases / localizes).
  final String message;

  /// The step the issue relates to, if any.
  final String? stepId;

  /// What went wrong, for the issues a client words itself. Null for the
  /// rest, whose [message] is the only description.
  final PipelineIssueKind? kind;

  /// The variable, linked step or skill ref a [kind] issue is about.
  final String? key;

  /// Whether this issue blocks save/run.
  bool get isError => severity == PipelineIssueSeverity.error;
}

/// Thrown by the repository when a non-built-in pipeline fails validation.
///
/// A [ValidationException], so the person saving the pipeline is told what to
/// fix: its message is every blocking issue, written for them.
class PipelineValidationException extends ValidationException {
  /// Creates a [PipelineValidationException].
  PipelineValidationException(this.issues)
    : super(issues.map((i) => i.message).join(' '));

  /// The blocking issues (all [PipelineIssueSeverity.error]).
  final List<PipelineIssue> issues;
}

/// Statically validates a [PipelineDefinition]'s data-flow wiring at author
/// time, so a typo'd `inputKeys`/`{{key}}`, an orphan output, an unreachable
/// terminal, or a dangling router branch surfaces as an error in the editor
/// instead of as a silent empty string at runtime.
class PipelineValidator {
  /// Creates a [PipelineValidator].
  const PipelineValidator({
    this.renderer = const TemplateRenderer(),
    this.reducers = const StateReducer(),
    this.knownBodyKeys = const {},
    this.schemaValidator,
  });

  /// Used to extract `{{key}}` references from prompts/scripts.
  final TemplateRenderer renderer;

  /// Used to validate declared reducer names.
  final StateReducer reducers;

  /// The set of body keys registered in the [PipelineBodyRegistry]. When
  /// non-empty, a step whose `bodyKey` is not in this set is a save-time error
  /// (a typo'd body otherwise only fails at run time). Empty disables the check
  /// (e.g. unit tests without a populated registry).
  final Set<String> knownBodyKeys;

  /// Validates each node's `outputSchema` *document* is well-formed (a
  /// malformed schema otherwise silently validates nothing at run time).
  final SchemaValidatorPort? schemaValidator;

  /// Returns all issues (errors + warnings). Empty means the definition is
  /// structurally sound.
  List<PipelineIssue> validate(PipelineDefinition def) {
    final issues = <PipelineIssue>[];

    // ── Structural: ≥1 trigger (entry nodes), ≥1 terminal ───────────────
    final triggers = def.steps
        .where((s) => s.kind == StepKind.trigger)
        .toList();
    if (triggers.isEmpty) {
      issues.add(
        const PipelineIssue(
          severity: PipelineIssueSeverity.error,
          message:
              'Pipeline has no trigger step; every pipeline must start with '
              'a trigger.',
        ),
      );
    } else {
      final seenEventTypes = <String>{};
      for (final trigger in triggers) {
        if (trigger.triggers.isNotEmpty) {
          // A trigger is an entry node: nothing may feed into it.
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.error,
              stepId: trigger.id,
              message:
                  'Trigger "${trigger.id}" is an entry node and cannot '
                  'have upstream steps.',
            ),
          );
        }
        final eventType = trigger.config.extras[kPipelineStartEventTypeKey];
        if (eventType is String && eventType.isNotEmpty) {
          if (!seenEventTypes.add(eventType)) {
            issues.add(
              PipelineIssue(
                severity: PipelineIssueSeverity.error,
                stepId: trigger.id,
                message:
                    'Trigger "$eventType" is wired twice; each start event '
                    'may appear once.',
              ),
            );
          }
        }
      }
    }
    final terminals = def.steps
        .where((s) => s.kind == StepKind.terminal)
        .toList();
    if (terminals.isEmpty) {
      issues.add(
        const PipelineIssue(
          severity: PipelineIssueSeverity.error,
          message: 'Pipeline has no terminal step, so it can never complete.',
        ),
      );
    }

    // ── Agent steps need a room, and never open one ─────────────────────
    //
    // A room is a repo checkout. Letting an agent step open one makes a
    // checkout a side effect of dispatching, and parallel steps each reach
    // that point before any has published a room — so a fan-out of N
    // reviewers provisions the workspace N times. The room is one decision the
    // pipeline makes in a node the author can see, and every agent step points
    // at it.
    //
    // Caught here rather than at dispatch: a pipeline that cannot run should
    // fail when it is saved, not halfway through a run that has already
    // dispatched its earlier steps.
    final roomProviders = <String>{
      for (final s in def.steps)
        if (_opensARoom(s))
          if (s.config.outputKey case final String key) key,
    };
    for (final s in def.steps) {
      if (s.bodyKey == kGoalPursueBodyKey) {
        for (final message in GoalPursueConfig.errorsOf(s.config)) {
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.error,
              stepId: s.id,
              message: 'Step "${s.id}": $message.',
            ),
          );
        }
      }
      // A step missing what its body needs fails when it runs; refuse it
      // here, while the author can still fix it.
      for (final message in _unconfigured(s, def.pipelineId)) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message: 'Step "${s.id}" $message',
          ),
        );
      }
      if (!_dispatchesAgents(s)) {
        continue;
      }
      final room = s.config.spaceId?.trim() ?? '';
      if (room.isEmpty) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message:
                'Step "${s.id}" dispatches agents but names no conversation. '
                "Set extras['spaceId'] — usually "
                '`{{$kPipelineSpaceStateKey}}`, the room an "Open '
                'conversation" node (`messaging.createSpace`) opens for the '
                'run.',
          ),
        );
        continue;
      }
      if (s.config.repoIds.isNotEmpty) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message:
                'Step "${s.id}" declares a repo scope, but a conversation IS '
                'the checkout and this step joins one rather than opening it. '
                'Move the repos onto the `messaging.createSpace` node that '
                'opens the room.',
          ),
        );
      }
      // A `{{key}}` reference has to be produced by a node that actually opens
      // a room; a literal id points at a space outside this pipeline and is
      // checked at runtime instead (the operator may have deleted it since).
      final ref = renderer.placeholders(room).firstOrNull;
      if (ref != null && !roomProviders.contains(renderer.stateKeyOf(ref))) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message:
                'Step "${s.id}" works in `$room`, but no step in this pipeline '
                'opens that conversation. Add an "Open conversation" node '
                '(`messaging.createSpace`) upstream whose output key is '
                '`${renderer.stateKeyOf(ref)}`.',
          ),
        );
      }
    }

    // ── Agent nodes and the nodes that run them ─────────────────────────
    issues.addAll(pipelineAgentIssues(def));

    // ── Duplicate step ids ──────────────────────────────────────────────
    final seen = <String>{};
    for (final s in def.steps) {
      if (!seen.add(s.id)) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message: 'Duplicate step id "${s.id}".',
          ),
        );
      }
    }

    // ── Edges reference real steps ──────────────────────────────────────
    final ids = def.steps.map((s) => s.id).toSet();
    for (final s in def.steps) {
      for (final t in s.triggers) {
        for (final src in t.sourceStepIds) {
          if (!ids.contains(src)) {
            issues.add(
              PipelineIssue(
                severity: PipelineIssueSeverity.error,
                stepId: s.id,
                message:
                    'Step "${s.id}" lists upstream "$src" which does not '
                    'exist.',
              ),
            );
          } else if (t.routeKey != null) {
            final source = def.step(src);
            if (source != null && source.kind != StepKind.router) {
              issues.add(
                PipelineIssue(
                  severity: PipelineIssueSeverity.error,
                  stepId: s.id,
                  message:
                      'Step "${s.id}" has a routed edge from "$src", but '
                      '"$src" is not a router.',
                ),
              );
            }
          }
        }
      }
      for (final w in s.waitForStepIds) {
        if (!ids.contains(w)) {
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.error,
              stepId: s.id,
              message: 'Join "${s.id}" waits on "$w" which does not exist.',
            ),
          );
        }
      }
    }

    // ── Routers must have at least one routed outgoing edge ─────────────
    for (final r in def.steps.where((s) => s.kind == StepKind.router)) {
      final hasRoutedEdge = def.steps.any(
        (s) => s.triggers.any(
          (t) => t.routeKey != null && t.sourceStepIds.contains(r.id),
        ),
      );
      if (!hasRoutedEdge) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: r.id,
            message:
                'Router "${r.id}" has no routed outgoing edges; downstream '
                'steps need a route key.',
          ),
        );
      }
      // Condition predicate sanity (file-existence / boolean-group routers).
      final predicate = r.config.extras['predicate'];
      if (predicate is Map) {
        for (final msg in _predicateIssues(predicate.cast<String, dynamic>())) {
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.error,
              stepId: r.id,
              message: 'Router "${r.id}" $msg',
            ),
          );
        }
      } else {
        // Switch-mode sanity: a switch with neither cases nor a default can
        // never select a branch and fails on every run.
        final switchKey = r.config.extras['switchKey'];
        if (switchKey is String && switchKey.isNotEmpty) {
          final cases =
              (r.config.extras['cases'] as List?)
                  ?.whereType<String>()
                  .where((c) => c.trim().isNotEmpty)
                  .toList() ??
              const [];
          final fallback = r.config.extras['default'] as String?;
          final hasDefault = fallback != null && fallback.trim().isNotEmpty;
          if (cases.isEmpty && !hasDefault) {
            issues.add(
              PipelineIssue(
                severity: PipelineIssueSeverity.error,
                stepId: r.id,
                message:
                    'Router "${r.id}" is a switch with no cases and no '
                    'default; it can never select a branch.',
              ),
            );
          }
        }
      }
    }

    // ── Data-flow: every consumed key is produced upstream ──────────────
    // Map of state key -> producing step ids.
    final producedBy = <String, List<String>>{};
    for (final s in def.steps) {
      final key = s.config.outputKey;
      if (key != null && key.isNotEmpty) {
        producedBy.putIfAbsent(key, () => []).add(s.id);
      }
    }

    // Duplicate producers without a reducer lose data on merge.
    for (final entry in producedBy.entries) {
      if (entry.value.length > 1) {
        final anyReducer = def.steps
            .where((s) => entry.value.contains(s.id))
            .any(
              (s) =>
                  (s.config.reducer ?? '').isNotEmpty &&
                  s.config.reducer != 'override',
            );
        if (!anyReducer) {
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.warning,
              message:
                  'Output key "${entry.key}" is written by '
                  '${entry.value.length} steps (${entry.value.join(', ')}) '
                  'without a reducer; writes will overwrite each other.',
            ),
          );
        }
      }
    }

    // Reducer names must be known.
    for (final s in def.steps) {
      final r = s.config.reducer;
      if (r != null && r.isNotEmpty && !reducers.isKnown(r)) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message: 'Step "${s.id}" declares unknown reducer "$r".',
          ),
        );
      }
    }

    // Body keys must resolve to a registered step body (when the registry's
    // keys are known to the validator).
    if (knownBodyKeys.isNotEmpty) {
      // Structural kinds (trigger/terminal/join/router/forEach) are executed by
      // the engine directly and carry a sentinel bodyKey; only work-performing
      // `listen` steps look up a registered body.
      for (final s in def.steps.where((s) => s.kind == StepKind.listen)) {
        if (!knownBodyKeys.contains(s.bodyKey)) {
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.error,
              stepId: s.id,
              message: 'Step "${s.id}" uses unknown body "${s.bodyKey}".',
            ),
          );
        }
      }
    }

    // Output-schema documents must themselves be well-formed.
    final validator = schemaValidator;
    if (validator != null) {
      for (final s in def.steps) {
        final schema = s.config.outputSchema;
        if (schema == null) {
          continue;
        }
        for (final problem in validator.validateSchema(schema)) {
          issues.add(
            PipelineIssue(
              severity: PipelineIssueSeverity.error,
              stepId: s.id,
              message: 'Step "${s.id}" output schema is malformed: $problem',
            ),
          );
        }
      }
    }

    // Every variable a step reads is provided before it runs: by a trigger
    // leading to it, a run input, or a step upstream of it.
    final catalog = PipelineVariableCatalog.of(def);
    for (final s in def.steps) {
      final available = catalog.forStep(s.id);
      final flagged = <String>{};
      for (final reference in pipelineStepReferences(s)) {
        final ref = reference.ref;
        if (available.resolve(ref) != null ||
            available.writesItself(ref) ||
            // A trigger whose payload is not listed may send anything.
            (renderer.isTriggerScoped(ref) && available.openPayload) ||
            !flagged.add(ref)) {
          continue;
        }
        final elsewhere = available.writtenElsewhere(ref);
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.warning,
            stepId: s.id,
            kind: elsewhere == null
                ? PipelineIssueKind.unknownVariable
                : PipelineIssueKind.variableNotUpstream,
            key: ref,
            message: elsewhere == null
                ? 'Step "${s.id}" reads "$ref" which no upstream step '
                      'produces (it must come from the trigger payload).'
                : 'Step "${s.id}" reads "$ref", which step '
                      '"${elsewhere.sourceId}" writes, but that step does not '
                      'run before this one. Connect it upstream.',
          ),
        );
      }
    }

    // ── forEach must declare an iterable ────────────────────────────────
    for (final s in def.steps.where((s) => s.kind == StepKind.forEach)) {
      final iterableKey = s.config.extras['iterableKey'];
      if (iterableKey is! String || iterableKey.isEmpty) {
        issues.add(
          PipelineIssue(
            severity: PipelineIssueSeverity.error,
            stepId: s.id,
            message: 'forEach "${s.id}" must declare extras.iterableKey.',
          ),
        );
      }
    }

    return issues;
  }

  /// Returns only the blocking issues.
  List<PipelineIssue> errors(PipelineDefinition def) =>
      validate(def).where((i) => i.isError).toList();
}

/// Walks a condition predicate tree and returns human-readable problems (empty
/// when sound). Mirrors the shapes the `pipeline.condition` body understands.
List<String> _predicateIssues(Map<String, dynamic> node) {
  final type = node['type'];
  switch (type) {
    case 'fileExists':
      final paths = node['paths'];
      final hasPath =
          (paths is List &&
              paths.any((p) => p is String && p.trim().isNotEmpty)) ||
          (paths is String && paths.trim().isNotEmpty) ||
          (node['path'] is String &&
              (node['path'] as String).trim().isNotEmpty);
      return hasPath
          ? const []
          : const ['has a file-exists check with no paths.'];
    case 'comparison':
      final problems = <String>[];
      final left = node['left'];
      if (left is! String || left.trim().isEmpty) {
        problems.add('has a comparison with no "left" operand.');
      }
      final op = node['op'];
      if (op == null) {
        problems.add('has a comparison with no operator.');
      } else if (op is! String || !kConditionComparisonOps.contains(op)) {
        problems.add('has a comparison with an unknown operator "$op".');
      }
      // Every operator except the unary ones needs a right operand.
      if (op is String &&
          !kConditionUnaryOps.contains(op) &&
          node['right'] == null) {
        problems.add('has a comparison "$op" with no "right" operand.');
      }
      return problems;
    case 'and':
    case 'or':
      // Mirror the runtime's `_children` normalization: `of` may be a list or a
      // single map (a one-element group).
      final of = node['of'];
      final children = of is Map
          ? [of]
          : (of is List
                ? of.whereType<Map<Object?, Object?>>().toList()
                : const <Map<Object?, Object?>>[]);
      if (children.isEmpty) {
        return ['has an empty "$type" condition group.'];
      }
      return [
        for (final child in children)
          ..._predicateIssues(child.cast<String, dynamic>()),
      ];
    case 'not':
      final of = node['of'];
      final child = of is Map
          ? of
          : (of is List && of.isNotEmpty ? of.first : null);
      if (child is! Map) {
        return const ['has a "not" condition with no child.'];
      }
      return _predicateIssues(child.cast<String, dynamic>());
    default:
      return ['has an unknown condition type "$type".'];
  }
}

/// What [s] still lacks before its body can run, as the rest of a sentence
/// that starts with the step: the prompt it sends, or the pipeline it runs
/// (never [pipelineId], the one it is part of). The agent a step runs is
/// checked by [pipelineAgentIssues].
List<String> _unconfigured(PipelineStepDefinition s, String pipelineId) {
  bool blank(String? v) => v == null || v.trim().isEmpty;
  final c = s.config;
  final body = s.bodyKey;
  final needsPrompt = const {
    BuiltInBodyKeys.promptAgent,
    BuiltInBodyKeys.forEach,
  }.contains(body);
  final target = c.extras['pipelineId'];
  return [
    if (needsPrompt && blank(c.prompt)) 'has no prompt. Write what it asks.',
    if (body == BuiltInBodyKeys.callFlow)
      if (target is! String || target.trim().isEmpty)
        'runs a sub-pipeline but names none. Pick the pipeline it runs.'
      else if (target == pipelineId)
        'runs this same pipeline. Pick another: a pipeline cannot call itself.',
  ];
}

/// Whether [s] runs an agent in a conversation — the steps that must name a
/// room. Keyed on the body, because that is what actually dispatches.
bool _dispatchesAgents(PipelineStepDefinition s) =>
    kAgentRunningBodyKeys.contains(s.bodyKey);

/// Whether [s] opens a conversation and publishes its id under its output key.
bool _opensARoom(PipelineStepDefinition s) =>
    s.bodyKey == BuiltInBodyKeys.createSpace;
