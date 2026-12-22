import 'package:cc_domain/cc_domain.dart' show MessageDto;
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart';

/// The failed agent turns of [feed] (one conversation, oldest first) that
/// offer Retry: those the server would still retry, by the same rule
/// ([AgentTurnRetryPolicy]).
Set<String> retryableTurnIds(List<MessageDto> feed) =>
    const AgentTurnRetryPolicy().retryable([
      for (final message in feed)
        if (message.messageType == 'agent_turn')
          (
            id: message.id,
            role: _roleOf(message.metadata),
            metadata: message.metadata,
          ),
    ]);

/// The role of the run that posted a turn ([runRoleMetadataKey]); absent
/// reads as the agent.
RunRole _roleOf(Object? metadata) => RunRole.fromWire(
  metadata is Map ? metadata[runRoleMetadataKey] as String? : null,
);
