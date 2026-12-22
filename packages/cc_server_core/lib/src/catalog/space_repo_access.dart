/// Who may read a space: its content (messages, tool output, diffs, file
/// contents its agents read, run logs) carries the code of the repositories
/// the space exposes, so it is readable only by a caller who may read every
/// one of them, exactly as the code ops decide per repository: a read grant
/// (workspace admins hold every grant) and their own forge sign-in reading
/// it ([RepoForgeReadCheck]; the server owner is exempt from that half).
///
/// The repositories a space exposes are its explicit selection; no
/// selection and `no_repos` false is every linked repository; `no_repos`
/// true is none, so a space without repositories stays open to every
/// member.
library;

import 'package:cc_domain/cc_domain.dart'
    show AuthException, RepoGrantRequiredException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_persistence/cc_persistence.dart'
    show WorkspaceDatabaseManager;
import 'package:cc_server_core/src/catalog/pr_data_gate.dart'
    show SpaceReadGate;
import 'package:cc_server_core/src/catalog/repo_forge_read.dart';

/// The repositories a space exposes in [workspaceId], from its [selection]
/// as `MessagingRepository.spaceRepoSelection` answers it: null (no
/// selection, or no such space) is every linked repository, empty is none.
/// The one rule every space surface applies, here and for ops built outside
/// the catalog (`context.inspect`).
Future<List<String>> spaceExposedRepos(
  WorkspaceRepository workspaces,
  String workspaceId,
  List<String>? selection,
) async =>
    selection ??
    [
      for (final r
          in await workspaces.watchReposForWorkspace(workspaceId).first)
        r.id,
    ];

/// The space read gate over a workspace's spaces, repositories, members and
/// forge reads.
final class SpaceRepoAccess implements SpaceReadGate {
  /// Creates the gate. Without `dbs` there are no space selections to read,
  /// so a space exposes nothing; without `members` a space exposing a
  /// repository is refused (fail closed).
  SpaceRepoAccess({
    required this._dbs,
    required this._messaging,
    required this._workspaces,
    required this._members,
    required this._forgeRead,
    required this._rebac,
  });

  final WorkspaceDatabaseManager? _dbs;
  final MessagingRepository _messaging;
  final WorkspaceRepository _workspaces;
  final WorkspaceMembershipRepository? _members;
  final RepoForgeReadCheck _forgeRead;
  final RebacEngine _rebac;

  Future<List<String>> _linked(String workspaceId) =>
      spaceExposedRepos(_workspaces, workspaceId, null);

  /// The repositories [spaceId] exposes in [workspaceId]; every linked one
  /// when [spaceId] is null (a host shell can reach each of them).
  @override
  Future<List<String>> exposedBy(String workspaceId, String? spaceId) async {
    final dbs = _dbs;
    if (dbs == null) {
      return const [];
    }
    return spaceExposedRepos(
      _workspaces,
      workspaceId,
      spaceId == null || spaceId.isEmpty
          ? null
          : await _messaging.spaceRepoSelection(workspaceId, spaceId),
    );
  }

  /// A check of [userId]'s [level] grant (and forge read) in [workspaceId],
  /// one repository at a time, sharing one membership lookup. Throws the
  /// refusal the code ops give.
  Future<Future<void> Function(String repoId)> _reader(
    String workspaceId,
    String userId, {
    RepoGrantLevel level = RepoGrantLevel.read,
  }) async {
    final members = _members;
    if (members == null) {
      throw const AuthException(
        'This server has no membership wiring, so repo access cannot be '
        'authorized.',
      );
    }
    final member = await members.getMember(workspaceId, userId);
    if (member == null) {
      throw const AuthException('Not a member of this workspace');
    }
    final grants = member.role.isAdmin
        ? null
        : await members.getRepoGrants(workspaceId, userId);
    return (String repoId) async {
      if (grants != null &&
          !(grants[repoId] ?? RepoGrantLevel.none).atLeast(level)) {
        throw RepoGrantRequiredException(
          level,
          'No ${level.wireName} access to this repo',
        );
      }
      await _forgeRead(
        workspaceId: workspaceId,
        userId: userId,
        repoId: repoId,
      );
    };
  }

  Future<void> _requireSpacePermission(
    String workspaceId,
    String userId,
    String spaceId, {
    required bool write,
  }) =>
      requirePermission(workspaceId, userId, spaceId, write ? 'post' : 'view');

  /// Refuses [userId] unless they hold [permission] (`view`, `post`,
  /// `share`, `delete`) on space [spaceId]. The space's own grant only: what
  /// its repositories demand is [require] and [requireWrite].
  Future<void> requirePermission(
    String workspaceId,
    String userId,
    String spaceId,
    String permission,
  ) async {
    final allowed = await _rebac.check(
      workspaceId,
      RebacSubject.user(userId),
      RebacObject.space(spaceId),
      permission,
    );
    if (!allowed) {
      throw const AuthException('Permission denied for this space');
    }
  }

  @override
  Future<void> require(
    String workspaceId,
    String userId,
    String spaceId,
  ) async {
    await _requireSpacePermission(workspaceId, userId, spaceId, write: false);
    final exposed = await exposedBy(workspaceId, spaceId);
    if (exposed.isEmpty) {
      return;
    }
    final read = await _reader(workspaceId, userId);
    for (final repoId in exposed) {
      await read(repoId);
    }
  }

  /// Refuses [userId] reading the code of the linked repository [repoId]
  /// unless they hold its read grant and their own forge read of it.
  Future<void> requireRepoRead({
    required String workspaceId,
    required String userId,
    required String repoId,
  }) async => (await _reader(workspaceId, userId))(repoId);

  /// Refuses [userId] changing what space [spaceId] exposes (steering a
  /// run that acts on someone else's forge sign-in) unless they hold the
  /// write grant on every repository it exposes; a space with none passes.
  /// Throws the dispatcher's own refusal ([RepoGrantRequiredException]).
  Future<void> requireWrite(
    String workspaceId,
    String userId,
    String spaceId,
  ) async {
    await _requireSpacePermission(workspaceId, userId, spaceId, write: true);
    final exposed = await exposedBy(workspaceId, spaceId);
    if (exposed.isEmpty) {
      return;
    }
    final write = await _reader(
      workspaceId,
      userId,
      level: RepoGrantLevel.write,
    );
    for (final repoId in exposed) {
      await write(repoId);
    }
  }

  @override
  Future<Set<String>> hiddenFromBot(String workspaceId) async {
    final dbs = _dbs;
    if (dbs == null) {
      return const {};
    }
    final db = dbs.of(workspaceId);
    final allIds = {
      for (final s
          in await db.messagingDao.watchSpacesByWorkspace(workspaceId).first)
        s.id,
    };
    if (allIds.isEmpty) {
      return const {};
    }
    final open = {
      for (final t in await db.rebacDao.tuplesForObjectType(
        workspaceId,
        'space',
      ))
        if (t.subjectType == 'workspace' &&
            t.subjectId == workspaceId &&
            t.subjectRelation == 'member' &&
            t.relation != 'denied')
          t.objectId,
    };
    return allIds.difference(open);
  }

  @override
  Future<Set<String>> unreadable(String workspaceId, String userId) async {
    final dbs = _dbs;
    if (dbs == null) {
      return const {};
    }
    final db = dbs.of(workspaceId);
    final allSpaces = await db.messagingDao
        .watchSpacesByWorkspace(workspaceId)
        .first;
    final deniedSpaces = <String>{};
    if (allSpaces.isNotEmpty) {
      final allIds = [for (final s in allSpaces) s.id];
      final allowed = await _rebac.listAccessibleIds(
        workspaceId,
        RebacSubject.user(userId),
        'space',
        'view',
        candidateIds: allIds,
      );
      for (final id in allIds) {
        if (!allowed.contains(id)) {
          deniedSpaces.add(id);
        }
      }
    }
    final spaces = [
      for (final space in allSpaces)
        if (!space.noRepos) space.id,
    ];
    if (spaces.isEmpty) {
      // Only `no_repos` spaces (or none): nothing depends on a repository,
      // so no grant or forge question is asked.
      return deniedSpaces;
    }
    final selections = await db.spaceRepoDao.repoIdsBySpace(workspaceId);
    final linked = spaces.any((id) => selections[id] == null)
        ? await _linked(workspaceId)
        : const <String>[];
    final exposedBy = {for (final id in spaces) id: selections[id] ?? linked};
    // Only the repositories some space exposes are asked about.
    final candidates = {for (final ids in exposedBy.values) ...ids};
    if (candidates.isEmpty) {
      return deniedSpaces;
    }
    final denied = <String>{};
    try {
      final read = await _reader(workspaceId, userId);
      for (final repoId in candidates) {
        try {
          await read(repoId);
        } on Object {
          denied.add(repoId);
        }
      }
    } on Object {
      denied.addAll(candidates);
    }
    return {
      ...deniedSpaces,
      for (final MapEntry(key: id, value: ids) in exposedBy.entries)
        if (ids.any(denied.contains)) id,
    };
  }
}
