import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, ValidationException;
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_arming_policy.dart';
import 'package:cc_host/cc_host.dart' show RepoOpContext;
import 'package:cc_infra/cc_infra.dart' show TimezoneZoneConverter;
import 'package:uuid/uuid.dart';

export 'package:cc_domain/features/pipelines/domain/services/pipeline_arming_policy.dart'
    show pipelineHasShellStep;

/// Whether [pipeline] runs a shell step.
bool hasShellStep(PipelineDefinition? pipeline) =>
    pipelineHasShellStep(pipeline);

bool _isAdmin(RepoOpContext ctx) => ctx.role?.isAdmin ?? false;

/// Whether [step] runs one of the server's `orchestration.*` bodies.
bool _isOrchestrationStep(PipelineStepDefinition step) =>
    step.bodyKey.startsWith('orchestration.');

/// A trigger fires its pipeline with no RPC behind it, so arming one that
/// runs a shell step — or editing one that does — is an admin decision, the
/// same as authoring the step.
Future<void> requireAdminForShellTriggers(
  RepoOpContext ctx,
  PipelineRepository pipelines,
  List<String> pipelineIds,
) async {
  if (_isAdmin(ctx)) {
    return;
  }
  for (final id in pipelineIds.toSet()) {
    if (id.isNotEmpty &&
        hasShellStep(await pipelines.getById(ctx.workspaceId!, id))) {
      throw const AuthException(
        'Only a workspace admin can schedule or arm a pipeline with a shell '
        'step',
      );
    }
  }
}

/// A fresh webhook token: 128 random bits, hex. It is both the inbound route
/// (`/webhooks/<token>`) and the HMAC secret, so only the server mints it.
String mintWebhookToken() => const Uuid().v4().replaceAll('-', '');

/// Turns a client's `pipeline_trigger.insert` / `.update` payload into the row
/// the server will store, enforcing every rule a trigger write is subject to:
///
/// * The pipeline exists in the bound workspace.
/// * A schedule parses (`every:<n>` with `n > 0`, or a satisfiable 5-field
///   cron) and its timezone is a known IANA zone.
/// * Identity is server-owned. On insert the webhook token is minted here (a
///   client-supplied one is ignored, so it can never re-point another
///   workspace's route) and the scheduler fields start empty. On update the
///   event type, pipeline, token and creation time are carried over from the
///   stored row, the scheduler fields are kept, and `nextRunAt` is cleared when
///   the schedule or timezone changed so the scheduler recomputes it.
/// * Authority. A trigger on a pipeline with a shell step is admin-only
///   ([requireAdminForShellTriggers]); arming a trigger — leaving it enabled on
///   an event, schedule or webhook — on a pipeline with a step outside
///   [kMemberArmableBodyKeys] is admin-only, because the run it starts has no
///   requester and acts as the workspace's accountable human.
///
/// [previous] is the stored row for an update, null for an insert.
Future<PipelineTrigger> preparePipelineTriggerWrite(
  RepoOpContext ctx, {
  required PipelineRepository pipelines,
  required PipelineTrigger incoming,
  PipelineTrigger? previous,
  String Function() mintToken = mintWebhookToken,
  bool Function(String timezone)? isKnownTimezone,
}) async {
  final workspaceId = ctx.workspaceId!;
  if (previous != null &&
      (incoming.eventType != previous.eventType ||
          incoming.pipelineId != previous.pipelineId)) {
    throw const ValidationException(
      "A trigger's event type and pipeline are fixed; delete it and add a new "
      'one instead',
    );
  }
  final pipeline = await pipelines.getById(workspaceId, incoming.pipelineId);
  if (pipeline == null) {
    throw const NotFoundException('Pipeline not found');
  }
  final scheduleError = incoming.scheduleError;
  if (scheduleError != null) {
    throw ValidationException(scheduleError);
  }
  final timezone = incoming.timezone?.trim() ?? '';
  final knownTimezone =
      isKnownTimezone ?? TimezoneZoneConverter.instance.isKnown;
  if (incoming.eventType == PipelineTrigger.scheduleEventType &&
      timezone.isNotEmpty &&
      !knownTimezone(timezone)) {
    throw ValidationException('Unknown timezone "$timezone"');
  }

  await requireAdminForShellTriggers(ctx, pipelines, [incoming.pipelineId]);

  final String? token;
  if (previous != null) {
    // Kept as stored; a webhook row that somehow lacks one gets one now.
    final stored = previous.webhookToken;
    token = (stored == null || stored.isEmpty) && previous.isWebhook
        ? mintToken()
        : stored;
  } else {
    token = incoming.eventType == PipelineTrigger.webhookEventType
        ? mintToken()
        : null;
  }
  final scheduleChanged =
      previous != null &&
      ((previous.cronExpression ?? '') != (incoming.cronExpression ?? '') ||
          (previous.timezone ?? '') != timezone);

  final prepared = PipelineTrigger(
    id: incoming.id,
    eventType: incoming.eventType,
    pipelineId: incoming.pipelineId,
    workspaceId: workspaceId,
    enabled: incoming.enabled,
    cronExpression: incoming.cronExpression,
    timezone: timezone.isEmpty ? null : timezone,
    nextRunAt: previous == null || scheduleChanged ? null : previous.nextRunAt,
    webhookToken: token,
    eventFilters: incoming.eventFilters,
    match: incoming.match,
    lastFiredAt: previous?.lastFiredAt,
    catchUpPolicy: incoming.catchUpPolicy,
    createdAt: previous?.createdAt ?? DateTime.now(),
  );
  // Whoever leaves it armed armed it, alongside everyone who armed it
  // before: their runs name them all as who may not approve the pull
  // requests those runs' agents open. Never the client's.
  final stamped = pipelineTriggerIsArmed(prepared)
      ? prepared.copyWith(
          armedByUserIds: {
            if (previous != null && pipelineTriggerIsArmed(previous))
              ...previous.armedByUserIds,
            if (ctx.userId.isNotEmpty) ctx.userId,
          },
        )
      : prepared.copyWith(clearArmedBy: true);

  if (!_isAdmin(ctx) &&
      pipelineTriggerIsArmed(stamped) &&
      pipelineArmingRequiresAdmin(pipeline)) {
    // Disarming (or leaving disarmed) is always a member's call; arming, or
    // re-configuring an armed trigger, is not.
    throw const AuthException(
      'Only a workspace admin can enable this trigger: the pipeline dispatches '
      'agents or changes data with no one starting it',
    );
  }
  return stamped;
}

/// Turns a client's `pipeline.upsert` payload into the definition the
/// server will store.
///
/// * `isBuiltIn` is the server's: only the seeder writes `true`, under the ids
///   in [kBuiltInPipelineIds]. A built-in is read-only: a client save
///   may switch it on or off and nothing else, and no client save creates a
///   pipeline under a built-in's id. To change one, a member duplicates it.
///   The built-ins in [kAlwaysOnPipelineIds] cannot be switched off.
/// * A shell step is operator code on this host: creating one, or editing a
///   pipeline that already has one, needs an admin.
/// * Putting a step a member could not arm behind a trigger that is already
///   armed needs an admin too, or editing the pipeline would bypass the gate
///   [preparePipelineTriggerWrite] puts on arming.
/// * An `orchestration.*` step is the server's: only an orchestration's
///   approval generates one. A client save, an admin's included, may keep
///   the ones the stored pipeline already has, unchanged, and adds none
///   (refused as the unknown body it is to a client).
Future<PipelineDefinition> preparePipelineWrite(
  RepoOpContext ctx, {
  required PipelineRepository pipelines,
  required PipelineTriggerConfigRepository triggers,
  required PipelineDefinition incoming,
}) async {
  final workspaceId = ctx.workspaceId!;
  final stored = await pipelines.getById(workspaceId, incoming.pipelineId);
  final PipelineDefinition definition;
  if (stored != null && stored.isBuiltIn) {
    if (!incoming.isEnabled && pipelineIsAlwaysOn(stored)) {
      throw const ValidationException(
        'This built-in pipeline is always on: other features depend on it',
      );
    }
    final toggled = stored.copyWith(isEnabled: incoming.isEnabled);
    if (incoming.copyWith(isBuiltIn: true) != toggled) {
      throw const ValidationException(
        'A built-in pipeline is read-only: it can only be enabled or '
        'disabled. Duplicate it to make changes',
      );
    }
    definition = toggled;
  } else {
    if (stored == null &&
        kBuiltInPipelineIds.contains(incoming.pipelineId)) {
      throw ValidationException(
        'The id "${incoming.pipelineId}" belongs to a built-in pipeline; '
        'choose another',
      );
    }
    definition = incoming.copyWith(isBuiltIn: false);
  }
  final generated = {...?stored?.steps.where(_isOrchestrationStep)};
  for (final step in definition.steps.where(_isOrchestrationStep)) {
    if (!generated.contains(step)) {
      throw ValidationException(
        'Step "${step.id}" uses unknown body "${step.bodyKey}".',
      );
    }
  }
  if (_isAdmin(ctx)) {
    return definition;
  }
  if (hasShellStep(definition) || hasShellStep(stored)) {
    throw const AuthException(
      'Only a workspace admin can create or edit a pipeline with a shell step',
    );
  }
  if (pipelineArmingRequiresAdmin(definition) &&
      !pipelineArmingRequiresAdmin(stored)) {
    final armed = (await triggers.forWorkspace(workspaceId)).any(
      (t) => t.pipelineId == definition.pipelineId && pipelineTriggerIsArmed(t),
    );
    if (armed) {
      throw const AuthException(
        'Only a workspace admin can add this step while the pipeline has an '
        'enabled event, schedule or webhook trigger',
      );
    }
  }
  return definition;
}

/// Saves a client's `pipeline.upsert` ([preparePipelineWrite]
/// decides what is stored), then records [ctx]'s member among who armed every
/// trigger left armed on it: editing a pipeline an armed trigger runs decides
/// what those runs do, as arming did, so the editor may not approve a pull
/// request those runs' agents open either.
Future<void> saveGuardedPipeline(
  RepoOpContext ctx, {
  required PipelineRepository pipelines,
  required PipelineTriggerConfigRepository triggers,
  required PipelineDefinition incoming,
}) async {
  final definition = await preparePipelineWrite(
    ctx,
    pipelines: pipelines,
    triggers: triggers,
    incoming: incoming,
  );
  await pipelines.upsert(definition);
  final editor = ctx.userId;
  if (editor.isEmpty) {
    return;
  }
  for (final trigger in await triggers.forWorkspace(ctx.workspaceId!)) {
    if (trigger.pipelineId == definition.pipelineId &&
        pipelineTriggerIsArmed(trigger) &&
        !trigger.armedByUserIds.contains(editor)) {
      await triggers.update(
        trigger.copyWith(armedByUserIds: {...trigger.armedByUserIds, editor}),
      );
    }
  }
}
