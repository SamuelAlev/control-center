@TestOn('browser')
library;

import 'package:cc_domain/cc_domain.dart'
    show RunSettingsMissingException, SpaceArchivedException;
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_limits.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:flutter_test/flutter_test.dart';

import 'work_test_host.dart';

RemoteRpcException _refusal(String kind) =>
    RemoteRpcException(-32000, 'English message', {'kind': kind});

void main() {
  late AppLocalizations l;

  setUpAll(() async => l = await english());

  test('every wake kind the server sends has a sentence', () {
    for (final kind in [
      'stopped',
      'attempts',
      'agent_deleted',
      'agent_not_dispatchable',
      'conversation_archived',
      'person_removed',
      'budget_blocked',
      'take_over',
      'rate_cap_conversation',
      'rate_cap_workspace',
      'live_run_no_input',
      'live_run_other_options',
      'live_run_other_person',
      'dispatch_refused',
      'run_settings_missing',
      'run_settings_unavailable',
      'sandbox_unavailable',
      'read_only_unavailable',
      'server_stopped',
      'server_restarted',
      'guard_failed',
      'limit',
      'limit_run_live',
      'wake_missed',
      'pipeline_run_ended',
      'goal_ended',
      'goal_budget_exhausted',
      'goal_review_stale',
      'goal_paused',
      'goal_held',
      'goal_stopped',
      'ask_settled',
      'wake_rule_ended',
      // The schedule's own reasons (`WakeRuleService.ownReasonPrefix`).
      'rule_ended',
      'rule_inactive',
      'rule_paused',
      'rule_busy',
      'rule_folded',
      'rule_superseded',
      'rule_notified',
      'rule_limit_parked',
    ]) {
      expect(wakeKindSentence(l, kind), isNotNull, reason: kind);
    }
    expect(wakeKindSentence(l, 'not_a_kind'), isNull);
    // A schedule reason this version does not name is not read as "ended".
    expect(wakeKindSentence(l, 'rule_new_reason'), isNull);
    expect(wakeKindSentence(l, 'rule_folded'), isNot(l.wakeKindRuleEnded));
  });

  test('every schedule refusal kind has a sentence', () {
    for (final kind in [
      WakeRuleRefusals.nextOutsideLoop,
      WakeRuleRefusals.invalidWhen,
      WakeRuleRefusals.noteTooLong,
      WakeRuleRefusals.expiryTooLong,
      WakeRuleRefusals.limitOutOfRange,
      WakeRuleRefusals.watchRefused,
      WakeRuleRefusals.ruleEnded,
      'wake_interval_too_short',
      'wake_too_soon',
      'wake_lineage_ended',
      'watch_target_unreadable',
      'wake_expiry_required',
      'wake_limit_reached',
    ]) {
      expect(wakeRuleRefusalSentence(l, kind), isNotNull, reason: kind);
    }
  });

  test('every goal refusal kind has a sentence', () {
    for (final kind in [
      'goal_already_active',
      'goal_not_in_review',
      'goal_evidence_incomplete',
      'goal_claim_pending',
      'goal_not_active_segment',
      'goal_not_yours',
      'goal_not_paused',
      'goal_contract_invalid',
      'goal_checker_unavailable',
      'goal_command_invalid',
    ]) {
      expect(goalRefusalSentence(l, kind), isNotNull, reason: kind);
    }
  });

  test('every end reason has a sentence', () {
    for (final reason in [
      'fired',
      'expired',
      'run_cap',
      'cost_cap',
      'goal_ended',
      'cancelled',
      'member_removed',
      'invalid_row',
    ]) {
      expect(wakeRuleEndSentence(l, reason), isNotNull, reason: reason);
    }
  });

  test('every wake reason has an origin label', () {
    for (final reason in WakeReason.values) {
      expect(wakeOriginLabel(l, reason), isNotEmpty);
    }
    expect(
      wakeOriginLabel(
        l,
        WakeReason.peerReply,
        source: (source: 'named', agent: 'Scout'),
      ),
      'Reply from Scout',
    );
    expect(
      wakeOriginLabel(
        l,
        WakeReason.peerMessage,
        source: (source: 'parent', agent: ''),
      ),
      'Message from the parent conversation',
    );
  });

  test('/refine and held steering refusals have sentences', () {
    for (final kind in [
      'improvement_review_cooldown',
      'improvement_review_queued',
      'steering_held_by_limit',
      'steering_not_yours',
    ]) {
      expect(workRefusalSentence(l, kind), isNotNull, reason: kind);
      expect(workFailure(l, _refusal(kind)).code, isNull, reason: kind);
    }
    expect(
      workFailure(l, _refusal('steering_held_by_limit')).text,
      l.steeringRefusalHeldByLimit,
    );
    expect(workRefusalSentence(l, 'x_new'), isNull);
    // Steering's own failure text: no write grant, then the steering kinds,
    // then the error itself.
    expect(
      steeringFailureText(l, _refusal('repo_grant_required')),
      l.steeringRefusalNeedsWrite,
    );
    expect(
      steeringFailureText(l, _refusal('steering_not_yours')),
      l.steeringRefusalNotYours,
    );
    expect(steeringFailureText(l, StateError('boom')), 'Bad state: boom');
    // Gone from the server: no longer named.
    expect(workRefusalSentence(l, 'orchestration_cap_use_raise'), isNull);
  });

  test('a failure reads its kind, never the English message', () {
    expect(
      workFailure(l, _refusal('goal_not_yours')).text,
      l.goalRefusalNotYours,
    );
    expect(
      workFailure(l, _refusal('wake_not_yours')).text,
      l.wakeRefusalNotYours,
    );
    expect(
      workFailure(l, _refusal('wake_not_yours'), schedule: true).text,
      l.wakeRuleRefusalNotYours,
    );
    final unknown = workFailure(l, _refusal('x_new'));
    expect(unknown.text, l.workRefusalUnknown);
    expect(unknown.code, 'x_new');
    expect(workFailure(l, StateError('boom')).code, isNull);
    expect(refusalKindOf(RemoteRpcException(1, 'm')), isNull);
  });

  test('hold details: commands and skip kinds are split out as data', () {
    final broken = goalHoldDetailText(l, 'check_broken: npm test');
    expect(broken.sentence, l.goalHoldDetailCheckBroken);
    expect(broken.code, 'npm test');
    final skipped = goalHoldDetailText(
      l,
      'wake_skipped: conversation_archived',
    );
    expect(skipped.sentence, l.goalHoldDetailWakeSkipped);
    expect(skipped.followUp, l.wakeKindConversationArchived);
    expect(goalHoldDetailText(l, 'input:w1').sentence, l.goalHoldDetailInput);
    final unknown = goalHoldDetailText(l, 'new_detail');
    expect(unknown.sentence, isNull);
    expect(unknown.code, 'new_detail');
  });

  test('a run refused for want of a model reads the same whether typed or '
      'a plain kind', () {
    const typed = RunSettingsMissingException();
    final plain = _refusal(RunSettingsMissingException.kind);
    for (final error in <Object>[typed, plain]) {
      expect(isRunSettingsMissing(error), isTrue);
      expect(workFailure(l, error).text, l.workRunSettingsMissing);
      expect(workFailure(l, error).code, isNull);
      expect(steeringFailureText(l, error), l.workRunSettingsMissing);
    }
    expect(isRunSettingsMissing(_refusal('wake_limit_reached')), isFalse);
  });

  test('an archived space the phone finds first reads by its kind', () {
    expect(
      refusalKindOf(const SpaceArchivedException()),
      SpaceArchivedException.kind,
    );
    expect(
      refusalOrErrorText(l, const SpaceArchivedException()),
      l.refusalSpaceArchived,
    );
  });

  test('settings the server cannot run are said by where they came from', () {
    RemoteRpcException unavailable(String? source) => RemoteRpcException(
      -32602,
      'server words',
      {'kind': 'run_settings_unavailable', 'source': ?source},
    );
    final fromDefault = unavailable('workspace_default');
    expect(isRunSettingsRefusal(fromDefault), isTrue);
    expect(
      workFailure(l, fromDefault).text,
      l.refusalRunSettingsDefaultUnavailable,
    );
    expect(
      steeringFailureText(l, fromDefault),
      l.refusalRunSettingsDefaultUnavailable,
    );
    expect(
      refusalOrErrorText(l, fromDefault),
      l.refusalRunSettingsDefaultUnavailable,
    );
    for (final other in [unavailable('conversation'), unavailable(null)]) {
      expect(workFailure(l, other).text, l.refusalRunSettingsUnavailable);
      expect(steeringFailureText(l, other), l.refusalRunSettingsUnavailable);
    }
    // A skipped wake carries only the kind.
    expect(
      wakeKindSentence(l, 'run_settings_unavailable'),
      l.refusalRunSettingsUnavailable,
    );
  });

  test('a message or retry in an archived tree says to unarchive it, and a '
      'skipped wake there says it is archived', () {
    final refused = _refusal('conversation_archived');
    expect(workFailure(l, refused).text, l.refusalConversationArchived);
    expect(steeringFailureText(l, refused), l.refusalConversationArchived);
    expect(
      wakeKindSentence(l, 'conversation_archived'),
      l.wakeKindConversationArchived,
    );
    expect(wakeKindSentence(l, 'held'), l.wakeKindStopped);
  });
}
