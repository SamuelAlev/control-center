import 'package:cc_persistence/database/tables/agents.dart';
import 'package:drift/drift.dart';

/// Drift table for teams — named groups of agents and/or teammates.
///
/// Team memberships (`leader` / `member`) live in `rebac_tuples` under
/// `object_type = 'team'`.
@TableIndex(name: 'idx_teams_leader', columns: {#leaderId})
class TeamsTable extends Table {
  /// Unique team identifier.
  TextColumn get id => text()();

  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// Team display name.
  TextColumn get name => text()();

  /// Optional team description.
  TextColumn get description => text().nullable()();

  /// Agent id of the team's leader (coordinator), or null when leaderless.
  /// `SET NULL`: deleting the leader agent leaves the team leaderless.
  TextColumn get leaderId => text().nullable().references(
    AgentsTable,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Optional free-form operating instructions for the leader briefing.
  TextColumn get instructions => text().nullable()();

  /// When this team was created.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'teams';

  @override
  Set<Column> get primaryKey => {id};
}
