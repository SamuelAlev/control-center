import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        RepoOpKind,
        RunSettingsMissingException,
        TicketAiStartRefusedException,
        ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show TicketAiStartService;
import 'package:cc_mcp/cc_mcp.dart'
    show TicketAiStartOutcome, TicketAiStartPort;

/// Throws unless [userId] may post in space [spaceId] of [workspaceId].
typedef SpacePostGate =
    Future<void> Function(String workspaceId, String userId, String spaceId);

/// Whether [userId] may view ticket [ticketId] of [workspaceId].
typedef TicketViewGate =
    Future<bool> Function(String workspaceId, String userId, String ticketId);

/// [TicketViewGate] as ReBAC answers it: the `view` permission on the
/// ticket, for the person.
TicketViewGate ticketViewGateOf(RebacEngine rebac) =>
    (workspaceId, userId, ticketId) => rebac.check(
      workspaceId,
      RebacSubject.user(userId),
      RebacObject.ticket(ticketId),
      'view',
    );

/// "Start with AI" on a ticket, for a person ([buildTicketAiStartOps]) and
/// for a run acting for one (`start_ticket_with_ai`).
///
/// A ticket is read by whoever may view it ([TicketViewGate]); starting it
/// opens a conversation in the ticket's space, so the person needs `post`
/// there. A
/// ticket without a space passes the gate and is refused by the start
/// itself (`ticket_space_missing`).
class TicketAiStartGate implements TicketAiStartPort {
  /// Creates a [TicketAiStartGate].
  TicketAiStartGate({
    required this._tickets,
    required this._service,
    required this._requireSpacePost,
    required this._mayViewTicket,
  });

  final TicketRepository _tickets;
  final TicketAiStartService _service;
  final SpacePostGate _requireSpacePost;
  final TicketViewGate _mayViewTicket;

  @override
  Future<Ticket?> readableTicket({
    required String workspaceId,
    required String userId,
    required String ticketId,
  }) async {
    final ticket = await _tickets.getById(workspaceId, ticketId);
    if (ticket == null || ticket.workspaceId != workspaceId) {
      return null;
    }
    return await _mayViewTicket(workspaceId, userId, ticket.id) ? ticket : null;
  }

  @override
  Future<TicketAiStartOutcome> start({
    required String workspaceId,
    required String userId,
    required String ticketId,
    required String? startedByRunId,
  }) async {
    final ticket = await readableTicket(
      workspaceId: workspaceId,
      userId: userId,
      ticketId: ticketId,
    );
    if (ticket == null) {
      throw NotFoundException('No ticket $ticketId in this workspace.');
    }
    final spaceId = ticket.spaceId;
    if (spaceId != null) {
      await _requireSpacePost(workspaceId, userId, spaceId);
    }
    final result = await _service.start(
      workspaceId: workspaceId,
      userId: userId,
      ticketId: ticket.id,
      startedByRunId: startedByRunId,
    );
    final kind = result.refusalKind;
    return kind == null
        ? TicketAiStartOutcome.started(result.conversationId!)
        : TicketAiStartOutcome.refused(
            kind,
            conversationId: result.conversationId,
          );
  }
}

/// `tickets.startWithAi {ticket_id}` → `{conversation_id}`: a person's
/// "Start with AI" ([TicketAiStartGate.start]). Refused with the
/// `TicketAiStart` kinds as `data.kind` (`ticket_already_started` with the
/// ticket's `data.conversation_id`, `ticket_closed`,
/// `ticket_space_missing`, `run_settings_missing`).
List<RepoOp> buildTicketAiStartOps({required TicketAiStartPort tickets}) => [
  RepoOp(
    name: 'tickets.startWithAi',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['ticket_id'],
    minRole: WorkspaceRole.member,
    handler: (ctx) async {
      final ticketId = ctx.args['ticket_id'];
      if (ticketId is! String || ticketId.isEmpty) {
        throw const ValidationException('ticket_id must be a ticket id');
      }
      final outcome = await tickets.start(
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        ticketId: ticketId,
        startedByRunId: null,
      );
      final kind = outcome.refusalKind;
      if (kind == null) {
        return {'conversation_id': outcome.conversationId};
      }
      if (kind == TicketAiStart.runSettingsMissingKind) {
        throw const RunSettingsMissingException();
      }
      throw TicketAiStartRefusedException(
        _refusalText(kind),
        kind: kind,
        conversationId: outcome.conversationId,
      );
    },
  ),
];

String _refusalText(String kind) => switch (kind) {
  TicketAiStart.alreadyStartedKind =>
    'This ticket already has a conversation working on it.',
  TicketAiStart.closedKind => 'This ticket is closed.',
  TicketAiStart.noSpaceKind => 'This ticket has no space to work in.',
  _ => 'This ticket cannot start with AI.',
};
