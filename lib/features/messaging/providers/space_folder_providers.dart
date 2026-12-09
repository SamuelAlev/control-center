import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_domain/features/telemetry/telemetry.dart';
import 'package:collection/collection.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

String _lastFolderKey(String workspaceId) => 'space_last_folder.$workspaceId';

/// The folder the user last filed a new space under in this workspace, or null
/// when they last left one unfiled (or never chose).
final lastSpaceFolderProvider = Provider.family<String?, String>((
  ref,
  workspaceId,
) {
  final raw = ref.watch(
    ownServerPrefsProvider.select(
      (prefs) => prefs.value?[_lastFolderKey(workspaceId)],
    ),
  );
  return raw == null || raw.isEmpty ? null : raw;
});

/// The workspace folders this person can see, as the server lists them.
final spaceFolderViewsProvider = StreamProvider.autoDispose
    .family<List<SpaceFolderView>, String>(
      (ref, workspaceId) =>
          ref.watch(spaceFolderRepositoryProvider).watch(workspaceId),
    );

/// How this person sorts, pins and orders one workspace's sidebar. Their own:
/// it follows them across devices and changes nothing for anyone else.
final spaceSidebarArrangementProvider =
    Provider.family<SpaceSidebarArrangement, String>((ref, workspaceId) {
      final raw = ref.watch(
        ownServerPrefsProvider.select(
          (prefs) =>
              prefs.value?[SpaceSidebarArrangement.preferenceKey(workspaceId)],
        ),
      );
      return SpaceSidebarArrangement.decode(raw);
    });

/// The folders of one workspace in this person's order: pinned first, then
/// their own order, then the rest oldest first.
final spaceFoldersProvider = Provider.family<List<SpaceFolderView>, String>((
  ref,
  workspaceId,
) {
  final views =
      ref.watch(spaceFolderViewsProvider(workspaceId)).value ??
      const <SpaceFolderView>[];
  final arrangement = ref.watch(spaceSidebarArrangementProvider(workspaceId));
  final byId = {for (final view in views) view.folder.id: view};
  return List.unmodifiable([
    for (final id in arrangement.orderFolders(byId.keys)) byId[id]!,
  ]);
});

/// When a person last wrote in each space, compared by value so a reader
/// rebuilds only when one of those times moves.
class SpaceLastUserMessages {
  /// Wraps [at].
  const SpaceLastUserMessages(this.at);

  /// Space id to the newest person-written message's time.
  final Map<String, DateTime> at;

  static const _equality = MapEquality<String, DateTime>();

  @override
  bool operator ==(Object other) =>
      other is SpaceLastUserMessages && _equality.equals(other.at, at);

  @override
  int get hashCode => _equality.hash(at);
}

/// The newest person-written message per space of a workspace.
final spaceLastUserMessagesProvider = Provider.autoDispose
    .family<SpaceLastUserMessages, String>(
      (ref, workspaceId) => ref.watch(
        workspaceSpaceActivityProvider(workspaceId).select(
          (activity) => SpaceLastUserMessages({
            for (final entry in (activity.value ?? const {}).entries)
              if (entry.value.lastUserMessageAt != null)
                entry.key: entry.value.lastUserMessageAt!,
          }),
        ),
      ),
    );

/// One folder as the sidebar draws it.
typedef SpaceSidebarFolder = ({SpaceFolderView folder, List<Space> spaces});

/// A sidebar's spaces, grouped and ordered the way one person arranged them.
class SpaceSidebarLayout {
  /// Groups [spaces] into [folders] (already in display order) and sorts each
  /// group by [arrangement]. [lastUserMessageAt] is read only for
  /// [SpaceSidebarSort.lastUserMessage]; a space nobody wrote in yet sorts by
  /// when it was created.
  factory SpaceSidebarLayout({
    required List<Space> spaces,
    required List<SpaceFolderView> folders,
    required SpaceSidebarArrangement arrangement,
    required Map<String, DateTime> lastUserMessageAt,
  }) {
    final available = {for (final space in spaces) space.id: space};
    final filed = <String>{};
    List<Space> sorted(String group, List<Space> members) {
      switch (arrangement.sort) {
        case SpaceSidebarSort.manual:
          final byId = {for (final space in members) space.id: space};
          return [
            for (final id in arrangement.orderManually(group, byId.keys))
              byId[id]!,
          ];
        case SpaceSidebarSort.createdAt:
          return members.sortedBy((space) => space.createdAt).reversed.toList();
        case SpaceSidebarSort.lastUserMessage:
          DateTime key(Space space) =>
              lastUserMessageAt[space.id] ?? space.createdAt;
          return members.sorted((a, b) {
            final byTime = key(b).compareTo(key(a));
            return byTime != 0 ? byTime : b.createdAt.compareTo(a.createdAt);
          });
      }
    }

    final grouped = <SpaceSidebarFolder>[
      for (final view in folders)
        (
          folder: view,
          spaces: sorted(view.folder.id, [
            for (final id in view.spaceIds)
              if (available[id] != null && filed.add(id)) available[id]!,
          ]),
        ),
    ];
    return SpaceSidebarLayout._(
      grouped,
      sorted(SpaceSidebarArrangement.unfiledGroup, [
        for (final space in spaces)
          if (!filed.contains(space.id)) space,
      ]),
    );
  }

  SpaceSidebarLayout._(this.folders, this.unfiled);

  /// The folders, top to bottom, each with its visible spaces in order.
  final List<SpaceSidebarFolder> folders;

  /// The spaces filed in no folder, in order.
  final List<Space> unfiled;

  /// The group holding [spaceId] and that group's ids as drawn, or null.
  ({String group, List<String> ids})? groupOf(String spaceId) {
    for (final entry in folders) {
      if (entry.spaces.any((space) => space.id == spaceId)) {
        return (
          group: entry.folder.folder.id,
          ids: [for (final space in entry.spaces) space.id],
        );
      }
    }
    if (unfiled.any((space) => space.id == spaceId)) {
      return (
        group: SpaceSidebarArrangement.unfiledGroup,
        ids: [for (final space in unfiled) space.id],
      );
    }
    return null;
  }

  /// Every group's ids as drawn: what a switch to the manual sort starts from.
  Map<String, List<String>> get drawnOrder => {
    for (final entry in folders)
      entry.folder.folder.id: [for (final space in entry.spaces) space.id],
    SpaceSidebarArrangement.unfiledGroup: [
      for (final space in unfiled) space.id,
    ],
  };
}

/// The layout of [spaces] for [workspaceId] under the person's arrangement.
SpaceSidebarLayout watchSpaceSidebarLayout(
  WidgetRef ref,
  String workspaceId,
  List<Space> spaces,
) {
  final arrangement = ref.watch(spaceSidebarArrangementProvider(workspaceId));
  return SpaceSidebarLayout(
    spaces: spaces,
    folders: ref.watch(spaceFoldersProvider(workspaceId)),
    arrangement: arrangement,
    lastUserMessageAt: arrangement.sort == SpaceSidebarSort.lastUserMessage
        ? ref.watch(spaceLastUserMessagesProvider(workspaceId)).at
        : const {},
  );
}

/// The whole sidebar of [workspaceId] as drawn right now, unfiltered: what a
/// move up or down, or a switch to the manual sort, starts from.
SpaceSidebarLayout readSpaceSidebarLayout(
  WidgetRef ref,
  String workspaceId,
) => SpaceSidebarLayout(
  spaces: [
    for (final space in ref.read(workspaceVisibleSpacesProvider(workspaceId)))
      if (!space.kind.isAgentPeer) space,
  ],
  folders: ref.read(spaceFoldersProvider(workspaceId)),
  arrangement: ref.read(spaceSidebarArrangementProvider(workspaceId)),
  lastUserMessageAt: ref.read(spaceLastUserMessagesProvider(workspaceId)).at,
);

/// Folder and arrangement changes for one workspace.
final spaceFolderActionsProvider = Provider.family<SpaceFolderActions, String>(
  SpaceFolderActions.new,
);

/// Archives the space. It keeps its folder: a folder is shared, and a space
/// restored from the archive returns to where the team filed it.
Future<void> archiveSpace(
  WidgetRef ref,
  String workspaceId,
  String spaceId,
) async {
  final service = ref.read(messagingServiceProvider);
  final analytics = ref.read(analyticsProvider);
  await service.archiveSpace(workspaceId, spaceId);
  analytics.track(
    AnalyticsEvents.spaceArchived(workspaceId: workspaceId, spaceId: spaceId),
  );
}

/// Changes to a workspace's folders (decided by the server against the
/// person's grants) and to the person's own arrangement of them.
class SpaceFolderActions {
  /// Binds the actions to [_workspaceId].
  SpaceFolderActions(this._ref, this._workspaceId) {
    _ref.listen(spaceSidebarArrangementProvider(_workspaceId), (_, next) {
      // An echo of an older write must not undo a newer queued one.
      if (_pendingWrites == 0) {
        _arrangement = next;
      }
    });
  }

  final Ref _ref;
  final String _workspaceId;
  SpaceSidebarArrangement? _arrangement;
  int _pendingWrites = 0;
  Future<void> _queued = Future<void>.value();

  /// Creates a folder private to this person, filing [spaceIds] in it.
  Future<String> create({
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
    required List<String> spaceIds,
  }) => _ref
      .read(spaceFolderRepositoryProvider)
      .create(
        _workspaceId,
        name: name,
        icon: icon,
        color: color,
        spaceIds: spaceIds,
      );

  /// Renames and restyles [folder].
  Future<void> restyle(
    SpaceFolder folder, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) async {
    if (name == folder.name && icon == folder.icon && color == folder.color) {
      return;
    }
    await _ref
        .read(spaceFolderRepositoryProvider)
        .update(_workspaceId, folder.id, name: name, icon: icon, color: color);
  }

  /// Deletes the folder, leaving its spaces unfiled.
  Future<void> delete(String folderId) async {
    await _ref
        .read(spaceFolderRepositoryProvider)
        .delete(_workspaceId, folderId);
    await _arrange(
      (current) => current.copyWith(
        folderOrder: [
          for (final id in current.folderOrder)
            if (id != folderId) id,
        ],
        pinnedFolderIds: {...current.pinnedFolderIds}..remove(folderId),
        manualOrder: {...current.manualOrder}..remove(folderId),
      ),
    );
  }

  /// Files a space in [folderId], or unfiles it when null.
  Future<void> move(String spaceId, String? folderId) => _ref
      .read(spaceFolderRepositoryProvider)
      .moveSpace(_workspaceId, spaceId, folderId);

  /// Remembers [folderId] as the default for the next new space; null records
  /// that the last one was left unfiled.
  Future<void> rememberLast(String? folderId) => _ref
      .read(identityRepositoryProvider)
      .prefsSet(_lastFolderKey(_workspaceId), folderId ?? '');

  /// Sorts every group by [sort]. A switch to the manual sort starts from
  /// [drawnOrder], so nothing moves until the person moves it.
  Future<void> setSort(
    SpaceSidebarSort sort, {
    required Map<String, List<String>> drawnOrder,
  }) => _arrange(
    (current) => current.sort == sort
        ? current
        : current.copyWith(
            sort: sort,
            manualOrder: sort == SpaceSidebarSort.manual ? drawnOrder : null,
          ),
  );

  /// Keeps the folder above the rest, or lets it go.
  Future<void> setPinned(String folderId, {required bool pinned}) => _arrange(
    (current) => current.copyWith(
      pinnedFolderIds: pinned
          ? {...current.pinnedFolderIds, folderId}
          : ({...current.pinnedFolderIds}..remove(folderId)),
    ),
  );

  /// Moves a folder one place up ([delta] -1) or down (+1) among [drawn], the
  /// folder ids as the sidebar shows them. It stays in its pinned or unpinned
  /// part.
  Future<void> moveFolder(
    String folderId, {
    required int delta,
    required List<String> drawn,
  }) => _arrange((current) {
    final moved = _shift(drawn, folderId, delta, (id) {
      return current.pinnedFolderIds.contains(id) ==
          current.pinnedFolderIds.contains(folderId);
    });
    return moved == null ? current : current.copyWith(folderOrder: moved);
  });

  /// Moves a space one place up or down inside [group], whose ids as drawn
  /// are [drawn], and switches the sidebar to the manual sort that shows it.
  Future<void> moveSpace(
    String spaceId, {
    required int delta,
    required String group,
    required List<String> drawn,
    required Map<String, List<String>> drawnOrder,
  }) => _arrange((current) {
    final moved = _shift(drawn, spaceId, delta, (_) => true);
    if (moved == null) {
      return current;
    }
    final base = current.sort == SpaceSidebarSort.manual
        ? current.manualOrder
        : drawnOrder;
    return current.copyWith(
      sort: SpaceSidebarSort.manual,
      manualOrder: {...base, group: moved},
    );
  });

  /// Drops a folder where [onto] sits among [drawn], the folder ids as the
  /// sidebar shows them: dragged down it lands after [onto], dragged up
  /// before it. Nothing moves between the pinned and unpinned parts.
  Future<void> placeFolder(
    String folderId, {
    required String onto,
    required List<String> drawn,
  }) => _arrange((current) {
    final to = drawn.indexOf(onto);
    final pinned = current.pinnedFolderIds;
    if (folderId == onto ||
        to < 0 ||
        !drawn.contains(folderId) ||
        pinned.contains(folderId) != pinned.contains(onto)) {
      return current;
    }
    return current.copyWith(
      folderOrder: [...drawn]
        ..remove(folderId)
        ..insert(to, folderId),
    );
  });

  static List<String>? _shift(
    List<String> ids,
    String id,
    int delta,
    bool Function(String other) swappable,
  ) {
    final from = ids.indexOf(id);
    final to = from + delta;
    if (from < 0 || to < 0 || to >= ids.length || !swappable(ids[to])) {
      return null;
    }
    final moved = [...ids];
    moved[from] = ids[to];
    moved[to] = id;
    return moved;
  }

  Future<void> _arrange(
    SpaceSidebarArrangement Function(SpaceSidebarArrangement current) change,
  ) {
    _pendingWrites++;
    final operation = _queued.then((_) async {
      try {
        // Wait for the first server snapshot rather than overwriting a stored
        // arrangement with a default while preferences are still loading.
        if (_arrangement == null) {
          final prefs = await _ref.read(ownServerPrefsProvider.future);
          _arrangement ??= SpaceSidebarArrangement.decode(
            prefs[SpaceSidebarArrangement.preferenceKey(_workspaceId)],
          );
        }
        final current = _arrangement!;
        final next = change(current);
        if (next == current) {
          return;
        }
        _arrangement = next;
        try {
          await _ref
              .read(identityRepositoryProvider)
              .prefsSet(
                SpaceSidebarArrangement.preferenceKey(_workspaceId),
                next.encode(),
              );
        } on Object {
          if (identical(_arrangement, next)) {
            _arrangement = current;
          }
          rethrow;
        }
      } finally {
        _pendingWrites--;
      }
    });
    // A failed write must not poison later changes in this workspace.
    _queued = operation.then((_) {}, onError: (Object _, StackTrace _) {});
    return operation;
  }
}
