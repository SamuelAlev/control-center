import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/ports/repo_skills_port.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_scan_port.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/skills/repo_skill_catalog.dart';

/// Refuses [userId] reading the code of [repoId] in [workspaceId] by
/// throwing; returns when they may. The server passes its repository read
/// check: the person's repository grant and their own forge sign-in.
typedef RepoReadGate =
    Future<void> Function({
      required String workspaceId,
      required String userId,
      required String repoId,
    });

/// [RepoSkillsPort] over the workspace's linked checkouts.
///
/// Each repository linked to the workspace is read through [_canRead] for the
/// caller; one it refuses (for any reason) is left out. The skills of a
/// readable repository are read from its linked checkout (`Repo.path`) with
/// plain file reads, never git, and pass the same scan gate the space's repo
/// skills do ([RepoSkillCatalog]). [_workspaces] must be the server's served
/// view, which leaves out a repository whose path the server refuses.
class RepoSkillsService implements RepoSkillsPort {
  /// Creates a [RepoSkillsService].
  RepoSkillsService({
    required this._workspaces,
    required this._canRead,
    required this._scanner,
    void Function(String message)? onWarning,
  }) : _onWarning = onWarning ?? CcInfraLog.warning;

  final WorkspaceRepository _workspaces;
  final RepoReadGate _canRead;
  final SkillScanPort _scanner;
  final void Function(String message) _onWarning;

  @override
  Future<List<ListedSkill>> repoSkillsForWorkspace({
    required String workspaceId,
    required String actingUserId,
  }) async {
    final repos = [
      ...await _workspaces.watchReposForWorkspace(workspaceId).first,
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    // A fresh catalog per call: its verdict memo is keyed by repository and
    // slug, and only safe for the files it saw in this call.
    final catalog = RepoSkillCatalog(
      workspaceId: workspaceId,
      reposDir: '',
      scanner: _scanner,
      onWarning: _onWarning,
    );
    final listed = <ListedSkill>[];
    for (final repo in repos) {
      if (repo.path.isEmpty ||
          !await _readable(workspaceId, actingUserId, repo)) {
        continue;
      }
      final inspected = await catalog.inspectCheckout(
        repo: repo.name,
        root: repo.path,
        repoId: repo.id,
      );
      final entries = [...inspected.admitted]
        ..sort((a, b) => a.slug.compareTo(b.slug));
      for (final entry in entries) {
        final ref = entry.ref;
        if (ref == null) {
          continue;
        }
        listed.add(
          ListedSkill(
            ref: ref,
            name: entry.name,
            description: entry.description,
            scope: RepositorySkillScope(repoId: repo.id, repoName: repo.name),
          ),
        );
      }
    }
    return listed;
  }

  Future<bool> _readable(String workspaceId, String userId, Repo repo) async {
    try {
      await _canRead(workspaceId: workspaceId, userId: userId, repoId: repo.id);
      return true;
    } on Object {
      return false;
    }
  }
}
