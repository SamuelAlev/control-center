import 'package:cc_domain/cc_domain.dart' show NotFoundException;
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_infra/src/tickets/ticket_ai_start_service.dart';
import 'package:test/test.dart';

const _ws = 'ws-1';

Ticket _ticket({
  String id = 't-1',
  String workspaceId = _ws,
  TicketStatus status = TicketStatus.open,
  String? spaceId = 'space-1',
  String? conversationId,
  String? description,
}) => Ticket(
  id: id,
  workspaceId: workspaceId,
  title: 'Fix the login',
  description: description,
  status: status,
  spaceId: spaceId,
  conversationId: conversationId,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

class _Tickets implements TicketRepository {
  final Map<String, Ticket> byId = {};

  @override
  Future<Ticket?> getById(String workspaceId, String id) async {
    final ticket = byId[id];
    return ticket?.workspaceId == workspaceId ? ticket : null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Records the conversation on the ticket unless [beforeAttach] (another
/// start) got there first, as `TicketWorkflowService.attachConversation`
/// does.
class _Workflow implements TicketWorkflowService {
  _Workflow(this.tickets);

  final _Tickets tickets;
  void Function()? beforeAttach;
  Object? throwOnAttach;

  @override
  Future<bool> attachConversation(
    String ticketId, {
    required String workspaceId,
    required String conversationId,
  }) async {
    beforeAttach?.call();
    final error = throwOnAttach;
    if (error != null) {
      throw error;
    }
    final ticket = tickets.byId[ticketId];
    if (ticket == null || ticket.conversationId != null) {
      return false;
    }
    tickets.byId[ticketId] = ticket.copyWith(conversationId: conversationId);
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Messaging implements MessagingPort {
  final List<Map<String, Object?>> created = [];
  bool refuse = false;

  @override
  Future<String?> createConversation({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    String? createdByPrincipalId,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    bool reuseExisting = false,
  }) async {
    if (refuse) {
      return null;
    }
    created.add({
      'workspaceId': workspaceId,
      'spaceId': spaceId,
      'title': title,
      'mode': mode,
      'by': createdByPrincipalId,
      'settings': runSettings,
    });
    return 'conv-${created.length}';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  final Map<String, ConversationStatus> statuses = {};

  @override
  Future<void> setStatus({
    required String workspaceId,
    required String conversationId,
    required ConversationStatus status,
  }) async => statuses[conversationId] = status;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Settings implements WorkspaceSettingsRepository {
  final Map<String, String> values = {};

  @override
  Future<String?> get(String workspaceId, String key) async =>
      values['$workspaceId|$key'];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Tickets tickets;
  late _Workflow workflow;
  late _Messaging messaging;
  late _Conversations conversations;
  late _Settings settings;
  late List<Wake> wakes;
  final defaults = RunSettings(
    adapterId: 'cc-harness',
    modelId: 'openai/gpt-5',
    effort: 'high',
  );

  setUp(() {
    tickets = _Tickets();
    workflow = _Workflow(tickets);
    messaging = _Messaging();
    conversations = _Conversations();
    settings = _Settings()
      ..values['$_ws|$defaultRunSettingsSettingKey'] = encodeRunSettingsSetting(
        defaults,
      );
    wakes = [];
  });

  TicketAiStartService service() => TicketAiStartService(
    tickets: tickets,
    workflow: workflow,
    messaging: messaging,
    conversations: conversations,
    settings: settings,
    enqueueWake: (wake) async {
      wakes.add(wake);
      return true;
    },
    newId: () => 'wake-1',
    clock: () => DateTime.utc(2026, 12, 20),
  );

  Future<TicketAiStartResult> start({String? runId}) => service().start(
    workspaceId: _ws,
    userId: 'user-1',
    ticketId: 't-1',
    startedByRunId: runId,
  );

  test('creates the conversation on the workspace default, records it on '
      'the ticket and wakes its main', () async {
    tickets.byId['t-1'] = _ticket(description: 'It 500s.');

    final result = await start(runId: 'run-9');

    expect(result.started, isTrue);
    expect(result.conversationId, 'conv-1');
    expect(messaging.created.single, {
      'workspaceId': _ws,
      'spaceId': 'space-1',
      'title': 'Fix the login',
      'mode': Mode.chat,
      'by': 'user-1',
      'settings': defaults,
    });
    expect(tickets.byId['t-1']!.conversationId, 'conv-1');
    final wake = wakes.single;
    expect(wake.workspaceId, _ws);
    expect(wake.spaceId, 'space-1');
    expect(wake.conversationId, 'conv-1');
    expect(wake.runRole, RunRole.agent);
    expect(wake.reason, WakeReason.assignment);
    expect(wake.dedupKey, 'ticket-start:t-1');
    expect(wake.payload, contains('Fix the login'));
    expect(wake.payload, contains('It 500s.'));
    expect(wake.detail.ticketId, 't-1');
    expect(wake.detail.sourceRunId, 'run-9');
    expect(wake.requestedByUserId, 'user-1');
    expect(conversations.statuses, isEmpty);
  });

  test('a long description is cut to fit the wake', () async {
    tickets.byId['t-1'] = _ticket(
      description: 'x' * (Wake.maxPayloadLength * 2),
    );

    final result = await start();

    expect(result.started, isTrue);
    expect(
      wakes.single.payload.length,
      lessThanOrEqualTo(Wake.maxPayloadLength),
    );
  });

  group('refusals create nothing', () {
    Future<void> expectRefused(String kind, {String? conversationId}) async {
      final result = await start();
      expect(result.started, isFalse);
      expect(result.refusalKind, kind);
      expect(result.conversationId, conversationId);
      expect(messaging.created, isEmpty);
      expect(wakes, isEmpty);
    }

    test('already started', () async {
      tickets.byId['t-1'] = _ticket(conversationId: 'conv-old');
      await expectRefused(
        TicketAiStart.alreadyStartedKind,
        conversationId: 'conv-old',
      );
    });

    test('closed', () async {
      tickets.byId['t-1'] = _ticket(status: TicketStatus.done);
      await expectRefused(TicketAiStart.closedKind);
    });

    test('no space', () async {
      tickets.byId['t-1'] = _ticket(spaceId: null);
      await expectRefused(TicketAiStart.noSpaceKind);
    });

    test('no default run settings', () async {
      tickets.byId['t-1'] = _ticket();
      settings.values.clear();
      await expectRefused(TicketAiStart.runSettingsMissingKind);
    });
  });

  test('a ticket of another workspace is not found', () async {
    tickets.byId['t-1'] = _ticket(workspaceId: 'ws-2');
    await expectLater(start(), throwsA(isA<NotFoundException>()));
    expect(messaging.created, isEmpty);
  });

  test(
    'a space that refuses the conversation is reported as missing',
    () async {
      tickets.byId['t-1'] = _ticket();
      messaging.refuse = true;

      final result = await start();

      expect(result.refusalKind, TicketAiStart.noSpaceKind);
      expect(wakes, isEmpty);
    },
  );

  test('losing the race archives the new conversation, wakes no one and '
      'names the winner', () async {
    tickets.byId['t-1'] = _ticket();
    workflow.beforeAttach = () => tickets.byId['t-1'] = tickets.byId['t-1']!
        .copyWith(conversationId: 'conv-winner');

    final result = await start();

    expect(result.refusalKind, TicketAiStart.alreadyStartedKind);
    expect(result.conversationId, 'conv-winner');
    expect(conversations.statuses, {'conv-1': ConversationStatus.archived});
    expect(wakes, isEmpty);
  });

  test('a ticket deleted meanwhile is not found', () async {
    tickets.byId['t-1'] = _ticket();
    workflow.beforeAttach = () => tickets.byId.remove('t-1');

    await expectLater(start(), throwsA(isA<NotFoundException>()));
    expect(conversations.statuses, {'conv-1': ConversationStatus.archived});
    expect(wakes, isEmpty);
  });

  test('a failed record archives the conversation and rethrows', () async {
    tickets.byId['t-1'] = _ticket();
    workflow.throwOnAttach = StateError('db down');

    await expectLater(start(), throwsStateError);
    expect(conversations.statuses, {'conv-1': ConversationStatus.archived});
    expect(wakes, isEmpty);
  });
}
