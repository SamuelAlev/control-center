import 'package:cc_domain/cc_domain.dart' show AuthException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/ports/secret_store_port.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/mcp/domain/entities/mcp_server_definition.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_mcp_client/cc_mcp_client.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/catalog/workspace_mcp_server_ops.dart';
import 'package:cc_server_core/src/mcp_servers/mcp_server_run_access.dart';
import 'package:cc_server_core/src/mcp_servers/mcp_server_secrets.dart';
import 'package:cc_server_core/src/mcp_servers/workspace_mcp_servers.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

/// A configured MCP server is used on someone's behalf, so `call` decides
/// which servers a run gets and who may sign in to one; `caller` is not a
/// listing filter only.
void main() {
  const ws = 'ws1';

  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoRebacRepository tuples;
  late DaoWorkspaceMcpServerRepository servers;
  late RebacEngine rebac;
  late McpServerRunAccess access;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, ws);
    tuples = DaoRebacRepository(dbs);
    servers = DaoWorkspaceMcpServerRepository(dbs);
    final members = DaoWorkspaceMembershipRepository(dbs);
    for (final (userId, role) in [
      ('ada', WorkspaceRole.admin),
      ('mia', WorkspaceRole.member),
      ('ben', WorkspaceRole.member),
    ]) {
      await members.upsert(
        WorkspaceMember(
          id: 'm-$userId',
          workspaceId: ws,
          userId: userId,
          role: role,
          joinedAt: DateTime.utc(2026),
        ),
      );
    }
    rebac = RebacEngine(
      repository: tuples,
      membership: ServerRebacMembershipLookup(members: members),
    );
    access = McpServerRunAccess(servers: servers, rebac: rebac, tuples: tuples);

    // Saved through the repository, so each gets the grants a new server
    // gets: a workspace server is its admins' and every member may call it;
    // a member's own is theirs alone.
    Future<void> add(String id, {String? userId}) => servers.save(
      McpServerDefinition(
        id: id,
        workspaceId: ws,
        userId: userId,
        name: id,
        transport: McpServerTransport.http,
        url: 'https://$id.example.com/mcp',
        enabled: false,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    );
    await add('open');
    await add('restricted');
    await add('mias', userId: 'mia');
    await add('bens', userId: 'ben');
    // Only mia may call `restricted`; its owner stays the workspace admins.
    await tuples.replaceRelation(
      ws,
      RebacObject.mcpServer('restricted'),
      'caller',
      RebacSubject.user('mia'),
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  group('the servers a run gets', () {
    test('a run a member started gets the servers that member may call, and '
        'their own only', () async {
      expect(
        await access.forRun(
          workspaceId: ws,
          requestedByUserId: 'mia',
          personalUserId: 'mia',
        ),
        const McpServerGrant(
          workspace: {'open', 'restricted'},
          personal: {'mias'},
        ),
      );
      expect(
        await access.forRun(
          workspaceId: ws,
          requestedByUserId: 'ben',
          personalUserId: 'ben',
        ),
        const McpServerGrant(workspace: {'open'}, personal: {'bens'}),
      );
    });

    test('a run nobody started gets only the servers open to every '
        'member', () async {
      expect(
        await access.forRun(
          workspaceId: ws,
          requestedByUserId: null,
          personalUserId: null,
        ),
        const McpServerGrant(workspace: {'open'}, personal: {}),
      );
    });

    test('a member\'s own server never goes to a run another member '
        'started', () async {
      final grant = await access.forRun(
        workspaceId: ws,
        requestedByUserId: 'ben',
        personalUserId: 'mia',
      );
      expect(grant.personal, isEmpty);
    });

    test('a server whose call grant is taken away leaves the next '
        'run', () async {
      await tuples.replaceRelation(
        ws,
        RebacObject.mcpServer('open'),
        'caller',
        null,
      );
      expect(
        (await access.forRun(
          workspaceId: ws,
          requestedByUserId: 'ben',
          personalUserId: null,
        )).workspace,
        isEmpty,
      );
      expect(
        (await access.forRun(
          workspaceId: ws,
          requestedByUserId: null,
          personalUserId: null,
        )).workspace,
        isEmpty,
      );
    });

    test('a workspace with no servers grants none', () async {
      for (final id in ['open', 'restricted', 'mias', 'bens']) {
        await servers.delete(ws, id);
      }
      expect(
        await access.forRun(
          workspaceId: ws,
          requestedByUserId: 'mia',
          personalUserId: 'mia',
        ),
        McpServerGrant.none,
      );
    });
  });

  group('signing in to a server', () {
    late WorkspaceMcpServers workspaceServers;
    late Map<String, RepoOp> ops;

    setUp(() {
      workspaceServers = WorkspaceMcpServers(
        repository: servers,
        secrets: McpServerSecrets(InMemorySecretStore()),
        registry: McpToolRegistry(const []),
        serverOwnerUserId: null,
        clientFactory: (workspaceId, userId, publishTools, tokenStore) =>
            McpClientService(
              publishTools: publishTools,
              tokenStore: tokenStore,
            ),
      );
      addTearDown(workspaceServers.shutdown);
      ops = {
        for (final op in buildConfiguredMcpServerOps(
          workspaceServers: workspaceServers,
          pairingServerUrl: 'https://cc.example.com',
          rebac: rebac,
        ))
          op.name: op,
      };
    });

    Future<Object?> authorize(String userId, String scope, String id) =>
        ops['mcpServers.authorize']!.handler(
          RepoOpContext(
            args: {'workspace_id': ws, 'scope': scope, 'id': id},
            workspaceId: ws,
            deviceId: 'dev-$userId',
            userId: userId,
            role: userId == 'ada' ? WorkspaceRole.admin : WorkspaceRole.member,
          ),
        );

    Matcher refused(String message) => throwsA(
      isA<AuthException>().having((e) => e.message, 'message', message),
    );

    // These servers are disabled, so a permitted sign-in reaches the service
    // and stops there: the server takes no browser sign-in.
    const noSignIn = 'This server takes no browser sign-in.';
    const noCall = 'Permission denied to use this MCP server.';

    test('a workspace admin who may call the server reaches the '
        'sign-in', () async {
      await expectLater(
        authorize('ada', 'workspace', 'open'),
        refused(noSignIn),
      );
    });

    test('a workspace admin who may not call the server is refused before '
        'any sign-in begins', () async {
      await tuples.replaceRelation(
        ws,
        RebacObject.mcpServer('restricted'),
        'owner',
        RebacSubject.user('mia'),
      );
      await expectLater(
        authorize('ada', 'workspace', 'restricted'),
        refused(noCall),
      );
    });

    test('a list names the redirect URL a pre-registered OAuth client has '
        'to allow, before any server exists too', () async {
      Future<Object?> list(String userId) => ops['mcpServers.list']!.handler(
        RepoOpContext(
          args: const {'workspace_id': ws, 'scope': 'personal'},
          workspaceId: ws,
          deviceId: 'dev-$userId',
          userId: userId,
          role: userId == 'ada' ? WorkspaceRole.admin : WorkspaceRole.member,
        ),
      );
      const redirect = 'https://cc.example.com/oauth/mcp/callback';
      final none = await list('ada') as Map;
      expect(none['servers'], isEmpty);
      expect(none['oauth_redirect_uri'], redirect);
      final some = await list('mia') as Map;
      expect(some['servers'], hasLength(1));
      expect(some['oauth_redirect_uri'], redirect);
    });

    test('a member signs in to their own server only', () async {
      await expectLater(
        authorize('mia', 'personal', 'mias'),
        refused(noSignIn),
      );
      await expectLater(authorize('ben', 'personal', 'mias'), refused(noCall));
    });
  });
}
