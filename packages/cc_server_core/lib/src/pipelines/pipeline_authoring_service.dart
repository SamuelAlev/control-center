import 'package:cc_domain/cc_domain.dart'
    show
        AppException,
        AuthException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_removal.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_host/cc_host.dart' show RepoOpContext;
import 'package:cc_server_core/src/catalog/pipeline_shell_guard.dart';
import 'package:cc_server_core/src/pipelines/control_plane_caller.dart';

/// Pipelines and triggers, authored as one person: the
/// implementation of [PipelineAuthoringPort] behind the
/// `pipeline.*` and `pipeline_trigger.*` writes and the agent tools.
///
/// Every rule lives in the guards it calls, unchanged:
/// [preparePipelineWrite] and [saveGuardedPipeline] (shell steps and
/// steps behind an armed trigger are an admin's, `isBuiltIn` is the
/// server's, the editor joins who armed those triggers) and
/// [preparePipelineTriggerWrite] (the pipeline exists, the schedule parses,
/// the token is minted here, arming a trigger whose pipeline does more than a
/// member may arm is an admin's, who armed it is recorded from the caller).
/// The service adds only what an agent tool's call needs besides: the
/// membership the dispatcher checks for a person's own call, the demo's
/// refusal of shell steps, and the self-modification rule.
class PipelineAuthoringService implements PipelineAuthoringPort {
  /// Creates the service. [saveValidator] is the validator a pipeline save
  /// runs (`PipelineRepositoryImpl.saveValidator`), so a dry run
  /// refuses what a save refuses; [rejectBashNodes] is the demo's.
  PipelineAuthoringService({
    required this._pipelines,
    required this._triggers,
    required this._runs,
    required this._runLogs,
    required this._roleOf,
    PipelineValidator Function()? saveValidator,
    this.rejectBashNodes = false,
    this._mintToken = mintWebhookToken,
    this._isKnownTimezone,
  }) : _saveValidator = saveValidator ?? (() => const PipelineValidator());

  final PipelineRepository _pipelines;
  final PipelineTriggerRepository _triggers;
  final PipelineRunRepository _runs;
  final AgentRunLogRepository _runLogs;
  final WorkspaceRoleOf _roleOf;
  final PipelineValidator Function() _saveValidator;
  final String Function() _mintToken;
  final bool Function(String timezone)? _isKnownTimezone;

  /// Whether this host refuses shell steps outright (the public demo).
  final bool rejectBashNodes;

  Future<RepoOpContext> _context(
    String workspaceId,
    String userId,
    GatedRole? gated, {
    required bool write,
  }) async => RepoOpContext(
    args: const {},
    workspaceId: workspaceId,
    deviceId: 'control-plane',
    userId: userId,
    role: await controlPlaneRole(
      _roleOf,
      workspaceId: workspaceId,
      userId: userId,
      gated: gated,
      write: write,
    ),
  );

  Future<PipelineDefinition> _pipeline(
    String workspaceId,
    String pipelineId,
  ) async =>
      await _pipelines.getById(workspaceId, pipelineId) ??
      (throw const NotFoundException('Pipeline not found'));

  Future<PipelineTrigger> _trigger(String workspaceId, String triggerId) async {
    final trigger = await _triggers.getById(workspaceId, triggerId);
    // ID-only lookup is not a scoping boundary: a row of another workspace
    // reads as missing.
    if (trigger == null || trigger.workspaceId != workspaceId) {
      throw const NotFoundException('Pipeline trigger not found');
    }
    return trigger;
  }

  Future<List<PipelineTriggerView>> _triggersOf(
    String workspaceId,
    String pipelineId,
  ) async => [
    for (final t in await _triggers.forWorkspace(workspaceId))
      if (t.pipelineId == pipelineId && t.workspaceId == workspaceId)
        PipelineTriggerView.of(t),
  ];

  void _refuseDemoShell(PipelineDefinition definition) {
    if (rejectBashNodes && hasShellStep(definition)) {
      throw const ValidationException(
        'Bash steps are not available in the demo',
      );
    }
  }

  /// Refuses a run a pipeline started (or a sub-pipeline of it) a change
  /// to that pipeline that would decide what it runs unattended.
  Future<void> _refuseSelfModification({
    required String workspaceId,
    required String? callerRunLogId,
    required String pipelineId,
    required String change,
  }) async {
    final own = await pipelinesOfRun(
      runLogs: _runLogs,
      runs: _runs,
      workspaceId: workspaceId,
      runLogId: callerRunLogId,
    );
    if (own.contains(pipelineId)) {
      throw AuthException(
        'This run was started by the pipeline "$pipelineId", and a pipeline '
        'does not $change itself. A person can, from the pipeline page.',
        code: kSelfModifyingAutomationKind,
      );
    }
  }

  @override
  Future<List<PipelineEntry>> listPipelines({
    required String workspaceId,
    required String userId,
    GatedRole? gated,
  }) async {
    await _context(workspaceId, userId, gated, write: false);
    final triggers = await _triggers.forWorkspace(workspaceId);
    return [
      for (final pipeline in await _pipelines.forWorkspace(workspaceId))
        if (pipeline.workspaceId == workspaceId)
          PipelineEntry(
            pipeline: pipeline,
            triggers: [
              for (final t in triggers)
                if (t.pipelineId == pipeline.pipelineId &&
                    t.workspaceId == workspaceId)
                  PipelineTriggerView.of(t),
            ],
          ),
    ];
  }

  @override
  Future<PipelineEntry> getPipeline({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  }) async {
    await _context(workspaceId, userId, gated, write: false);
    return PipelineEntry(
      pipeline: await _pipeline(workspaceId, pipelineId),
      triggers: await _triggersOf(workspaceId, pipelineId),
    );
  }

  @override
  Future<PipelineValidationReport> validatePipeline({
    required String workspaceId,
    required String userId,
    required PipelineDefinition definition,
    GatedRole? gated,
  }) async {
    final ctx = await _context(workspaceId, userId, gated, write: false);
    final errors = <PipelineIssue>[];
    PipelineIssue refusal(String message) =>
        PipelineIssue(severity: PipelineIssueSeverity.error, message: message);
    // The dispatcher already held a person's own call to its role floor.
    if (gated == null && !(ctx.role?.canWrite ?? false)) {
      errors.add(refusal('Saving a pipeline needs the member role.'));
    }
    if (definition.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Pipeline belongs to a different workspace',
      );
    }
    final stored = await _pipelines.getById(workspaceId, definition.pipelineId);
    var checked = definition;
    try {
      _refuseDemoShell(definition);
      // The same rules a save runs, without the write.
      checked = await preparePipelineWrite(
        ctx,
        pipelines: _pipelines,
        triggers: _triggers,
        incoming: definition,
      );
    } on AppException catch (e) {
      errors.add(refusal(e.message));
    }
    final warnings = <PipelineIssue>[];
    // The repository validates every save but a built-in's.
    if (!checked.isBuiltIn) {
      for (final issue in _saveValidator().validate(checked)) {
        (issue.isError ? errors : warnings).add(issue);
      }
    }
    return PipelineValidationReport(
      errors: errors,
      warnings: warnings,
      diff: PipelineDiff.between(stored, definition),
    );
  }

  @override
  Future<PipelineDiff> savePipeline({
    required String workspaceId,
    required String userId,
    required PipelineDefinition definition,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    final ctx = await _context(workspaceId, userId, gated, write: true);
    // The pipeline's own workspace must match the bound one: nothing is
    // written into a foreign workspace.
    if (definition.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Pipeline belongs to a different workspace',
      );
    }
    _refuseDemoShell(definition);
    await _refuseSelfModification(
      workspaceId: workspaceId,
      callerRunLogId: callerRunLogId,
      pipelineId: definition.pipelineId,
      change: 'edit',
    );
    final stored = await _pipelines.getById(workspaceId, definition.pipelineId);
    await saveGuardedPipeline(
      ctx,
      pipelines: _pipelines,
      triggers: _triggers,
      incoming: definition,
    );
    return PipelineDiff.between(stored, definition);
  }

  @override
  Future<bool> setPipelineEnabled({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    required bool enabled,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    final ctx = await _context(workspaceId, userId, gated, write: true);
    final stored = await _pipeline(workspaceId, pipelineId);
    if (enabled) {
      await _refuseSelfModification(
        workspaceId: workspaceId,
        callerRunLogId: callerRunLogId,
        pipelineId: pipelineId,
        change: 'enable',
      );
    }
    if (stored.isEnabled == enabled) {
      return false;
    }
    final toggled = stored.copyWith(isEnabled: enabled);
    _refuseDemoShell(toggled);
    // A toggle is a save that changes nothing but `isEnabled`: a built-in
    // stays built-in, and every other rule of a save applies.
    await saveGuardedPipeline(
      ctx,
      pipelines: _pipelines,
      triggers: _triggers,
      incoming: toggled,
    );
    return true;
  }

  Future<int> _activeRuns(String workspaceId, String pipelineId) async {
    final running = await _runs.activeRunCountForPipeline(
      workspaceId: workspaceId,
      pipelineId: pipelineId,
    );
    // The slot count leaves out what waits for a slot.
    final queued = await _runs.nextQueuedRunForPipeline(
      workspaceId: workspaceId,
      pipelineId: pipelineId,
    );
    return running + (queued == null ? 0 : 1);
  }

  @override
  Future<PipelineDeletionImpact> pipelineDeletionImpact({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  }) async {
    await _context(workspaceId, userId, gated, write: true);
    final pipeline = await _pipeline(workspaceId, pipelineId);
    final triggers = await _triggersOf(workspaceId, pipelineId);
    final recent = await _runs.watchForWorkspace(workspaceId).first;
    return PipelineDeletionImpact(
      pipelineId: pipelineId,
      name: pipeline.name,
      triggers: triggers.length,
      armedTriggers: triggers.where((t) => t.armed).length,
      runs: recent
          .where(
            (r) => r.pipelineId == pipelineId && r.workspaceId == workspaceId,
          )
          .length,
      activeRuns: await _activeRuns(workspaceId, pipelineId),
    );
  }

  @override
  Future<int> deletePipeline({
    required String workspaceId,
    required String userId,
    required String pipelineId,
    GatedRole? gated,
  }) async {
    await _context(workspaceId, userId, gated, write: true);
    final stored = await _pipelines.getById(workspaceId, pipelineId);
    if (stored != null && stored.isBuiltIn) {
      // The seeder would put it back on the next start; off is the way to
      // stop one.
      throw const ValidationException(
        'A built-in pipeline cannot be deleted. Disable it instead',
      );
    }
    final active = await _activeRuns(workspaceId, pipelineId);
    if (active > 0) {
      // A live run reads its pinned graph, but its triggers and history
      // belong to the pipeline: cancel first, then delete.
      throw ValidationException(
        'This pipeline has $active run${active == 1 ? '' : 's'} queued or '
        'in progress. Cancel ${active == 1 ? 'it' : 'them'} before deleting '
        'the pipeline.',
      );
    }
    // Both deletes scope by (workspaceId, pipelineId), so a foreign row's id
    // deletes nothing (0). The triggers go first, with their webhook routes
    // and secrets.
    return deletePipelineAndTriggers(
      pipelines: _pipelines,
      triggers: _triggers,
      workspaceId: workspaceId,
      pipelineId: pipelineId,
    );
  }

  @override
  Future<PipelineTriggerView> getTrigger({
    required String workspaceId,
    required String userId,
    required String triggerId,
    GatedRole? gated,
  }) async {
    await _context(workspaceId, userId, gated, write: false);
    return PipelineTriggerView.of(await _trigger(workspaceId, triggerId));
  }

  /// [saveTrigger] for a person's own client, whose answer carries the
  /// stored row, the webhook token included (the trigger page shows its
  /// URL). Never handed to an agent tool.
  Future<PipelineTrigger> writeTrigger({
    required String workspaceId,
    required String userId,
    required PipelineTrigger trigger,
    required bool isNew,
    bool disarmed = false,
    GatedRole? gated,
  }) async {
    final ctx = await _context(workspaceId, userId, gated, write: true);
    // The trigger's own workspace must match the bound one.
    if (trigger.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Pipeline trigger belongs to a different workspace',
      );
    }
    final previous = isNew ? null : await _trigger(workspaceId, trigger.id);
    if (isNew) {
      await _refuseBuiltInTriggerSet(workspaceId, trigger.pipelineId, 'added');
    }
    // Pipeline exists, schedule parses, token minted here (never the
    // caller's), arming authority and who armed it: see the guard.
    final prepared = await preparePipelineTriggerWrite(
      ctx,
      pipelines: _pipelines,
      incoming: disarmed ? trigger.copyWith(enabled: false) : trigger,
      previous: previous,
      mintToken: _mintToken,
      isKnownTimezone: _isKnownTimezone,
    );
    if (isNew) {
      // One trigger per event for a pipeline (the table's unique key): said
      // here, so a second add reads as a refusal and not a database error.
      final taken = (await _triggers.forWorkspace(workspaceId)).any(
        (t) =>
            t.pipelineId == prepared.pipelineId &&
            t.eventType == prepared.eventType,
      );
      if (taken) {
        throw ValidationException(
          'This pipeline already has a "${prepared.eventType}" trigger; edit '
          'that one instead',
        );
      }
      await _triggers.insert(prepared);
    } else {
      await _triggers.update(prepared);
    }
    return prepared;
  }

  @override
  Future<PipelineTriggerView> saveTrigger({
    required String workspaceId,
    required String userId,
    required PipelineTrigger trigger,
    required bool isNew,
    bool disarmed = false,
    GatedRole? gated,
  }) async => PipelineTriggerView.of(
    await writeTrigger(
      workspaceId: workspaceId,
      userId: userId,
      trigger: trigger,
      isNew: isNew,
      disarmed: disarmed,
      gated: gated,
    ),
  );

  @override
  Future<PipelineTriggerView> setTriggerArmed({
    required String workspaceId,
    required String userId,
    required String triggerId,
    required bool armed,
    String? callerRunLogId,
    GatedRole? gated,
  }) async {
    final ctx = await _context(workspaceId, userId, gated, write: true);
    final previous = await _trigger(workspaceId, triggerId);
    if (armed) {
      await _refuseSelfModification(
        workspaceId: workspaceId,
        callerRunLogId: callerRunLogId,
        pipelineId: previous.pipelineId,
        change: 'arm a trigger of',
      );
    }
    final prepared = await preparePipelineTriggerWrite(
      ctx,
      pipelines: _pipelines,
      incoming: previous.copyWith(enabled: armed),
      previous: previous,
      mintToken: _mintToken,
      isKnownTimezone: _isKnownTimezone,
    );
    await _triggers.update(prepared);
    return PipelineTriggerView.of(prepared);
  }

  @override
  Future<void> deleteTrigger({
    required String workspaceId,
    required String userId,
    required String triggerId,
    GatedRole? gated,
  }) async {
    await _context(workspaceId, userId, gated, write: true);
    final existing = await _trigger(workspaceId, triggerId);
    await _refuseBuiltInTriggerSet(workspaceId, existing.pipelineId, 'removed');
    await _triggers.deleteById(workspaceId, existing.id);
  }

  /// A built-in's triggers are the ones it ships with: each can be switched
  /// and configured, and the seeder restores the set on every start, so none
  /// is added or removed.
  Future<void> _refuseBuiltInTriggerSet(
    String workspaceId,
    String pipelineId,
    String change,
  ) async {
    final pipeline = await _pipelines.getById(workspaceId, pipelineId);
    if (pipeline != null && pipeline.isBuiltIn) {
      throw ValidationException(
        'A trigger cannot be $change on a built-in pipeline. Enable or '
        'disable the ones it has, or duplicate the pipeline',
      );
    }
  }
}
