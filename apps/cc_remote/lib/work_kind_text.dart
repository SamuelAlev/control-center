/// The phone's sentences for the server's long-running-work kinds: why a
/// wake waits or was skipped, a goal's hold detail, why a schedule ended,
/// and the refusal kinds of goals, schedules, wakes, `/refine`, held
/// steering, plan decisions and child conversations.
///
/// Each table maps a wire kind to one localized sentence and returns null
/// for a kind this version does not know; the caller then shows the generic
/// lead-in (`workKindUnknown` / `workRefusalUnknown`) with the raw kind in
/// code style. A sentence is never built from the server's message text.
library;

import 'package:cc_data/cc_data.dart' show refusesWorkspaceDefaultRunSettings;
import 'package:cc_domain/cc_domain.dart'
    show
        AgentBusRefusedException,
        ChildConversationRefusedException,
        ConversationArchivedException,
        PipelineCapRefusedException,
        RunSettingsMissingException,
        TicketAiStartRefusedException;
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;

/// The `data.kind` a refused RPC carries, or the kind of the typed refusal
/// the data layer turned it into; null for any other failure.
String? refusalKindOf(Object? error) => switch (error) {
  RunSettingsMissingException() => RunSettingsMissingException.kind,
  AgentBusRefusedException(:final code) => code,
  ChildConversationRefusedException(:final code) => code,
  PipelineCapRefusedException(:final code) => code,
  TicketAiStartRefusedException(:final code) => code,
  // Archived conversation or space, also as the phone finds it first.
  ConversationArchivedException(:final code) => code,
  RemoteRpcException(:final data) => switch (data) {
    {'kind': final String kind} when kind.isNotEmpty => kind,
    _ => null,
  },
  _ => null,
};

/// Whether [error] refuses a run for want of a model: the typed refusal
/// (`callForRun`) or the same kind on a plain call.
bool isRunSettingsMissing(Object? error) =>
    error is RunSettingsMissingException ||
    refusalKindOf(error) == RunSettingsMissingException.kind;

/// Whether [error] refuses the run settings a call carried or found: none
/// anywhere ([isRunSettingsMissing]) or a model the workspace cannot run
/// (`run_settings_unavailable`). A model pick answers both.
bool isRunSettingsRefusal(Object? error) =>
    isRunSettingsMissing(error) ||
    refusalKindOf(error) == 'run_settings_unavailable';

/// Why a wake waits, is held or was skipped (a `state_reason` or skip kind).
String? wakeKindSentence(AppLocalizations l, String? kind) {
  if (kind == null || kind.isEmpty) return null;
  return switch (kind) {
    'rule_ended' || 'rule_inactive' => l.wakeKindRuleEnded,
    'rule_paused' => l.wakeKindRulePaused,
    'rule_busy' => l.wakeKindRuleBusy,
    'rule_folded' => l.wakeKindRuleFolded,
    'rule_superseded' => l.wakeKindRuleSuperseded,
    'rule_notified' => l.wakeKindRuleNotified,
    'rule_limit_parked' => l.wakeKindRuleLimitParked,
    'stopped' => l.wakeKindStopped,
    // A child's first run or a message to it waits on a person's stop.
    'held' => l.wakeKindStopped,
    'attempts' => l.wakeKindAttempts,
    'agent_deleted' => l.wakeKindAgentDeleted,
    'agent_not_dispatchable' => l.wakeKindAgentNotDispatchable,
    'conversation_archived' => l.wakeKindConversationArchived,
    'space_archived' => l.refusalSpaceArchived,
    'person_removed' => l.wakeKindPersonRemoved,
    'budget_blocked' => l.wakeKindBudgetBlocked,
    'take_over' => l.wakeKindTakeOver,
    'rate_cap_conversation' => l.wakeKindRateCapConversation,
    'rate_cap_workspace' => l.wakeKindRateCapWorkspace,
    'live_run_no_input' => l.wakeKindLiveRunNoInput,
    'live_run_other_options' => l.wakeKindLiveRunOtherOptions,
    'live_run_other_person' => l.wakeKindLiveRunOtherPerson,
    'dispatch_refused' => l.wakeKindDispatchRefused,
    'run_settings_missing' => l.workRunSettingsMissing,
    // A model is set but this server cannot run it now.
    'run_settings_unavailable' => l.refusalRunSettingsUnavailable,
    'sandbox_unavailable' => l.wakeKindSandboxUnavailable,
    'read_only_unavailable' => l.wakeKindReadOnlyUnavailable,
    'server_stopped' => l.wakeKindServerStopped,
    'server_restarted' => l.wakeKindServerRestarted,
    'guard_failed' => l.wakeKindGuardFailed,
    'limit' => l.wakeKindLimit,
    'limit_run_live' => l.wakeKindLimitRunLive,
    'wake_missed' => l.wakeKindWakeMissed,
    'pipeline_run_ended' => l.wakeKindPipelineRunEnded,
    'goal_ended' => l.wakeKindGoalEnded,
    'goal_budget_exhausted' => l.wakeKindGoalBudgetExhausted,
    'goal_review_stale' => l.wakeKindGoalReviewStale,
    'goal_paused' => l.wakeKindGoalPaused,
    'goal_held' => l.wakeKindGoalHeld,
    'goal_stopped' => l.wakeKindGoalStopped,
    'ask_settled' => l.wakeKindAskSettled,
    'wake_rule_ended' => l.wakeKindRuleEnded,
    _ => null,
  };
}

/// How a wake names the conversation that raised it: `source` picks the
/// sentence's form (`parent`, or `named` for a child conversation) and
/// `agent` is the child conversation's title, used only when named.
typedef WakeSource = ({String source, String agent});

/// The label naming what raised a wake. [source] names the conversation
/// whose agent's reply, message or finished work raised it, when known.
String wakeOriginLabel(
  AppLocalizations l,
  WakeReason reason, {
  WakeSource? source,
}) => switch (reason) {
  WakeReason.goalContinuation => l.wakeOriginGoal,
  WakeReason.goalVerification => l.wakeOriginGoalCheck,
  WakeReason.goalReview => l.wakeOriginGoalReview,
  WakeReason.schedule => l.wakeOriginSchedule,
  WakeReason.watch => l.wakeOriginWatch,
  WakeReason.peerReply => switch (source) {
    (:final source, :final agent) => l.wakeOriginReplyFrom(source, agent),
    null => l.wakeOriginReply,
  },
  WakeReason.peerMessage => switch (source) {
    (:final source, :final agent) => l.wakeOriginMessageFrom(source, agent),
    null => l.wakeOriginMessage,
  },
  WakeReason.childCompleted => switch (source) {
    (:final source, :final agent) => l.wakeOriginWorkFinishedBy(source, agent),
    null => l.wakeOriginWorkFinished,
  },
  WakeReason.limitReset => l.wakeOriginLimitReset,
  WakeReason.recovery => l.wakeOriginRecovery,
  WakeReason.userMessage => l.wakeOriginMessage,
  WakeReason.assignment => l.wakeOriginAssignment,
  WakeReason.pipelineStep => l.wakeOriginPipelineStep,
  WakeReason.improvementReview => l.wakeOriginImprovementReview,
};

/// A goal's `holdDetail`, read: the sentence (null for a detail this
/// version does not name), a value to show in code style (the command of
/// `check_broken: <command>`, or the raw detail when unnamed) and a second
/// sentence (the skip kind of `wake_skipped: <kind>`).
typedef GoalHoldDetailText = ({
  String? sentence,
  String? code,
  String? followUp,
});

/// Reads a goal's hold detail (see [GoalHoldDetailText]). The part after a
/// colon is data.
GoalHoldDetailText goalHoldDetailText(AppLocalizations l, String detail) {
  final colon = detail.indexOf(':');
  final head = (colon < 0 ? detail : detail.substring(0, colon)).trim();
  final tail = colon < 0 ? '' : detail.substring(colon + 1).trim();
  switch (head) {
    case 'check_broken':
      return (
        sentence: l.goalHoldDetailCheckBroken,
        code: tail.isEmpty ? null : tail,
        followUp: null,
      );
    case 'wake_skipped':
      final reason = wakeKindSentence(l, tail);
      return (
        sentence: l.goalHoldDetailWakeSkipped,
        code: reason == null && tail.isNotEmpty ? tail : null,
        followUp: reason,
      );
    case 'input':
      return (sentence: l.goalHoldDetailInput, code: null, followUp: null);
  }
  final sentence = switch (head) {
    'stalled' => l.goalHoldDetailStalled,
    'stalled_waiting' => l.goalHoldDetailStalledWaiting,
    'verification_failed' => l.goalHoldDetailVerificationFailed,
    'cannot_verify' => l.goalHoldDetailCannotVerify,
    'sandbox_unavailable' => l.goalHoldDetailSandboxUnavailable,
    'checker_unavailable' => l.goalHoldDetailCheckerUnavailable,
    'claim_pending' => l.goalHoldDetailClaimPending,
    'unanswered' => l.goalHoldDetailUnanswered,
    'limit_parks' => l.goalHoldDetailLimitParks,
    _ => null,
  };
  return (
    sentence: sentence,
    code: sentence == null ? detail : null,
    followUp: null,
  );
}

/// Why a schedule ended (`end_reason`, or `reason` on a frame).
String? wakeRuleEndSentence(AppLocalizations l, String? reason) =>
    switch (reason) {
      'fired' => l.wakeRuleEndFired,
      'expired' => l.wakeRuleEndExpired,
      'run_cap' => l.wakeRuleEndRunCap,
      'cost_cap' => l.wakeRuleEndCostCap,
      'goal_ended' => l.wakeRuleEndGoalEnded,
      'cancelled' => l.wakeRuleEndCancelled,
      'member_removed' => l.wakeRuleEndMemberRemoved,
      'invalid_row' => l.wakeRuleEndInvalidRow,
      _ => null,
    };

/// A schedule refusal (`data.kind` from `wakeRules.*`).
String? wakeRuleRefusalSentence(AppLocalizations l, String? kind) =>
    switch (kind) {
      'wake_interval_too_short' => l.wakeRuleRefusalIntervalTooShort,
      'wake_too_soon' => l.wakeRuleRefusalTooSoon,
      'wake_lineage_ended' => l.wakeRuleRefusalLineageEnded,
      'watch_target_unreadable' => l.wakeRuleRefusalWatchTargetUnreadable,
      'wake_expiry_required' => l.wakeRuleRefusalExpiryRequired,
      'wake_limit_reached' => l.wakeRuleRefusalLimitReached,
      'wake_invalid_when' => l.wakeRuleRefusalInvalidWhen,
      'wake_note_too_long' => l.wakeRuleRefusalNoteTooLong,
      'wake_expiry_too_long' => l.wakeRuleRefusalExpiryTooLong,
      'wake_limit_out_of_range' => l.wakeRuleRefusalLimitOutOfRange,
      'wake_next_outside_loop' => l.wakeRuleRefusalNextOutsideLoop,
      'wake_watch_refused' => l.wakeRuleRefusalWatchRefused,
      'wake_rule_ended' => l.wakeRuleRefusalRuleEnded,
      _ => null,
    };

/// A goal refusal (`data.kind` from `agentGoalRuns.*` and `/goal`).
String? goalRefusalSentence(AppLocalizations l, String? kind) => switch (kind) {
  'goal_already_active' => l.goalRefusalAlreadyActive,
  'goal_not_in_review' => l.goalRefusalNotInReview,
  'goal_evidence_incomplete' => l.goalRefusalEvidenceIncomplete,
  'goal_claim_pending' => l.goalRefusalClaimPending,
  'goal_not_active_segment' => l.goalRefusalNotActiveSegment,
  'goal_not_yours' => l.goalRefusalNotYours,
  'goal_not_paused' => l.goalRefusalNotPaused,
  'goal_contract_invalid' => l.goalRefusalContractInvalid,
  'goal_checker_unavailable' => l.refusalGoalCheckerUnavailable,
  'goal_command_invalid' => l.goalRefusalCommandInvalid,
  _ => null,
};

/// A wake refusal (`data.kind` from `wakes.*`). `wake_not_yours` is also the
/// kind a schedule change by someone else is refused with; on a wake it says
/// the wake is another person's.
String? wakeRefusalSentence(AppLocalizations l, String? kind) => switch (kind) {
  'wake_not_yours' => l.wakeRefusalNotYours,
  'wake_settled' => l.wakeRefusalSettled,
  _ => null,
};

/// A `/refine` refusal (`data.kind` of an improvement review request).
String? improvementRefusalSentence(AppLocalizations l, String? kind) =>
    switch (kind) {
      'improvement_review_cooldown' => l.improvementRefusalCooldown,
      'improvement_review_queued' => l.improvementRefusalQueued,
      _ => null,
    };

/// A steering refusal (`data.kind` from `steering.*`): a usage-limit
/// pause's cards are not sent by hand, and a held card is sent only by the
/// person who wrote it.
String? steeringRefusalSentence(AppLocalizations l, String? kind) =>
    switch (kind) {
      'steering_held_by_limit' => l.steeringRefusalHeldByLimit,
      'steering_not_yours' => l.steeringRefusalNotYours,
      _ => null,
    };

/// What a failed steering action (`steering.enqueue`, `steering.deliver`)
/// shows: `repo_grant_required` (no write grant while the live run acts for
/// someone else) in words, any other steering refusal by its kind, else the
/// error itself. The draft or the card stays where it was.
String steeringFailureText(AppLocalizations l, Object error) {
  if (isRunSettingsMissing(error)) return l.workRunSettingsMissing;
  final kind = refusalKindOf(error);
  if (kind == 'repo_grant_required') return l.steeringRefusalNeedsWrite;
  return refusalOrErrorText(l, error);
}

/// A failed action in words: a refusal the phone knows by its kind
/// ([workRefusalSentence]), else the error itself.
String refusalOrErrorText(AppLocalizations l, Object error) {
  // A default the server cannot run is not "that model": say which.
  if (refusesWorkspaceDefaultRunSettings(error)) {
    return l.refusalRunSettingsDefaultUnavailable;
  }
  final kind = refusalKindOf(error);
  return (kind == null ? null : workRefusalSentence(l, kind)) ?? '$error';
}

/// A refusal of a plan decision or a child conversation action (`data.kind`
/// from `messaging.approvePlan`/`rejectPlan`, `conversation.stopChildRun`/
/// `closeChild`, and the paths that refuse a child as their target).
String? childRefusalSentence(AppLocalizations l, String? kind) =>
    switch (kind) {
      'plan_already_decided' => l.refusalPlanAlreadyDecided,
      'conversation_not_child' => l.refusalConversationNotChild,
      'agent_child_closed' => l.refusalAgentChildClosed,
      'conversation_child_target' => l.refusalConversationChildTarget,
      'conversation_child_mode' => l.refusalConversationChildMode,
      'conversation_child_archive' => l.refusalConversationChildArchive,
      'conversation_child_fork' => l.refusalConversationChildFork,
      'agent_turn_ceiling' => l.refusalAgentTurnCeiling,
      'agent_bus_busy' => l.refusalAgentBusBusy,
      'agent_roster_full' => l.refusalAgentRosterFull,
      'agent_title_taken' => l.refusalAgentTitleTaken,
      'agent_title_invalid' => l.refusalAgentTitleInvalid,
      'run_settings_missing' => l.workRunSettingsMissing,
      'conversation_archived' => l.refusalConversationArchived,
      'space_archived' => l.refusalSpaceArchived,
      'run_settings_unavailable' => l.refusalRunSettingsUnavailable,
      'approval_authority_required' => l.refusalApprovalAuthorityRequired,
      'person_answers_every_time' => l.refusalPersonAnswersEveryTime,
      // The phone's only owner-only actions are the provider credentials.
      'server_owner_required' => l.credentialsOwnerOnly,
      // The server's storage (any action can meet these).
      'storage.busy' => l.refusalStorageBusy,
      'storage.full' => l.refusalStorageFull,
      'storage.damaged' => l.refusalStorageDamaged,
      'storage.read_only' => l.refusalStorageReadOnly,
      'storage.newer_schema' => l.refusalStorageNewerSchema,
      'storage.foreign_file' => l.refusalStorageForeignFile,
      'workspace.deleted' => l.refusalWorkspaceDeleted,
      'idempotency.in_progress' => l.refusalIdempotencyInProgress,
      _ => null,
    };

/// The sentence for any refusal kind this version names, or null: what a
/// refused action and a refused command row both show.
String? workRefusalSentence(
  AppLocalizations l,
  String kind, {
  bool schedule = false,
}) =>
    goalRefusalSentence(l, kind) ??
    (schedule && kind == 'wake_not_yours' ? l.wakeRuleRefusalNotYours : null) ??
    wakeRuleRefusalSentence(l, kind) ??
    wakeRefusalSentence(l, kind) ??
    improvementRefusalSentence(l, kind) ??
    steeringRefusalSentence(l, kind) ??
    childRefusalSentence(l, kind) ??
    wakeKindSentence(l, kind);

/// What a failed action on a goal, wake or schedule shows: the refusal's
/// sentence, the generic lead-in with the raw kind, or the error itself.
/// [schedule] reads `wake_not_yours` as a schedule refusal.
({String text, String? code}) workFailure(
  AppLocalizations l,
  Object error, {
  bool schedule = false,
}) {
  if (isRunSettingsMissing(error)) {
    return (text: l.workRunSettingsMissing, code: null);
  }
  if (refusesWorkspaceDefaultRunSettings(error)) {
    return (text: l.refusalRunSettingsDefaultUnavailable, code: null);
  }
  final kind = refusalKindOf(error);
  if (kind == null) return (text: l.workActionFailed('$error'), code: null);
  final sentence = workRefusalSentence(l, kind, schedule: schedule);
  return sentence == null
      ? (text: l.workRefusalUnknown, code: kind)
      : (text: sentence, code: null);
}
