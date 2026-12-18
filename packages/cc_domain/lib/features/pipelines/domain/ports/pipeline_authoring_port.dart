import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_arming_policy.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';

/// The refusal kind of a change a pipeline's own run makes to that pipeline:
/// editing, enabling or arming the pipeline that started it.
const String kSelfModifyingAutomationKind = 'self_modifying_automation';

/// A pipeline trigger as anything but the person's own client sees it: every
/// field but the webhook token, which is both the inbound route and the HMAC
/// secret and so never leaves the server through an agent's tools.
final class PipelineTriggerView {
  /// Creates a [PipelineTriggerView].
  const PipelineTriggerView({
    required this.id,
    required this.pipelineId,
    required this.eventType,
    required this.enabled,
    required this.armed,
    required this.hasWebhookToken,
    required this.armedByCount,
    required this.createdAt,
    this.cronExpression,
    this.timezone,
    this.nextRunAt,
    this.lastFiredAt,
    this.eventFilters = const {},
    this.match = const {},
    this.catchUpPolicy = CronCatchUpPolicy.catchUpLatestOnly,
  });

  /// The view of [trigger], its token left out.
  factory PipelineTriggerView.of(PipelineTrigger trigger) =>
      PipelineTriggerView(
        id: trigger.id,
        pipelineId: trigger.pipelineId,
        eventType: trigger.eventType,
        enabled: trigger.enabled,
        armed: pipelineTriggerIsArmed(trigger),
        hasWebhookToken: (trigger.webhookToken ?? '').isNotEmpty,
        armedByCount: trigger.armedByUserIds.length,
        createdAt: trigger.createdAt,
        cronExpression: trigger.cronExpression,
        timezone: trigger.timezone,
        nextRunAt: trigger.nextRunAt,
        lastFiredAt: trigger.lastFiredAt,
        eventFilters: trigger.eventFilters,
        match: trigger.match,
        catchUpPolicy: trigger.catchUpPolicy,
      );

  /// The trigger's id.
  final String id;

  /// The pipeline it starts.
  final String pipelineId;

  /// The event it fires on (`schedule`, `webhook`, `manual` or a domain
  /// event's type).
  final String eventType;

  /// Whether it is switched on.
  final bool enabled;

  /// Whether it starts its pipeline on its own (enabled and not `manual`).
  final bool armed;

  /// Whether a webhook URL exists for it. The URL itself is shown only to a
  /// person, on the trigger's page.
  final bool hasWebhookToken;

  /// How many people are recorded as having armed it.
  final int armedByCount;

  /// When it was created.
  final DateTime createdAt;

  /// A schedule's `every:<n>` or 5-field cron.
  final String? cronExpression;

  /// A schedule's IANA time zone.
  final String? timezone;

  /// When a schedule fires next.
  final DateTime? nextRunAt;

  /// When it last fired.
  final DateTime? lastFiredAt;

  /// Payload fields an event must match.
  final Map<String, dynamic> eventFilters;

  /// Extra match rules.
  final Map<String, dynamic> match;

  /// What a schedule does about slots it missed while the server was down.
  final CronCatchUpPolicy catchUpPolicy;

  /// The trigger this view shows, without its token: what an edit through
  /// it starts from (the server keeps the stored token on an update).
  PipelineTrigger toTrigger({required String workspaceId}) => PipelineTrigger(
    id: id,
    eventType: eventType,
    pipelineId: pipelineId,
    workspaceId: workspaceId,
    enabled: enabled,
    cronExpression: cronExpression,
    timezone: timezone,
    nextRunAt: nextRunAt,
    eventFilters: eventFilters,
    match: match,
    lastFiredAt: lastFiredAt,
    catchUpPolicy: catchUpPolicy,
    createdAt: createdAt,
  );
}

/// A pipeline with its triggers.
final class PipelineEntry {
  /// Creates a [PipelineEntry].
  const PipelineEntry({required this.pipeline, required this.triggers});

  /// The pipeline.
  final PipelineDefinition pipeline;

  /// Its triggers, tokens left out.
  final List<PipelineTriggerView> triggers;
}

/// A step's change between the stored pipeline and a new definition.
final class PipelineStepChange {
  /// Creates a [PipelineStepChange].
  const PipelineStepChange({
    required this.stepId,
    required this.kind,
    required this.bodyKey,
  });

  /// The step's id.
  final String stepId;

  /// Its kind (`trigger`, `listen`, `terminal`, …), after the change.
  final String kind;

  /// The body it runs, after the change.
  final String bodyKey;

  @override
  String toString() => '$stepId ($kind, $bodyKey)';
}

/// What saving a definition changes, step by step: computed by the server
/// from the stored pipeline, never taken from the caller.
final class PipelineDiff {
  /// Creates a [PipelineDiff].
  const PipelineDiff({
    required this.pipelineId,
    required this.name,
    required this.created,
    this.previousName,
    this.added = const [],
    this.removed = const [],
    this.changed = const [],
    this.enabledBefore,
    this.enabledAfter = true,
    this.otherChanges = const [],
  });

  /// The diff of [incoming] against [stored] (null: a new pipeline). A
  /// step's position on the canvas is not a change.
  factory PipelineDiff.between(
    PipelineDefinition? stored,
    PipelineDefinition incoming,
  ) {
    String shape(PipelineStepDefinition step) => jsonEncode(
      step.toJson()
        ..remove('x')
        ..remove('y'),
    );
    PipelineStepChange change(PipelineStepDefinition step) =>
        PipelineStepChange(
          stepId: step.id,
          kind: step.kind.name,
          bodyKey: step.bodyKey,
        );
    final storedSteps = stored?.steps ?? const <PipelineStepDefinition>[];
    final before = {for (final s in storedSteps) s.id: s};
    final after = {for (final s in incoming.steps) s.id: s};
    return PipelineDiff(
      pipelineId: incoming.pipelineId,
      name: incoming.name,
      created: stored == null,
      previousName: stored != null && stored.name != incoming.name
          ? stored.name
          : null,
      added: [
        for (final s in incoming.steps)
          if (!before.containsKey(s.id)) change(s),
      ],
      removed: [
        for (final s in storedSteps)
          if (!after.containsKey(s.id)) change(s),
      ],
      changed: [
        for (final s in incoming.steps)
          if (before[s.id] case final old? when shape(old) != shape(s))
            change(s),
      ],
      enabledBefore: stored?.isEnabled,
      enabledAfter: incoming.isEnabled,
      otherChanges: [
        if (stored != null && stored.description != incoming.description)
          'description',
        if (stored != null &&
            jsonEncode([for (final i in stored.inputs) i.toJson()]) !=
                jsonEncode([for (final i in incoming.inputs) i.toJson()]))
          'inputs',
        if (stored != null &&
            stored.maxParallelRuns != incoming.maxParallelRuns)
          'max_parallel_runs',
      ],
    );
  }

  /// The pipeline's id.
  final String pipelineId;

  /// Its name after the save.
  final String name;

  /// Whether the save creates it.
  final bool created;

  /// Its name before, when the save renames it.
  final String? previousName;

  /// Steps the save adds.
  final List<PipelineStepChange> added;

  /// Steps the save removes.
  final List<PipelineStepChange> removed;

  /// Steps whose kind, body, wiring or configuration the save changes.
  final List<PipelineStepChange> changed;

  /// Whether it was enabled before (null: new).
  final bool? enabledBefore;

  /// Whether it is enabled after.
  final bool enabledAfter;

  /// Other fields the save changes (`description`, `inputs`,
  /// `max_parallel_runs`).
  final List<String> otherChanges;

  /// Whether the save changes nothing.
  bool get isEmpty =>
      !created &&
      previousName == null &&
      added.isEmpty &&
      removed.isEmpty &&
      changed.isEmpty &&
      enabledBefore == enabledAfter &&
      otherChanges.isEmpty;
}

/// What a dry run of a save found: the same checks a save makes, nothing
/// written.
final class PipelineValidationReport {
  /// Creates a [PipelineValidationReport].
  const PipelineValidationReport({
    required this.errors,
    required this.warnings,
    required this.diff,
  });

  /// What would refuse the save: the authority rules and the blocking
  /// validator issues.
  final List<PipelineIssue> errors;

  /// What the author should look at but does not block.
  final List<PipelineIssue> warnings;

  /// What the save would change.
  final PipelineDiff diff;

  /// Whether a save would go through.
  bool get ok => errors.isEmpty;
}

/// What deleting a pipeline takes with it, counted by the server.
final class PipelineDeletionImpact {
  /// Creates a [PipelineDeletionImpact].
  const PipelineDeletionImpact({
    required this.pipelineId,
    required this.name,
    required this.triggers,
    required this.armedTriggers,
    required this.runs,
    required this.activeRuns,
  });

  /// The pipeline's id.
  final String pipelineId;

  /// Its name.
  final String name;

  /// How many triggers go with it.
  final int triggers;

  /// How many of them are armed.
  final int armedTriggers;

  /// How many of its recent runs are in the history (they stay there).
  final int runs;

  /// How many of its runs are queued or in progress (a delete is refused
  /// while any is).
  final int activeRuns;
}

/// Authoring pipelines as one person: pipelines and their triggers.
///
/// The one implementation behind the `pipeline.*` and
/// `pipeline_trigger.*` writes and the agent tools. Every method takes the
/// person it acts for (`userId`) and runs the same rules a person's own save
/// runs: shell pipelines and arming a trigger whose pipeline does more than
/// a member may arm are an admin's, `isBuiltIn` is the server's, who arms a
/// trigger is recorded from `userId`, and a webhook token is minted by the
/// server. `gated` is the role the RPC dispatcher already resolved for a
/// person's own call; an agent tool passes none and the person's membership
/// is read at the call.
///
/// `callerRunLogId` names the run an agent tool call comes from: a run a
/// pipeline started may not edit, enable or arm that pipeline (refused with
/// [kSelfModifyingAutomationKind]).
///
/// A pipeline or trigger of another workspace answers as a missing one
/// (`NotFoundException`).
abstract interface class PipelineAuthoringPort {
  /// Every pipeline of the workspace with its triggers.
  Future<List<PipelineEntry>> listPipelines({
    required String workspaceId,
    required String userId,
    GatedRole? gated,
  });

  /// One pipeline with its triggers.
  Future<PipelineEntry> getPipeline({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  });

  /// What saving [definition] would do: the authority rules, the validator
  /// a save runs and the step diff against the stored pipeline. Writes
  /// nothing.
  Future<PipelineValidationReport> validatePipeline({
    required String workspaceId,
    required String userId,
    required PipelineDefinition definition,
    GatedRole? gated,
  });

  /// Creates or edits a pipeline, and returns what changed.
  Future<PipelineDiff> savePipeline({
    required String workspaceId,
    required String userId,
    required PipelineDefinition definition,
    String? callerRunLogId,
    GatedRole? gated,
  });

  /// Enables or disables a pipeline. Returns whether it changed.
  Future<bool> setPipelineEnabled({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    required bool enabled,
    String? callerRunLogId,
    GatedRole? gated,
  });

  /// What [deletePipeline] would remove.
  Future<PipelineDeletionImpact> pipelineDeletionImpact({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  });

  /// Deletes a pipeline with its triggers (their webhook routes and
  /// secrets too). Refused while one of its runs is queued or in progress.
  /// Returns how many pipelines went (0 or 1).
  Future<int> deletePipeline({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  });

  /// One trigger.
  Future<PipelineTriggerView> getTrigger({
    required String workspaceId,
    required String userId,
    required String triggerId,
    GatedRole? gated,
  });

  /// Creates ([isNew]) or edits a trigger. [disarmed] writes it switched
  /// off whatever [trigger] says: how an agent's trigger is always saved.
  Future<PipelineTriggerView> saveTrigger({
    required String workspaceId,
    required String userId,
    required PipelineTrigger trigger,
    required bool isNew,
    bool disarmed = false,
    GatedRole? gated,
  });

  /// Switches a trigger on ([armed]) or off, under the same rules as a save.
  Future<PipelineTriggerView> setTriggerArmed({
    required String workspaceId,
    required String userId,
    required String triggerId,
    required bool armed,
    String? callerRunLogId,
    GatedRole? gated,
  });

  /// Deletes a trigger.
  Future<void> deleteTrigger({
    required String workspaceId,
    required String userId,
    required String triggerId,
    GatedRole? gated,
  });
}
