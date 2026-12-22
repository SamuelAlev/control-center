import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AuthException;
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart'
    show CallResult, McpTool;
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_infra/cc_infra.dart' show SpaceMemoryActor;
import 'package:cc_mcp/cc_mcp.dart' show McpScopedTool;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/runtime/server_space_memory_wiring.dart';
import 'package:test/test.dart';

import '../helpers/space_memory_fixture.dart';

/// The space memory as the runtime wires it: the gates the service and
/// `can_edit` ask, and the four run tools over the real service. A run acts
/// in its own conversation's space as its person, so a person who may not
/// post there cannot change it through a run either.
void main() {
  late SpaceMemoryFixture fixture;
  late ServerSpaceMemory wiring;
  late McpToolRegistry registry;
  late Set<String> unreadable;
  late Set<String> readOnly;

  setUp(() async {
    unreadable = {};
    readOnly = {};
    // The fixture's own service is not under test here: only its databases
    // and ReBAC are reused, under the wiring's service.
    fixture = await SpaceMemoryFixture.open(
      access:
          ({
            required workspaceId,
            required spaceId,
            required userId,
            required write,
          }) async {},
    );
    wiring = ServerSpaceMemory.build(
      dbs: fixture.dbs,
      tickets: DaoTicketRepository(
        fixture.dbs,
        fixture.global.workspaceRouteDao,
      ),
      documents: DaoDocumentRepository(fixture.dbs),
      rebac: fixture.rebac.engine,
      tuples: fixture.rebac.tuples,
      spaces: DaoMessagingRepository(fixture.dbs),
      conversations: DaoConversationRepository(fixture.dbs),
      requireSpaceRead: (workspaceId, userId, spaceId) async {
        if (unreadable.contains(userId)) {
          throw const AuthException('no access');
        }
      },
      requireSpacePost: (workspaceId, userId, spaceId) async {
        if (readOnly.contains(userId)) {
          throw const AuthException('Permission denied for this space');
        }
      },
    );
    registry = McpToolRegistry(const []);
    wiring.registerTools(registry);
  });

  tearDown(() => fixture.close());

  McpTool? tool(String name) => registry.lookup(name, view: McpToolView.shared);

  McpCallScope runFor(String? person) => McpCallScope(
    workspaceId: 'ws-1',
    conversationId: 'conv-1',
    runRole: RunRole.agent,
    runLogId: 'run-1',
    attested: true,
    actingUserId: person,
  );

  Future<CallResult> callTool(
    String name,
    Map<String, dynamic> args, {
    String? person = 'u-1',
  }) => (tool(name)! as McpScopedTool).callForRun({
    'workspace_id': 'ws-1',
    ...args,
  }, runFor(person));

  Map<String, dynamic> body(CallResult result) {
    expect(result.isError, isFalse, reason: result.content.first.text);
    return jsonDecode(result.content.first.text) as Map<String, dynamic>;
  }

  test('registers the four tools', () {
    expect(
      [
        'read_space_memory',
        'update_space_memory',
        'attach_to_space_memory',
        'detach_from_space_memory',
      ].map(tool),
      everyElement(isNotNull),
    );
  });

  group('gates', () {
    test('can_edit follows the read and post gates', () async {
      expect(await wiring.canEdit('ws-1', 'u-1', 'space-1'), isTrue);
      readOnly.add('u-2');
      expect(await wiring.canEdit('ws-1', 'u-2', 'space-1'), isFalse);
      unreadable.add('u-3');
      expect(await wiring.canEdit('ws-1', 'u-3', 'space-1'), isFalse);
    });

    test('a reader reads, and cannot save', () async {
      readOnly.add('u-2');
      final reader = SpaceMemoryActor.person('u-2');
      final view = await wiring.service.read(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        actor: reader,
      );
      expect(view.memory.revision, 0);
      await expectLater(
        wiring.service.save(
          workspaceId: 'ws-1',
          spaceId: 'space-1',
          actor: reader,
          content: 'x',
          expectedRevision: 0,
        ),
        throwsA(isA<AuthException>()),
      );
    });

    test('someone without the read gate reads nothing', () async {
      unreadable.add('u-2');
      await expectLater(
        wiring.service.read(
          workspaceId: 'ws-1',
          spaceId: 'space-1',
          actor: SpaceMemoryActor.person('u-2'),
        ),
        throwsA(isA<AuthException>()),
      );
    });
  });

  group('run tools', () {
    test('a run of a person who may post changes the memory', () async {
      body(
        await callTool('update_space_memory', {
          'mode': 'append',
          'text': 'Deploys need a second reviewer.',
        }),
      );
      body(
        await callTool('attach_to_space_memory', {
          'kind': 'ticket',
          'id': 't-1',
        }),
      );
      final read = body(await callTool('read_space_memory', {}));
      expect(read['space_id'], 'space-1');
      expect(read['revision'], 1);
      expect(read['updated_by'], 'agent:conv-1');
      expect(read['text'], contains('Deploys need a second reviewer.'));
      expect(read['text'], startsWith('<wake-data id='));
      final attachment = (read['attachments'] as List).single as Map;
      expect(attachment['id'], 't-1');
      expect(attachment['availability'], 'readable');

      // What the person's op reads is what the run wrote.
      final view = await wiring.service.read(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        actor: SpaceMemoryActor.person('u-1'),
      );
      expect(view.memory.content, contains('second reviewer'));
      expect(view.attachments.single.attachment.refId, 't-1');

      body(
        await callTool('detach_from_space_memory', {
          'kind': 'ticket',
          'id': 't-1',
        }),
      );
      final after = body(await callTool('read_space_memory', {}));
      expect(after['attachments'], isEmpty);
    });

    test('a run of a person who may not post is refused', () async {
      readOnly.add('u-2');
      final read = await callTool('read_space_memory', {}, person: 'u-2');
      expect(read.isError, isFalse);
      for (final (name, args) in [
        ('update_space_memory', {'mode': 'append', 'text': 'x'}),
        ('attach_to_space_memory', {'kind': 'ticket', 'id': 't-1'}),
        ('detach_from_space_memory', {'kind': 'ticket', 'id': 't-1'}),
      ]) {
        final refused = await callTool(name, args, person: 'u-2');
        expect(refused.isError, isTrue, reason: name);
      }
      final view = await wiring.service.read(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        actor: SpaceMemoryActor.person('u-1'),
      );
      expect(view.memory.revision, 0);
      expect(view.attachments, isEmpty);
    });

    test('a stale replace is refused with the current revision', () async {
      body(
        await callTool('update_space_memory', {'mode': 'append', 'text': 'A'}),
      );
      final stale = await callTool('update_space_memory', {
        'mode': 'replace',
        'text': 'B',
        'expected_revision': 0,
      });
      expect(stale.isError, isTrue);
      expect(stale.content.first.text, startsWith('space_memory_conflict: '));
      expect(stale.content.first.text, contains('revision 1'));
    });

    test('a run shows an attachment only as its person may read it', () async {
      await wiring.service.attach(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        actor: SpaceMemoryActor.person('u-1'),
        kind: SpaceMemoryAttachmentKind.document,
        refId: 'd-private',
      );
      for (final person in ['u-2', null]) {
        final read = body(
          await callTool('read_space_memory', {}, person: person),
        );
        final attachment = (read['attachments'] as List).single as Map;
        expect(attachment['availability'], 'not_readable');
        expect(attachment['title'], isNull);
        expect(jsonEncode(read), isNot(contains('Private plan')));
      }
    });
  });
}
