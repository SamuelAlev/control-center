import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_remote/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Live preferences for the signed-in user; never bound to one workspace.
final ownServerPrefsProvider = StreamProvider<Map<String, String>>((
  ref,
) async* {
  // Unlike a screen's empty placeholder stream, writes need a first snapshot
  // even if they were requested before the RPC connection appeared.
  final client = await ref.watch(rpcClientProvider.future);
  yield* RemoteIdentityRepository(client).watchOwnPrefs();
});

/// The workspace folders this person can see, as the server lists them.
final spaceFolderViewsProvider = StreamProvider.autoDispose
    .family<List<SpaceFolderView>, String>((ref, workspaceId) async* {
      final client = await ref.watch(rpcClientProvider.future);
      yield* RpcSpaceFolderRepository(client).watch(workspaceId);
    });

/// Folders of [workspaceId] in this person's order (pinned first, then the
/// order they arranged on any device), independent of the active workspace.
final spaceFoldersProvider = Provider.autoDispose
    .family<List<SpaceFolderView>, String>((ref, workspaceId) {
      final views =
          ref.watch(spaceFolderViewsProvider(workspaceId)).value ??
          const <SpaceFolderView>[];
      final arrangement = SpaceSidebarArrangement.decode(
        ref.watch(
          ownServerPrefsProvider.select(
            (prefs) =>
                prefs.value?[SpaceSidebarArrangement.preferenceKey(
                  workspaceId,
                )],
          ),
        ),
      );
      final byId = {for (final view in views) view.folder.id: view};
      return List.unmodifiable([
        for (final id in arrangement.orderFolders(byId.keys)) byId[id]!,
      ]);
    });

/// Whether the folder list of [workspaceId] can be drawn: both the server's
/// folders and the person's arrangement have arrived. A failed folder stream
/// is an error here even when an older list is still held, so it is never
/// shown as current.
final spaceFoldersReadyProvider = Provider.autoDispose
    .family<AsyncValue<void>, String>((ref, workspaceId) {
      final prefs = ref.watch(ownServerPrefsProvider);
      final folders = ref.watch(spaceFolderViewsProvider(workspaceId));
      if (folders.hasError) {
        return AsyncError(folders.error!, folders.stackTrace!);
      }
      if (prefs.hasError) return AsyncError(prefs.error!, prefs.stackTrace!);
      if (!folders.hasValue || !prefs.hasValue) return const AsyncLoading();
      return const AsyncData(null);
    });

/// Folder changes for one workspace; the server decides each against the
/// person's grants and refuses with a `data.kind`.
final spaceFolderActionsProvider = Provider.family<SpaceFolderActions, String>(
  SpaceFolderActions.new,
);

/// Changes to a workspace's folders.
class SpaceFolderActions {
  /// Binds the actions to [_workspaceId].
  SpaceFolderActions(this._ref, this._workspaceId);

  final Ref _ref;
  final String _workspaceId;

  Future<RpcSpaceFolderRepository> get _repository async =>
      RpcSpaceFolderRepository(await _ref.read(rpcClientProvider.future));

  /// Creates a folder private to this person, filing [spaceIds] in it.
  Future<String> create({
    required String name,
    required List<String> spaceIds,
  }) async => (await _repository).create(
    _workspaceId,
    name: name,
    icon: null,
    color: SpaceFolderColor.neutral,
    spaceIds: spaceIds,
  );

  /// Renames [folder], keeping its appearance.
  Future<void> rename(SpaceFolder folder, String name) async =>
      (await _repository).update(
        _workspaceId,
        folder.id,
        name: name,
        icon: folder.icon,
        color: folder.color,
      );

  /// Deletes the folder, leaving its spaces unfiled.
  Future<void> delete(String folderId) async =>
      (await _repository).delete(_workspaceId, folderId);

  /// Files a space in [folderId], or unfiles it when null.
  Future<void> move(String spaceId, String? folderId) async =>
      (await _repository).moveSpace(_workspaceId, spaceId, folderId);
}
