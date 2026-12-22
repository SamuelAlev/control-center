@TestOn('vm')
library;

import 'dart:io';

import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every refusal kind the server and the shared packages declare has a
/// sentence on the phone, or is named below with the reason the phone never
/// shows it.
///
/// The kinds are read from the sources (`const String …Kind = '…'`, the type optional), so a
/// kind added on the server without a sentence here fails this test.
void main() {
  late AppLocalizations l;
  setUpAll(() async {
    l = await AppLocalizations.delegate.load(const Locale('en'));
  });

  test('every declared refusal kind has a sentence', () {
    final missing = [
      for (final kind in _declaredRefusalKinds())
        if (!kindsWithoutSentence.containsKey(kind) &&
            workRefusalSentence(l, kind) == null)
          kind,
    ];
    expect(
      missing,
      isEmpty,
      reason:
          'Refusal kinds without a sentence on the phone. Map each one in '
          'work_kind_text.dart or, when the phone never shows it, name it in '
          'kindsWithoutSentence with the reason.',
    );
  });

  test('every kind named as having no sentence is still declared', () {
    final kinds = _declaredRefusalKinds().toSet();
    expect(
      kindsWithoutSentence.keys.where((k) => !kinds.contains(k)),
      isEmpty,
      reason: 'Drop kinds the sources no longer declare.',
    );
  });
}

/// The kinds the phone never shows as a refusal, each with the reason.
const Map<String, String> kindsWithoutSentence = {
  // Feed rows: a row's kind, never a refusal.
  'command_refused': 'feed row kind; the row carries its own refusalKind',
  'ticket_comment': 'agent row kind (comment_on_ticket); an ordinary agent row',
  'limit_park': 'feed row kind',
  'wake': 'feed row kind',
  'wake_rule_created': 'feed row kind',
  'wake_rule_ended': 'feed row kind',
  'wake_rule_note': 'feed row kind',
  'wake_rule_paused': 'feed row kind',
  'wake_skipped': 'feed row kind',
  'pipeline_trigger': 'event trigger kind',
  'ticket_sync': 'background job kind',
  'messageKind': 'a wake frame field name (WakeFrame.messageKind)',
  // Refused to an agent's tool call: the agent reads the server's text.
  'self_modifying_automation': 'agent tool refusal',
  'space_memory_requires_person': 'agent tool refusal',
  'reviewers_need_run': 'agent tool refusal',
  'reviewers_other_space': 'agent tool refusal',
  'agent_unknown_model': 'agent tool refusal (spawn_agent)',
  'agent_not_parent': 'agent tool refusal (spawn_agent)',
  'agent_spawn_failed': 'agent tool refusal (spawn_agent)',
  'agent_skills_outside_parent': 'agent tool refusal (spawn_agent)',
  // Never sent by a client: the data layer refuses the reserved args first.
  'dispatch_arg_reserved':
      'a pipeline step, instructions and skills on dispatch.dispatchAgent; '
      'the phone sends none of them',
  'agent_bad_reply': 'agent tool refusal (send_message)',
  'agent_depth_exceeded': 'agent tool refusal (spawn_agent)',
  'agent_message_too_long': 'agent tool refusal (send_message)',
  'agent_question_answered': 'agent tool refusal (send_message)',
  'agent_rate_limited': 'agent tool refusal (send_message)',
  'agent_reply_cycle': 'agent tool refusal (send_message)',
  'agent_unknown_title': 'agent tool refusal (send_message)',
  'model_override_invalid': 'the phone sends only models from the roster',
  // Surfaces the phone does not have; the desktop words each one.
  'check_not_rerunnable': 'no pull request check re-run on the phone',
  'check_rerun_forbidden': 'no pull request check re-run on the phone',
  'environment.host_unapproved': 'no environments on the phone',
  'improvement_admin_required': 'no improvements page on the phone',
  'improvement_already_decided': 'no improvements page on the phone',
  'improvement_campaign_required': 'no improvements page on the phone',
  'improvement_campaign_state': 'no improvements page on the phone',
  'improvement_changed_since': 'no improvements page on the phone',
  'improvement_target_missing': 'no improvements page on the phone',
  'mcp_server.client_registration_refused': 'no MCP server settings',
  'pipeline_cap_changed': 'no pipeline cost cap on the phone',
  'pipeline_cap_invalid': 'no pipeline cost cap on the phone',
  'pipeline_run_not_yours': 'no pipeline cost cap on the phone',
  'repo_grant_required': 'met only on steering (steeringFailureText)',
  'rig_holder_only': 'no rigs on the phone',
  'space_memory_attachments_full': 'no space memory on the phone',
  'space_memory_too_long': 'no space memory on the phone',
  'ticket_already_started': 'no ticket AI start on the phone',
  'ticket_closed': 'no ticket AI start on the phone',
  'ticket_space_missing': 'no ticket AI start on the phone',
  'workspace_budget_invalid': 'no workspace budget on the phone',
};

List<String> _declaredRefusalKinds() {
  final root = _repoRoot();
  final declaration = RegExp(
    r"\bconst\s+(?:String\s+)?\w*Kind\s*=\s*'([^']+)'",
  );
  final kinds = <String>{};
  for (final dir in const [
    'packages/cc_domain/lib',
    'packages/cc_data/lib',
    'packages/cc_host/lib',
    'packages/cc_infra/lib',
    'packages/cc_mcp/lib',
    'packages/cc_persistence/lib',
    'packages/cc_harness_runtime/lib',
    'packages/cc_server_core/lib',
  ]) {
    final files = Directory('${root.path}/$dir')
        .listSync(recursive: true)
        .whereType<File>()
        .where(
          (f) =>
              f.path.endsWith('.dart') &&
              !f.path.endsWith('.g.dart') &&
              !f.path.endsWith('.freezed.dart'),
        );
    for (final file in files) {
      for (final m in declaration.allMatches(file.readAsStringSync())) {
        kinds.add(m.group(1)!);
      }
    }
  }
  return kinds.toList()..sort();
}

Directory _repoRoot() {
  var dir = Directory.current;
  while (true) {
    if (Directory('${dir.path}/packages/cc_domain').existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      fail('Could not locate the repository from ${Directory.current.path}');
    }
    dir = parent;
  }
}
