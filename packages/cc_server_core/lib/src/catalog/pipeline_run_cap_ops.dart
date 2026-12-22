import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        PipelineCapRefusedException,
        RepoOpKind,
        UndoClass,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/money.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart'
    show PipelineRunCapStore, kBudgetHoldStateKey, kPipelineCapMaxMicros;
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show kPipelineRequestedByKey;
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_host/cc_host.dart' show CcHostLog, RepoOp, RepoOpContext;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show pipelineRunToWire;

/// The kind of the system row a raise posts in the run's space
/// (`metadata.kind`; clients localize it from `old_micros`, `new_micros` and
/// `user_id`).
const String kPipelineCapRaisedRow = 'pipeline_cap_raised';

/// The person a pipeline run acts for, or null for a bot run.
String? pipelineRunRequester(PipelineRun? run) {
  final requester = run?.triggerPayload?[kPipelineRequestedByKey];
  return requester is String && requester.isNotEmpty ? requester : null;
}

/// Who may raise the cap of a run that acts for [requester]: that person,
/// or a workspace admin when the run acts for no one. The `can_raise_cap` a
/// viewer is shown, and the rule the op enforces.
bool canRaisePipelineCap({
  required String? requester,
  required String userId,
  required bool isAdmin,
}) => requester == null ? isAdmin : requester == userId;

/// The space a run works in (`space_id` of its trigger payload, else of its
/// state), or null.
String? pipelineRunSpace(PipelineRun run) {
  for (final bag in [run.triggerPayload, run.state]) {
    final spaceId = bag?['space_id'];
    if (spaceId is String && spaceId.isNotEmpty) {
      return spaceId;
    }
  }
  return null;
}

/// [pipelineRunToWire] for the caller of [ctx] (a single-run read): a run
/// held at its cap also carries `can_raise_cap`, whether this viewer may
/// raise it ([canRaisePipelineCap]; the admin rule counts only in the
/// connection's own workspace).
Map<String, dynamic> pipelineRunToWireFor(
  RepoOpContext ctx,
  PipelineRun run, {
  bool withSnapshot = false,
}) => {
  ...pipelineRunToWire(run, withSnapshot: withSnapshot),
  if (run.state.containsKey(kBudgetHoldStateKey))
    'can_raise_cap': canRaisePipelineCap(
      requester: pipelineRunRequester(run),
      userId: ctx.userId,
      isAdmin:
          run.workspaceId == ctx.workspaceId && (ctx.role?.isAdmin ?? false),
    ),
};

/// A `pipeline_run.*` watch frame (`{run}` or `{runs}` of
/// [pipelineRunToWire] maps) with `can_raise_cap` added to every held run,
/// for [userId]. [isAdminIn] is asked per frame (a role moves), once per
/// workspace and only when a held bot run needs it.
Future<Map<String, dynamic>> withCanRaiseCap(
  Map<String, dynamic> frame, {
  required String userId,
  required Future<bool> Function(String workspaceId) isAdminIn,
}) async {
  final admin = <String, bool>{};
  Future<Map<String, dynamic>> one(Map<String, dynamic> run) async {
    final state = run['state'];
    if (state is! Map || !state.containsKey(kBudgetHoldStateKey)) {
      return run;
    }
    final payload = run['trigger_payload'];
    final raw = payload is Map ? payload[kPipelineRequestedByKey] : null;
    final requester = raw is String && raw.isNotEmpty ? raw : null;
    final ws = run['workspace_id'] as String;
    return {
      ...run,
      'can_raise_cap': canRaisePipelineCap(
        requester: requester,
        userId: userId,
        isAdmin: requester == null && (admin[ws] ??= await isAdminIn(ws)),
      ),
    };
  }

  final single = frame['run'];
  final list = frame['runs'];
  return {
    ...frame,
    if (single is Map<String, dynamic>) 'run': await one(single),
    if (list is List)
      'runs': [for (final r in list) await one(r as Map<String, dynamic>)],
  };
}

/// `pipeline_run.raiseCap {pipeline_run_id, from_micros, to_micros}`: the
/// only write of a run's cost cap after it started, and so the only way to
/// lift a budget hold.
///
/// - The run is looked up in the caller's workspace (another workspace's run
///   is refused), the person must see it ([requireRun]), and the space it
///   works in passes the space gate ([requireSpace]) with the write grant on
///   every repository that space exposes ([reposExposedBy]) and on the
///   repository the run names.
/// - Only the run's requester raises it; a workspace admin when the run acts
///   for no one (`pipeline_run_not_yours`, [canRaisePipelineCap]).
/// - `to_micros` is an integer above `from_micros` and above what the run has
///   spent, at most [kPipelineCapMaxMicros]; a run with no cap has none to
///   raise (`pipeline_cap_invalid`).
/// - The write is conditional on `from_micros` ([PipelineRunCapStore]); a
///   raise that lost a race, or that started from a stale cap, is refused
///   with the stored value (`pipeline_cap_changed`, `data.max_cost_micros`).
///
/// After the write the engine resumes the run if it was held ([resumeHeld]),
/// and a system row ([kPipelineCapRaisedRow]) is posted in the run's space.
/// Returns `{pipeline_run}`.
List<RepoOp> buildPipelineRunCapOps({
  required PipelineRunRepository runs,
  required PipelineRunCapStore caps,
  required MessagingRepository messages,
  required Future<bool> Function(String workspaceId, String pipelineRunId)
  resumeHeld,
  required Future<void> Function(
    String workspaceId,
    String userId,
    PipelineRun run,
  )
  requireRun,
  required Future<void> Function(
    String workspaceId,
    String userId,
    String spaceId,
  )
  requireSpace,
  required Future<List<String>> Function(String workspaceId, String spaceId)
  reposExposedBy,
}) {
  Future<PipelineRun> gated(RepoOpContext ctx) async {
    final ws = ctx.workspaceId!;
    final id = ctx.args['pipeline_run_id'];
    if (id is! String || id.isEmpty) {
      throw const ValidationException('pipeline_run_id is required');
    }
    final run = await runs.getRun(id);
    if (run == null) {
      throw NotFoundException('No pipeline run $id in this workspace.');
    }
    if (run.workspaceId != ws) {
      throw const WorkspaceMismatchException(
        'Pipeline run belongs to a different workspace',
      );
    }
    await requireRun(ws, ctx.userId, run);
    final spaceId = pipelineRunSpace(run);
    if (spaceId != null) {
      await requireSpace(ws, ctx.userId, spaceId);
    }
    return run;
  }

  Future<List<String>> runRepos(RepoOpContext ctx) async {
    final run = await gated(ctx);
    final spaceId = pipelineRunSpace(run);
    final repoId = run.triggerPayload?['repo_id'];
    return {
      if (spaceId != null) ...await reposExposedBy(ctx.workspaceId!, spaceId),
      if (repoId is String && repoId.isNotEmpty) repoId,
    }.toList();
  }

  int? micros(Object? raw) => raw is int
      ? raw
      : raw is num && raw.isFinite && raw == raw.truncateToDouble()
      ? raw.toInt()
      : null;

  Never invalid(String message, int? current) =>
      throw PipelineCapRefusedException(
        message,
        kind: PipelineCapRefusedException.invalidKind,
        currentMicros: current,
      );

  return [
    RepoOp(
      name: 'pipeline_run.raiseCap',
      kind: RepoOpKind.mutate,
      undoClass: UndoClass.irreversible,
      requiredArgs: const ['pipeline_run_id', 'from_micros', 'to_micros'],
      minRole: WorkspaceRole.member,
      repoAccess: RepoGrantLevel.write,
      repoAccessVia: runRepos,
      handler: (ctx) async {
        final ws = ctx.workspaceId!;
        final run = await gated(ctx);
        final cap = run.maxCostMicros;
        if (!canRaisePipelineCap(
          requester: pipelineRunRequester(run),
          userId: ctx.userId,
          isAdmin: ctx.role?.isAdmin ?? false,
        )) {
          throw PipelineCapRefusedException(
            'Only the person this pipeline run acts for raises its cap; a '
            'workspace admin when it acts for no one. A run whose person left '
            'the workspace is not raised for them: cancel it.',
            kind: PipelineCapRefusedException.notYoursKind,
            currentMicros: cap,
          );
        }
        if (cap == null) {
          invalid('This pipeline run has no cap to raise.', cap);
        }
        final from = micros(ctx.args['from_micros']);
        final to = micros(ctx.args['to_micros']);
        if (from == null || to == null || from <= 0 || to <= 0) {
          invalid('A cap is a positive number of micro-dollars.', cap);
        }
        if (from != cap) {
          throw PipelineCapRefusedException(
            'The cap changed before this was saved; it is now '
            '${formatUsdMicros(cap)}.',
            kind: PipelineCapRefusedException.changedKind,
            currentMicros: cap,
          );
        }
        final spent = run.totalCostMicros;
        if (to <= cap || to <= spent) {
          invalid(
            'The new cap must be above the current cap '
            '(${formatUsdMicros(cap)}) and what was spent '
            '(${formatUsdMicros(spent)}).',
            cap,
          );
        }
        if (to > kPipelineCapMaxMicros) {
          invalid(
            'A cap is at most ${formatUsdMicros(kPipelineCapMaxMicros)}.',
            cap,
          );
        }
        if (!await caps.raiseCap(ws, run.id, fromMicros: cap, toMicros: to)) {
          final fresh = (await runs.getRun(run.id))?.maxCostMicros;
          throw PipelineCapRefusedException(
            'The cap changed while this was being saved; it is now '
            '${fresh == null ? 'unset' : formatUsdMicros(fresh)}.',
            kind: PipelineCapRefusedException.changedKind,
            currentMicros: fresh,
          );
        }
        // The raise stands either way: a resume or a row that fails is
        // logged, never a refusal of a write that already landed.
        await resumeHeld(ws, run.id).then<void>(
          (_) {},
          onError: (Object e) => CcHostLog.warning(
            'pipeline run ${run.id}: resume after cap raise failed: $e',
          ),
        );
        final spaceId = pipelineRunSpace(run);
        if (spaceId != null) {
          await messages
              .sendMessage(
                workspaceId: ws,
                spaceId: spaceId,
                content:
                    "This pipeline run's cost cap was raised from "
                    '${formatUsdMicros(cap)} to ${formatUsdMicros(to)}.',
                senderId: 'system',
                senderType: 'system',
                messageType: 'system',
                metadata: {
                  'kind': kPipelineCapRaisedRow,
                  'pipeline_run_id': run.id,
                  'old_micros': cap,
                  'new_micros': to,
                  'user_id': ctx.userId,
                },
              )
              .then<void>(
                (_) {},
                onError: (Object e) => CcHostLog.warning(
                  'pipeline run ${run.id}: cap raise row failed: $e',
                ),
              );
        }
        final current = await runs.getRun(run.id) ?? run;
        return {'pipeline_run': pipelineRunToWireFor(ctx, current)};
      },
    ),
  ];
}
