import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';

/// Where a skill lives: the workspace, or one linked repository.
sealed class SkillScope {
  const SkillScope();

  /// The wire form: `{kind: workspace}` or
  /// `{kind: repository, repo_id, repo_name}`.
  Map<String, dynamic> toJson();

  /// Reads [toJson]'s form. Throws [FormatException] on an unknown kind or a
  /// repository scope without its id.
  static SkillScope fromJson(Map<String, dynamic> json) {
    switch (json['kind']) {
      case WorkspaceSkillScope.kind:
        return const WorkspaceSkillScope();
      case RepositorySkillScope.kind:
        final repoId = json['repo_id'];
        if (repoId is! String || repoId.isEmpty) {
          throw const FormatException('A repository skill scope needs repo_id');
        }
        return RepositorySkillScope(
          repoId: repoId,
          repoName: json['repo_name'] as String? ?? repoId,
        );
      default:
        throw FormatException('Unknown skill scope "${json['kind']}"');
    }
  }
}

/// A workspace-wide skill (`<workspace>/skills/<slug>`).
final class WorkspaceSkillScope extends SkillScope {
  /// Creates a [WorkspaceSkillScope].
  const WorkspaceSkillScope();

  /// The wire kind.
  static const String kind = 'workspace';

  @override
  Map<String, dynamic> toJson() => {'kind': kind};

  @override
  bool operator ==(Object other) => other is WorkspaceSkillScope;

  @override
  int get hashCode => kind.hashCode;
}

/// A skill a linked repository ships.
final class RepositorySkillScope extends SkillScope {
  /// Creates a [RepositorySkillScope].
  RepositorySkillScope({required this.repoId, required this.repoName}) {
    if (repoId.isEmpty) {
      throw ArgumentError('RepositorySkillScope.repoId must not be empty');
    }
  }

  /// The wire kind.
  static const String kind = 'repository';

  /// The workspace's id of the repository.
  final String repoId;

  /// The repository's display name (`owner/name` or the folder name).
  final String repoName;

  @override
  Map<String, dynamic> toJson() => {
    'kind': kind,
    'repo_id': repoId,
    'repo_name': repoName,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RepositorySkillScope &&
          repoId == other.repoId &&
          repoName == other.repoName;

  @override
  int get hashCode => Object.hash(kind, repoId, repoName);
}

/// One skill as a skill list shows it: its ref, what its `SKILL.md` says
/// about itself, and where it lives.
class ListedSkill {
  /// Creates a [ListedSkill]. The [ref] and the [scope] must agree: a
  /// workspace ref in the workspace scope, a repository ref in that
  /// repository's scope.
  ListedSkill({
    required this.ref,
    required this.name,
    required this.description,
    required this.scope,
  }) {
    final agrees = switch (scope) {
      WorkspaceSkillScope() => ref.isWorkspace,
      RepositorySkillScope(:final repoId) => ref.repoId == repoId,
    };
    if (!agrees) {
      throw ArgumentError('ListedSkill: ref $ref is not in scope $scope');
    }
  }

  /// Reads [toJson]'s form.
  factory ListedSkill.fromJson(Map<String, dynamic> json) => ListedSkill(
    ref: SkillRef.parse(json['ref'] as String? ?? ''),
    name: json['name'] as String? ?? '',
    description: json['description'] as String? ?? '',
    scope: SkillScope.fromJson(
      (json['scope'] as Map?)?.cast<String, dynamic>() ?? const {},
    ),
  );

  /// The ref a run's skill selection names it by.
  final SkillRef ref;

  /// The name from the skill's frontmatter, else its slug.
  final String name;

  /// The description from the skill's frontmatter; may be empty.
  final String description;

  /// Where the skill lives.
  final SkillScope scope;

  /// The wire form.
  Map<String, dynamic> toJson() => {
    'ref': ref.format(),
    'name': name,
    'description': description,
    'scope': scope.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListedSkill &&
          ref == other.ref &&
          name == other.name &&
          description == other.description &&
          scope == other.scope;

  @override
  int get hashCode => Object.hash(ref, name, description, scope);
}
