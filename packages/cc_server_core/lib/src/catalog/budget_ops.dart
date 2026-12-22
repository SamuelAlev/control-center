import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/events/agent_events.dart'
    show AgentRunSettled;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';
import 'package:cc_host/cc_host.dart';

/// The refusal kind of a budget value the server does not take.
const String workspaceBudgetInvalidKind = 'workspace_budget_invalid';

/// The workspace budget: the only spend ceiling of a workspace. Once this
/// month's spend reaches the limit (with the hard stop on), wakes wait and
/// sub-agent spawns are refused ([BudgetGovernanceService.blockFor]).
///
/// - `budget.getForWorkspace` → `{budget}` ([WorkspaceBudget.toJson]): the
///   limit (`monthly_micros`, null for none), the soft threshold, the hard
///   stop, this month's spend, the month's start and whether it blocks now.
///   Any member.
/// - `budget.watchForWorkspace` (watch): `{budget}`, sent again when the
///   policy is written or a run of the workspace settles (spend moved).
///   Any member.
/// - `budget.setForWorkspace {monthly_micros, soft_threshold_percent?,
///   hard_stop?}` → `{budget}`: sets the limit, or removes it with
///   `monthly_micros` null (the key must be present). Workspace admins only;
///   a value out of range is refused with [workspaceBudgetInvalidKind]. The
///   call is kept in the per-user audit trail like every mutation.
///
/// Every op acts on the session's own workspace.
({List<RepoOp> ops, List<WatchQuery> watches}) buildBudgetOps({
  required BudgetGovernanceService governance,
  required DomainEventBus eventBus,
}) {
  Future<Map<String, Object?>> frame(String workspaceId) async => {
    'budget': (await governance.budgetOf(workspaceId)).toJson(),
  };

  int? limitArg(Map<String, dynamic> args) {
    if (!args.containsKey('monthly_micros')) {
      throw const ValidationException(
        'monthly_micros is required: the monthly limit in micro-dollars, or '
        'null for no limit.',
        code: workspaceBudgetInvalidKind,
      );
    }
    final raw = args['monthly_micros'];
    if (raw == null) {
      return null;
    }
    if (raw is int) {
      return raw;
    }
    if (raw is num && raw.isFinite && raw == raw.truncateToDouble()) {
      return raw.toInt();
    }
    throw const ValidationException(
      'monthly_micros must be a whole number of micro-dollars.',
      code: workspaceBudgetInvalidKind,
    );
  }

  return (
    ops: [
      RepoOp(
        name: 'budget.getForWorkspace',
        kind: RepoOpKind.read,
        minRole: WorkspaceRole.member,
        handler: (ctx) => frame(ctx.workspaceId!),
      ),
      RepoOp(
        name: 'budget.setForWorkspace',
        kind: RepoOpKind.mutate,
        minRole: WorkspaceRole.admin,
        handler: (ctx) async {
          final workspaceId = ctx.workspaceId!;
          final soft = ctx.args['soft_threshold_percent'];
          final hardStop = ctx.args['hard_stop'];
          if ((soft != null && soft is! int) ||
              (hardStop != null && hardStop is! bool)) {
            throw const ValidationException(
              'soft_threshold_percent must be a whole number and hard_stop '
              'a boolean.',
              code: workspaceBudgetInvalidKind,
            );
          }
          try {
            final budget = await governance.setLimit(
              workspaceId,
              limitMicros: limitArg(ctx.args),
              softThresholdPercent: soft as int?,
              hardStop: hardStop as bool?,
            );
            return {'budget': budget.toJson()};
          } on ArgumentError catch (e) {
            throw ValidationException(
              'The budget was not set: ${e.message}.',
              code: workspaceBudgetInvalidKind,
            );
          }
        },
      ),
    ],
    watches: [
      WatchQuery(
        name: 'budget.watchForWorkspace',
        minRole: WorkspaceRole.member,
        handler: (ctx) {
          final workspaceId = ctx.workspaceId!;
          return Stream<Map<String, Object?>>.multi((controller) {
            String? last;
            var reads = Future<void>.value();
            // One read at a time, in order; a frame equal to the last one
            // (a settled run that cost nothing, the policy stream's own
            // first event) is not sent again.
            void read() {
              reads = reads.then((_) async {
                try {
                  final next = await frame(workspaceId);
                  final text = next.toString();
                  if (text != last && !controller.isClosed) {
                    last = text;
                    controller.add(next);
                  }
                } on Object catch (e, st) {
                  if (!controller.isClosed) {
                    controller.addError(e, st);
                  }
                }
              });
            }

            final subs = [
              governance.watchPolicy(workspaceId).listen((_) => read()),
              eventBus
                  .on<AgentRunSettled>()
                  .where((e) => e.workspaceId == workspaceId)
                  .listen((_) => read()),
            ];
            read();
            controller.onCancel = () {
              for (final sub in subs) {
                unawaited(sub.cancel());
              }
            };
          });
        },
      ),
    ],
  );
}
