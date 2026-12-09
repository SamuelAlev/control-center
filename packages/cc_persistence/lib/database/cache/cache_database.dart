import 'package:cc_persistence/database/daos/cache_dao.dart';
import 'package:cc_persistence/database/schema/converged_database.dart';
import 'package:cc_persistence/database/schema/schema_converge.dart';
import 'package:cc_persistence/database/tables/caches.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_platform.dart';
import 'package:cc_persistence/database/utils/storage_errors.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'cache_database.g.dart';

/// One workspace's disposable cache (`<dataDir>/<workspaceId>/cache.db`).
///
/// Kept in its own SQLite file beside `workspace.db` and `code_index.db` so
/// large PR diffs, file contents, and repository probe caches never bloat
/// `workspace.db`, backups, exports, or integrity checks on user-authored data.
/// Treated as disposable: written with `synchronous = OFF`, never copied before
/// an upgrade, and a damaged, foreign or newer file is replaced by an empty one
/// (`WorkspaceDatabaseManager.cacheOf`).
@DriftDatabase(
  tables: [CachesTable],
  daos: [CacheDao],
)
class CacheDatabase extends _$CacheDatabase with ConvergedDatabase {
  /// Creates the cache database of [workspaceId] over a host-supplied
  /// [QueryExecutor] (the server passes `openCacheDatabase`).
  CacheDatabase(
    super.e, {
    required this.workspaceId,
    this.onWarn,
    this.skipIntegrityCheck = false,
    this.onIntegrityChecked,
  });

  /// Creates an in-memory cache database for testing.
  CacheDatabase.forTesting(super.e, {this.workspaceId = 'test-workspace'})
    : onWarn = null,
      skipIntegrityCheck = false,
      onIntegrityChecked = null;

  /// The workspace whose cache this file holds.
  final String workspaceId;

  @override
  final void Function(String tag, String message)? onWarn;

  /// Skips `PRAGMA quick_check` on this open: this process already checked it.
  final bool skipIntegrityCheck;

  /// Called when this open's `quick_check` passed, so the manager can skip the
  /// check on later opens of the same file.
  final void Function()? onIntegrityChecked;

  /// Why the last open refused this file, when it did.
  Object? get refusal => _refusal;
  Object? _refusal;

  /// Forgets [refusal] before the open is tried again on a fresh file.
  void clearRefusal() => _refusal = null;

  /// The current cache schema version. Bump whenever the declared schema
  /// changes; an existing file converges on its next open.
  static const int currentSchemaVersion = 1;

  /// `PRAGMA application_id` of a cache file: "CCCA".
  static const int fileApplicationId = 0x43434341;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  int get applicationId => fileApplicationId;

  /// Every cache file has carried an application id.
  @override
  int get lastUnidentifiedVersion => 0;

  @override
  String get identityTable => 'caches';

  @override
  String get databaseLabel => 'cache $workspaceId';

  /// Never copied before an upgrade: all entries are disposable caches.
  @override
  String? get upgradeSnapshotDirectory => null;

  /// Nothing in this file is vector-indexed.
  @override
  bool get usesExtensionTables => false;

  static Future<SchemaSnapshot>? _declaredSchema;

  /// The schema a fresh cache file holds, read once per process from an
  /// in-memory instance.
  static Future<SchemaSnapshot> declaredSchema() =>
      _declaredSchema ??= _readDeclaredSchema();

  static Future<SchemaSnapshot> _readDeclaredSchema() async {
    final db = CacheDatabase(
      NativeDatabase.memory(),
      workspaceId: 'declared-schema',
    );
    try {
      return await SchemaSnapshot.read(db);
    } on Object {
      _declaredSchema = null;
      rethrow;
    } finally {
      await db.close();
    }
  }

  @override
  Future<SchemaSnapshot> loadDeclaredSchema() => declaredSchema();

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) => createFresh(m.createAll),
    onUpgrade: (Migrator m, int from, int to) =>
        _refusing(() => upgradeByConverging(from, to)),
    beforeOpen: (_) => _refusing(() async {
      await applyConnectionPragmas();
      // Derived cache data: power loss may lose or corrupt the file, and the
      // manager replaces a damaged cache with an empty one.
      await customStatement('PRAGMA synchronous = OFF');
      await verifyIdentity();
      await _checkIntegrity();
      await optimize(onOpen: true);
    }),
  );

  Future<void> _refusing(Future<void> Function() body) async {
    try {
      await body();
    } on Object catch (error) {
      if (error is DatabaseNewerThanBinaryException ||
          error is ForeignDatabaseFileException ||
          error is CacheDatabaseDamagedException ||
          storageFailureOf(error) == StorageFailure.damaged) {
        _refusal = error;
      }
      rethrow;
    }
  }

  Future<void> _checkIntegrity() async {
    if (skipIntegrityCheck) {
      return;
    }
    final result = await customSelect('PRAGMA quick_check').get();
    final finding = result.first.read<String>('quick_check');
    if (finding != 'ok') {
      throw CacheDatabaseDamagedException(
        workspaceId: workspaceId,
        finding: finding,
      );
    }
    onIntegrityChecked?.call();
  }
}

/// `PRAGMA quick_check` found a cache file damaged.
///
/// Never surfaced to a caller: the manager replaces the file with an empty
/// one and the repositories refetch as needed.
final class CacheDatabaseDamagedException implements Exception {
  /// Creates the exception for [workspaceId]'s cache.
  const CacheDatabaseDamagedException({
    required this.workspaceId,
    required this.finding,
  });

  /// The workspace whose cache is damaged.
  final String workspaceId;

  /// What `quick_check` reported.
  final String finding;

  @override
  String toString() =>
      'CacheDatabaseDamagedException: cache of workspace $workspaceId failed '
      'its integrity check: $finding';
}
