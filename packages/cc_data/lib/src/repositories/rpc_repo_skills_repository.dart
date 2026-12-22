import 'package:cc_data/src/wire_decode.dart';
import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Decodes one `skills.repoSkillsForWorkspace` entry: `ref`
/// (`repo:<repoId>:<slug>`), `name`, `description`, `repo_id`, `repo_name`
/// (or the `scope` object `ListedSkill.toJson` writes). Throws on an entry
/// whose ref is not a repository ref of its repository, which `decodeRows`
/// drops.
ListedSkill repoSkillFromWire(Map<String, dynamic> w) {
  if (w['scope'] is Map) {
    return ListedSkill.fromJson(w);
  }
  final ref = SkillRef.parse(w['ref'] as String? ?? '');
  final repoId = w['repo_id'] as String? ?? ref.repoId ?? '';
  return ListedSkill(
    ref: ref,
    name: w['name'] as String? ?? ref.slug,
    description: w['description'] as String? ?? '',
    scope: RepositorySkillScope(
      repoId: repoId,
      repoName: w['repo_name'] as String? ?? repoId,
    ),
  );
}

/// The skills the repositories linked to a workspace ship, over the
/// `skills.repoSkillsForWorkspace` op. Settings → Skills and the Agent
/// node's checklist list them beside the workspace's own skills.
class RpcRepoSkillsRepository {
  /// Creates an [RpcRepoSkillsRepository] over [_client].
  RpcRepoSkillsRepository(this._client);

  final RemoteRpcClient _client;

  /// The skills of every repository linked to [workspaceId] that the caller
  /// can read, ordered by repository name, then slug. A repository the
  /// caller cannot read is left out, not an error.
  Future<List<ListedSkill>> repoSkillsForWorkspace(String workspaceId) async {
    final data = await _client.call('skills.repoSkillsForWorkspace', {
      'workspace_id': workspaceId,
    });
    return decodeRows(
      [
        for (final row in (data['skills'] as List?) ?? const [])
          if (row is Map) row.cast<String, dynamic>(),
      ],
      repoSkillFromWire,
      what: 'repository skill',
    );
  }
}
