import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:control_center/features/settings/providers/skill_list_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One skill an agent can be offered.
class AgentSkillOption {
  /// Creates an [AgentSkillOption].
  const AgentSkillOption({
    required this.ref,
    required this.name,
    this.description = '',
  });

  /// The skill ref stored in a spec (`slug` or `repo:<repoId>:<slug>`).
  final String ref;

  /// The skill's name.
  final String name;

  /// One line on what the skill does; empty when it states none.
  final String description;
}

/// The skills of one scope: the workspace, or one repository.
class AgentSkillGroup {
  /// Creates an [AgentSkillGroup].
  const AgentSkillGroup({required this.repoName, required this.options});

  /// The repository's name, or null for the workspace group.
  final String? repoName;

  /// The group's skills, in listing order.
  final List<AgentSkillOption> options;
}

/// The skills a workspace can offer an agent: the workspace group first,
/// then one group per linked repository the caller can read.
final agentSkillCatalogProvider = FutureProvider.autoDispose
    .family<List<AgentSkillGroup>, String>((ref, workspaceId) async {
      final workspace = await ref.watch(skillListProvider(workspaceId).future);
      final repo = await ref.watch(repoSkillsProvider(workspaceId).future);
      return agentSkillGroups(
        workspaceSlugs: [
          for (final skill in workspace)
            AgentSkillOption(
              ref: SkillRef.workspace(skill.name).toString(),
              name: skill.name,
              description: skill.description,
            ),
        ],
        repoSkills: repo,
      );
    });

/// Builds the groups: [workspaceSlugs] as the workspace group, [repoSkills]
/// grouped by repository in the order they arrive.
List<AgentSkillGroup> agentSkillGroups({
  required List<AgentSkillOption> workspaceSlugs,
  required List<ListedSkill> repoSkills,
}) {
  final byRepo = <String, List<AgentSkillOption>>{};
  final names = <String, String>{};
  for (final skill in repoSkills) {
    final scope = skill.scope;
    if (scope is! RepositorySkillScope) {
      continue;
    }
    names[scope.repoId] = scope.repoName;
    byRepo
        .putIfAbsent(scope.repoId, () => [])
        .add(
          AgentSkillOption(
            ref: skill.ref.toString(),
            name: skill.name,
            description: skill.description,
          ),
        );
  }
  return [
    AgentSkillGroup(repoName: null, options: workspaceSlugs),
    for (final MapEntry(:key, :value) in byRepo.entries)
      AgentSkillGroup(repoName: names[key], options: value),
  ];
}
