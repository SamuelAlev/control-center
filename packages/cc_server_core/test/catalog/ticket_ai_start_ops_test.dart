import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        RunSettingsMissingException,
        TicketAiStartRefusedException,
        ValidationException;
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show TicketAiStartResult, TicketAiStartService;
import 'package:cc_server_core/src/catalog/ticket_ai_start_ops.dart';
import 'package:test/test.dart';

/// `tickets.startWithAi` through [TicketAiStartGate]: the ticket is found in
/// the caller's workspace only, starting it needs `post` in the ticket's
/// space before the service runs, and every refusal reaches the client as a
/// `data.kind` it localizes.
void main() {
  late _Tickets tickets;
  late _Service service;
  late Set<String> postForbidden;
  late Set<String> hiddenTickets;
  late List<RepoOp> ops;

  setUp(() {
    tickets = _Tickets({
      't-1': _ticket('t-1', 'ws-1', spaceId: 'space-1'),
      't-loose': _ticket('t-loose', 'ws-1'),
      't-9': _ticket('t-9', 'ws-2', spaceId: 'space-9'),
    });
    service = _Service();
    postForbidden = {};
    hiddenTickets = {};
    ops = buildTicketAiStartOps(
      tickets: TicketAiStartGate(
        tickets: tickets,
        service: service,
        requireSpacePost: (ws, user, space) async {
          if (postForbidden.contains(space)) {
            throw const AuthException('no post', code: 'space_forbidden');
          }
        },
        mayViewTicket: (ws, user, ticketId) async =>
            !hiddenTickets.contains(ticketId),
      ),
    );
  });

  Future<Object?> start(Object? ticketId) => ops.single.handler(
    RepoOpContext(
      args: {'ticket_id': ticketId},
      workspaceId: 'ws-1',
      deviceId: 'device-1',
      userId: 'user-1',
    ),
  );

  test('starts the ticket and returns its conversation', () async {
    expect(await start('t-1'), {'conversation_id': 'conv-t-1'});
    expect(service.started, [('ws-1', 'user-1', 't-1', null)]);
  });

  test('needs post in the ticket\'s space before the service runs', () async {
    postForbidden.add('space-1');
    await expectLater(start('t-1'), throwsA(isA<AuthException>()));
    expect(service.started, isEmpty);
  });

  test('a ticket the person may not view is not found', () async {
    hiddenTickets.add('t-1');
    await expectLater(start('t-1'), throwsA(isA<NotFoundException>()));
    expect(service.started, isEmpty);
  });

  test("another workspace's ticket is not found", () async {
    await expectLater(start('t-9'), throwsA(isA<NotFoundException>()));
    expect(service.started, isEmpty);
  });

  test(
    'a ticket without a space reaches the service, which refuses it',
    () async {
      service.refusal = TicketAiStart.noSpaceKind;
      await expectLater(
        start('t-loose'),
        throwsA(
          isA<TicketAiStartRefusedException>().having(
            (e) => e.code,
            'code',
            TicketAiStart.noSpaceKind,
          ),
        ),
      );
    },
  );

  test('an already started ticket names its conversation', () async {
    service.refusal = TicketAiStart.alreadyStartedKind;
    service.existing = 'conv-old';
    await expectLater(
      start('t-1'),
      throwsA(
        isA<TicketAiStartRefusedException>()
            .having((e) => e.code, 'code', TicketAiStart.alreadyStartedKind)
            .having((e) => e.conversationId, 'conversationId', 'conv-old'),
      ),
    );
  });

  test('a workspace without default run settings is refused as such', () async {
    service.refusal = TicketAiStart.runSettingsMissingKind;
    await expectLater(
      start('t-1'),
      throwsA(isA<RunSettingsMissingException>()),
    );
  });

  test('refuses a malformed ticket id', () async {
    for (final id in <Object?>['', 7]) {
      await expectLater(start(id), throwsA(isA<ValidationException>()));
    }
    expect(service.started, isEmpty);
  });
}

Ticket _ticket(String id, String workspaceId, {String? spaceId}) => Ticket(
  id: id,
  workspaceId: workspaceId,
  title: 'Ticket $id',
  status: TicketStatus.open,
  spaceId: spaceId,
  createdAt: DateTime.utc(2026, 12),
  updatedAt: DateTime.utc(2026, 12),
);

class _Tickets implements TicketRepository {
  _Tickets(this._byId);

  final Map<String, Ticket> _byId;

  @override
  Future<Ticket?> getById(String workspaceId, String id) async {
    final ticket = _byId[id];
    return ticket?.workspaceId == workspaceId ? ticket : null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _Service implements TicketAiStartService {
  final started = <(String, String, String, String?)>[];
  String? refusal;
  String? existing;

  @override
  Future<TicketAiStartResult> start({
    required String workspaceId,
    required String userId,
    required String ticketId,
    required String? startedByRunId,
  }) async {
    started.add((workspaceId, userId, ticketId, startedByRunId));
    final kind = refusal;
    return kind == null
        ? TicketAiStartResult.started('conv-$ticketId')
        : TicketAiStartResult.refused(kind, conversationId: existing);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}
