import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/conversation_work_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/held_steering_group.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/wake_card.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_kind_text.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_text.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:control_center/features/messaging/providers/steering_queue_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What waits in the conversation, rendered inside the General sidebar's Wakes
/// section and the header's wakes flyout: its pending and held wakes (goal
/// continuations, schedules, watches, replies and messages from other agents,
/// limit resets, recoveries) and the steering messages a person's Stop held.
/// Renders nothing when nothing waits.
///
/// Every control is the server's to allow: Deliver now and Resume show only
/// on a wake whose `can_release` is true; Cancel on any wake (the server
/// refuses what the caller may not do).
class ConversationWakeStrip extends ConsumerWidget {
  /// Creates the strip.
  const ConversationWakeStrip({
    super.key,
    required this.spaceId,
    required this.conversationId,
    this.showHeader = true,
  });

  /// The space the conversation belongs to.
  final String spaceId;

  /// The conversation.
  final String conversationId;

  /// Whether to show the strip's own `"N wakes waiting"` header row.
  /// Titled hosts (`WakesSection`, `WakeStatusChip` flyout) pass `false`
  /// because they already render a header with the count.
  final bool showHeader;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return const SizedBox.shrink();
    }
    final key = (workspaceId: workspaceId, conversationId: conversationId);
    final wakes =
        ref.watch(conversationWakesProvider(key)).asData?.value ??
        const <WakeView>[];
    final held = ref.watch(
      heldSteeringProvider((spaceId: spaceId, conversationId: conversationId)),
    );
    if (wakes.isEmpty && held.isEmpty) {
      return const SizedBox.shrink();
    }
    final releasable = wakes
        .where((w) => w.state == WakeState.held && w.canRelease)
        .length;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (wakes.isNotEmpty && (showHeader || releasable > 1)) ...[
            _Header(
              count: showHeader ? wakes.length : null,
              onResumeAll: releasable > 1
                  ? () => _releaseAll(context, ref, workspaceId)
                  : null,
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          for (var i = 0; i < wakes.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            WakeCard(
              key: ValueKey(wakes[i].id),
              wake: wakes[i],
              sourceAgentName: wakes[i].sourceAgentId == null
                  ? null
                  : ref.watch(
                      workAgentNameProvider((
                        workspaceId: workspaceId,
                        agentId: wakes[i].sourceAgentId!,
                      )),
                    ),
              onCancel: () => _cancel(context, ref, wakes[i]),
              onDeliverNow: () => _deliverNow(context, ref, wakes[i]),
              onResume: () => _release(context, ref, wakes[i]),
            ),
          ],
          if (held.isNotEmpty) ...[
            if (wakes.isNotEmpty) const SizedBox(height: AppSpacing.sm),
            HeldSteeringGroup(
              cards: held,
              onRelease: () => _releaseHeld(context, ref, workspaceId),
              onDelete: (card) => _deleteHeld(context, ref, workspaceId, card),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _runWorkAction(
    BuildContext context,
    Future<String?> Function(AppLocalizations l10n) action,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      final notice = await action(l10n);
      if (notice != null && context.mounted) {
        showWorkNotice(context, notice);
      }
    } on Object catch (e) {
      if (context.mounted) {
        showWorkFailure(context, e);
      }
    }
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref, WakeView wake) =>
      _runWorkAction(context, (l10n) async {
        final cancelled = await ref
            .read(conversationWakesRepositoryProvider)
            .cancel(wake.workspaceId, wake.id);
        return cancelled ? null : l10n.wakeRefusalSettled;
      });

  Future<void> _deliverNow(
    BuildContext context,
    WidgetRef ref,
    WakeView wake,
  ) => _runWorkAction(context, (l10n) async {
    final receipt = await ref
        .read(conversationWakesRepositoryProvider)
        .deliverNow(wake.workspaceId, wake.id);
    return wakeReceiptSentence(l10n, receipt);
  });

  Future<void> _release(BuildContext context, WidgetRef ref, WakeView wake) =>
      _runWorkAction(context, (l10n) async {
        final count = await ref
            .read(conversationWakesRepositoryProvider)
            .release(wake.workspaceId, wakeId: wake.id);
        return l10n.wakeReleased(count);
      });

  Future<void> _releaseAll(
    BuildContext context,
    WidgetRef ref,
    String workspaceId,
  ) => _runWorkAction(context, (l10n) async {
    final count = await ref
        .read(conversationWakesRepositoryProvider)
        .release(workspaceId, conversationId: conversationId);
    return l10n.wakeReleased(count);
  });

  Future<void> _releaseHeld(
    BuildContext context,
    WidgetRef ref,
    String workspaceId,
  ) => _runWorkAction(context, (l10n) async {
    final count = await ref
        .read(heldSteeringRepositoryProvider)
        .release(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
        );
    return l10n.heldSteeringReleased(count);
  });

  Future<void> _deleteHeld(
    BuildContext context,
    WidgetRef ref,
    String workspaceId,
    Message card,
  ) => _runWorkAction(context, (_) async {
    await deleteSteeringCard(
      ref,
      workspaceId: workspaceId,
      key: (spaceId: spaceId, conversationId: conversationId),
      messageId: card.id,
    );
    return null;
  });
}

/// What a Deliver now did, in one sentence.
String wakeReceiptSentence(AppLocalizations l10n, WakeReceipt receipt) =>
    switch (receipt) {
      WakeStarted() => l10n.wakeReceiptStarted,
      WakePushed() => l10n.wakeReceiptPushed,
      WakeWaiting(:final kind) => l10n.wakeReceiptWaiting(
        wakeKindSentence(l10n, kind) ?? '${l10n.wakeKindUnknown} $kind',
      ),
      WakeSkipped(:final kind) => l10n.wakeReceiptSkipped(
        wakeKindSentence(l10n, kind) ?? '${l10n.wakeKindUnknown} $kind',
      ),
      WakeDuplicate() => l10n.wakeReceiptDuplicate,
    };

class _Header extends StatelessWidget {
  const _Header({required this.count, required this.onResumeAll});

  final int? count;
  final VoidCallback? onResumeAll;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    final l10n = AppLocalizations.of(context);
    final wakeCount = count;
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      child: Row(
        children: [
          if (wakeCount != null) ...[
            Icon(AppIcons.clock, size: 12, color: ds.textTertiary),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                l10n.wakeStripHeader(wakeCount),
                style: CcTypography.caption.copyWith(
                  color: ds.textTertiary,
                  fontFeatures: CcTypography.numeralFeatures,
                ),
              ),
            ),
          ] else
            const Spacer(),
          if (onResumeAll != null)
            CcButton(
              icon: AppIcons.play,
              variant: CcButtonVariant.ghost,
              size: CcButtonSize.sm,
              onPressed: onResumeAll,
              child: Text(l10n.wakeStripResumeAll),
            ),
        ],
      ),
    );
  }
}
