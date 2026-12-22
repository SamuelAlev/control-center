import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_context_history.dart'
    show ticketCommentKind;
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/start_ticket_with_ai_tool.dart'
    show TicketAiStartPort;
import 'package:cc_mcp/src/tools/ticket_access.dart';

/// MCP tool to assign a ticket to a member, or clear its assignee. An
/// attested run's call names the run on the assignment
/// ([TicketWorkflowService.assignFromRun]): a run the assignment starts (a
/// pipeline listening for `TicketAssigned`) records it as its starter, so it
/// stays in that run's chain of wakes.
class AssignTicketTool extends McpScopedTool {
  /// Creates an [AssignTicketTool].
  AssignTicketTool({required this._service});
  final TicketWorkflowService _service;

  /// The in-process harness's call carries its run's attested scope.
  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) =>
      callScoped(arguments, McpCallContext(scope: scope), abandoned: abandoned);

  @override
  bool get requiresApproval => true;

  @override
  ApprovalPayload? buildConfirmationRequest(Map<String, dynamic> arguments) {
    final ticket = arguments['ticket_id'] ?? '(unspecified)';
    final user = arguments['user_id'];
    return ApprovalPayload(
      title: 'Agent would like to assign a ticket. Do you accept?',
      detail: user is String && user.isNotEmpty
          ? 'Ticket $ticket will be assigned to member $user.'
          : 'The assignment for ticket $ticket will be cleared.',
    );
  }

  @override
  String get name => 'assign_ticket';

  /// Not for scripts: an assignment can start a pipeline's run (the
  /// `TicketAssigned` trigger) (see [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;
  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.vendorSyncWrite,
    ActionClass.processSpawn,
  };

  @override
  String get description =>
      'Assign a ticket to a member of the workspace, or clear its assignee '
      '(omit user_id). To have AI work on it, use start_ticket_with_ai.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'user_id': {
        'type': 'string',
        'description': 'The member to assign. Omit to clear the assignee.',
      },
    },
    'required': ['workspace_id', 'ticket_id'],
  };

  @override
  Future<CallResult> runScoped(
    Map<String, dynamic> arguments,
    McpCallContext context, {
    Future<void>? abandoned,
  }) async {
    final wrongType = wrongArgumentType(arguments, const {
      'user_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final ticketId = arguments['ticket_id'];
    if (ticketId is! String) {
      return CallResult.error('Missing or invalid argument: ticket_id');
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    final scope = context.scope;
    final runId = scope != null && scope.attested ? scope.runLogId : null;
    final userId = arguments['user_id'] as String?;
    final assignee = userId == null || userId.isEmpty ? null : userId;
    if (runId == null) {
      await _service.assign(
        ticketId,
        workspaceId: workspaceId,
        assignedUserId: assignee,
      );
    } else {
      await _service.assignFromRun(
        ticketId,
        workspaceId: workspaceId,
        assignedUserId: assignee,
        runId: runId,
      );
    }
    return CallResult.success(
      jsonEncode({
        'ticket_id': ticketId,
        'status': assignee == null ? 'unassigned' : 'assigned',
      }),
    );
  }
}

/// MCP tool to hand a ticket to another member.
class ReassignTicketTool extends McpTool {
  /// Creates a [ReassignTicketTool].
  ReassignTicketTool({required this._service});
  final TicketWorkflowService _service;

  @override
  bool get requiresApproval => true;

  @override
  ApprovalPayload? buildConfirmationRequest(Map<String, dynamic> arguments) =>
      ApprovalPayload(
        title: 'Agent would like to reassign a ticket. Do you accept?',
        detail:
            'Ticket ${arguments['ticket_id'] ?? '(unspecified)'} will be '
            'reassigned to member ${arguments['user_id'] ?? '(unspecified)'}.',
      );

  @override
  String get name => 'reassign_ticket';

  /// Not for scripts: an assignment can start a pipeline's run (the
  /// `TicketAssigned` trigger) (see [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;
  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.vendorSyncWrite,
    ActionClass.processSpawn,
  };

  @override
  String get description =>
      'Hand a ticket to a different member of the workspace.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'user_id': {'type': 'string', 'description': 'The new assignee.'},
    },
    'required': ['workspace_id', 'ticket_id', 'user_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    final ticketId = arguments['ticket_id'];
    final userId = arguments['user_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || userId is! String || userId.isEmpty) {
      return CallResult.error('Missing ticket_id or user_id.');
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    await _service.assign(
      ticketId,
      workspaceId: workspaceId,
      assignedUserId: userId,
    );
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'reassigned'}),
    );
  }
}

/// MCP tool to invite a member onto a ticket.
///
/// The collaborator is a grant on the ticket, so only a member of the
/// workspace, in a relation the schema takes there, is seated
/// (`RebacSchema.validateGrantSubject`, [RebacEngine.isWorkspaceMember]).
class AddTicketCollaboratorTool extends McpTool {
  /// Creates an [AddTicketCollaboratorTool].
  AddTicketCollaboratorTool({required this._service, required this._rebac});
  final TicketWorkflowService _service;
  final RebacEngine _rebac;

  @override
  String get name => 'add_ticket_collaborator';

  @override
  String get description =>
      'Invite a member of the workspace to collaborate on a ticket.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'user_id': {'type': 'string', 'description': 'The member to invite.'},
      'role': {
        'type': 'string',
        'description': 'collaborator (default) | reviewer | assignee.',
      },
    },
    'required': ['workspace_id', 'ticket_id', 'user_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'role': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    final ticketId = arguments['ticket_id'];
    final userId = arguments['user_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || userId is! String || userId.isEmpty) {
      return CallResult.error('Missing ticket_id or user_id.');
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    final TicketCollaboratorRole role;
    try {
      role = TicketCollaboratorRole.fromStorage(arguments['role'] as String?);
    } on ArgumentError {
      return CallResult.error('Unknown role: ${arguments['role']}.');
    }
    final subject = RebacSubject.user(userId);
    try {
      _rebac.schema.validateGrantSubject(
        workspaceId,
        RebacObject.ticket(ticketId).type,
        role.toStorageString(),
        subject,
      );
    } on ValidationException catch (e) {
      return CallResult.error(e.message);
    }
    if (!await _rebac.isWorkspaceMember(workspaceId, subject)) {
      return CallResult.error(
        'User $userId is not a member of this workspace.',
      );
    }
    await _service.addCollaborator(
      ticketId,
      workspaceId: workspaceId,
      userId: userId,
      role: role,
    );
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'collaborator_added'}),
    );
  }
}

/// MCP tool to post a comment into a ticket's discussion: the conversation
/// AI work on it runs in when it has one, else its space's standing
/// conversation. The comment is the calling agent's own and is for the
/// people there: it starts nothing, and no agent reads it as history
/// ([ticketCommentKind]), since the agent of another conversation may have
/// written it.
///
/// A run acting for a person comments as that person may: the ticket is
/// one they can view and its space one they can post in. A run acting for
/// nobody comments only on a ticket of its own space.
class CommentOnTicketTool extends McpScopedTool {
  /// Creates a [CommentOnTicketTool].
  CommentOnTicketTool({
    required this._repository,
    required this._tickets,
    required this._requireSpacePost,
    required this._messaging,
  });

  final TicketRepository _repository;

  /// The ticket view gate ([TicketAiStartPort.readableTicket]).
  final TicketAiStartPort _tickets;

  /// Throws when the person may not post in the space.
  final Future<void> Function(String workspaceId, String userId, String spaceId)
  _requireSpacePost;
  final MessagingRepository _messaging;

  /// The in-process harness's call carries its run's attested scope.
  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) =>
      callScoped(arguments, McpCallContext(scope: scope), abandoned: abandoned);

  @override
  String get name => 'comment_on_ticket';

  @override
  bool get isMutating => true;

  @override
  String get description =>
      "Post a comment into a ticket's discussion, for the people on it. The "
      'comment is shown as yours, wakes nobody, and is not part of any '
      "agent's history.";

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'content': {'type': 'string', 'description': 'The comment body.'},
      // One of `McpCallScope.callerIdentityKeys`: an agent run always
      // comments as itself.
      'sender_id': {
        'type': 'string',
        'description':
            'Set by Control Center to the calling agent; any value you pass '
            'is replaced.',
      },
    },
    'required': ['workspace_id', 'ticket_id', 'content', 'sender_id'],
  };

  @override
  Future<CallResult> runScoped(
    Map<String, dynamic> arguments,
    McpCallContext context, {
    Future<void>? abandoned,
  }) async {
    final workspaceId = arguments['workspace_id'];
    final ticketId = arguments['ticket_id'];
    final content = arguments['content'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || content is! String || content.trim().isEmpty) {
      return CallResult.error('Missing ticket_id or content.');
    }
    final senderId = arguments['sender_id'];
    if (senderId is! String || senderId.isEmpty) {
      return CallResult.error(McpTool.missingArgument('sender_id'));
    }
    final scope = context.scope;
    final person = scope?.actingUserId;
    final ticket = person != null
        ? await _tickets.readableTicket(
            workspaceId: workspaceId,
            userId: person,
            ticketId: ticketId,
          )
        : await _repository.getById(workspaceId, ticketId);
    if (ticket == null || ticket.workspaceId != workspaceId) {
      return CallResult.error('Ticket not found.');
    }
    final spaceId = ticket.spaceId;
    if (spaceId == null) {
      return CallResult.error('Ticket has no discussion space yet.');
    }
    if (person != null) {
      await _requireSpacePost(workspaceId, person, spaceId);
    } else if (scope?.spaceId != spaceId) {
      return CallResult.error(
        'This run acts for nobody: it comments only on a ticket of its own '
        'space.',
      );
    }
    final messageId = await _messaging.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: ticket.conversationId,
      content: content,
      senderId: senderId,
      senderType: 'agent',
      metadata: const {'kind': ticketCommentKind},
    );
    return CallResult.success(
      jsonEncode({
        'ticket_id': ticketId,
        'message_id': messageId,
        'status': 'commented',
      }),
    );
  }
}

/// MCP tool to link or unlink a ticket and a pull request.
///
/// One tool rather than the `link_ticket_to_pr` / `unlink_ticket_from_pr` pair
/// it replaces: identical arguments, opposite direction. Two tools that differ
/// only by a prefix are the shape a retriever cannot separate, and a model
/// choosing between two look-alike descriptions is exactly the case that
/// degrades tool-selection accuracy.
class TicketPrLinkTool extends McpTool {
  /// Creates a [TicketPrLinkTool].
  TicketPrLinkTool({required this._service});
  final TicketWorkflowService _service;

  @override
  String get name => 'ticket_pr_link';

  @override
  String get description =>
      'Link a ticket to a pull request, or unlink them. Identify the PR by its '
      'node ID. Use `action` to choose: `link` (default) or `unlink`.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'pr_external_id': {'type': 'string', 'description': 'The PR node ID.'},
      'action': {
        'type': 'string',
        'enum': ['link', 'unlink'],
        'description': 'Attach or detach the PR. Default: link.',
      },
    },
    'required': ['workspace_id', 'ticket_id', 'pr_external_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    final ticketId = arguments['ticket_id'];
    final prExternalId = arguments['pr_external_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || prExternalId is! String) {
      return CallResult.error('Missing ticket_id or pr_external_id.');
    }
    final rawAction = arguments['action'];
    if (rawAction != null && rawAction != 'link' && rawAction != 'unlink') {
      return CallResult.error("Invalid action. Expected 'link' or 'unlink'.");
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    final unlinking = rawAction == 'unlink';
    if (unlinking) {
      await _service.unlinkPullRequest(
        ticketId,
        prExternalId,
        workspaceId: workspaceId,
      );
    } else {
      await _service.linkPullRequest(
        ticketId,
        prExternalId,
        workspaceId: workspaceId,
      );
    }
    return CallResult.success(
      jsonEncode({
        'ticket_id': ticketId,
        'pr_external_id': prExternalId,
        'status': unlinking ? 'unlinked' : 'linked',
      }),
    );
  }
}

/// MCP tool to close (complete) a ticket.
class CloseTicketTool extends McpTool {
  /// Creates a [CloseTicketTool].
  CloseTicketTool({required this._service});
  final TicketWorkflowService _service;

  @override
  bool get requiresApproval => true;

  @override
  ApprovalPayload? buildConfirmationRequest(Map<String, dynamic> arguments) =>
      ApprovalPayload(
        title: 'Agent would like to close a ticket. Do you accept?',
        detail:
            'Ticket ${arguments['ticket_id'] ?? '(unspecified)'} will be '
            'marked done on the configured ticket provider.',
      );

  @override
  String get name => 'close_ticket';
  @override
  Set<ActionClass> get actionClasses => const {ActionClass.vendorSyncWrite};

  @override
  String get description =>
      'Close a ticket (marks it done) with optional output.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'output': {
        'type': 'object',
        'description': 'Optional closing summary payload.',
      },
    },
    'required': ['workspace_id', 'ticket_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final ticketId = arguments['ticket_id'];
    if (ticketId is! String) {
      return CallResult.error('Missing or invalid argument: ticket_id');
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    await _service.completeTicket(ticketId, workspaceId: workspaceId);
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'done'}),
    );
  }
}
