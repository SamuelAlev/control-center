import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';

/// A conversation (message stream) inside a space.
///
/// A space owns the worktree, participants, autonomy, takeover and
/// provisioning; a [Conversation] owns a stream of messages, the agent run
/// sessions bound to it and the [mode] its runs work under. Conversations in a space are flat equals — there is
/// no primary stream. A conversation whose [anchorMessageId] is set is a
/// **thread**: it is anchored to one message of a sibling conversation in the
/// same space, starts with a fresh agent context seeded by that message, and
/// threads never nest ([isThread]).
///
/// A conversation has exactly one agent, which runs on [runSettings] (else
/// the workspace default) with its [instructions] and [skills] (a pipeline
/// step's Agent nodes, or what a spawning agent gave a child).
///
/// A conversation whose [parentConversationId] is set is a **child**: another
/// conversation's agent started it with `spawn_agent` in the same space. A
/// child has a purpose [title] unique (case-insensitive) among its parent's
/// children, a [task] (its brief), a [subAgentState], a [spawnDepth] of 1 or
/// 2, and is always [Mode.chat]. A root (a person, a pipeline, a ticket or a
/// bridge started it) has depth 0 and none of those.
class Conversation {
  /// Creates a [Conversation].
  Conversation({
    required this.id,
    required this.workspaceId,
    required this.spaceId,
    required this.title,
    this.status = ConversationStatus.active,
    this.mode = Mode.chat,
    this.anchorMessageId,
    this.createdByPrincipalId,
    this.archivedAt,
    this.archivedWithSpace = false,
    this.runSettings,
    this.instructions,
    List<String>? skills,
    this.parentConversationId,
    this.spawnDepth = 0,
    this.subAgentState,
    this.task,
    this.readOnly = false,
    this.requestedByUserId,
    this.createdByRunId,
    required this.createdAt,
    required this.updatedAt,
  }) : skills = skills == null ? null : List.unmodifiable(skills) {
    if (id.isEmpty) {
      throw ArgumentError('Conversation id must not be empty');
    }
    if (spaceId.isEmpty) {
      throw ArgumentError('Conversation spaceId must not be empty');
    }
    final text = instructions;
    if (text != null && text.trim().isEmpty) {
      throw ArgumentError(
        'Conversation instructions must be null or non-empty',
      );
    }
    if (this.skills?.any((ref) => ref.trim().isEmpty) ?? false) {
      throw ArgumentError('Conversation skills must not hold an empty ref');
    }
    if (spawnDepth < 0 || spawnDepth > maxSpawnDepth) {
      throw ArgumentError.value(spawnDepth, 'spawnDepth', 'out of range');
    }
    final parent = parentConversationId;
    if (parent != null) {
      if (parent.isEmpty || parent == id) {
        throw ArgumentError('A child conversation needs another parent');
      }
      if (spawnDepth == 0 || subAgentState == null) {
        throw ArgumentError('A child conversation has a depth and a state');
      }
      if ((task ?? '').trim().isEmpty) {
        throw ArgumentError('A child conversation has a task');
      }
      if (anchorMessageId != null || mode != Mode.chat) {
        throw ArgumentError('A child conversation is a chat, never a thread');
      }
      if (title.trim().isEmpty) {
        throw ArgumentError('A child conversation has a title');
      }
    } else if (spawnDepth != 0 ||
        subAgentState != null ||
        task != null ||
        readOnly) {
      throw ArgumentError(
        'A root conversation has no depth, state, task or read-only flag',
      );
    }
    final requester = requestedByUserId;
    if (requester != null && requester.isEmpty) {
      throw ArgumentError('Conversation requestedByUserId must not be empty');
    }
    final spawner = createdByRunId;
    if (spawner != null && spawner.isEmpty) {
      throw ArgumentError('Conversation createdByRunId must not be empty');
    }
  }

  /// The deepest a child conversation sits: a root spawns depth 1, depth 1
  /// spawns depth 2, depth 2 cannot spawn.
  static const int maxSpawnDepth = 2;

  /// Unique identifier. Always its own uuid — there is no main-conversation
  /// aliasing to the space id.
  final String id;

  /// Owning workspace (isolation scope). Nullable to mirror the space's
  /// `workspaceId`.
  final String? workspaceId;

  /// The space this conversation lives inside.
  final String spaceId;

  /// Human-readable title. Sentence case.
  final String title;

  /// Lifecycle status (active / archived).
  final ConversationStatus status;

  /// The mode this conversation's runs work under: their sandbox, tool
  /// allow-list and prompt block. Conversations of one space share its
  /// worktree and can still differ here, so a review stays read-only beside
  /// the conversation that fixes what it found.
  final Mode mode;

  /// Id of the message this conversation is anchored to, when it is a thread.
  /// Non-null ⇒ [isThread]; the anchor lives in a sibling conversation of the
  /// same space and seeds the thread's fresh agent context.
  final String? anchorMessageId;

  /// Principal that opened this conversation, when known.
  final String? createdByPrincipalId;

  /// When the conversation was archived; null while it is active.
  final DateTime? archivedAt;

  /// Whether its space's archive archived it (a root's tree): the space's
  /// restore reopens exactly these. False for a conversation a person
  /// archived, and once it is reopened.
  final bool archivedWithSpace;

  /// The lane, model and effort its agent runs on; null falls back to the
  /// workspace default. A change applies from the next run.
  final RunSettings? runSettings;

  /// Extra system prompt text for its agent (a pipeline step's Agent nodes,
  /// a child's instructions from its spawner); null for a conversation a
  /// person opened.
  final String? instructions;

  /// The skill refs offered to its runs (`slug` for a workspace skill,
  /// `repo:<repoId>:<slug>` for a repository's); null offers every skill.
  final List<String>? skills;

  /// The conversation whose agent started this one; null for a root.
  final String? parentConversationId;

  /// 0 for a root, 1 for a root's child, 2 for a grandchild.
  final int spawnDepth;

  /// Where a child's agent stands; null on a root.
  final SubAgentState? subAgentState;

  /// A child's brief; null on a root.
  final String? task;

  /// Whether a child's runs are confined to the read-only run profile.
  /// Always false on a root.
  final bool readOnly;

  /// A child: the person the spawning run acted for (its own runs act for
  /// them). Null on a root and for a child a bot run spawned.
  final String? requestedByUserId;

  /// A child: the run that spawned it. Null on a root.
  final String? createdByRunId;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime updatedAt;

  /// Whether this conversation is a thread anchored to a sibling message.
  /// One level deep: threads never anchor to threads.
  bool get isThread => anchorMessageId != null;

  /// Whether the conversation is archived (closed).
  bool get isArchived => status.isArchived;

  /// Whether another conversation's agent started this one.
  bool get isChild => parentConversationId != null;

  /// Whether this conversation's agent may start child conversations.
  bool get canSpawn => spawnDepth < maxSpawnDepth;

  /// Returns a copy with optional overrides.
  Conversation copyWith({
    String? id,
    String? workspaceId,
    String? spaceId,
    String? title,
    ConversationStatus? status,
    Mode? mode,
    String? anchorMessageId,
    bool removeAnchorMessageId = false,
    String? createdByPrincipalId,
    bool removeCreatedByPrincipalId = false,
    DateTime? archivedAt,
    bool removeArchivedAt = false,
    bool? archivedWithSpace,
    RunSettings? runSettings,
    bool removeRunSettings = false,
    String? instructions,
    bool removeInstructions = false,
    List<String>? skills,
    bool removeSkills = false,
    SubAgentState? subAgentState,
    String? task,
    bool? readOnly,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Conversation(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      spaceId: spaceId ?? this.spaceId,
      title: title ?? this.title,
      status: status ?? this.status,
      mode: mode ?? this.mode,
      anchorMessageId: removeAnchorMessageId
          ? null
          : (anchorMessageId ?? this.anchorMessageId),
      createdByPrincipalId: removeCreatedByPrincipalId
          ? null
          : (createdByPrincipalId ?? this.createdByPrincipalId),
      archivedAt: removeArchivedAt ? null : (archivedAt ?? this.archivedAt),
      archivedWithSpace: archivedWithSpace ?? this.archivedWithSpace,
      runSettings: removeRunSettings ? null : (runSettings ?? this.runSettings),
      instructions: removeInstructions
          ? null
          : (instructions ?? this.instructions),
      skills: removeSkills ? null : (skills ?? this.skills),
      parentConversationId: parentConversationId,
      spawnDepth: spawnDepth,
      subAgentState: subAgentState ?? this.subAgentState,
      task: task ?? this.task,
      readOnly: readOnly ?? this.readOnly,
      requestedByUserId: requestedByUserId,
      createdByRunId: createdByRunId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Conversation &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          spaceId == other.spaceId &&
          title == other.title &&
          status == other.status &&
          mode == other.mode &&
          anchorMessageId == other.anchorMessageId &&
          createdByPrincipalId == other.createdByPrincipalId &&
          archivedAt == other.archivedAt &&
          archivedWithSpace == other.archivedWithSpace &&
          runSettings == other.runSettings &&
          instructions == other.instructions &&
          _sameSkills(skills, other.skills) &&
          parentConversationId == other.parentConversationId &&
          spawnDepth == other.spawnDepth &&
          subAgentState == other.subAgentState &&
          task == other.task &&
          readOnly == other.readOnly &&
          requestedByUserId == other.requestedByUserId &&
          createdByRunId == other.createdByRunId &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode => Object.hashAll([
    id,
    workspaceId,
    spaceId,
    title,
    status,
    mode,
    anchorMessageId,
    createdByPrincipalId,
    archivedAt,
    archivedWithSpace,
    runSettings,
    instructions,
    skills == null ? null : Object.hashAll(skills!),
    parentConversationId,
    spawnDepth,
    subAgentState,
    task,
    readOnly,
    requestedByUserId,
    createdByRunId,
    createdAt,
    updatedAt,
  ]);

  static bool _sameSkills(List<String>? a, List<String>? b) {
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
