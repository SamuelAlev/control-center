import 'dart:io';

import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/features/dispatch/presentation/dispatch_text.dart'
    as dispatch;
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_kind_text.dart';
import 'package:control_center/features/pr_review/providers/pr_check_rerun_provider.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_server_words.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every refusal kind the server and the shared packages declare has a
/// sentence in this app, or is named below with the reason it never reaches
/// a person.
///
/// The kinds are read from the sources (`const String …Kind = '…'`, the type optional), so a
/// kind added on the server without a sentence here fails this test.
void main() {
  late AppLocalizations l10n;
  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  test('every declared refusal kind has a sentence', () {
    final kinds = declaredRefusalKinds(_repoRoot());
    expect(kinds, isNotEmpty);
    final missing = <String>[];
    for (final kind in kinds) {
      if (!kindsWithoutSentence.containsKey(kind) &&
          _sentenceFor(l10n, kind) == null) {
        missing.add(kind);
      }
    }
    expect(
      missing,
      isEmpty,
      reason:
          'Refusal kinds without a sentence. Map each one in the feature '
          'that meets it (failure_message.dart, work_kind_text.dart, …) or, '
          'when no person ever sees it, name it in kindsWithoutSentence with '
          'the reason.',
    );
  });

  test('every kind named as having no sentence is still declared', () {
    final kinds = declaredRefusalKinds(_repoRoot()).toSet();
    expect(
      kindsWithoutSentence.keys.where((k) => !kinds.contains(k)),
      isEmpty,
      reason: 'Drop kinds the sources no longer declare.',
    );
  });
}

/// The kinds no person meets as a refusal, each with the reason.
const Map<String, String> kindsWithoutSentence = {
  // Feed rows: a row's kind, never a refusal.
  'command_refused': 'feed row kind; the row carries its own refusalKind',
  'limit_park': 'feed row kind',
  'wake': 'feed row kind',
  'wake_rule_created': 'feed row kind',
  'wake_rule_ended': 'feed row kind',
  'wake_rule_note': 'feed row kind',
  'wake_rule_paused': 'feed row kind',
  'wake_skipped': 'feed row kind',
  'pipeline_trigger': 'event trigger kind',
  'ticket_sync': 'background job kind',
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
      'RpcMessagingPort throws before calling and sends none of them',
  // Shown as a whole widget rather than a sentence.
  'environment.host_unapproved': 'EnvironmentHostUnapprovedAlert',
  // Not a refusal.
  'messageKind': 'a wake frame field name (WakeFrame.messageKind)',
  'wake_missed': 'a wake skip reason, worded by wakeKindSentence',
  'held':
      'a delivery and waiting kind (agent_send, spawn_agent waiting_for), worded by wakeKindSentence',
  'ticket_comment': 'agent row kind (comment_on_ticket); an ordinary agent row',
};

/// The refusal kinds declared in the shared and server packages. This app's
/// own constants mirror them and are not read.
List<String> declaredRefusalKinds(Directory root) {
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

const String _serverText = 'SERVER-TEXT';

String? _sentenceFor(AppLocalizations l10n, String kind) {
  final refused = RemoteRpcException(RpcErrorCodes.internalError, _serverText, {
    'kind': kind,
  });
  final unauthorized = RemoteRpcException(
    RpcErrorCodes.unauthorized,
    _serverText,
    {'kind': kind},
  );
  String? own(String text) => text.contains(_serverText) ? null : text;
  // A refusal is worded by the mappers the failing actions use; wake
  // reasons are not refusals and are not read here.
  return workRefusalSentence(l10n, kind) ??
      storageRefusalMessageForKind(l10n, kind) ??
      spaceMemoryRefusalMessageForKind(l10n, kind) ??
      dispatch.improvementRefusalSentence(l10n, kind) ??
      wakeRuleEndReasonSentence(l10n, kind) ??
      prCheckRerunRefusalMessage(l10n, refused) ??
      repoCodeRefusalMessage(l10n, unauthorized) ??
      own(mcpServerRefusalMessage(l10n, refused));
}

Directory _repoRoot() {
  var dir = Directory.current;
  while (true) {
    if (File('${dir.path}/lib/l10n/app_en.arb').existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      throw StateError('Repository root not found');
    }
    dir = parent;
  }
}
