import 'package:cc_persistence/database/tables/checks/stored_values_spaces.dart';
import 'package:drift/drift.dart';

/// A workspace's sidebar folders: named groups of spaces.
///
/// The row holds what the folder looks like. Which spaces it holds and who
/// may see it are `rebac_tuples`: each filed space carries a `folder` tuple
/// naming the folder, and the folder's own tuples are its grants. Deleting a
/// folder removes both (`SpaceFolderDao.deleteFolder`, backed by the
/// `rebac_space_folder_ad` trigger) and never a space.
class SpaceFoldersTable extends Table {
  /// Unique folder id (UUID v4).
  TextColumn get id => text()();

  /// Workspace scope.
  TextColumn get workspaceId => text()();

  /// Display name.
  TextColumn get name => text()();

  /// What [iconValue] names (a `SpaceFolderIconKind`), or null for the plain
  /// folder icon.
  TextColumn get iconKind => text()
      // ignore: recursive_getters
      .check(iconKind.isIn(SpacesStoredValues.spaceFolderIconKind))
      .nullable()();

  /// A glyph key, an emoji or a monogram; null exactly when [iconKind] is.
  TextColumn get iconValue => text().nullable()();

  /// Hue of the folder: a `SpaceFolderColor`, a preset's name or `#rrggbb`.
  TextColumn get color => text()
      .check(
        // ignore: recursive_getters
        color.isIn(SpacesStoredValues.spaceFolderColor) |
            CustomExpression<bool>(
              "color GLOB '${SpacesStoredValues.spaceFolderCustomColorGlob}'",
            ),
      )
      .withDefault(const Constant('neutral'))();

  /// The person who created the folder. A user of the global database, so it
  /// carries no key.
  TextColumn get createdByUserId => text()();

  /// Creation timestamp.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Last change to the name or appearance.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'space_folders';

  @override
  Set<Column> get primaryKey => {id};
}
