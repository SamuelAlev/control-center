import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException,
        ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:test/test.dart';

/// The space memory chokepoint (`SpaceMemoryService`) and what its reader
/// (`SpaceMemoryAttachmentReaderService`) lets a person, or a run that acts
/// for nobody, read of an attachment.
void main() {
  final t0 = DateTime.utc(2026, 12, 1, 9);
  late _Memories memories;
  late _Tickets tickets;
  late _Documents documents;
  late _Tuples tuples;
  late List<({String spaceId, String? userId, bool write})> gateCalls;
  Object? refuseGate;
  late SpaceMemoryService service;

  // u-1 and u-2 are members of ws-1; u-out is not.
  final members = {'u-1', 'u-2'};

  setUp(() {
    memories = _Memories();
    tickets = _Tickets()
      ..add(
        Ticket(
          id: 't-1',
          workspaceId: 'ws-1',
          title: 'Fix login',
          description: 'Users see a 500.',
          status: TicketStatus.inProgress,
          createdAt: t0,
          updatedAt: t0,
        ),
      );
    documents = _Documents()
      ..add(_doc('d-private', title: 'Private plan', content: 'Secret.'))
      ..add(_doc('d-shared', title: 'Runbook', content: 'Step one.'))
      ..add(_doc('d-board', kind: DocumentKind.canvas, content: '{}'))
      ..add(_doc('d-trash', deletedAt: t0));
    tuples = _Tuples()
      ..grant('d-private', 'owner', RebacSubject.user('u-1'))
      ..grant('d-board', 'owner', RebacSubject.user('u-1'))
      ..grant('d-trash', 'owner', RebacSubject.user('u-1'))
      ..grant('d-shared', 'viewer', RebacSubject.workspaceMembers('ws-1'));
    gateCalls = [];
    refuseGate = null;
    final reader = SpaceMemoryAttachmentReaderService(
      tickets: tickets,
      documents: documents,
      rebac: RebacEngine(repository: tuples, membership: _Membership(members)),
      tuples: tuples,
    );
    service = SpaceMemoryService(
      memories: memories,
      reader: reader,
      spaces: _Spaces({'sp-1': 'ws-1', 'sp-other': 'ws-2'}),
      conversations: _Conversations({'c-1': 'sp-1'}),
      access:
          ({
            required workspaceId,
            required spaceId,
            required userId,
            required write,
          }) async {
            gateCalls.add((spaceId: spaceId, userId: userId, write: write));
            if (refuseGate case final refusal?) {
              throw refusal;
            }
          },
      clock: () => t0,
    );
  });

  final person = SpaceMemoryActor.person('u-1');
  AgentCaller run({String? userId = 'u-1'}) => AgentCaller(
    workspaceId: 'ws-1',
    conversationId: 'c-1',
    runId: 'run-1',
    requestedByUserId: userId,
  );

  group('reading attachments', () {
    Future<List<SpaceMemoryAttachmentView>> readAs(
      String? userId,
      List<(SpaceMemoryAttachmentKind, String)> targets,
    ) =>
        SpaceMemoryAttachmentReaderService(
          tickets: tickets,
          documents: documents,
          rebac: RebacEngine(
            repository: tuples,
            membership: _Membership(members),
          ),
          tuples: tuples,
        ).read(
          workspaceId: 'ws-1',
          actingUserId: userId,
          attachments: [
            for (final (kind, id) in targets)
              SpaceMemoryAttachment(
                spaceId: 'sp-1',
                kind: kind,
                refId: id,
                addedBy: 'user:u-1',
                addedAt: t0,
              ),
          ],
        );

    test(
      'a person reads what they may view, with title, state and text',
      () async {
        final [ticket, doc, board] = await readAs('u-1', [
          (SpaceMemoryAttachmentKind.ticket, 't-1'),
          (SpaceMemoryAttachmentKind.document, 'd-private'),
          (SpaceMemoryAttachmentKind.document, 'd-board'),
        ]);
        expect(ticket.isReadable, isTrue);
        expect(ticket.title, 'Fix login');
        expect(ticket.state, 'inProgress');
        expect(ticket.excerpt, 'Users see a 500.');
        expect(doc.title, 'Private plan');
        expect(doc.state, 'text');
        expect(doc.excerpt, 'Secret.');
        // A board's body is structure, not text.
        expect(board.isReadable, isTrue);
        expect(board.excerpt, isNull);
      },
    );

    test(
      'another person reads nothing of a document they may not view',
      () async {
        final [doc] = await readAs('u-2', [
          (SpaceMemoryAttachmentKind.document, 'd-private'),
        ]);
        expect(doc.availability, SpaceMemoryAttachmentAvailability.notReadable);
        expect(doc.title, isNull);
        expect(doc.excerpt, isNull);
      },
    );

    test('someone who left the workspace reads nothing', () async {
      final [ticket] = await readAs('u-out', [
        (SpaceMemoryAttachmentKind.ticket, 't-1'),
      ]);
      expect(ticket.isReadable, isFalse);
    });

    test('a gone target or one in the trash is missing', () async {
      final [ticket, trashed] = await readAs('u-1', [
        (SpaceMemoryAttachmentKind.ticket, 't-gone'),
        (SpaceMemoryAttachmentKind.document, 'd-trash'),
      ]);
      expect(ticket.availability, SpaceMemoryAttachmentAvailability.missing);
      expect(trashed.availability, SpaceMemoryAttachmentAvailability.missing);
    });

    test(
      'a run that acts for nobody reads only what every member may',
      () async {
        final [ticket, shared, private] = await readAs(null, [
          (SpaceMemoryAttachmentKind.ticket, 't-1'),
          (SpaceMemoryAttachmentKind.document, 'd-shared'),
          (SpaceMemoryAttachmentKind.document, 'd-private'),
        ]);
        expect(ticket.isReadable, isTrue);
        expect(shared.isReadable, isTrue);
        expect(shared.title, 'Runbook');
        expect(private.isReadable, isFalse);
      },
    );
  });

  group('the service', () {
    test('saves with a revision and refuses a stale one', () async {
      final first = await service.save(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        actor: person,
        content: 'We ship on Fridays.',
        expectedRevision: 0,
      );
      expect(first.memory.revision, 1);
      expect(first.memory.updatedBy, 'user:u-1');
      await expectLater(
        service.save(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: person,
          content: 'Stale.',
          expectedRevision: 0,
        ),
        throwsA(isA<SpaceMemoryConflictException>()),
      );
      expect(gateCalls.last, (spaceId: 'sp-1', userId: 'u-1', write: true));
    });

    test('refuses a text over the limit before anything is written', () async {
      await expectLater(
        service.save(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: person,
          content: 'x' * (SpaceMemoryLimits.maxContentChars + 1),
          expectedRevision: 0,
        ),
        throwsA(
          isA<SpaceMemoryRefusedException>().having(
            (e) => e.code,
            'code',
            SpaceMemoryRefusedException.tooLongKind,
          ),
        ),
      );
      expect(memories.saves, 0);
    });

    test('a space of another workspace is not found', () async {
      await expectLater(
        service.read(workspaceId: 'ws-1', spaceId: 'sp-other', actor: person),
        throwsA(isA<NotFoundException>()),
      );
      expect(gateCalls, isEmpty);
    });

    test(
      'the space gate decides, as the person, for reads and writes',
      () async {
        refuseGate = const NotFoundException('Space not found');
        await expectLater(
          service.read(workspaceId: 'ws-1', spaceId: 'sp-1', actor: person),
          throwsA(isA<NotFoundException>()),
        );
        await expectLater(
          service.editForRun(
            run(userId: 'u-2'),
            const SpaceMemoryAppend(text: 'More.'),
          ),
          throwsA(isA<NotFoundException>()),
        );
        expect(gateCalls, [
          (spaceId: 'sp-1', userId: 'u-1', write: false),
          (spaceId: 'sp-1', userId: 'u-2', write: true),
        ]);
        expect(memories.saves, 0);
      },
    );

    test('attaches only what the person may read', () async {
      final view = await service.attach(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        actor: person,
        kind: SpaceMemoryAttachmentKind.document,
        refId: 'd-private',
      );
      expect(view.attachments.single.title, 'Private plan');
      expect(view.memory.attachments.single.addedBy, 'user:u-1');
      await expectLater(
        service.attach(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: SpaceMemoryActor.person('u-2'),
          kind: SpaceMemoryAttachmentKind.document,
          refId: 'd-board',
        ),
        throwsA(isA<NotFoundException>()),
      );
      await expectLater(
        service.attach(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: person,
          kind: SpaceMemoryAttachmentKind.ticket,
          refId: 't-gone',
        ),
        throwsA(isA<NotFoundException>()),
      );
      await expectLater(
        service.attach(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: person,
          kind: SpaceMemoryAttachmentKind.ticket,
          refId: '  ',
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('each reader sees an attachment as they may', () async {
      await service.attach(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        actor: person,
        kind: SpaceMemoryAttachmentKind.document,
        refId: 'd-private',
      );
      final other = await service.read(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        actor: SpaceMemoryActor.person('u-2'),
      );
      expect(other.attachments.single.isReadable, isFalse);
      expect(other.attachments.single.title, isNull);
    });

    test('detaches a target whatever became of it', () async {
      await service.attach(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        actor: person,
        kind: SpaceMemoryAttachmentKind.ticket,
        refId: 't-1',
      );
      tickets.byId.clear();
      final view = await service.detach(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        actor: SpaceMemoryActor.person('u-2'),
        kind: SpaceMemoryAttachmentKind.ticket,
        refId: 't-1',
      );
      expect(view.memory.attachments, isEmpty);
    });
  });

  group('for a run', () {
    test('acts in the space of its own conversation, as its agent', () async {
      final view = await service.editForRun(
        run(),
        const SpaceMemoryReplace(
          content: 'Decided: REST.',
          expectedRevision: 0,
        ),
      );
      expect(view.memory.spaceId, 'sp-1');
      expect(view.memory.updatedBy, 'agent:c-1');
      expect(gateCalls.single, (spaceId: 'sp-1', userId: 'u-1', write: true));
      final attached = await service.attachForRun(
        run(),
        kind: SpaceMemoryAttachmentKind.ticket,
        refId: 't-1',
      );
      expect(attached.memory.attachments.single.addedBy, 'agent:c-1');
      final read = await service.readForRun(run());
      expect(read.memory.content, 'Decided: REST.');
      final detached = await service.detachForRun(
        run(),
        kind: SpaceMemoryAttachmentKind.ticket,
        refId: 't-1',
      );
      expect(detached.memory.attachments, isEmpty);
    });

    test('a run that acts for no person reads its space memory but never '
        'changes it', () async {
      await service.editForRun(run(), const SpaceMemoryAppend(text: 'Kept.'));
      final nobody = run(userId: null);
      expect((await service.readForRun(nobody)).memory.content, 'Kept.');
      Matcher refused() => throwsA(
        isA<SpaceMemoryRefusedException>().having(
          (e) => e.code,
          'code',
          SpaceMemoryRefusedException.requiresPersonKind,
        ),
      );
      await expectLater(
        service.editForRun(nobody, const SpaceMemoryAppend(text: 'Mine.')),
        refused(),
      );
      await expectLater(
        service.attachForRun(
          nobody,
          kind: SpaceMemoryAttachmentKind.ticket,
          refId: 't-1',
        ),
        refused(),
      );
      await expectLater(
        service.detachForRun(
          nobody,
          kind: SpaceMemoryAttachmentKind.ticket,
          refId: 't-1',
        ),
        refused(),
      );
      expect((await service.readForRun(run())).memory.content, 'Kept.');
    });

    test('appends after the text, with or without a revision', () async {
      await service.editForRun(run(), const SpaceMemoryAppend(text: 'First.'));
      final second = await service.editForRun(
        run(),
        const SpaceMemoryAppend(text: 'Second.', expectedRevision: 1),
      );
      expect(second.memory.content, 'First.\n\nSecond.');
      await expectLater(
        service.editForRun(
          run(),
          const SpaceMemoryAppend(text: 'Late.', expectedRevision: 1),
        ),
        throwsA(
          isA<SpaceMemoryConflictException>().having(
            (e) => e.currentRevision,
            'currentRevision',
            2,
          ),
        ),
      );
      await expectLater(
        service.editForRun(run(), const SpaceMemoryAppend(text: ' ')),
        throwsA(isA<ValidationException>()),
      );
    });

    test('an append without a revision goes on top of a racing save', () async {
      memories.beforeSave = () {
        memories.beforeSave = null;
        memories.put('sp-1', 'Raced.', 1);
      };
      final view = await service.editForRun(
        run(),
        const SpaceMemoryAppend(text: 'Mine.'),
      );
      expect(view.memory.content, 'Raced.\n\nMine.');
    });

    test(
      'the gate refuses an append before its revision is compared',
      () async {
        await service.editForRun(run(), const SpaceMemoryAppend(text: 'One.'));
        refuseGate = const NotFoundException('Space not found');
        await expectLater(
          service.editForRun(
            run(userId: 'u-2'),
            const SpaceMemoryAppend(text: 'Two.', expectedRevision: 0),
          ),
          throwsA(isA<NotFoundException>()),
        );
      },
    );

    test('an append that would pass the limit is refused', () async {
      await service.editForRun(
        run(),
        SpaceMemoryAppend(text: 'x' * (SpaceMemoryLimits.maxContentChars - 1)),
      );
      await expectLater(
        service.editForRun(run(), const SpaceMemoryAppend(text: 'More.')),
        throwsA(isA<SpaceMemoryRefusedException>()),
      );
    });

    test('a run with no conversation left is refused', () async {
      await expectLater(
        service.readForRun(
          const AgentCaller(
            workspaceId: 'ws-1',
            conversationId: 'c-gone',
            runId: 'run-1',
            requestedByUserId: 'u-1',
          ),
        ),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('the prompt section', () {
    test('is null for a space with no memory', () async {
      expect(
        await service.promptSectionFor(
          workspaceId: 'ws-1',
          conversationId: 'c-1',
          actingUserId: 'u-1',
        ),
        isNull,
      );
    });

    test(
      'shows each attachment only as the run\'s person may read it',
      () async {
        await service.save(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: person,
          content: 'We ship on Fridays.',
          expectedRevision: 0,
        );
        await service.attach(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          actor: person,
          kind: SpaceMemoryAttachmentKind.document,
          refId: 'd-private',
        );
        final mine = await service.promptSectionFor(
          workspaceId: 'ws-1',
          conversationId: 'c-1',
          actingUserId: 'u-1',
        );
        expect(mine, contains('We ship on Fridays.'));
        expect(mine, contains('Private plan'));
        for (final other in ['u-2', null]) {
          final section = await service.promptSectionFor(
            workspaceId: 'ws-1',
            conversationId: 'c-1',
            actingUserId: other,
          );
          expect(section, contains('We ship on Fridays.'));
          expect(section, isNot(contains('Private plan')));
          expect(section, isNot(contains('Secret.')));
          expect(section, contains('`d-private`: not readable'));
        }
      },
    );
  });
}

Document _doc(
  String id, {
  String title = 'Doc',
  String content = '',
  DocumentKind kind = DocumentKind.text,
  DateTime? deletedAt,
}) {
  final t = DateTime.utc(2026, 11, 1);
  return Document(
    id: id,
    workspaceId: 'ws-1',
    kind: kind,
    title: title,
    content: content,
    createdByType: 'user',
    createdById: 'u-1',
    updatedByType: 'user',
    updatedById: 'u-1',
    deletedAt: deletedAt,
    createdAt: t,
    updatedAt: t,
  );
}

class _Memories implements SpaceMemoryRepository {
  final Map<String, SpaceMemory> _bySpace = {};
  int saves = 0;
  void Function()? beforeSave;

  SpaceMemory _of(String spaceId) =>
      _bySpace[spaceId] ??
      SpaceMemory.empty(workspaceId: 'ws-1', spaceId: spaceId);

  void put(String spaceId, String content, int revision) {
    _bySpace[spaceId] = SpaceMemory(
      workspaceId: 'ws-1',
      spaceId: spaceId,
      content: content,
      revision: revision,
      updatedBy: 'user:u-9',
      updatedAt: DateTime.utc(2026),
      attachments: _of(spaceId).attachments,
    );
  }

  @override
  Future<SpaceMemory> get({
    required String workspaceId,
    required String spaceId,
  }) async => _of(spaceId);

  @override
  Stream<SpaceMemory> watch({
    required String workspaceId,
    required String spaceId,
  }) => Stream.value(_of(spaceId));

  @override
  Future<SpaceMemory> save({
    required String workspaceId,
    required String spaceId,
    required String content,
    required int expectedRevision,
    required String updatedBy,
    required DateTime updatedAt,
  }) async {
    beforeSave?.call();
    final current = _of(spaceId);
    if (current.revision != expectedRevision) {
      throw SpaceMemoryConflictException(currentRevision: current.revision);
    }
    saves++;
    return _bySpace[spaceId] = SpaceMemory(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: content,
      revision: expectedRevision + 1,
      updatedBy: updatedBy,
      updatedAt: updatedAt,
      attachments: current.attachments,
    );
  }

  @override
  Future<SpaceMemory> attach({
    required String workspaceId,
    required SpaceMemoryAttachment attachment,
    required int maxAttachments,
  }) async {
    final current = _of(attachment.spaceId);
    if (current.attachments.any(
      (a) => a.names(attachment.kind, attachment.refId),
    )) {
      return current;
    }
    return _bySpace[attachment.spaceId] = current.withAttachments([
      ...current.attachments,
      attachment,
    ]);
  }

  @override
  Future<SpaceMemory> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    final current = _of(spaceId);
    return _bySpace[spaceId] = current.withAttachments([
      for (final a in current.attachments)
        if (!a.names(kind, refId)) a,
    ]);
  }
}

class _Tickets implements TicketRepository {
  final Map<String, Ticket> byId = {};

  void add(Ticket ticket) => byId[ticket.id] = ticket;

  @override
  Future<Ticket?> getById(String workspaceId, String id) async => byId[id];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Documents implements DocumentRepository {
  final Map<String, Document> byId = {};

  void add(Document document) => byId[document.id] = document;

  @override
  Future<Document?> getById(
    String workspaceId,
    String id, {
    bool includeDeleted = false,
  }) async {
    final doc = byId[id];
    return doc == null || (doc.isDeleted && !includeDeleted) ? null : doc;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Tuples implements RebacRepository {
  final List<RebacTuple> tuples = [];

  void grant(String documentId, String relation, RebacSubject subject) =>
      tuples.add(
        RebacTuple(
          workspaceId: 'ws-1',
          object: RebacObject.document(documentId),
          relation: relation,
          subject: subject,
          createdAt: DateTime.utc(2026),
        ),
      );

  @override
  Future<List<RebacTuple>> tuplesForObject(
    String workspaceId,
    RebacObject object,
  ) async => [
    for (final t in tuples)
      if (t.workspaceId == workspaceId && t.object == object) t,
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Membership implements RebacMembershipLookup {
  _Membership(this.members);

  final Set<String> members;

  @override
  Future<WorkspaceRole?> workspaceRole(
    String workspaceId,
    RebacSubject principal,
  ) async =>
      workspaceId == 'ws-1' &&
          principal.type == 'user' &&
          members.contains(principal.id)
      ? WorkspaceRole.member
      : null;
}

class _Spaces implements MessagingRepository {
  _Spaces(this.workspaceOf);

  final Map<String, String> workspaceOf;

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async {
    final ws = workspaceOf[spaceId];
    return ws == null || ws != workspaceId
        ? null
        : Space(
            id: spaceId,
            name: spaceId,
            workspaceId: ws,
            createdAt: DateTime.utc(2026),
            updatedAt: DateTime.utc(2026),
          );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  _Conversations(this.spaceOf);

  final Map<String, String> spaceOf;

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async {
    final space = spaceOf[conversationId];
    return space == null
        ? null
        : Conversation(
            id: conversationId,
            workspaceId: workspaceId,
            spaceId: space,
            title: 'Chat',
            createdAt: DateTime.utc(2026),
            updatedAt: DateTime.utc(2026),
          );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
