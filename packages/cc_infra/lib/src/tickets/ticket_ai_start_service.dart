import 'package:cc_domain/cc_domain.dart' show NotFoundException;
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_detail.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_infra/src/dispatch/agent_bus_wakes.dart' show cutWithNote;
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:uuid/uuid.dart';

/// What [TicketAiStartService.start] did.
final class TicketAiStartResult {
  /// The ticket was started: [conversationId] is the new conversation.
  const TicketAiStartResult.started(String this.conversationId)
    : refusalKind = null;

  /// The ticket was not started: [refusalKind] is one of the
  /// `TicketAiStart.*Kind` kinds; [conversationId] is the conversation the
  /// ticket already has, for [TicketAiStart.alreadyStartedKind].
  const TicketAiStartResult.refused(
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

/// Inserts a wake into the wake queue (`WakeQueueService.enqueue`); false
/// for a duplicate dedup key.
typedef WakeEnqueue = Future<bool> Function(Wake wake);

/// "Start with AI" on a ticket ([TicketAiStart]).
///
/// In order: plans the start on the workspace default run settings, creates
/// the conversation in the ticket's space, records it on the ticket
/// ([TicketWorkflowService.attachConversation]) and enqueues the
/// `assignment` wake for its agent. When the ticket was started by someone
/// else in the meantime (the record is refused, or it throws), the new
/// conversation is archived and no wake is enqueued. The caller's op or
/// tool has already checked that the person may start the ticket.
class TicketAiStartService {
  /// Creates a [TicketAiStartService].
  TicketAiStartService({
    required this._tickets,
    required this._workflow,
    required this._messaging,
    required this._conversations,
    required this._settings,
    required this._enqueueWake,
    String Function()? newId,
    DateTime Function()? clock,
  }) : _newId = newId ?? const Uuid().v4,
       _clock = clock ?? DateTime.now;

  final TicketRepository _tickets;
  final TicketWorkflowService _workflow;
  final MessagingPort _messaging;
  final ConversationRepository _conversations;
  final WorkspaceSettingsRepository _settings;
  final WakeEnqueue _enqueueWake;
  final String Function() _newId;
  final DateTime Function() _clock;

  /// Starts AI work on [ticketId] for [userId]. [startedByRunId] is the run
  /// whose tool call asks, recorded as the wake's source. Throws
  /// [NotFoundException] when the ticket is not in [workspaceId].
  Future<TicketAiStartResult> start({
    required String workspaceId,
    required String userId,
    required String ticketId,
    required String? startedByRunId,
  }) async {
    final decision = await _plan(workspaceId, ticketId);
    final TicketAiStart plan;
    switch (decision) {
      case TicketAiStartRefused(:final kind, :final conversationId):
        return TicketAiStartResult.refused(
          kind,
          conversationId: conversationId,
        );
      case TicketAiStartPlanned(:final start):
        plan = start;
    }

    final conversationId = await _messaging.createConversation(
      workspaceId: workspaceId,
      spaceId: plan.spaceId,
      title: plan.conversationTitle,
      mode: Mode.chat,
      createdByPrincipalId: userId,
      runSettings: plan.runSettings,
    );
    if (conversationId == null) {
      return const TicketAiStartResult.refused(TicketAiStart.noSpaceKind);
    }

    bool attached;
    try {
      attached = await _workflow.attachConversation(
        ticketId,
        workspaceId: workspaceId,
        conversationId: conversationId,
      );
    } on Object {
      await _drop(workspaceId, conversationId);
      rethrow;
    }
    if (!attached) {
      await _drop(workspaceId, conversationId);
      return switch (await _plan(workspaceId, ticketId)) {
        TicketAiStartRefused(:final kind, :final conversationId) =>
          TicketAiStartResult.refused(kind, conversationId: conversationId),
        // The ticket would start now, but the record was refused: it went
        // while this start ran.
        TicketAiStartPlanned() => throw NotFoundException(
          'Ticket $ticketId is not in this workspace.',
        ),
      };
    }

    final now = _clock();
    await _enqueueWake(
      Wake(
        id: _newId(),
        workspaceId: workspaceId,
        spaceId: plan.spaceId,
        conversationId: conversationId,
        reason: plan.wakeReason,
        payload: cutWithNote(
          plan.wakePayload,
          Wake.maxPayloadLength,
          where: 'the ticket',
        ),
        detail: WakeDetail(ticketId: ticketId, sourceRunId: startedByRunId),
        dedupKey: plan.wakeDedupKey,
        notBefore: now,
        requestedByUserId: userId,
        createdAt: now,
      ),
    );
    return TicketAiStartResult.started(conversationId);
  }

  Future<TicketAiStartDecision> _plan(
    String workspaceId,
    String ticketId,
  ) async {
    final ticket = await _tickets.getById(workspaceId, ticketId);
    if (ticket == null || ticket.workspaceId != workspaceId) {
      throw NotFoundException('Ticket $ticketId is not in this workspace.');
    }
    final workspaceDefault = decodeRunSettingsSetting(
      await _settings.get(workspaceId, defaultRunSettingsSettingKey),
    );
    return TicketAiStart.plan(
      ticket: ticket,
      workspaceDefault: workspaceDefault,
    );
  }

  /// Takes the conversation that lost the race out of sight. Conversations
  /// are archived, not deleted: it holds nothing yet.
  Future<void> _drop(String workspaceId, String conversationId) async {
    try {
      await _conversations.setStatus(
        workspaceId: workspaceId,
        conversationId: conversationId,
        status: ConversationStatus.archived,
      );
    } on Object catch (e) {
      CcInfraLog.warning(
        'ticket start: could not archive conversation $conversationId: $e',
      );
    }
  }
}
