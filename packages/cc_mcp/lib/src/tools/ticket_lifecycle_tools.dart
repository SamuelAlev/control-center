import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/ticket_access.dart';

/// MCP tool to mark a ticket failed with an error message.
class FailTicketTool extends McpTool {
  /// Creates a [FailTicketTool].
  FailTicketTool({required this._service});
  final TicketWorkflowService _service;

  @override
  String get name => 'fail_ticket';
  @override
  Set<ActionClass> get actionClasses => const {ActionClass.vendorSyncWrite};

  @override
  String get description => 'Mark a ticket as failed with an error message.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'ticket_id': {'type': 'string', 'description': 'The ticket ID to fail.'},
      'error_message': {
        'type': 'string',
        'description': 'Why the ticket failed.',
      },
    },
    'required': ['workspace_id', 'ticket_id', 'error_message'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'workspace_id': ArgShape.string,
      'ticket_id': ArgShape.string,
      'error_message': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'] as String?;
    final ticketId = arguments['ticket_id'] as String?;
    final errorMessage = arguments['error_message'] as String?;
    if (workspaceId == null) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (ticketId == null || errorMessage == null) {
      return CallResult.error('Missing ticket_id or error_message.');
    }
    final missing = await ticketMutationError(_service, workspaceId, ticketId);
    if (missing != null) {
      return missing;
    }
    await _service.failTicket(ticketId, errorMessage, workspaceId: workspaceId);
    return CallResult.success(
      jsonEncode({'ticket_id': ticketId, 'status': 'failed'}),
    );
  }
}
