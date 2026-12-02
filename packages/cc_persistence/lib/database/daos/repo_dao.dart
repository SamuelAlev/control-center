import 'package:cc_persistence/cc_persistence.dart' show CodeGraphDao;
import 'package:cc_persistence/database/daos/code_graph_dao.dart'
    show CodeGraphDao;
import 'package:cc_persistence/database/daos/daos.dart' show CodeGraphDao;
import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/tables/repos.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'repo_dao.g.dart';

/// Data access object for the [ReposTable] — the repos of ONE workspace.
///
/// Every method is implicitly scoped: this DAO hangs off a
/// [WorkspaceDatabase], which is one workspace's own file. That is why the
/// signatures carry no `workspaceId` — there is no other workspace's repo to
/// accidentally read. The old server-global `repos` table plus its
/// `workspace_repos` join collapsed into this one table, so the link/unlink/
/// reorder methods that used to live on `WorkspaceDao` are here now.
@DriftAccessor(tables: [ReposTable, RebacTuplesTable])
class RepoDao extends DatabaseAccessor<WorkspaceDatabase> with _$RepoDaoMixin {
  /// Creates a [RepoDao] bound to one workspace's database.
  RepoDao(super.attachedDatabase);

  /// Watches this workspace's repos in the operator's manual drag-to-reorder
  /// [ReposTable.position] order ([ReposTable.linkedAt] as a stable tiebreak).
  ///
  /// This is the single query every repo list in the app flows through, so this
  /// ORDER BY is the app-wide repo order.
  Stream<List<ReposTableData>> watchAll() =>
      (select(reposTable)..orderBy([
            (t) => OrderingTerm.asc(t.position),
            (t) => OrderingTerm.asc(t.linkedAt),
          ]))
          .watch();

  /// Returns this workspace's repos in the same order as [watchAll], for the
  /// one-shot readers.
  Future<List<ReposTableData>> getAll() =>
      (select(reposTable)..orderBy([
            (t) => OrderingTerm.asc(t.position),
            (t) => OrderingTerm.asc(t.linkedAt),
          ]))
          .get();

  /// Returns a single repo by [id], or `null` when this workspace has no such
  /// repo. A repo id from another workspace simply does not resolve — the
  /// isolation boundary is the database file.
  Future<ReposTableData?> getById(String id) =>
      (select(reposTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Returns the repo registered at [path], or `null`.
  ///
  /// Repo identity ACROSS workspaces is by path, never by id (each workspace
  /// mints its own id for a checkout), so this is the lookup that answers "is
  /// this checkout already in this workspace?".
  Future<ReposTableData?> getByPath(String path) =>
      (select(reposTable)..where((t) => t.path.equals(path))).getSingleOrNull();

  /// Whether [repoId] belongs to this workspace. The replacement for the old
  /// `isRepoLinkedToWorkspace` link probe, used to gate repo-scoped operations
  /// (e.g. the code-graph tools) before exposing a repo's data.
  Future<bool> exists(String repoId) async {
    final row =
        await (select(reposTable)
              ..where((t) => t.id.equals(repoId))
              ..limit(1))
            .getSingleOrNull();
    return row != null;
  }

  /// Inserts or updates a repo row and returns the row as stored.
  ///
  /// One statement keyed both ways: an existing [ReposTable.id] is updated in
  /// place, and so is the row already linked at the same [ReposTable.path]
  /// (the path is unique), which keeps its own id. Either way the stored row
  /// comes back, so a caller that minted a fresh id for a checkout that was
  /// already linked learns the id it actually has.
  ///
  /// A row being INSERTED with no explicit [ReposTable.position] is appended to
  /// the end of the manual order rather than landing on the default `0` (which
  /// would silently jump every new repo to the top of every repo list). An
  /// UPDATE never touches the stored position unless the caller passes one, so
  /// a rename can't reshuffle the list.
  Future<ReposTableData> upsertRepo(ReposTableCompanion entry) =>
      transaction(() async {
        final toWrite = entry.position.present
            ? entry
            : entry.copyWith(position: Value(await _nextPosition()));
        final onUpdate = entry.copyWith(id: const Value.absent());
        return into(reposTable).insertReturning(
          toWrite,
          onConflict: UpsertMultiple([
            DoUpdate((_) => onUpdate),
            DoUpdate((_) => onUpdate, target: [reposTable.path]),
          ]),
        );
      });

  /// The next free [ReposTable.position] (max + 1, or 0 when the workspace has
  /// no repos yet), so a newly added repo appends to the end of the manual
  /// order.
  Future<int> _nextPosition() async {
    final maxPos = reposTable.position.max();
    final row = await (selectOnly(
      reposTable,
    )..addColumns([maxPos])).getSingleOrNull();
    return (row?.read(maxPos) ?? -1) + 1;
  }

  /// Removes [repoId] from this workspace along with its ReBAC tuples.
  ///
  /// The repo's code index lives in another file (`code_index.db`), which no
  /// foreign key reaches: the repository that calls this removes it first
  /// with [CodeGraphDao.deleteByRepo], checkpoint included, so a re-add's
  /// first run cannot short-circuit as "unchanged" over an empty graph.
  Future<int> deleteRepo(String repoId) => transaction(() async {
    await (delete(rebacTuplesTable)..where(
          (t) => t.objectType.equals('repo') & t.objectId.equals(repoId),
        ))
        .go();
    return (delete(reposTable)..where((t) => t.id.equals(repoId))).go();
  });

  /// Re-sequences this workspace's repos so each named row's
  /// [ReposTable.position] is its index in [repoIds].
  ///
  /// This is the drag-to-reorder write path; callers pass the full displayed
  /// list. Ids not present in this workspace are ignored (a repo cannot be
  /// created from an id alone — repos are registered from a path) and repos
  /// not named keep their stored position. Runs in one transaction so a partial
  /// write can never leave two repos claiming one slot.
  Future<void> reorderRepos(List<String> repoIds) async {
    await transaction(() async {
      for (var i = 0; i < repoIds.length; i++) {
        await (update(reposTable)..where((t) => t.id.equals(repoIds[i]))).write(
          ReposTableCompanion(position: Value(i)),
        );
      }
    });
  }
}
