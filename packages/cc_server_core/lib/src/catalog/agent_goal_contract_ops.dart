import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_goal_run.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/agent_goal_run_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_goal_status.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/goal_authority.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/goal_command.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/goal_contract.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_host/cc_host.dart' show RepoOp, RepoOpContext;
import 'package:cc_server_core/src/catalog/agent_goal_run_ops.dart'
    show agentGoalRunToWireFor;
import 'package:cc_server_core/src/catalog/run_settings_wire.dart';

/// The refusal kind of a contract or checker change to a goal that is not
/// paused: a person edits what done means only while no segment runs.
const String goalNotPausedKind = 'goal_not_paused';

/// The refusal kind of a contract that is not one (wrong shape, past its
/// limits).
const String goalContractInvalidKind = 'goal_contract_invalid';

/// The refusal kind of a checker that is not run settings the workspace can
/// run (malformed, or a model no installed lane lists).
const String goalCheckerUnavailableKind = 'goal_checker_unavailable';

/// What done means for a durable goal, as data (plan section 8): reading a
/// goal, changing its contract and its checker while it is paused, and the
/// guided `/goal` interview, which takes explicit checks and a checker.
///
/// Authorization: the goal is looked up in the connection's workspace (a
/// foreign goal id is not found) and every op needs the space gate of the
/// goal's space ([requireSpace]), like `agentGoalRuns.pause` / `resume`.
/// `setContract` and `setChecker` decide what runs over the space's
/// repositories, so they also need the write grant on every repository the
/// space exposes ([reposExposedBy]), as the other mutating code ops do. And
/// they change what done means for work that runs with the requester's
/// sign-in and budget, so only the person the goal acts for may make them
/// (for a goal nobody requested, a workspace admin; [mayResumeGoal]),
/// refused with `goal_not_yours` otherwise.
///
/// Wire shapes:
/// - `agentGoalRuns.get {goal_id}` → `{goal}` (`agentGoalRunToWireFor`).
/// - `agentGoalRuns.setContract {goal_id, contract}`: `contract` is the
///   contract's JSON (`criteria`, a list of strings; `checks`, a list of
///   `{run, in, timeoutSeconds}` with `in` one of `worktree` and
///   `environment`; `boundaries`; `stopWhen`), or null to clear it.
///   → `{goal}`. Refused unless the goal is paused (`goal_not_paused`) and
///   the contract is valid (`goal_contract_invalid`).
/// - `agentGoalRuns.setChecker {goal_id, checker}`: `checker` is run settings
///   (`{adapter_id, model_id, effort?}`) the workspace can run, or null to
///   clear (the conversation's own settings review then). → `{goal}`.
///   Refused unless the goal is paused, with `goal_checker_unavailable` for
///   settings that are malformed or name a model no lane offers.
/// - `dispatch.guidedGoalStep {rough, transcript?, checks?, checker?}`:
///   `checks` as in the contract, `checker` run settings as above. →
///   `{question?, objective?, missing, weaknesses, unavailable, contract?,
///   checker?}`. When ready, `objective` is the text the client sends as
///   `/goal <objective>`: the interview's sections, a `## Checks` section for
///   the checks and a `--checker <adapter/model>` flag, which `/goal` turns
///   into the contract; `contract` is that contract's JSON.
List<RepoOp> buildAgentGoalContractOps({
  required AgentGoalRunRepository goals,
  required Future<bool> Function(String workspaceId, RunSettings settings)
  modelAvailable,
  required Future<void> Function(
    String workspaceId,
    String userId,
    String spaceId,
  )
  requireSpace,
  required Future<List<String>> Function(String workspaceId, String spaceId)
  reposExposedBy,
  required MessagingPort? guidedGoals,
}) {
  Future<AgentGoalRun> goalOf(RepoOpContext ctx) async {
    final id = ctx.args['goal_id'];
    if (id is! String || id.isEmpty) {
      throw const ValidationException('goal_id must be a goal id');
    }
    final goal = await goals.getById(ctx.workspaceId!, id);
    if (goal == null) {
      throw NotFoundException('No goal $id in this workspace.');
    }
    await requireSpace(ctx.workspaceId!, ctx.userId, goal.spaceId);
    return goal;
  }

  // The write grant on every repository the goal's space exposes.
  Future<List<String>> goalRepos(RepoOpContext ctx) async =>
      reposExposedBy(ctx.workspaceId!, (await goalOf(ctx)).spaceId);

  Future<AgentGoalRun> pausedGoalOf(RepoOpContext ctx) async {
    final goal = await goalOf(ctx);
    if (!mayResumeGoal(goal, userId: ctx.userId, role: ctx.role)) {
      throw const AuthException(
        'Only the person this goal works for can change what done means for '
        'it (for a goal nobody asked for, a workspace admin).',
        code: goalNotYoursKind,
      );
    }
    if (goal.status != AgentGoalStatus.paused) {
      throw ValidationException(
        'Pause the goal before changing what done means; it is '
        '${goal.status.wire}.',
        code: goalNotPausedKind,
      );
    }
    return goal;
  }

  /// Writes [changed] only while the stored goal is still exactly [goal].
  Future<Map<String, Object?>> save(
    RepoOpContext ctx,
    AgentGoalRun goal,
    AgentGoalRun changed,
  ) async {
    final wrote = await goals.replaceIf(changed, expected: goal);
    if (!wrote) {
      throw const ValidationException(
        'The goal changed while this was being saved. Reload it and try '
        'again.',
        code: goalNotPausedKind,
      );
    }
    return {'goal': agentGoalRunToWireFor(ctx, changed)};
  }

  // Run settings from the wire that the workspace can run, or the refusal.
  Future<RunSettings> checkerOf(String workspaceId, Object? raw) async {
    final settings = runSettingsArg(raw, code: goalCheckerUnavailableKind)!;
    if (!await modelAvailable(workspaceId, settings)) {
      throw ValidationException(
        'The checker ${modelRefOf(settings)} is not a model this workspace '
        'can run.',
        code: goalCheckerUnavailableKind,
      );
    }
    return settings;
  }

  return [
    RepoOp(
      name: 'agentGoalRuns.get',
      kind: RepoOpKind.read,
      requiredArgs: const ['goal_id'],
      handler: (ctx) async {
        return {'goal': agentGoalRunToWireFor(ctx, await goalOf(ctx))};
      },
    ),
    RepoOp(
      name: 'agentGoalRuns.setContract',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['goal_id'],
      repoAccess: RepoGrantLevel.write,
      repoAccessVia: goalRepos,
      handler: (ctx) async {
        // Absent is not null: clearing what done means is said explicitly.
        if (!ctx.args.containsKey('contract')) {
          throw const ValidationException(
            'contract is required: the contract, or null to clear it.',
            code: goalContractInvalidKind,
          );
        }
        final goal = await pausedGoalOf(ctx);
        final raw = ctx.args['contract'];
        final GoalContract? contract;
        try {
          contract = raw == null ? null : GoalContract.fromJson(raw);
        } on FormatException catch (e) {
          throw ValidationException(
            'The contract is not valid: ${e.message}',
            code: goalContractInvalidKind,
          );
        } on ArgumentError catch (e) {
          throw ValidationException(
            'The contract is not valid: ${e.message}',
            code: goalContractInvalidKind,
          );
        }
        final now = DateTime.now().toUtc();
        return save(
          ctx,
          goal,
          contract == null
              ? goal.copyWith(removeContract: true, updatedAt: now)
              : goal.copyWith(contract: contract, updatedAt: now),
        );
      },
    ),
    RepoOp(
      name: 'agentGoalRuns.setChecker',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['goal_id'],
      repoAccess: RepoGrantLevel.write,
      repoAccessVia: goalRepos,
      handler: (ctx) async {
        if (!ctx.args.containsKey('checker')) {
          throw const ValidationException(
            'checker is required: run settings, or null to clear it.',
            code: goalCheckerUnavailableKind,
          );
        }
        final goal = await pausedGoalOf(ctx);
        final raw = ctx.args['checker'];
        final now = DateTime.now().toUtc();
        if (raw == null) {
          return save(
            ctx,
            goal,
            goal.copyWith(removeChecker: true, updatedAt: now),
          );
        }
        final checker = await checkerOf(ctx.workspaceId!, raw);
        return save(ctx, goal, goal.copyWith(checker: checker, updatedAt: now));
      },
    ),
    if (guidedGoals != null)
      // One step of the `/goal` objective interview. A read: it spends a
      // model call and persists nothing; the objective only becomes real
      // when the person sends it.
      RepoOp(
        name: 'dispatch.guidedGoalStep',
        kind: RepoOpKind.read,
        requiredArgs: const ['rough'],
        handler: (ctx) async {
          final workspaceId = ctx.workspaceId!;
          final checks = _checksArg(ctx.args['checks']);
          final checkerArg = ctx.args['checker'];
          final checker = checkerArg == null
              ? null
              : await checkerOf(workspaceId, checkerArg);
          final step = await guidedGoals.guidedGoalStep(
            workspaceId: workspaceId,
            requestedByUserId: ctx.userId,
            rough: ctx.args['rough'] as String,
            transcript: [
              for (final line in (ctx.args['transcript'] as List?) ?? const [])
                if (line is String) line,
            ],
          );
          final base = {
            'missing': step.missing,
            'weaknesses': step.weaknesses,
            'unavailable': step.unavailable,
          };
          final drafted = step.objective;
          if (drafted == null) {
            return {'question': ?step.question, ...base};
          }
          final objective = [
            drafted.trim(),
            if (checks.isNotEmpty) GoalCommand.checksSection(checks),
            if (checker != null) '--checker ${modelRefOf(checker)}',
          ].join('\n\n');
          final GoalCommand command;
          try {
            command = GoalCommand.parse(objective);
          } on ValidationException catch (e) {
            // The interview's sections and the checks together are past a
            // limit: ask for the fix, never cut.
            return {'question': e.message, ...base};
          }
          return {
            'objective': objective,
            ...base,
            'contract': ?command.contract?.toJson(),
            'checker': ?checker?.toJson(),
          };
        },
      ),
  ];
}

/// The guided step's `checks` arg: a list of `{run, in, timeoutSeconds}`.
List<GoalCheck> _checksArg(Object? raw) {
  if (raw == null) {
    return const [];
  }
  if (raw is! List) {
    throw const ValidationException(
      'checks must be a list of {run, in, timeoutSeconds}.',
      code: goalContractInvalidKind,
    );
  }
  if (raw.length > GoalContract.maxChecks) {
    throw ValidationException(
      'A goal has at most ${GoalContract.maxChecks} checks; this has '
      '${raw.length}.',
      code: goalContractInvalidKind,
    );
  }
  try {
    return [for (final check in raw) GoalCheck.fromJson(check)];
  } on FormatException catch (e) {
    throw ValidationException(
      'A check is not valid: ${e.message}',
      code: goalContractInvalidKind,
    );
  } on ArgumentError catch (e) {
    throw ValidationException(
      'A check is not valid: ${e.message}',
      code: goalContractInvalidKind,
    );
  }
}
