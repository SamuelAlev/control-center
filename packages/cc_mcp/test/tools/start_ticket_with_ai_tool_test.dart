import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/start_ticket_with_ai_tool.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026, 12, 20);

/// Ticket t1 of ws1, readable by alice only; [outcome] is what a start
/// answers.
class _Tickets implements TicketAiStartPort {
  final calls = <String>[];
  TicketAiStartOutcome outcome = const TicketAiStartOutcome.started('c-new');

  @override
  Future<Ticket?> readableTicket({
    required String workspaceId,
    required String userId,
    required String ticketId,
  }) async {
    if (workspaceId != 'ws1' || userId != 'alice' || ticketId != 't1') {
      return null;
    }
    return Ticket(
      id: 't1',
      workspaceId: 'ws1',
      title: 'Fix the login redirect',
      status: TicketStatus.open,
      createdAt: _t,
      updatedAt: _t,
    );
  }

  @override
  Future<TicketAiStartOutcome> start({
    required String workspaceId,
    required String userId,
    required String ticketId,
    required String? startedByRunId,
  }) async {
    calls.add('start $workspaceId $ticketId by $userId from $startedByRunId');
    return outcome;
  }
}

const _alice = McpCallScope(
  workspaceId: 'ws1',
  conversationId: 'c1',
  runRole: RunRole.agent,
  attested: true,
  actingUserId: 'alice',
  runLogId: 'log-1',
);

String _text(CallResult result) => result.content.first.text;

void main() {
  late _Tickets tickets;
  late StartTicketWithAiTool tool;
  setUp(() {
    tickets = _Tickets();
    tool = StartTicketWithAiTool(tickets: tickets);
  });

  Future<CallResult> call(
    Map<String, dynamic> args, {
    McpCallScope scope = _alice,
  }) => tool.callForRun({'workspace_id': 'ws1', ...args}, scope);

  test('is a control-plane write that starts a run, never from a script', () {
    expect(tool.name, 'start_ticket_with_ai');
    expect(tool.actionClasses, {
      ActionClass.controlPlaneWrite,
      ActionClass.runStart,
    });
    expect(tool.scriptCallable, isFalse);
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotEmpty);
  });

  test('starts the ticket as the person the run acts for', () async {
    final result = await call({'ticket_id': 't1'});
    expect(result.isError, isFalse, reason: _text(result));
    expect(jsonDecode(_text(result)), {'ticket_id': 't1', 'started': true});
    expect(tickets.calls, ['start ws1 t1 by alice from log-1']);
  });

  test('a run that acts for nobody is refused, touching nothing', () async {
    final result = await call({
      'ticket_id': 't1',
    }, scope: const McpCallScope(workspaceId: 'ws1', attested: true));
    expect(_text(result), ActionGuardService.kRequesterRequiredReason);
    expect(tickets.calls, isEmpty);
  });

  test('a ticket the person cannot read is unknown', () async {
    final result = await call({'ticket_id': 't-hidden'});
    expect(result.isError, isTrue);
    expect(_text(result), 'No ticket "t-hidden" in this workspace.');
    expect(tickets.calls, isEmpty);
    expect((await call({})).isError, isTrue);
  });

  test('a refusal names its kind', () async {
    for (final kind in [
      TicketAiStart.alreadyStartedKind,
      TicketAiStart.closedKind,
      TicketAiStart.noSpaceKind,
      TicketAiStart.runSettingsMissingKind,
    ]) {
      tickets.outcome = TicketAiStartOutcome.refused(
        kind,
        conversationId: 'c-old',
      );
      final result = await call({'ticket_id': 't1'});
      expect(result.isError, isTrue, reason: kind);
      expect(_text(result), startsWith('$kind: '));
    }
    tickets.outcome = const TicketAiStartOutcome.refused(
      TicketAiStart.alreadyStartedKind,
      conversationId: 'c-old',
    );
    expect(
      _text(await call({'ticket_id': 't1'})),
      isNot(contains('c-old')),
      reason: 'a tool result never names a conversation id',
    );
  });

  test('the approval names the ticket, only for the person', () async {
    final approval = await tool.describeForApproval({
      'workspace_id': 'ws1',
      'ticket_id': 't1',
    }, _alice);
    expect(approval!.title, contains('Fix the login redirect'));
    expect(
      await tool.describeForApproval({
        'workspace_id': 'ws1',
        'ticket_id': 't1',
      }, const McpCallScope(workspaceId: 'ws1', attested: true)),
      isNull,
    );
  });
}
