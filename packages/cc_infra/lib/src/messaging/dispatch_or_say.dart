import 'package:cc_domain/cc_domain.dart'
    show RunSettingsMissingException, RunSettingsUnavailableException;
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';

/// Whether [error] refuses a run for its settings: none set
/// ([RunSettingsMissingException]) or set but not runnable here
/// ([RunSettingsUnavailableException]).
bool refusesRunSettings(Object error) =>
    error is RunSettingsMissingException ||
    error is RunSettingsUnavailableException;

/// The system row (and a chat bridge's reply) for a run that could not
/// start because of [error].
String runNotStartedText(Object error) => 'The run could not start: $error';

/// Says in [conversationId], as a system row, that its run could not start
/// because of [error]. A failure to write it is logged.
Future<void> sayRunNotStarted(
  MessagingRepository repo,
  String workspaceId,
  String spaceId,
  String? conversationId,
  Object error,
) async {
  try {
    await repo.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: runNotStartedText(error),
      senderId: 'system',
      senderType: 'system',
      messageType: 'system',
      conversationId: conversationId,
    );
  } on Object catch (e) {
    CcInfraLog.warning('messaging: the dispatch failure row failed: $e');
  }
}

/// Awaits [dispatch], a run nobody waits on. Its failure is logged and said
/// in [conversationId] as a system row, so a person's stored message never
/// sits there with neither a run nor an error.
Future<void> dispatchOrSay(
  MessagingRepository repo,
  String workspaceId,
  String spaceId,
  String? conversationId,
  Future<String?> dispatch,
) async {
  try {
    await dispatch;
  } on Object catch (e) {
    CcInfraLog.warning('messaging: dispatch failed: $e');
    await sayRunNotStarted(repo, workspaceId, spaceId, conversationId, e);
  }
}
