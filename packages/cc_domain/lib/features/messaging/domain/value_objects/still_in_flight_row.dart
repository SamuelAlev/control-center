import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';

/// The metadata key that marks a conversation row as the server's "Still in
/// flight" block of the conversation's runs of one role. Its value is the run
/// role's wire name (`agent` for the conversation's agent).
///
/// The conversation lane writes one such system row after a compaction (the
/// conversation compactor's summary, or a Claude Code session's own
/// compaction). A later block supersedes the earlier one: the earlier row is
/// marked compacted, so only the newest block is live, and the prompt
/// builder hands that one to the next turn.
const String stillInFlightRowKey = 'stillInFlightFor';

/// The run role whose "Still in flight" block [message] is, or null when it
/// is not such a block.
RunRole? stillInFlightRowRole(Message message) {
  if (!message.isSystem) {
    return null;
  }
  final role = message.metadata?[stillInFlightRowKey];
  return role is String ? RunRole.tryParse(role) : null;
}

/// The newest live "Still in flight" block of [role] in [messages] (in
/// conversation order), or null.
Message? newestStillInFlightRow(
  List<Message> messages, {
  RunRole role = RunRole.agent,
}) {
  for (final m in messages.reversed) {
    if (!m.compacted && stillInFlightRowRole(m) == role) {
      return m;
    }
  }
  return null;
}
