import 'package:drift/drift.dart';

/// Workspace-scoped Zanzibar-inspired ReBAC relationship tuples.
///
/// Unified authorization graph backing documents, spaces, conversations,
/// repositories, teams, tickets, projects, memory domains, agents, MCP servers,
/// meetings, and calendar accounts.
///
/// `uniqueKeys` indexes `(objectType, objectId, relation, subjectType,
/// subjectId, subjectRelation)` so object-centric lookups are fast without a
/// duplicate prefix index; `idx_rebac_subject` accelerates subject-centric
/// lookups and cascade cleanup.
@TableIndex(
  name: 'idx_rebac_subject',
  columns: {#subjectType, #subjectId, #subjectRelation, #objectType},
)
class RebacTuplesTable extends Table {
  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// Resource namespace (e.g. `'document'`, `'space'`, `'repo'`, `'team'`).
  TextColumn get objectType => text()();

  /// Resource identifier.
  TextColumn get objectId => text()();

  /// Direct or structural relation name (`owner`, `editor`, `viewer`,
  /// `participant`, `write`, `read`, `leader`, `member`, `parent`, `space`, …).
  TextColumn get relation => text()();

  /// Subject namespace (`user`, `agent`, `team`, `workspace`, `agent_role`,
  /// `document`, `space`, `project`).
  TextColumn get subjectType => text()();

  /// Subject identifier.
  TextColumn get subjectId => text()();

  /// Userset relation (`'member'`, `'admin'`, `'leader'`), or `''` for direct
  /// subjects so SQLite `UNIQUE` deduplicates deterministically.
  TextColumn get subjectRelation => text().withDefault(const Constant(''))();

  /// Principal string that granted this tuple, if recorded.
  TextColumn get grantedBy => text().nullable()();

  /// Creation timestamp.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'rebac_tuples';

  @override
  List<Set<Column>> get uniqueKeys => [
    {
      objectType,
      objectId,
      relation,
      subjectType,
      subjectId,
      subjectRelation,
    },
  ];
}
