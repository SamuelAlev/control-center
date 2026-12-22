import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_infra/cc_infra.dart'
    show
        SpaceMemoryAccess,
        SpaceMemoryAttachmentReaderService,
        SpaceMemoryService;
import 'package:cc_persistence/cc_persistence.dart';

import 'rebac_fixture.dart';
import 'seed_spaces.dart';
import 'test_database.dart';

/// A space memory over the real memory, space and conversation tables and
/// the server's ReBAC engine.
///
/// `ws-1` holds space `space-1` with conversation `conv-1`; `ws-2` holds
/// `space-9`. `u-1` and `u-2` are members of `ws-1`. Tickets `t-0` to `t-20`
/// and `t-99` are open to every member (`t-1` is "Fix login", in progress); document `d-private` is `u-1`'s alone and `d-shared` is
/// shared with the workspace; `d-gone` does not exist.
final class SpaceMemoryFixture {
  SpaceMemoryFixture._(this.global, this.dbs, this.rebac, this.service);

  /// Builds the fixture; [access] is the space gate the service asks.
  static Future<SpaceMemoryFixture> open({
    required SpaceMemoryAccess access,
  }) async {
    final global = createTestGlobalDatabase();
    final dbs = createTestWorkspaceDatabases(global: global);
    final rebac = await RebacFixture.open(
      members: _Members(),
      workspaceIds: const ['ws-1', 'ws-2'],
      global: global,
      dbs: dbs,
    );
    await seedConversation(dbs.of('ws-1'), 'conv-1', spaceId: 'space-1');
    await seedSpace(dbs.of('ws-2'), 'space-9');
    final ws1 = dbs.of('ws-1');
    for (final id in [for (var n = 0; n <= 20; n++) 't-$n', 't-99']) {
      await ws1.customStatement(
        'INSERT INTO tickets (id, workspace_id, title, status) '
        'VALUES (?, ?, ?, ?)',
        [
          id,
          'ws-1',
          id == 't-1' ? 'Fix login' : 'Ticket $id',
          id == 't-1' ? 'inProgress' : 'open',
        ],
      );
    }
    for (final (id, title) in [
      ('d-private', 'Private plan'),
      ('d-shared', 'Runbook'),
    ]) {
      await ws1.customStatement(
        'INSERT INTO documents (id, workspace_id, title, content, '
        'created_by_type, created_by_id, updated_by_type, updated_by_id) '
        "VALUES (?, ?, ?, ?, 'user', 'u-1', 'user', 'u-1')",
        [id, 'ws-1', title, '$title body.'],
      );
    }
    await rebac.tuples.writeTuple(
      RebacTuple(
        workspaceId: 'ws-1',
        object: RebacObject.document('d-private'),
        relation: 'owner',
        subject: RebacSubject.user('u-1'),
        createdAt: DateTime.utc(2026),
      ),
    );
    await rebac.openToWorkspace(
      'ws-1',
      RebacObject.document('d-shared'),
      'viewer',
    );
    final service = SpaceMemoryService(
      memories: DaoSpaceMemoryRepository(dbs),
      reader: SpaceMemoryAttachmentReaderService(
        tickets: DaoTicketRepository(dbs, global.workspaceRouteDao),
        documents: DaoDocumentRepository(dbs),
        rebac: rebac.engine,
        tuples: rebac.tuples,
      ),
      spaces: DaoMessagingRepository(dbs),
      conversations: DaoConversationRepository(dbs),
      access: access,
    );
    return SpaceMemoryFixture._(global, dbs, rebac, service);
  }

  /// The server-wide database.
  final GlobalDatabase global;

  /// The workspace databases.
  final WorkspaceDatabaseManager dbs;

  /// The tuple store and engine.
  final RebacFixture rebac;

  /// The service under test.
  final SpaceMemoryService service;

  /// Closes the databases.
  Future<void> close() async {
    await dbs.closeAll();
    await global.close();
  }
}

class _Members implements WorkspaceMembershipRepository {
  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async =>
      workspaceId == 'ws-1' && {'u-1', 'u-2'}.contains(userId)
      ? WorkspaceMember(
          id: 'm-$userId',
          workspaceId: workspaceId,
          userId: userId,
          role: WorkspaceRole.member,
          joinedAt: DateTime.utc(2026),
        )
      : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
