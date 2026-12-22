import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';

/// Reads the skills the repositories linked to a workspace ship.
///
/// Server side. Behind the `skills.repoSkillsForWorkspace` op: the Agent
/// node's checklist and Settings → Skills list these beside the workspace's
/// own skills.
abstract interface class RepoSkillsPort {
  /// The skills of every repository linked to [workspaceId] that
  /// [actingUserId] can read (the forge read check), each read from the
  /// repository's linked checkout (`.agents/skills`, `.claude/skills`,
  /// `.opencode/skills`, `skills`) behind the skill scan gate. A repository
  /// that cannot be read is left out, not an error. Every entry has a
  /// [RepositorySkillScope]; ordered by repository name, then skill slug.
  Future<List<ListedSkill>> repoSkillsForWorkspace({
    required String workspaceId,
    required String actingUserId,
  });
}
