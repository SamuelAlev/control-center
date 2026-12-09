import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/repositories/dao_rebac_repository.dart';
import 'package:cc_persistence/repositories/dao_space_folder_repository.dart';

/// Seeds the demo visitor's sidebar folders: each is private to [userId], and
/// each filed space carries its `folder` relation, as `SpaceFolderService`
/// writes them. [folders] maps an id stem to the folder's name and the names
/// of the spaces filed in it.
Future<void> seedDemoSpaceFolders(
  WorkspaceDatabaseManager dbs, {
  required String workspaceId,
  required String userId,
  required DateTime now,
  required Map<String, (String, List<String>)> folders,
  required Map<String, String> spaceIdsByName,
}) async {
  final folderRepository = DaoSpaceFolderRepository(dbs);
  final tuples = DaoRebacRepository(dbs);
  for (final MapEntry(key: stem, value: (name, members)) in folders.entries) {
    final folderId = 'demo-$stem-$workspaceId';
    await folderRepository.insert(
      SpaceFolder(
        id: folderId,
        workspaceId: workspaceId,
        name: name,
        createdByUserId: userId,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await tuples.writeTuple(
      RebacTuple(
        workspaceId: workspaceId,
        object: RebacObject.spaceFolder(folderId),
        relation: 'owner',
        subject: RebacSubject.user(userId),
        createdAt: now,
      ),
    );
    for (final member in members) {
      await tuples.writeTuple(
        RebacTuple(
          workspaceId: workspaceId,
          object: RebacObject.space(spaceIdsByName[member]!),
          relation: 'folder',
          subject: RebacSubject.spaceFolder(folderId),
          createdAt: now,
        ),
      );
    }
  }
}
