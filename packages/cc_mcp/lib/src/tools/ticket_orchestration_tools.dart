import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/ticket_access.dart';

/// MCP tool to assign a ticket to an agent and/or team. An attested run's
/// call names the run on the assignment
/// ([TicketWorkflowService.assignFromRun]): a run the assignment starts (a
/// team leader's) records it as its starter, so it stays in that run's
/// chain of wakes.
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
    final assignees = [
      if (arguments['agent_id'] is String) 'agent ${arguments['agent_id']}',
      if (arguments['team_id'] is String) 'team ${arguments['team_id']}',
    ];
    return ApprovalPayload(
      title: 'Agent would like to assign a ticket. Do you accept?',
      detail: assignees.isEmpty
          ? 'The assignment for ticket '
                '${arguments['ticket_id'] ?? '(unspecified)'} will be cleared.'
          : 'Ticket ${arguments['ticket_id'] ?? '(unspecified)'} will be '
                'assigned to ${assignees.join(' and ')}.',
    );
  }

  @override
  String get name => 'assign_ticket';

  /// Not for scripts: an assignment can start the assignee's run (the
  /// `TicketAssigned` trigger) (see [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;
  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.vendorSyncWrite,
    ActionClass.processSpawn,
  };

  @override
  String get description => 'Assign a ticket to an agent and/or team.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'agent_id': {'type': 'string', 'description': 'Agent to assign.'},
      'team_id': {'type': 'string', 'description': 'Team to assign.'},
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
      'agent_id': ArgShape.string,
      'team_id': ArgShape.string,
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
    final assigneeId = arguments['agent_id'] as String?;
    final teamId = arguments['team_id'] as String?;
    if (runId == null) {
      await _service.assign(
        ticketId,
        workspaceId: workspaceId,
        assigneeId: assigneeId,
        teamId: teamId,
      );
    } else {
      await _service.assignFromRun(
        ticketId,
        workspaceId: workspaceId,
        assigneeId: assigneeId,
        teamId: teamId,
        runId: runId,
      );
    }
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'assigned'}),
    );
  }
}

/// MCP tool to reassign a ticket to another agent.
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
            'reassigned to agent ${arguments['agent_id'] ?? '(unspecified)'}.',
      );

  @override
  String get name => 'reassign_ticket';

  /// Not for scripts: an assignment can start the assignee's run (the
  /// `TicketAssigned` trigger) (see [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;
  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.vendorSyncWrite,
    ActionClass.processSpawn,
  };

  @override
  String get description => 'Reassign a ticket to a different agent.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'agent_id': {'type': 'string', 'description': 'New assignee.'},
    },
    'required': ['workspace_id', 'ticket_id', 'agent_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    final ticketId = arguments['ticket_id'];
    final agentId = arguments['agent_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || agentId is! String) {
      return CallResult.error('Missing ticket_id or agent_id.');
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    await _service.reassign(
      ticketId,
      workspaceId: workspaceId,
      toAgentId: agentId,
    );
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'reassigned'}),
    );
  }
}

/// MCP tool to invite a collaborator onto a ticket.
///
/// The collaborator is a grant on the ticket, so only an agent of the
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
      'Invite an agent to collaborate on a ticket (added to its space).';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'agent_id': {'type': 'string', 'description': 'Collaborator agent.'},
      'role': {
        'type': 'string',
        'description': 'collaborator (default) | reviewer | assignee.',
      },
    },
    'required': ['workspace_id', 'ticket_id', 'agent_id'],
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
    final agentId = arguments['agent_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || agentId is! String) {
      return CallResult.error('Missing ticket_id or agent_id.');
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
    if (agentId.isEmpty) {
      return CallResult.error('Missing ticket_id or agent_id.');
    }
    final subject = RebacSubject.agent(agentId);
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
        'Agent $agentId is not an agent of this workspace.',
      );
    }
    await _service.addCollaborator(
      ticketId,
      workspaceId: workspaceId,
      principalId: agentId,
      role: role,
    );
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'collaborator_added'}),
    );
  }
}

/// MCP tool to post a comment into a ticket's discussion space. @mentions in
/// the content dispatch the mentioned agent.
class CommentOnTicketTool extends McpTool {
  /// Creates a [CommentOnTicketTool].
  CommentOnTicketTool({
    required this._repository,
    required this._messagingPort,
  });

  final TicketRepository _repository;
  final MessagingPort _messagingPort;

  @override
  String get name => 'comment_on_ticket';

  /// Not for scripts: an @mention in the comment dispatches the mentioned agent
  /// (see [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;
  @override
  Set<ActionClass> get actionClasses => const {ActionClass.processSpawn};

  @override
  String get description =>
      "Post a comment into a ticket's discussion space. @mentions dispatch "
      'the mentioned agent.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
      'content': {'type': 'string', 'description': 'The comment body.'},
    },
    'required': ['workspace_id', 'ticket_id', 'content'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    final ticketId = arguments['ticket_id'];
    final content = arguments['content'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId is! String || content is! String) {
      return CallResult.error('Missing ticket_id or content.');
    }
    final ticket = await _repository.getById(workspaceId, ticketId);
    if (ticket == null) {
      return CallResult.error('Ticket not found.');
    }
    if (ticket.workspaceId != workspaceId) {
      return CallResult.error('Ticket belongs to a different workspace.');
    }
    final spaceId = ticket.spaceId;
    if (spaceId == null) {
      return CallResult.error(
        'Ticket has no discussion space yet — assign it to an agent first.',
      );
    }
    await _messagingPort.sendAndDispatch(ticket.workspaceId, spaceId, content);
    return CallResult.success(
      jsonEncode({
        'ticket_id': ticketId,
        'space_id': spaceId,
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
