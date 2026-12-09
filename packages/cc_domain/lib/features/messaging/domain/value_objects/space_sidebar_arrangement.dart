import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

/// How one person orders the spaces of a sidebar group.
enum SpaceSidebarSort {
  /// Newest message written by a person first.
  lastUserMessage,

  /// Newest space first.
  createdAt,

  /// The order the person arranged by hand.
  manual;

  /// Parses a stored value, or null when unknown.
  static SpaceSidebarSort? tryParse(Object? value) =>
      SpaceSidebarSort.values.where((s) => s.name == value).firstOrNull;
}

/// One person's arrangement of a workspace's space sidebar: the sort, which
/// folders are pinned, the order of folders and the hand-made order of spaces.
///
/// Personal, unlike the folders themselves: two people sharing a folder each
/// keep their own order. Stored as that person's preference under
/// [preferenceKey]. Ids it names that no longer exist are ignored by readers
/// and dropped by the next write.
@immutable
class SpaceSidebarArrangement {
  /// Creates a [SpaceSidebarArrangement].
  SpaceSidebarArrangement({
    this.sort = SpaceSidebarSort.lastUserMessage,
    List<String> folderOrder = const [],
    Set<String> pinnedFolderIds = const {},
    Map<String, List<String>> manualOrder = const {},
  }) : folderOrder = List.unmodifiable(folderOrder),
       pinnedFolderIds = Set.unmodifiable(pinnedFolderIds),
       manualOrder = Map.unmodifiable({
         for (final entry in manualOrder.entries)
           entry.key: List<String>.unmodifiable(entry.value),
       });

  /// The arrangement of someone who never changed anything.
  static final SpaceSidebarArrangement initial = SpaceSidebarArrangement();

  /// Key of [manualOrder] for the spaces filed in no folder.
  static const String unfiledGroup = '';

  /// Most ids kept in any one list, so a preference cannot grow unbounded.
  static const int maxIds = 2000;

  /// The preference key holding [workspaceId]'s arrangement.
  static String preferenceKey(String workspaceId) =>
      'space_sidebar.$workspaceId';

  /// The order of spaces inside every group.
  final SpaceSidebarSort sort;

  /// Folder ids in the person's order. Folders it does not name follow, oldest
  /// first.
  final List<String> folderOrder;

  /// Folders kept above the rest.
  final Set<String> pinnedFolderIds;

  /// The hand-made order of spaces per group: a folder id, or [unfiledGroup].
  /// Read only while [sort] is [SpaceSidebarSort.manual]; spaces a list does
  /// not name follow it.
  final Map<String, List<String>> manualOrder;

  /// A copy with the given parts replaced.
  SpaceSidebarArrangement copyWith({
    SpaceSidebarSort? sort,
    List<String>? folderOrder,
    Set<String>? pinnedFolderIds,
    Map<String, List<String>>? manualOrder,
  }) => SpaceSidebarArrangement(
    sort: sort ?? this.sort,
    folderOrder: folderOrder ?? this.folderOrder,
    pinnedFolderIds: pinnedFolderIds ?? this.pinnedFolderIds,
    manualOrder: manualOrder ?? this.manualOrder,
  );

  /// [folderIds] in display order: pinned first, each part in [folderOrder],
  /// the rest in the order given.
  List<String> orderFolders(Iterable<String> folderIds) {
    final known = folderIds.toList();
    final rank = {
      for (final (index, id) in folderOrder.indexed) id: index,
    };
    final ordered = [
      ...known.where(rank.containsKey).sorted(
        (a, b) => rank[a]!.compareTo(rank[b]!),
      ),
      ...known.whereNot(rank.containsKey),
    ];
    return [
      ...ordered.where(pinnedFolderIds.contains),
      ...ordered.whereNot(pinnedFolderIds.contains),
    ];
  }

  /// [spaceIds] of [group] in the hand-made order; ids it does not name keep
  /// their given order after it.
  List<String> orderManually(String group, Iterable<String> spaceIds) {
    final known = spaceIds.toList();
    final rank = {
      for (final (index, id) in (manualOrder[group] ?? const <String>[]).indexed)
        id: index,
    };
    return [
      ...known.where(rank.containsKey).sorted(
        (a, b) => rank[a]!.compareTo(rank[b]!),
      ),
      ...known.whereNot(rank.containsKey),
    ];
  }

  /// Decodes a stored preference; anything unreadable is [initial].
  static SpaceSidebarArrangement decode(String? raw) {
    if (raw == null || raw.isEmpty) {
      return initial;
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return initial;
    }
    if (decoded is! Map) {
      return initial;
    }
    List<String> ids(Object? value) => value is List
        ? value.whereType<String>().toSet().take(maxIds).toList()
        : const [];
    final manual = decoded['manual_order'];
    return SpaceSidebarArrangement(
      sort:
          SpaceSidebarSort.tryParse(decoded['sort']) ??
          SpaceSidebarSort.lastUserMessage,
      folderOrder: ids(decoded['folder_order']),
      pinnedFolderIds: ids(decoded['pinned_folders']).toSet(),
      manualOrder: {
        if (manual is Map)
          for (final entry in manual.entries)
            if (entry.key is String) entry.key as String: ids(entry.value),
      },
    );
  }

  /// The stored form.
  String encode() => jsonEncode({
    'sort': sort.name,
    'folder_order': folderOrder,
    'pinned_folders': pinnedFolderIds.toList(),
    'manual_order': manualOrder,
  });

  @override
  bool operator ==(Object other) =>
      other is SpaceSidebarArrangement &&
      other.sort == sort &&
      const ListEquality<String>().equals(other.folderOrder, folderOrder) &&
      const SetEquality<String>().equals(
        other.pinnedFolderIds,
        pinnedFolderIds,
      ) &&
      const MapEquality<String, List<String>>(
        values: ListEquality<String>(),
      ).equals(other.manualOrder, manualOrder);

  @override
  int get hashCode => Object.hash(
    sort,
    const ListEquality<String>().hash(folderOrder),
    const SetEquality<String>().hash(pinnedFolderIds),
    const MapEquality<String, List<String>>(
      values: ListEquality<String>(),
    ).hash(manualOrder),
  );
}
