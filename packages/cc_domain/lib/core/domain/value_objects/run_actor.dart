import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// Who a run is: the agent of one conversation, and what it runs on.
///
/// Built from the conversation (its run settings, instructions and skills;
/// a child conversation's brief as [task]) or, for a checker, from the
/// checker's settings. It is what the dispatch path takes in place of a
/// stored agent: nothing here outlives the conversation.
class RunActor {
  /// Creates a [RunActor].
  RunActor({
    required this.workspaceId,
    required this.conversationId,
    required this.settings,
    this.role = RunRole.agent,
    this.instructions,
    this.skills,
    this.task,
    this.parentRunId,
    this.readOnly = false,
  }) {
    if (workspaceId.isEmpty) {
      throw ArgumentError('RunActor.workspaceId must not be empty');
    }
    if (conversationId.isEmpty) {
      throw ArgumentError('RunActor.conversationId must not be empty');
    }
    final brief = task;
    if (brief != null && brief.trim().isEmpty) {
      throw ArgumentError('RunActor.task must be null or non-empty');
    }
    final parent = parentRunId;
    if (parent != null && parent.isEmpty) {
      throw ArgumentError('RunActor.parentRunId must be null or non-empty');
    }
  }

  /// The workspace the conversation belongs to.
  final String workspaceId;

  /// The conversation whose agent runs.
  final String conversationId;

  /// The lane, model and effort the run uses.
  final RunSettings settings;

  /// What the run does in [conversationId].
  final RunRole role;

  /// Extra system prompt text (a pipeline Agent node's prompt, a child
  /// conversation's instructions), or null.
  final String? instructions;

  /// The skill refs offered to the run (`slug` for a workspace skill,
  /// `repo:<repoId>:<slug>` for a repository's). Null offers every skill.
  final List<String>? skills;

  /// A child conversation's brief (its task, with the instructions its
  /// spawning agent gave), on every run of the child: another agent's text,
  /// which the prompt renders as data inside the wake-data envelope. Null on
  /// a root and for a checker.
  final String? task;

  /// The run that started this one (the spawning run of a child's first
  /// run), or null.
  final String? parentRunId;

  /// Whether the run is confined to the read-only run profile (a read-only
  /// child, or a checker).
  final bool readOnly;

  /// Whether this run checks the conversation's work.
  bool get isChecker => role == RunRole.checker;

  /// Copy with new [settings] (a retry on another model).
  RunActor withSettings(RunSettings settings) => RunActor(
    workspaceId: workspaceId,
    conversationId: conversationId,
    settings: settings,
    role: role,
    instructions: instructions,
    skills: skills,
    task: task,
    parentRunId: parentRunId,
    readOnly: readOnly,
  );

  /// Copy confined to the read-only run profile.
  RunActor asReadOnly() => RunActor(
    workspaceId: workspaceId,
    conversationId: conversationId,
    settings: settings,
    role: role,
    instructions: instructions,
    skills: skills,
    task: task,
    parentRunId: parentRunId,
    readOnly: true,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RunActor &&
          workspaceId == other.workspaceId &&
          conversationId == other.conversationId &&
          settings == other.settings &&
          role == other.role &&
          instructions == other.instructions &&
          _sameList(skills, other.skills) &&
          task == other.task &&
          parentRunId == other.parentRunId &&
          readOnly == other.readOnly;

  @override
  int get hashCode => Object.hash(
    workspaceId,
    conversationId,
    settings,
    role,
    instructions,
    skills == null ? null : Object.hashAll(skills!),
    task,
    parentRunId,
    readOnly,
  );

  static bool _sameList(List<String>? a, List<String>? b) {
    if (a == null || b == null) {
      return a == b;
    }
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }
}
