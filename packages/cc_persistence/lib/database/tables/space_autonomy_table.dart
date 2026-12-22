import 'package:cc_persistence/database/tables/checks/stored_values_spaces.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
import 'package:drift/drift.dart';

/// Graduated per-space agent autonomy (PRD 16 §12): how freely the agents
/// of a space act is a first-class, adjustable control — `proposeOnly` /
/// `actWithApproval` / `actFreely` — enforced at the harness's fail-closed
/// approval gate.
///
/// One dial per space: `space_id` is unique and the write is one
/// `INSERT … ON CONFLICT` on it.
class SpaceAutonomyTable extends Table {
  /// Id.
  TextColumn get id => text()();

  /// Workspace id (isolation invariant).
  TextColumn get workspaceId => text()();

  /// The space this dial applies to.
  TextColumn get spaceId =>
      text().references(SpacesTable, #id, onDelete: KeyAction.cascade)();

  /// `proposeOnly` | `actWithApproval` | `actFreely` (`AutonomyLevel.wire`).
  TextColumn get autonomyLevel => text().check(
    // ignore: recursive_getters
    autonomyLevel.isIn(SpacesStoredValues.autonomyLevel),
  )();

  /// Last change time.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'space_autonomy';

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {spaceId},
  ];
}
