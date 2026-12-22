import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/thread_summary.dart';

/// Repository for space conversations (the [Conversation] streams inside a
/// space).
///
/// Every method is workspace-scoped: `workspaceId` is required and reads filter
/// on it, so a foreign conversation is simply not found (workspace-isolation
/// invariant). Conversation ids are UUIDs but that is NOT the isolation
/// boundary.
///
/// A child conversation (one another conversation's agent started) is a row
/// like any other with `parent_conversation_id` set. It is created only by
/// [insertChildWithinCap]; [ensure] and every "default conversation" pick
/// roots only.
abstract interface class ConversationRepository {
  /// Idempotently ensures the space has at least one root conversation,
  /// creating
  /// an UNTITLED one in [Mode.chat] when empty (the title model names it from
  /// its first human message). Safe to call on every space open.
  Future<Conversation> ensure({
    required String workspaceId,
    required String spaceId,
  });

  /// Creates a new root conversation in [spaceId]. When [anchorMessageId] is
  /// set
  /// the new conversation is a thread anchored to that sibling message (one
  /// level deep; the anchor must live in an unanchored conversation of the
  /// same space — validated at the RPC op). [mode] is the mode its runs work
  /// under. [runSettings] is what its agent runs on (null: the
  /// workspace default); [instructions] and [skills] come from a pipeline
  /// step's Agent nodes and are null for a conversation a person opens.
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
    String? anchorMessageId,
    String? createdByPrincipalId,
  });

  /// Inserts the child conversation [child] (its parent, depth, state, task
  /// and title set) into the tree rooted at [rootConversationId], counting
  /// that tree's children that are not stopped in the same transaction as
  /// the insert, so overlapping spawns cannot both pass the count.
  ///
  /// Throws `ConcurrencyConflictException` with code `agent_roster_full`
  /// when the tree already has [maxChildren] such children, and with code
  /// `agent_title_taken` when a sibling already has the title
  /// (case-insensitive; the unique index is the backstop). Throws
  /// `WorkspaceMismatchException` when the parent is not a conversation of
  /// [Conversation.workspaceId] in the child's space and the root's tree.
  Future<Conversation> insertChildWithinCap({
    required Conversation child,
    required String rootConversationId,
    required int maxChildren,
  });

  /// The direct children of [parentConversationId], oldest first, stopped
  /// and archived ones included.
  Future<List<Conversation>> childrenOf({
    required String workspaceId,
    required String parentConversationId,
  });

  /// The tree rooted at [rootConversationId]: the root first, then every
  /// descendant (both depths), oldest first. Empty when there is no such
  /// root in the workspace.
  Future<List<Conversation>> treeOf({
    required String workspaceId,
    required String rootConversationId,
  });

  /// The root of [conversationId]'s tree (itself for a root), or null when
  /// the conversation is not in the workspace.
  Future<Conversation?> rootOf({
    required String workspaceId,
    required String conversationId,
  });

  /// Sets the state of the child [conversationId] to [to] only when it is
  /// one of [from], in one statement. Returns whether the row changed:
  /// false for a root, an unknown id, or a state outside [from] (a stop
  /// that landed first is never overwritten).
  Future<bool> setSubAgentState({
    required String workspaceId,
    required String conversationId,
    required Set<SubAgentState> from,
    required SubAgentState to,
  });

  /// Every child conversation of the workspace, oldest first (boot
  /// recovery reads them).
  Future<List<Conversation>> listChildrenForWorkspace({
    required String workspaceId,
  });

  /// Marks every `running` child of the workspace `idle`: at boot no run is
  /// live, so none can still be running. Returns how many changed.
  Future<int> settleRunningChildrenAtBoot({required String workspaceId});

  /// Archives the root [rootConversationId] and every descendant in one
  /// transaction (`status = archived`, `archived_at`); returns the ids
  /// archived, root first. Throws `ChildConversationRefusedException`
  /// (`conversation_child_archive`) when [rootConversationId] is a child.
  Future<List<String>> archiveTree({
    required String workspaceId,
    required String rootConversationId,
  });

  /// Reopens the root [rootConversationId] and every descendant in one
  /// transaction; a `running` or `queued` child becomes `idle`. Returns the
  /// ids reopened, root first. Throws `ChildConversationRefusedException`
  /// (`conversation_child_archive`) when [rootConversationId] is a child.
  Future<List<String>> reopenTree({
    required String workspaceId,
    required String rootConversationId,
  });

  /// Sets the run settings the conversation's agent runs on from its next
  /// run; null falls back to the workspace default. Rejects on
  /// cross-workspace mismatch.
  Future<void> setRunSettings({
    required String workspaceId,
    required String conversationId,
    required RunSettings? runSettings,
  });

  /// Sets the extra system prompt text and the skill selection the
  /// conversation's agent runs with (a pipeline step's resolved agent).
  /// Null [instructions] clears the text; null [skills] offers every skill.
  /// Rejects on cross-workspace mismatch.
  Future<void> setAgentDefinition({
    required String workspaceId,
    required String conversationId,
    required String? instructions,
    required List<String>? skills,
  });

  /// Renames a conversation. Rejects on cross-workspace mismatch. A child's
  /// new title must be unique among its siblings (case-insensitive):
  /// `ConcurrencyConflictException` with code `agent_title_taken` otherwise.
  Future<void> rename({
    required String workspaceId,
    required String conversationId,
    required String title,
  });

  /// Sets the mode the conversation's runs work under. Rejects on
  /// cross-workspace mismatch.
  Future<void> setMode({
    required String workspaceId,
    required String conversationId,
    required Mode mode,
  });

  /// Archives (closes) a conversation. Messages are kept and the conversation
  /// is reopenable. Rejects on cross-workspace mismatch. A root with
  /// children goes through [archiveTree] / [reopenTree].
  Future<void> setStatus({
    required String workspaceId,
    required String conversationId,
    required ConversationStatus status,
  });

  /// One conversation by id, scoped to the workspace (null when not found /
  /// foreign).
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  });

  /// All conversations in a space (active first, oldest first), scoped;
  /// children included unless [rootsOnly].
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
    bool rootsOnly = false,
  });

  /// Watches the conversations in a space, scoped; children included (a
  /// client nests them under their parent).
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  });

  /// A live rollup of every thread in the space: reply count, newest reply and
  /// the distinct senders, each keyed by the message it is anchored to.
  ///
  /// ONE subscription for the whole space rather than one per thread — the
  /// feed renders an indicator under any message that started a thread, and a
  /// busy space can hold dozens.
  Stream<List<ThreadSummary>> watchThreadSummaries({
    required String workspaceId,
    required String spaceId,
  });
}

/// The server's conversation store archiving a tree as its space's archive
/// takes it: marked ([Conversation.archivedWithSpace]), which is how the
/// space's restore knows it from a tree a person archived. Implemented by
/// the server's store beside [ConversationRepository], and handed to what
/// carries trees as its own dependency.
abstract interface class SpaceTreeArchive {
  /// [ConversationRepository.archiveTree], marked as the space's archive.
  /// A conversation already archived keeps its time and its mark;
  /// [ConversationRepository.reopenTree] clears the mark.
  Future<List<String>> archiveTreeWithSpace({
    required String workspaceId,
    required String rootConversationId,
  });
}
