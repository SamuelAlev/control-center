import 'package:cc_domain/cc_domain.dart' show PipelineCapRefusedException;
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_label.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/dispatch/presentation/goal_text.dart';
import 'package:control_center/features/dispatch/presentation/widgets/raise_cap_dialog.dart';
import 'package:control_center/features/dispatch/providers/long_work_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// What a run waits on beyond its own steps: each `goal.pursue` step's goal
/// (with its status and a link to the goal's page), and a hold at the run's
/// cost cap (the reason, what was spent of the cap, and a raise-cap action for a viewer the server allows (`can_raise_cap`); the
/// server resumes the run once the cap is raised).
/// Nothing when the run waits on neither.
class PipelineRunWorkNotices extends ConsumerWidget {
  /// Creates the notices for [run].
  const PipelineRunWorkNotices({super.key, required this.run});

  /// The run.
  final PipelineRun run;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = run.state;
    final goals = [
      for (final e in state.entries)
        if (e.key.startsWith(kGoalPursueStateKeyPrefix) && e.value is String)
          (
            e.key.substring(kGoalPursueStateKeyPrefix.length),
            e.value as String,
          ),
    ];
    final hold = state[kBudgetHoldStateKey];
    if (goals.isEmpty && hold is! Map) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (hold is Map) _BudgetHold(run: run, hold: hold),
          for (final (stepId, goalId) in goals)
            _GoalLink(run: run, stepId: stepId, goalId: goalId),
        ],
      ),
    );
  }
}

class _GoalLink extends ConsumerWidget {
  const _GoalLink({
    required this.run,
    required this.stepId,
    required this.goalId,
  });

  final PipelineRun run;
  final String stepId;
  final String goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ds = context.ds;
    final goal = ref
        .watch(goalRunViewProvider((workspaceId: run.workspaceId, id: goalId)))
        .value
        ?.goal;
    final label = renderStepLabel(
      run.pipelineSnapshot?.step(stepId)?.config.label,
      state: run.state,
      trigger: run.triggerPayload,
      fallback: stepId,
    );
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.xs),
      child: Row(
        children: [
          Icon(AppIcons.target, size: 14, color: ds.textTertiary),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              l10n.pipelineRunGoalStep(label),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CcTypography.bodySm.copyWith(color: ds.textSecondary),
            ),
          ),
          if (goal != null) ...[
            CcStatusTag(
              label: goalStatusLabel(l10n, goal.status),
              tone: goalStatusTone(goal.status),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          CcButton(
            variant: CcButtonVariant.ghost,
            size: CcButtonSize.sm,
            onPressed: goal == null
                ? null
                : () => context.go(
                    spaceRoute(
                      run.workspaceId,
                      goal.spaceId,
                      tab: goalTabKey(goalId),
                    ),
                  ),
            child: Text(l10n.pipelineRunOpenGoal),
          ),
        ],
      ),
    );
  }
}

class _BudgetHold extends ConsumerWidget {
  const _BudgetHold({required this.run, required this.hold});

  final PipelineRun run;
  final Map<dynamic, dynamic> hold;

  Future<void> _raise(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final capper = ref.read(pipelineCapProvider);
    // The run's own cap is the live one; the hold keeps the cap it was held
    // at, which a raise elsewhere may already have replaced.
    final current =
        run.maxCostMicros ?? (hold['cap_micros'] as num?)?.toInt() ?? 0;
    var from = current;
    final cap = await showRaiseCapDialog(
      context,
      title: l10n.pipelineRunRaiseCapTitle,
      capMicros: current,
      spentMicros: (hold['spent_micros'] as num?)?.toInt() ?? 0,
      maxMicros: kPipelineCapMaxMicros,
      // The raise names the cap it replaces, so one that lost a race to
      // another raise is refused (`pipeline_cap_changed`) rather than
      // lowering it; the dialog then shows the fresh cap, and the next try
      // replaces that one.
      submit: (micros) async {
        try {
          await capper.raiseCap(
            workspaceId: run.workspaceId,
            pipelineRunId: run.id,
            fromMicros: from,
            toMicros: micros,
          );
        } on PipelineCapRefusedException catch (e) {
          if (e.code == PipelineCapRefusedException.changedKind) {
            from = e.currentMicros ?? from;
          }
          rethrow;
        }
      },
    );
    if (cap != null && context.mounted) {
      CcToastScope.maybeOf(context)?.show(l10n.pipelineRunCapRaised);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final reason = hold['reason'];
    String money(Object? v) =>
        fmtMicrosExact((v as num?)?.toInt() ?? 0, locale: locale);
    final cap =
        run.maxCostMicros ?? (hold['cap_micros'] as num?)?.toInt() ?? 0;
    // No raise fits above the ceiling: say so instead of offering a dialog
    // that cannot be confirmed.
    final atMaximum = cap >= kPipelineCapMaxMicros;
    return CcAlert(
      variant: CcAlertVariant.warning,
      title: reason == kBudgetCapHoldReason
          ? l10n.pipelineRunHeldBudget
          : l10n.pipelineRunHeldOther('$reason'),
      description: Text(
        [
          l10n.pipelineRunHeldSpent(money(hold['spent_micros']), money(cap)),
          if (atMaximum) l10n.raiseCapAtMaximum(money(kPipelineCapMaxMicros)),
        ].join(' '),
      ),
      // Only the run's requester (an admin for a bot run) may raise it; the
      // server says so per viewer.
      action: run.canRaiseCap == true && !atMaximum
          ? CcButton(
              size: CcButtonSize.sm,
              icon: AppIcons.dollarSign,
              onPressed: () => _raise(context, ref),
              child: Text(l10n.pipelineRunRaiseCap),
            )
          : null,
    );
  }
}
