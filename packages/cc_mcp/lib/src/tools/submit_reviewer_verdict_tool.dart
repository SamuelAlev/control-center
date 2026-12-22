import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_mcp/src/tools/caller_agent.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';
import 'package:uuid/uuid.dart';

/// Optional MCP tool a reviewer run calls at the end of its pass to
/// attach a per-reviewer ship/hold/block verdict to the space.
///
/// `finalize_review` synthesizes the CEO verdict from finding priorities
/// when no per-reviewer verdicts exist, so this tool is informational only.
class SubmitReviewerVerdictTool extends McpTool {
  /// Creates a [SubmitReviewerVerdictTool].
  SubmitReviewerVerdictTool({required this._repository});

  final MessagingRepository _repository;

  @override
  String get name => 'submit_reviewer_verdict';

  /// The reviewer is the agent calling: its handle and conversation come
  /// from the run's attested scope.
  @override
  Set<String> get requiredScopeKeys => callerAgentScopeKeys;

  @override
  String get description =>
      'Post a per-reviewer ship/hold/block verdict with confidence and an '
      'explanation. Optional — finalize_review computes the CEO verdict '
      'from finding priorities alone when no per-reviewer verdicts exist.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace the review space belongs to.',
      },
      'space_id': {'type': 'string', 'description': 'The review space ID.'},
      'reviewer_id': callerConversationProperty,
      'verdict': {
        'type': 'string',
        'enum': ['ship', 'hold', 'block'],
        'description': 'The reviewer\'s overall judgment.',
      },
      'confidence': {
        'type': 'number',
        'minimum': 0,
        'maximum': 1,
        'description': 'Self-assessed confidence in the verdict, in [0,1].',
      },
      'explanation': {
        'type': 'string',
        'description': 'One-paragraph rationale.',
      },
    },
    'required': [
      'workspace_id',
      'space_id',
      'reviewer_id',
      'verdict',
      'confidence',
      'explanation',
    ],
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
    final rawReviewerId = arguments['reviewer_id'];
    if (rawReviewerId is! String) {
      return CallResult.error(
        'Missing or invalid argument: reviewer_id (expected string)',
      );
    }
    final rawVerdict = arguments['verdict'];
    if (rawVerdict is! String ||
        !const {'ship', 'hold', 'block'}.contains(rawVerdict)) {
      return CallResult.error(
        'Missing or invalid argument: verdict (expected ship|hold|block)',
      );
    }
    final rawConfidence = arguments['confidence'];
    if (rawConfidence is! num) {
      return CallResult.error(
        'Missing or invalid argument: confidence (expected number in [0,1])',
      );
    }
    final confidence = rawConfidence.toDouble();
    if (confidence.isNaN || confidence < 0.0 || confidence > 1.0) {
      return CallResult.error(
        'Invalid argument: confidence out of range [0,1]: $confidence',
      );
    }
    final rawExplanation = arguments['explanation'];
    if (rawExplanation is! String) {
      return CallResult.error(
        'Missing or invalid argument: explanation (expected string)',
      );
    }

    final id = const Uuid().v4();
    await _repository.sendMessage(
      workspaceId: rawWorkspaceId,
      spaceId: rawSpaceId,
      content: rawExplanation,
      senderId: rawReviewerId,
      senderType: 'agent',
      messageType: 'system',
      id: id,
      metadata: {
        'reviewerVerdict': true,
        'verdict': rawVerdict,
        'confidence': confidence,
      },
    );

    return CallResult.success(
      jsonEncode({
        'message_id': id,
        'space_id': rawSpaceId,
        'reviewer_id': rawReviewerId,
        'verdict': rawVerdict,
        'confidence': confidence,
      }),
    );
  }
}
