import 'package:cc_domain/features/pipelines/domain/builtin/builtin_agent_nodes.dart';
import 'package:collection/collection.dart';

/// What a reviewer for one role is told about itself: the system prompt text
/// and the workspace skills it is offered.
class ReviewRoleBrief {
  /// Creates a [ReviewRoleBrief].
  const ReviewRoleBrief({
    required this.role,
    required this.prompt,
    this.skills,
    this.agent,
  });

  /// The role as it was asked for (`security`, `flutter widgets`).
  final String role;

  /// System prompt text for the reviewer.
  final String prompt;

  /// Workspace skill slugs offered to the reviewer; null offers every skill.
  final List<String>? skills;

  /// The built-in agent the role matched, or null for a role none covers.
  final BuiltInAgent? agent;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReviewRoleBrief &&
          role == other.role &&
          prompt == other.prompt &&
          const ListEquality<String>().equals(skills, other.skills) &&
          agent == other.agent;

  @override
  int get hashCode => Object.hash(
    role,
    prompt,
    skills == null ? null : const ListEquality<String>().hash(skills),
    agent,
  );
}

/// Resolves a review role label to its brief.
///
/// A role naming one of the built-in reviewers (by its name or a word that
/// belongs to its field) gets that agent's prompt and skills; any other role
/// gets a short brief built from the label itself, with every skill offered.
/// Shared by `dispatch_reviewers` and anything else that starts a reviewer
/// for a role.
class ReviewerMatchingService {
  /// Creates a [ReviewerMatchingService].
  const ReviewerMatchingService();

  /// The word stems that send a role to each built-in agent, checked in this
  /// order: the first agent with a stem that starts one of the role's words
  /// wins (`perf` matches `Performance`, `doc` matches `docs`).
  static const List<(BuiltInAgent, List<String>)> _stems = [
    (
      BuiltInAgent.security,
      ['secur', 'vuln', 'auth', 'crypto', 'privacy', 'threat'],
    ),
    (
      BuiltInAgent.performance,
      ['perf', 'latency', 'speed', 'memory', 'efficien'],
    ),
    (BuiltInAgent.qa, ['qa', 'test', 'quality', 'regression', 'coverage']),
    (
      BuiltInAgent.architect,
      ['architect', 'design', 'structur', 'layer', 'pattern'],
    ),
    (BuiltInAgent.librarian, ['doc', 'librar', 'readme', 'writing']),
    (BuiltInAgent.lead, ['lead', 'consolidat', 'verif']),
    (
      BuiltInAgent.engineer,
      ['engineer', 'code', 'correct', 'implement', 'logic', 'bug'],
    ),
  ];

  /// Words that start with a stem but name another field.
  static const Set<String> _notTheField = {
    'author',
    'authors',
    'authored',
    'docker',
    'dockerfile',
  };

  static final RegExp _wordSplit = RegExp(r'[^a-z0-9]+');

  /// The brief for [role]. Matching ignores case and surrounding space and
  /// looks at whole words: `latest` is not a test and `misleading` is not the
  /// lead.
  ReviewRoleBrief briefFor(String role) {
    final label = role.trim();
    final words = [
      for (final w in label.toLowerCase().split(_wordSplit))
        if (w.isNotEmpty && !_notTheField.contains(w)) w,
    ];
    for (final (agent, stems) in _stems) {
      if (words.any((w) => w == agent.name || stems.any(w.startsWith))) {
        return ReviewRoleBrief(
          role: label,
          prompt: agent.prompt,
          skills: agent.skills,
          agent: agent,
        );
      }
    }
    final name = label.isEmpty ? 'Reviewer' : label;
    return ReviewRoleBrief(
      role: label,
      prompt:
          '# $name\n\n'
          'You review this change in the role "$name". Focus on what that '
          'role is responsible for, cite `path:line` for every finding and '
          'tag its severity.',
    );
  }
}
