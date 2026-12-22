import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_message_label.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart';
import 'package:cc_remote/l10n/app_localizations.dart';

/// Who a space message row names: a teammate's display name (their
/// username when they have none), "System" for the server's own notices,
/// else the agent turn's label ([agentTurnLabel]).
String spaceMessageSenderLabel(
  MessageDto m, {
  required Map<String, UserDto> users,
  required AppLocalizations l10n,
}) {
  if (m.senderType == 'user') {
    final user = users[m.senderId];
    if (user != null && user.displayName.isNotEmpty) {
      return user.displayName;
    }
    if (user != null && user.handle.isNotEmpty) {
      return '@${user.handle}';
    }
    return l10n.teammate;
  }
  if (m.senderType == 'system') {
    return l10n.systemSender;
  }
  return agentTurnLabel(m, l10n);
}

/// The label of an agent's message: the display name of the model its run
/// used (metadata `modelLabel`), with "Checker" added for a turn of a check
/// of the agent's work (`Claude Sonnet 4.5 · Checker`). A message that
/// records no model reads as the generic assistant label, or as the checker.
String agentTurnLabel(MessageDto m, AppLocalizations l10n) {
  final metadata = m.metadata;
  final model = metadata is Map ? metadata[agentModelLabelKey] : null;
  final checker =
      metadata is Map && metadata[runRoleMetadataKey] == RunRole.checker.wire;
  if (model is! String || model.trim().isEmpty) {
    return checker ? l10n.progressRunChecker : l10n.agentAssistant;
  }
  return checker
      ? '${model.trim()} · ${l10n.progressRunChecker}'
      : model.trim();
}

/// The username shown beside a teammate's display name, or null when the
/// row has no teammate or already names them by it.
String? spaceMessageSenderHandle(
  MessageDto m, {
  required Map<String, UserDto> users,
}) {
  if (m.senderType != 'user') {
    return null;
  }
  final user = users[m.senderId];
  if (user == null || user.handle.isEmpty || user.displayName.isEmpty) {
    return null;
  }
  return user.handle;
}
