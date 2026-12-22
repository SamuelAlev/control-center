import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_roster_row.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_kind_text.dart';
import 'package:control_center/features/messaging/providers/child_wait_provider.dart';
import 'package:control_center/features/observability/presentation/widgets/agent_status.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';

/// The status a child conversation shows: its state, except that one which
/// is not running but whose agent's wake waits reads "Held" (a person's stop
/// holds it) or "Waiting" (a budget, a take-over, a rate cap) rather than
/// "Idle". A child queued for a free slot stays "Queued".
AgentStatusVisual childStatusVisual(
  SubAgentState state,
  ChildWait? wait,
  DesignSystemTokens t,
  AppLocalizations l10n,
) {
  final waits =
      wait != null &&
      (state == SubAgentState.idle ||
          (state == SubAgentState.queued && wait.held));
  if (!waits) {
    return childStateVisual(state, t, l10n);
  }
  return AgentStatusVisual(
    label: wait.held ? l10n.childStateHeld : l10n.childStateWaiting,
    dotColor: t.fgQuaternary,
    textColor: t.textSecondary,
    fillColor: t.bgSecondary,
    isLive: false,
    icon: wait.held ? AppIcons.pauseCircle : AppIcons.clock,
    filled: false,
  );
}

/// Why a waiting child waits, in words; null when it does not or the reason
/// is one this version does not know.
String? childWaitSentence(AppLocalizations l10n, ChildWait? wait) {
  if (wait == null) {
    return null;
  }
  return wakeKindSentence(l10n, wait.reason) ??
      (wait.held ? l10n.wakeKindStopped : null);
}
