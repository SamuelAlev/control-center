part of 'workspace_database.dart';

/// The upgrade step that moves the per-feature permission tables and
/// visibility columns of a file from before schema 44 into `rebac_tuples`,
/// run by [WorkspaceDatabase.prepareForConverge].
extension _RebacUpgrade on WorkspaceDatabase {
  /// Migrates legacy per-feature permission tables and visibility columns into
  /// `rebac_tuples` before `SchemaConverger` drops them. Idempotent so both
  /// upgrades and imports from pre-v44 files preserve every grant/membership.
  Future<void> _migratePermissionsToRebac() async {
    await customStatement('''
      CREATE TABLE IF NOT EXISTS rebac_tuples (
        workspace_id TEXT NOT NULL,
        object_type TEXT NOT NULL,
        object_id TEXT NOT NULL,
        relation TEXT NOT NULL,
        subject_type TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        subject_relation TEXT NOT NULL DEFAULT '',
        granted_by TEXT NULL,
        created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
        UNIQUE (object_type, object_id, relation, subject_type, subject_id, subject_relation)
      )
    ''');

    // Whether this file predates the tuples (schema 44). The defaults below
    // that are written where "no tuple exists" are for such a file only: on a
    // file that already lives on tuples, no tuple is an answer somebody gave
    // (a revoked grant, an owner who left), and writing the default back
    // would reopen what they closed on every later upgrade or import.
    final fileVersion = (await customSelect(
      'PRAGMA user_version',
    ).getSingle()).read<int>('user_version');
    final predatesTuples = fileVersion < 44;

    if (await _hasSchemaObject('workspace_member_repo_grants')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'repo', repo_id, level, 'user', user_id, '', updated_at "
        'FROM workspace_member_repo_grants',
        [workspaceId],
      );
    }

    final hasSpaceParticipants = await _hasSchemaObject('space_participants');
    if (hasSpaceParticipants) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'space', space_id, "
        "CASE WHEN role IN ('owner', 'viewer', 'editor') THEN role ELSE 'participant' END, "
        "participant_type, principal_id, '', joined_at "
        'FROM space_participants '
        // A seat nobody cleaned up when its member left gave nothing then
        // and must not become access if that person is invited again.
        "WHERE participant_type <> 'user' "
        '${await _hasSchemaObject('workspace_members') ? 'OR principal_id IN (SELECT user_id FROM workspace_members)' : ''}',
        [workspaceId],
      );
      // The person who opened a space was its first human participant; they
      // own it, so it has someone besides an admin who may share or delete
      // it.
      await customStatement(
        "UPDATE OR IGNORE rebac_tuples SET relation = 'owner' "
        "WHERE object_type = 'space' AND relation = 'participant' "
        "AND subject_type = 'user' AND subject_relation = '' "
        'AND subject_id = (SELECT sp.principal_id FROM space_participants sp '
        'WHERE sp.space_id = rebac_tuples.object_id '
        "AND sp.participant_type = 'user' "
        'ORDER BY sp.joined_at, sp.rowid LIMIT 1) '
        'AND NOT EXISTS (SELECT 1 FROM rebac_tuples o '
        "WHERE o.object_type = 'space' "
        'AND o.object_id = rebac_tuples.object_id '
        "AND o.relation = 'owner')",
      );
    }

    if (predatesTuples && await _hasSchemaObject('spaces')) {
      // Every space of a file from before tuples was open to every member.
      const notExistsCondition =
          "r.object_type = 'space' AND r.object_id = spaces.id AND r.subject_type = 'workspace'";
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'space', id, 'editor', 'workspace', ?, 'member', created_at "
        'FROM spaces '
        'WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE $notExistsCondition)',
        [workspaceId, workspaceId],
      );
    }

    if (await _hasSchemaObject('conversations')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'conversation', id, 'space', 'space', space_id, '', created_at "
        'FROM conversations',
        [workspaceId],
      );
    }

    if (await _hasSchemaObject('ticket_collaborators')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'ticket', ticket_id, role, collaborator_type, principal_id, '', joined_at "
        'FROM ticket_collaborators',
        [workspaceId],
      );
    }

    if (predatesTuples && await _hasSchemaObject('mcp_servers')) {
      if (await _hasColumn('mcp_servers', 'user_id')) {
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'owner', 'workspace', ?, 'admin', created_at "
          "FROM mcp_servers WHERE user_id = '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id)",
          [workspaceId, workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'caller', 'workspace', ?, 'member', created_at "
          "FROM mcp_servers WHERE user_id = '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id AND r.relation = 'caller')",
          [workspaceId, workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'owner', 'user', user_id, '', created_at "
          "FROM mcp_servers WHERE user_id <> '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id)",
          [workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'caller', 'user', user_id, '', created_at "
          "FROM mcp_servers WHERE user_id <> '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id AND r.relation = 'caller')",
          [workspaceId],
        );
      } else {
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'owner', 'workspace', ?, 'admin', created_at "
          'FROM mcp_servers '
          "WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id)",
          [workspaceId, workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'caller', 'workspace', ?, 'member', created_at "
          'FROM mcp_servers '
          "WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id AND r.relation = 'caller')",
          [workspaceId, workspaceId],
        );
      }
    }

    if (predatesTuples && await _hasSchemaObject('meetings')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'meeting', id, 'editor', 'workspace', ?, 'member', created_at "
        'FROM meetings '
        "WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'meeting' AND r.object_id = meetings.id)",
        [workspaceId, workspaceId],
      );
    }

    if (predatesTuples && await _hasSchemaObject('calendar_accounts')) {
      // An account connected before accounts had owners is the workspace's:
      // its admins manage it (nobody else could disconnect it otherwise).
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'calendar_account', id, 'owner', 'workspace', ?, 'admin', created_at "
        "FROM calendar_accounts WHERE user_id = '' "
        "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'calendar_account' AND r.object_id = calendar_accounts.id)",
        [workspaceId, workspaceId],
      );
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'calendar_account', id, 'owner', 'user', user_id, '', created_at "
        "FROM calendar_accounts WHERE user_id <> '' "
        "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'calendar_account' AND r.object_id = calendar_accounts.id)",
        [workspaceId],
      );
    }

    const entityTables = [
      ('repo', 'repos'),
      ('space', 'spaces'),
      ('space_folder', 'space_folders'),
      ('conversation', 'conversations'),
      ('ticket', 'tickets'),
      ('project', 'projects'),
      ('mcp_server', 'mcp_servers'),
      ('meeting', 'meetings'),
      ('calendar_account', 'calendar_accounts'),
      ('document', 'documents'),
    ];
    for (final (objectType, tableName) in entityTables) {
      if (await _hasSchemaObject(tableName)) {
        await customStatement(
          'DELETE FROM rebac_tuples '
          'WHERE object_type = ? '
          'AND NOT EXISTS (SELECT 1 FROM $tableName t WHERE t.id = rebac_tuples.object_id)',
          [objectType],
        );
      }
    }
  }
}
