import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:cc_remote/work_providers.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What a child conversation that is not running waits on, read from its
/// agent's pending and held wakes: `held` after a person's stop, else the
/// waiting kind of a pending wake that names one (`budget_blocked`,
/// `take_over`, a rate cap). Null when nothing of it waits.
final phoneChildWaitProvider = Provider.autoDispose
    .family<
      ({bool held, String? reason})?,
      ({String workspaceId, String conversationId})
    >((ref, key) {
      final wakes = <WakeView>[
        for (final wake
            in ref.watch(phoneConversationWakesProvider(key)).value ??
                const <WakeView>[])
          if (wake.runRole == RunRole.agent) wake,
      ];
      for (final wake in wakes) {
        if (wake.state == WakeState.held) {
          return (held: true, reason: wake.stateReason);
        }
      }
      for (final wake in wakes) {
        if (wake.state == WakeState.pending && wake.stateReason != null) {
          return (held: false, reason: wake.stateReason);
        }
      }
      return null;
    });

/// The badge a child conversation's row shows, and why it waits: its state,
/// except that one which is not running but whose agent's wake waits reads
/// "Held" or "Waiting" rather than "Idle" (a message is delivered only when
/// a run takes it). A child queued for a free slot stays "Queued".
({String label, CcBadgeVariant variant, String? reason}) childStateBadge(
  AppLocalizations l,
  SubAgentState state,
  ({bool held, String? reason})? wait,
) {
  if (wait != null &&
      (state == SubAgentState.idle ||
          (state == SubAgentState.queued && wait.held))) {
    return (
      label: wait.held ? l.childStateHeld : l.childStateWaiting,
      variant: wait.held ? CcBadgeVariant.warning : CcBadgeVariant.neutral,
      reason:
          wakeKindSentence(l, wait.reason) ??
          (wait.held ? l.wakeKindStopped : null),
    );
  }
  final (label, variant) = switch (state) {
    SubAgentState.running => (l.progressRunning, CcBadgeVariant.brand),
    SubAgentState.queued => (l.progressChildQueued, CcBadgeVariant.neutral),
    SubAgentState.idle => (l.progressSubAgentIdle, CcBadgeVariant.neutral),
    SubAgentState.stopped => (
      l.progressSubAgentStopped,
      CcBadgeVariant.neutral,
    ),
  };
  return (label: label, variant: variant, reason: null);
}
