import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_remote/analytics.dart';
import 'package:cc_remote/conversation_progress_providers.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/plan_goal_providers.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/widgets/conversation_progress/progress_shared.dart';
import 'package:cc_remote/widgets/phone_markdown.dart';
import 'package:cc_remote/widgets/plan_goal/confirm_operation.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

/// A plan the conversation's agent delivered in Plan mode, read in place:
/// goal, clarifications and steps. While it awaits review, a member who can
/// write approves it (the conversation's own agent starts carrying it out)
/// or rejects it. Changing the plan is a reply in the conversation.
class ProgressPlan extends ConsumerStatefulWidget {
  const ProgressPlan({required this.scope, required this.planId, super.key});

  /// The conversation the plan belongs to.
  final ProgressScope scope;

  /// The plan's id (`metadata.planId` of its message).
  final String planId;

  @override
  ConsumerState<ProgressPlan> createState() => _ProgressPlanState();
}

class _ProgressPlanState extends ConsumerState<ProgressPlan> {
  bool _busy = false;
  Object? _error;

  Future<void> _decide(PlanDocument plan, {required bool approve}) async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final ok = approve
        ? await confirmOperation(
            context,
            title: l.mobilePlanApproveConfirmTitle,
            description: l.mobilePlanApproveConfirm,
            action: l.mobilePlanApproveAndRun,
          )
        : await confirmOperation(
            context,
            title: l.mobilePlanReject,
            description: l.mobilePlanRejectConfirm,
            action: l.mobilePlanReject,
            destructive: true,
          );
    final client = ref.read(rpcClientProvider).value;
    if (!ok || !mounted || client == null) return;
    final analytics = ref.read(analyticsProvider);
    final scope = widget.scope;
    final plans = RpcPlanRepository(client);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (approve) {
        await recordPlanDecision(
          analytics,
          plans.approve(
            workspaceId: scope.workspaceId,
            conversationId: scope.conversationId,
            planId: plan.id,
          ),
          ('approved', plan.id, scope.workspaceId, null),
        );
      } else {
        await recordPlanDecision(
          analytics,
          plans.reject(
            workspaceId: scope.workspaceId,
            conversationId: scope.conversationId,
            planId: plan.id,
          ),
          ('rejected', plan.id, scope.workspaceId, null),
        );
      }
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final key = (scope: widget.scope, planId: widget.planId);
    // Kept live while the card shows, so a decision has a client to send on.
    ref.watch(rpcClientProvider);
    final async = ref.watch(phonePlanProvider(key));
    if (async.hasError) {
      return progressError(
        l,
        async.error!,
        () => ref.invalidate(phonePlanProvider(key)),
      );
    }
    if (async.isLoading) return const CcSpinner(size: 18);
    final plan = async.value;
    if (plan == null) {
      return Text(
        l.mobilePlanMissing,
        style: CcTypography.bodySm.copyWith(color: t.textSecondary),
      );
    }
    final canWrite = ref.watch(workspaceRoleProvider).value?.canWrite ?? false;
    final open = plan.status == PlanDocumentStatus.proposed;
    final error = _error;
    final failure = error == null ? null : workFailure(l, error);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            plan.goal,
            style: CcTypography.title.copyWith(color: t.textPrimary),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CcBadge(
              label: _statusLabel(l, plan.status),
              variant: open ? CcBadgeVariant.warning : CcBadgeVariant.neutral,
            ),
          ),
          if (plan.clarifications.isNotEmpty) ...[
            const SizedBox(height: 16),
            progressHeading(t, l.mobilePlanAssumptions),
            for (final clarification in plan.clarifications) ...[
              Text(
                clarification.question,
                style: CcTypography.bodySm.copyWith(color: t.textPrimary),
              ),
              PhoneMarkdown(data: clarification.answer),
              const SizedBox(height: 8),
            ],
          ],
          const SizedBox(height: 16),
          progressHeading(t, l.mobilePlanSteps),
          if (plan.graph.nodes.isEmpty)
            Text(
              l.mobilePlanNoSteps,
              style: CcTypography.bodySm.copyWith(color: t.textSecondary),
            )
          else
            for (final (index, node) in plan.graph.nodes.indexed)
              _PlanStep(node: node, graph: plan.graph, position: index + 1),
          if (failure != null) ...[
            const SizedBox(height: 8),
            Text(
              failure.code == null
                  ? failure.text
                  : '${failure.text} ${failure.code}',
              style: CcTypography.bodySm.copyWith(color: t.danger),
            ),
          ],
          if (open && canWrite) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                CcButton(
                  size: CcButtonSize.lg,
                  variant: CcButtonVariant.secondary,
                  onPressed: _busy ? null : () => _decide(plan, approve: false),
                  child: Text(l.mobilePlanReject),
                ),
                CcButton(
                  size: CcButtonSize.lg,
                  loading: _busy,
                  onPressed: _busy ? null : () => _decide(plan, approve: true),
                  child: Text(l.mobilePlanApproveAndRun),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  static String _statusLabel(AppLocalizations l, PlanDocumentStatus status) =>
      switch (status) {
        PlanDocumentStatus.proposed => l.mobilePlanProposed,
        PlanDocumentStatus.approved => l.mobilePlanApproved,
        PlanDocumentStatus.rejected => l.mobilePlanRejected,
        PlanDocumentStatus.superseded => l.mobilePlanSuperseded,
      };
}

/// One step of the plan, numbered in reading order, with what it depends on.
class _PlanStep extends StatelessWidget {
  const _PlanStep({
    required this.node,
    required this.graph,
    required this.position,
  });

  final PlanNode node;
  final PlanGraph graph;
  final int position;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final number = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    ).format(position);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: CcCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  number,
                  style: CcTypography.bodySm.copyWith(color: t.textSecondary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    node.title,
                    style: CcTypography.bodySm.copyWith(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            if (node.description.trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              PhoneMarkdown(data: node.description),
            ],
            if (node.dependsOn.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                l.mobilePlanDependsOn(
                  node.dependsOn
                      .map((key) => graph.node(key)?.title ?? key)
                      .join(', '),
                ),
                style: CcTypography.caption.copyWith(color: t.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
