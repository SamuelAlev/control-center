import 'dart:convert';

import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_persistence/database/global/global_database.dart';
import 'package:cc_server_core/src/catalog/space_folder_service.dart';

/// Turns the sidebar folders people kept as a personal preference
/// (`space_folders.<workspaceId>`, a JSON list of `{id, name, spaceIds}`)
/// into workspace folders, once per server.
///
/// Each becomes a private folder its person owns, with the same id, so the
/// "last folder" a client remembers still names it. Rows are read in key then
/// user order: when two people filed one space, the first keeps it and the
/// other's copy of that space stays unfiled. A row is deleted once converted.
///
/// The pass is recorded in `server_meta` ([markerKey]) and never repeats: a
/// client that has not been updated can write the old preference again, and
/// reading it a second time would bring back folders someone has since
/// deleted.
final class PersonalSpaceFolderConversion {
  /// Creates the pass.
  PersonalSpaceFolderConversion({
    required this._global,
    required this._folders,
    required this._liveWorkspaceIds,
    required this._log,
  });

  /// `server_meta` key set once every row has been converted.
  static const String markerKey = 'space_folder_prefs_converted';

  static const String _prefix = 'space_folders.';

  final GlobalDatabase _global;
  final SpaceFolderService _folders;
  final Future<Iterable<String>> Function() _liveWorkspaceIds;
  final void Function(String message) _log;

  /// Runs the pass unless it already completed.
  Future<void> run() async {
    final meta = _global.workspaceRouteDao;
    if (await meta.meta(markerKey) != null) {
      return;
    }
    final prefs = _global.userPreferenceDao;
    final rows = await prefs.getByKeyPrefix(_prefix);
    final live = (await _liveWorkspaceIds()).toSet();
    var folders = 0;
    var filed = 0;
    var skipped = 0;
    var failed = false;
    for (final row in rows) {
      final workspaceId = row.key.substring(_prefix.length);
      try {
        if (live.contains(workspaceId)) {
          final order = <String>[];
          final spaceOrder = <String, List<String>>{};
          for (final (id, name, spaceIds) in _decode(row.value)) {
            order.add(id);
            spaceOrder[id] = spaceIds;
            final result = await _folders.adoptPersonalFolder(
              workspaceId,
              row.userId,
              id: id,
              name: name,
              spaceIds: spaceIds,
            );
            folders += result.adopted ? 1 : 0;
            filed += result.filed;
            skipped += result.skipped;
          }
          // The list was in the person's own order, folders and the spaces
          // in each: keep both as their arrangement, unless they already
          // have one. Ids that were not adopted are ignored by its readers.
          final arrangementKey = SpaceSidebarArrangement.preferenceKey(
            workspaceId,
          );
          if (order.isNotEmpty &&
              await prefs.getValue(row.userId, arrangementKey) == null) {
            await prefs.setValue(
              row.userId,
              arrangementKey,
              SpaceSidebarArrangement(
                folderOrder: order,
                manualOrder: spaceOrder,
              ).encode(),
            );
          }
        }
        await prefs.deleteValue(row.userId, row.key);
      } on Object catch (error) {
        // Whatever went wrong with one row, the server still boots: the row
        // is left in place and retried on the next boot.
        failed = true;
        _log(
          'space folders: could not convert a personal folder list in '
          'workspace $workspaceId: $error',
        );
      }
    }
    if (!failed) {
      await meta.setMeta(markerKey, DateTime.now().toUtc().toIso8601String());
    }
    if (rows.isNotEmpty) {
      _log(
        'space folders: converted $folders personal folder(s) into '
        'workspace folders, filed $filed space(s), left $skipped unfiled',
      );
    }
  }

  static Iterable<(String, String, List<String>)> _decode(String raw) sync* {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return;
    }
    if (decoded is! List) {
      return;
    }
    for (final item in decoded) {
      if (item is! Map) {
        continue;
      }
      final id = item['id'];
      final name = item['name'];
      final spaceIds = item['spaceIds'];
      if (id is String && id.isNotEmpty && name is String && spaceIds is List) {
        yield (id, name, spaceIds.whereType<String>().toList());
      }
    }
  }
}
