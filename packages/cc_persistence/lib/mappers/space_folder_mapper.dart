import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

/// Maps between [SpaceFolder] entities and their Drift rows.
class SpaceFolderMapper {
  /// Creates a [SpaceFolderMapper].
  const SpaceFolderMapper();

  /// Full companion writing every column.
  SpaceFoldersTableCompanion toCompanion(SpaceFolder folder) =>
      SpaceFoldersTableCompanion(
        id: Value(folder.id),
        workspaceId: Value(folder.workspaceId),
        name: Value(folder.name),
        iconKind: Value(folder.icon?.kind.name),
        iconValue: Value(folder.icon?.value),
        color: Value(folder.color.name),
        createdByUserId: Value(folder.createdByUserId),
        createdAt: Value(folder.createdAt),
        updatedAt: Value(folder.updatedAt),
      );

  /// The columns a restyle writes: name, appearance and the change time.
  SpaceFoldersTableCompanion toStyleCompanion(SpaceFolder folder) =>
      SpaceFoldersTableCompanion(
        name: Value(folder.name),
        iconKind: Value(folder.icon?.kind.name),
        iconValue: Value(folder.icon?.value),
        color: Value(folder.color.name),
        updatedAt: Value(folder.updatedAt),
      );

  /// Builds a [SpaceFolder] from a row. A stored icon no client could draw
  /// reads as no icon.
  SpaceFolder fromRow(SpaceFoldersTableData row) => SpaceFolder(
    id: row.id,
    workspaceId: row.workspaceId,
    name: row.name,
    icon: SpaceFolderIcon.tryParse(row.iconKind, row.iconValue),
    color: SpaceFolderColor.tryParse(row.color) ?? SpaceFolderColor.neutral,
    createdByUserId: row.createdByUserId,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
