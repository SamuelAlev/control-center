import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:test/test.dart';

void main() {
  final settings = RunSettings(adapterId: 'harness', modelId: 'm1');
  final at = DateTime.utc(2026, 12, 20);

  Ticket ticket({
    String? spaceId = 'space-1',
    String? conversationId,
    TicketStatus status = TicketStatus.open,
    TicketProvider provider = TicketProvider.local,
    String? externalKey,
    String title = 'Fix the login page',
    String? description = 'It crashes on submit.',
  }) => Ticket(
    id: 't1',
    workspaceId: 'ws',
    provider: provider,
    externalKey: externalKey,
    title: title,
    description: description,
    status: status,
    spaceId: spaceId,
    conversationId: conversationId,
    createdAt: at,
    updatedAt: at,
  );

  group('TicketAiStart.plan', () {
    test('plans a conversation in the ticket space and a wake for main', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(),
        workspaceDefault: settings,
      );
      final start = (decision as TicketAiStartPlanned).start;
      expect(start.workspaceId, 'ws');
      expect(start.ticketId, 't1');
      expect(start.spaceId, 'space-1');
      expect(start.conversationTitle, 'Fix the login page');
      expect(start.runSettings, settings);
      expect(start.wakeReason, WakeReason.assignment);
      expect(start.wakeDedupKey, 'ticket-start:t1');
      expect(start.wakePayload, contains('Fix the login page'));
      expect(start.wakePayload, contains('It crashes on submit.'));
    });

    test('a remote ticket carries its key in the title', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(provider: TicketProvider.linear, externalKey: 'LIN-7'),
        workspaceDefault: settings,
      );
      final start = (decision as TicketAiStartPlanned).start;
      expect(start.conversationTitle, 'LIN-7 Fix the login page');
      expect(start.wakePayload, startsWith('Ticket LIN-7: '));
    });

    test('a long title is cut', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(title: 'x' * 300),
        workspaceDefault: settings,
      );
      final start = (decision as TicketAiStartPlanned).start;
      expect(start.conversationTitle.length, TicketAiStart.maxTitleChars);
    });

    test('refuses a ticket that already has a conversation', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(conversationId: 'c9'),
        workspaceDefault: settings,
      );
      final refused = decision as TicketAiStartRefused;
      expect(refused.kind, TicketAiStart.alreadyStartedKind);
      expect(refused.conversationId, 'c9');
    });

    test('refuses a closed ticket', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(status: TicketStatus.done),
        workspaceDefault: settings,
      );
      expect((decision as TicketAiStartRefused).kind, TicketAiStart.closedKind);
    });

    test('refuses a ticket with no space', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(spaceId: null),
        workspaceDefault: settings,
      );
      expect(
        (decision as TicketAiStartRefused).kind,
        TicketAiStart.noSpaceKind,
      );
    });

    test('refuses without a workspace default model', () {
      final decision = TicketAiStart.plan(
        ticket: ticket(),
        workspaceDefault: null,
      );
      expect(
        (decision as TicketAiStartRefused).kind,
        TicketAiStart.runSettingsMissingKind,
      );
    });
  });

  group('Ticket', () {
    test('a client update keeps the server-owned conversation', () {
      final stored = ticket(conversationId: 'c1');
      final sent = ticket(title: 'Renamed');
      expect(sent.keepingServerOwnedFieldsOf(stored).conversationId, 'c1');
      expect(
        ticket(
          conversationId: 'c2',
        ).keepingServerOwnedFieldsOf(ticket()).conversationId,
        isNull,
      );
    });

    test('assignment names a person', () {
      expect(ticket().isAssigned, isFalse);
      final assigned = ticket().copyWith(assignedUserId: 'u1');
      expect(assigned.isAssigned, isTrue);
      expect(
        assigned.copyWith(removeAssignedUserId: true).assignedUserId,
        isNull,
      );
    });
  });
}
