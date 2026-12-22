import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';

/// What [TicketAiStartPort.start] did.
final class TicketAiStartOutcome {
  /// The ticket was started: [conversationId] is the new conversation.
  const TicketAiStartOutcome.started(String this.conversationId)
    : refusalKind = null;

  /// The ticket was not started: [refusalKind] is one of the
  /// `TicketAiStart.*Kind` kinds; [conversationId] is the conversation it
  /// already has, for [TicketAiStart.alreadyStartedKind].
  const TicketAiStartOutcome.refused(
    String this.refusalKind, {
    this.conversationId,
  });

  /// The conversation the ticket's AI work runs in, when there is one.
  final String? conversationId;

  /// Why the ticket was not started, or null when it was.
  final String? refusalKind;

  /// Whether the ticket was started now.
  bool get started => refusalKind == null;
}

/// "Start with AI" on a ticket, as the person's own operation does it
/// ([TicketAiStart]): a conversation in the ticket's space on the workspace
/// default model, recorded on the ticket, and an `assignment` wake for its
/// agent.
abstract interface class TicketAiStartPort {
  /// The ticket [ticketId] as [userId] may read it, or null when it is not
  /// there or not theirs to read.
  Future<Ticket?> readableTicket({
    required String workspaceId,
    required String userId,
    required String ticketId,
  });

  /// Starts AI work on [ticketId] for [userId], gated as the person's own
  /// operation is. [startedByRunId] is the run whose tool call asks, so the
  /// started run stays in its chain of wakes.
  Future<TicketAiStartOutcome> start({
    required String workspaceId,
    required String userId,
    required String ticketId,
    required String? startedByRunId,
  });
}

/// `start_ticket_with_ai`: opens a conversation on a ticket and starts its
/// agent on the workspace default model, as the person's "Start with
/// AI" does.
class StartTicketWithAiTool extends ControlPlaneTool {
  /// Creates a [StartTicketWithAiTool].
  StartTicketWithAiTool({required this._tickets});

  final TicketAiStartPort _tickets;

  @override
  String get name => 'start_ticket_with_ai';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.controlPlaneWrite,
    ActionClass.runStart,
  };

  /// Not for scripts: it starts another agent run.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      "Start AI work on a ticket: opens a conversation in the ticket's space "
      'on the workspace default model and starts its agent on the ticket. '
      'The ticket records the conversation; a ticket already started, '
      'closed or without a space is refused. The person this run acts for '
      'is asked to approve.';

  @override
  String get resultNote =>
      'JSON {ticket_id, started: true}; a refusal is an '
      'error naming its kind.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'ticket_id': {'type': 'string', 'description': 'The ticket ID.'},
    },
    'required': ['workspace_id', 'ticket_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final ticketId = arguments['ticket_id'];
    final workspaceId = arguments['workspace_id'];
    final person = scope?.actingUserId;
    if (ticketId is! String || workspaceId is! String || person == null) {
      return null;
    }
    final ticket = await _tickets.readableTicket(
      workspaceId: workspaceId,
      userId: person,
      ticketId: ticketId,
    );
    if (ticket == null) {
      return null;
    }
    return ApprovalPayload(
      title: 'Start AI work on "${ticket.title}"?',
      detail:
          "A conversation opens in the ticket's space on the workspace "
          'default model, and its agent starts on the ticket. That run '
          'spends.',
    );
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final ticketId = call.string('ticket_id');
    if (ticketId == null) {
      return CallResult.error(McpTool.missingArgument('ticket_id'));
    }
    final person = call.person!;
    final ticket = await _tickets.readableTicket(
      workspaceId: call.workspaceId,
      userId: person,
      ticketId: ticketId,
    );
    if (ticket == null) {
      return CallResult.error(ControlPlaneTool.unknown('ticket', ticketId));
    }
    final outcome = await _tickets.start(
      workspaceId: call.workspaceId,
      userId: person,
      ticketId: ticketId,
      startedByRunId: call.scope?.runLogId,
    );
    final kind = outcome.refusalKind;
    if (kind != null) {
      return CallResult.error(switch (kind) {
        TicketAiStart.alreadyStartedKind =>
          '$kind: AI work on this ticket already runs in its own '
              'conversation.',
        TicketAiStart.closedKind => '$kind: the ticket is closed.',
        TicketAiStart.noSpaceKind =>
          '$kind: the ticket has no space to open a conversation in.',
        TicketAiStart.runSettingsMissingKind =>
          '$kind: the workspace has no default model; a person sets one in '
              'Settings.',
        _ => '$kind: the ticket was not started.',
      });
    }
    return CallResult.success(
      jsonEncode({
        'ticket_id': ticketId,
        'started': true,
      }),
    );
  }
}
