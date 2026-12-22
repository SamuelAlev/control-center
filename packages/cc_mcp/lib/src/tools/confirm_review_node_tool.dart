import 'dart:convert';

import 'package:cc_domain/core/domain/entities/message.dart' show SenderType;
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_mcp/src/tools/caller_agent.dart';

/// MCP tool that confirms a review node finding by another agent.
///
/// Loads the target message's metadata, adds the confirming agent's principal
/// id (its conversation id) to `confirmedBy`, updates the message metadata and posts a confirmation
/// message linked to the review node via `metadata['reviewNodeId']`.
class ConfirmReviewNodeTool extends McpTool {
  /// Creates a new [ConfirmReviewNodeTool].
  ConfirmReviewNodeTool({required this._repository});

  final MessagingRepository _repository;

  @override
  String get name => 'confirm_review_node';

  /// Acts as the agent calling: its conversation and handle come from the
  /// run's attested scope, never from an argument.
  @override
  Set<String> get requiredScopeKeys => callerAgentScopeKeys;

  @override
  String get resultNote =>
      '{node_message_id: string, confirmed_by: string[], '
      'confirmation_count: number, status: string}.';

  @override
  String get description =>
      'Confirms a review node finding by another agent (peer confirmation). '
      'The author cannot self-confirm. A finding moves to `consensus_ready` '
      'status after the first peer confirmation. Confirming a finding '
      'another agent dismissed puts it back in the review; a finding a '
      'person dismissed or resolved stays as they left it.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace the review space belongs to.',
      },
      'space_id': {'type': 'string', 'description': 'The review space ID.'},
      'node_message_id': {
        'type': 'string',
        'description': 'The message ID of the review node to confirm.',
      },
      ...callerAgentProperties,
    },
    'required': ['workspace_id', 'space_id', 'node_message_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final rawWorkspaceId = arguments['workspace_id'];
    if (rawWorkspaceId is! String || rawWorkspaceId.isEmpty) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final rawSpaceId = arguments['space_id'];
    if (rawSpaceId is! String) {
      return CallResult.error(
        'Missing or invalid argument: space_id (expected string)',
      );
    }
    final rawNodeMessageId = arguments['node_message_id'];
    if (rawNodeMessageId is! String) {
      return CallResult.error(
        'Missing or invalid argument: node_message_id (expected string)',
      );
    }
    final caller = callerAgentOf(arguments);
    if (caller == null) {
      return callerAgentRefusal(name);
    }
    final workspaceId = rawWorkspaceId;
    final spaceId = rawSpaceId;
    final nodeMessageId = rawNodeMessageId;
    final principal = callerPrincipalId(caller.conversationId);

    // Space-wide: the node being confirmed was filed by a PEER, in that peer's
    // own stream — looking only in the standing conversation would make every
    // cross-reviewer confirmation report "not found", which is precisely the
    // thing this tool exists to do.
    final messages = await _repository.getSpaceMessages(workspaceId, spaceId);
    final target = messages.where((m) => m.id == nodeMessageId).firstOrNull;

    if (target == null) {
      return CallResult.error('Review node not found: $nodeMessageId');
    }

    // Each reviewer files in its own conversation: one there is its own.
    if (target.senderType == SenderType.agent &&
        target.conversationId == caller.conversationId) {
      return CallResult.error(
        'Authors cannot self-confirm their own review node.',
      );
    }

    final metadata = Map<String, dynamic>.from(target.metadata ?? {});
    final confirmedBy = List<String>.from(
      metadata['confirmedBy'] as List? ?? const [],
    );
    if (!confirmedBy.contains(principal)) {
      confirmedBy.add(principal);
    }
    metadata['confirmedBy'] = confirmedBy;

    // One peer confirmation is enough; CEO does the editorial pass.
    //
    // A finding an AGENT dismissed comes back when another agent checks it
    // and confirms it: one model's dismissal is a claim like any other, and
    // the second check of a review exists to overturn the wrong ones. A
    // person's decision is never undone here, and neither is a resolution.
    final current = metadata['status'] as String?;
    final agentDismissed =
        current == 'dismissed' && metadata['statusAutomated'] == true;
    if (confirmedBy.isNotEmpty &&
        current != 'resolved' &&
        (current != 'dismissed' || agentDismissed)) {
      metadata['status'] = 'consensus_ready';
      if (agentDismissed) {
        metadata
          ..remove('statusReason')
          ..['statusUpdatedBy'] = principal
          ..['statusUpdatedAt'] = DateTime.now().toUtc().toIso8601String();
      }
    }

    await _repository.updateMessage(
      workspaceId,
      nodeMessageId,
      metadata: metadata,
    );

    await _repository.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: '✅ Another reviewer confirmed this finding.',
      senderId: 'system',
      senderType: 'system',
      messageType: 'system',
      // Link to the review node via metadata (threading was removed).
      metadata: {'reviewNodeId': nodeMessageId},
    );

    return CallResult.success(
      jsonEncode({
        'node_message_id': nodeMessageId,
        'confirmed_by': confirmedBy,
        'confirmation_count': confirmedBy.length,
        'status': metadata['status'],
      }),
    );
  }
}
