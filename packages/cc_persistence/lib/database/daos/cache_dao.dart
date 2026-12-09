import 'package:cc_domain/core/domain/services/cache_kind_registry.dart';
import 'package:cc_persistence/database/cache/cache_database.dart';
import 'package:cc_persistence/database/tables/caches.dart';
import 'package:drift/drift.dart';

part 'cache_dao.g.dart';

/// Data access object for the generic [CachesTable].
///
/// Holds only kinds declared in [CacheKindRegistry]: the table's `CHECK` on
/// `kind` refuses any other, so state whose loss would change behaviour
/// cannot be parked in a table the retention sweep empties.
@DriftAccessor(tables: [CachesTable])
class CacheDao extends DatabaseAccessor<CacheDatabase> with _$CacheDaoMixin {
  /// Creates a [CacheDao] for the given database.
  CacheDao(super.attachedDatabase);

  static int _lastRevision = 0;

  /// A revision no earlier write of this process used: the clock in
  /// microseconds, or one past the last value when the clock has not moved
  /// (or stepped back). A watch compares revisions, and no watch outlives the
  /// process, so that is all it has to guarantee.
  static int _nextRevision() {
    final now = DateTime.now().microsecondsSinceEpoch;
    return _lastRevision = now > _lastRevision ? now : _lastRevision + 1;
  }

  /// Watches the payload for `(workspaceId, kind, key)`. Emits `null` when
  /// the entry is absent and re-emits whenever the row is written.
  ///
  /// Drift invalidation is table-granular, so ANY write to `caches` re-runs
  /// every watched key's query, and PR-review payloads (a diff, a file list
  /// with patches) run to megabytes per row. The watched query therefore
  /// reads only [CachesTable.revision], and the payload is read when that
  /// changed. A revision is never reused ([_nextRevision]), so a row deleted
  /// and written again between two runs of the query still reads as changed;
  /// a per-row counter would restart and hide that write.
  Stream<String?> watch(String workspaceId, String kind, String key) {
    return (selectOnly(cachesTable)
          ..addColumns([cachesTable.revision])
          ..where(
            cachesTable.workspaceId.equals(workspaceId) &
                cachesTable.kind.equals(kind) &
                cachesTable.key.equals(key),
          ))
        .watchSingleOrNull()
        .map((row) => row?.read(cachesTable.revision))
        .distinct()
        .asyncMap(
          (revision) => revision == null
              ? Future<String?>.value()
              : read(workspaceId, kind, key),
        );
  }

  /// Reads the current payload for `(workspaceId, kind, key)`, or `null`.
  Future<String?> read(String workspaceId, String kind, String key) async {
    final row =
        await (select(cachesTable)..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.kind.equals(kind) &
                  t.key.equals(key),
            ))
            .getSingleOrNull();
    return row?.payload;
  }

  /// Upserts the payload for `(workspaceId, kind, key)`. Throws when [kind]
  /// is not declared in [CacheKindRegistry]: declare it beside its owner if a
  /// deleted row only costs a refetch; give it a table of its own if losing
  /// it changes what the server does.
  Future<void> put(
    String workspaceId,
    String kind,
    String key,
    String payload,
  ) async {
    await into(cachesTable).insertOnConflictUpdate(
      CachesTableCompanion.insert(
        workspaceId: workspaceId,
        kind: kind,
        key: key,
        payload: payload,
        revision: _nextRevision(),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Deletes a single entry. No-op when absent.
  Future<void> deleteEntry(String workspaceId, String kind, String key) async {
    await (delete(cachesTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.kind.equals(kind) &
              t.key.equals(key),
        ))
        .go();
  }

  /// Deletes every entry matching `(workspaceId, kind)`. Used to bust an
  /// entire entity kind at once after a write.
  Future<void> deleteKind(String workspaceId, String kind) async {
    await (delete(cachesTable)..where(
          (t) => t.workspaceId.equals(workspaceId) & t.kind.equals(kind),
        ))
        .go();
  }

  /// Deletes every row of [kind] not written since [cutoff].
  ///
  /// Retention maintenance for this file, not a read path: the sweep calls it
  /// once per declared kind with that kind's own window.
  Future<int> deleteKindOlderThan(String kind, DateTime cutoff) =>
      (delete(cachesTable)..where(
            (t) => t.kind.equals(kind) & t.updatedAt.isSmallerThanValue(cutoff),
          ))
          .go();

  /// Deletes every entry whose key starts with [keyPrefix] within a
  /// `(workspaceId, kind)`. Useful when one logical entity spans multiple
  /// cache rows (e.g. PR-scoped invalidation).
  Future<void> deleteKindWithPrefix(
    String workspaceId,
    String kind,
    String keyPrefix,
  ) async {
    await (delete(cachesTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.kind.equals(kind) &
              t.key.like('$keyPrefix%'),
        ))
        .go();
  }
}
