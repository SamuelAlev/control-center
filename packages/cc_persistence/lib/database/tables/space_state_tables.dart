import 'package:cc_persistence/database/tables/checks/column_checks.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
import 'package:drift/drift.dart';

/// The take-over standing on a space: a person holds its worktree and no
/// agent run is dispatched into it until they hand it back.
///
/// One row per space at most (the key is the space), so claiming a take-over
/// is one conditional insert. The row is the dispatch gate and lives until it
/// is handed back; it goes with its space.
class SpaceTakeoversTable extends Table {
  @override
  String get tableName => 'space_takeovers';

  /// The space taken over.
  TextColumn get spaceId =>
      text().references(SpacesTable, #id, onDelete: KeyAction.cascade)();

  /// Who holds it. No foreign key: users live in the global database.
  TextColumn get userId => text()();

  /// The holder's name as shown when it started.
  TextColumn get displayName => text()();

  /// When it started.
  DateTimeColumn get since => dateTime()();

  /// Run ids paused at a turn boundary, as a JSON array; resumed on hand-back.
  TextColumn get pausedRunIds => text()
      // ignore: recursive_getters
      .check(isJsonArray(pausedRunIds))
      .withDefault(const Constant('[]'))();

  /// Run ids stopped because they had no safe turn boundary, as a JSON array.
  TextColumn get stoppedRunIds => text()
      // ignore: recursive_getters
      .check(isJsonArray(stoppedRunIds))
      .withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {spaceId};
}

/// The model a space's checker runs on: a read-only run with fresh history,
/// under the handle `checker`, that reviews every finished `main` run there.
/// A setting, kept until someone changes it; it goes with its space.
class SpaceCheckersTable extends Table {
  @override
  String get tableName => 'space_checkers';

  /// The space.
  TextColumn get spaceId =>
      text().references(SpacesTable, #id, onDelete: KeyAction.cascade)();

  /// The lane the checker runs on.
  TextColumn get adapterId => text()();

  /// The model the checker runs on, as [adapterId] names it.
  TextColumn get modelId => text()();

  /// The checker model's effort; null for its default.
  TextColumn get effort => text().nullable()();

  /// When it was named.
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {spaceId};

  @override
  List<String> get customConstraints => [
    "CHECK (adapter_id <> '' AND model_id <> '')",
  ];
}
