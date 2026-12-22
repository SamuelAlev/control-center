import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/plan/plan_feedback_dialog.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The person's three answers to a proposed plan, in the conversation it was
/// delivered in: approve (the conversation's own agent carries it out),
/// refine (the agent revises it with the person's words) and reject (with
/// an optional reason; no run starts).
///
/// Shows nothing once the plan is decided, and nothing on a demo server.
/// [leading] widgets (the bubble's "Open plan") come first.
class PlanDecisionActions extends ConsumerStatefulWidget {
  /// Creates the actions for [plan], delivered in [spaceId].
  const PlanDecisionActions({
    required this.plan,
    required this.spaceId,
    this.leading = const [],
    super.key,
  });

  /// The plan decided on.
  final PlanDocument plan;

  /// The space of the conversation the plan was delivered in.
  final String spaceId;

  /// Actions shown before the decisions.
  final List<Widget> leading;

  @override
  ConsumerState<PlanDecisionActions> createState() =>
      _PlanDecisionActionsState();
}

enum _Busy { approve, refine, reject }

class _PlanDecisionActionsState extends ConsumerState<PlanDecisionActions> {
  _Busy? _busy;

  Future<void> _run(_Busy which, Future<void> Function() action) async {
    setState(() => _busy = which);
    try {
      await action();
    } on Object catch (e) {
      if (mounted) {
        CcToastScope.maybeOf(context)?.show(
          failureMessage(AppLocalizations.of(context), e),
          variant: CcToastVariant.danger,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = null);
      }
    }
  }

  Future<void> _approve() => _run(
    _Busy.approve,
    () => ref
        .read(planRepositoryProvider)
        .approve(
          workspaceId: widget.plan.workspaceId,
          conversationId: widget.plan.conversationId,
          planId: widget.plan.id,
        ),
  );

  Future<void> _refine() async {
    final l10n = AppLocalizations.of(context);
    final feedback = await showPlanFeedbackDialog(
      context,
      title: l10n.planRefineTitle,
      hint: l10n.planRefineHint,
      confirmLabel: l10n.send,
      required: true,
    );
    if (feedback == null || feedback.isEmpty || !mounted) {
      return;
    }
    await _run(
      _Busy.refine,
      () => ref
          .read(messagingServiceProvider)
          .refinePlan(
            workspaceId: widget.plan.workspaceId,
            spaceId: widget.spaceId,
            conversationId: widget.plan.conversationId,
            feedback: feedback,
          ),
    );
  }

  Future<void> _reject() async {
    final l10n = AppLocalizations.of(context);
    final reason = await showPlanFeedbackDialog(
      context,
      title: l10n.planRejectTitle,
      hint: l10n.planRejectReasonHint,
      confirmLabel: l10n.planReject,
      required: false,
      destructive: true,
    );
    if (reason == null || !mounted) {
      return;
    }
    await _run(
      _Busy.reject,
      () => ref
          .read(planRepositoryProvider)
          .reject(
            workspaceId: widget.plan.workspaceId,
            conversationId: widget.plan.conversationId,
            planId: widget.plan.id,
            reason: reason,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final open =
        widget.plan.status == PlanDocumentStatus.proposed &&
        !ref.watch(isDemoServerProvider);
    final idle = _busy == null;
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      alignment: WrapAlignment.end,
      children: [
        ...widget.leading,
        if (open) ...[
          CcButton(
            variant: CcButtonVariant.ghostDestructive,
            size: CcButtonSize.sm,
            loading: _busy == _Busy.reject,
            onPressed: idle ? _reject : null,
            child: Text(l10n.planReject),
          ),
          CcButton(
            variant: CcButtonVariant.secondary,
            size: CcButtonSize.sm,
            loading: _busy == _Busy.refine,
            onPressed: idle ? _refine : null,
            child: Text(l10n.refinePlan),
          ),
          CcButton(
            size: CcButtonSize.sm,
            loading: _busy == _Busy.approve,
            icon: AppIcons.check,
            onPressed: idle ? _approve : null,
            child: Text(l10n.planApproveAndRun),
          ),
        ],
      ],
    );
  }
}
