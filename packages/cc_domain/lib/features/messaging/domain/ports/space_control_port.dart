import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';

/// What deleting a space takes with it, for the approval card and the
/// result: counted by the server, never taken from the caller.
class SpaceDeletionImpact {
  /// Creates a [SpaceDeletionImpact].
  const SpaceDeletionImpact({
    required this.spaceName,
    required this.conversations,
    required this.participants,
  });

  /// The space's name.
  final String spaceName;

  /// How many conversations the space holds.
  final int conversations;

  /// How many people sit in it.
  final int participants;
}

/// Creating, changing and removing spaces and conversations as one person.
///
/// The one implementation behind the client ops (`messaging.*`,
/// `conversation.*`) and the agent tools: every method takes the person it
/// acts for (`userId`) and runs that person's own checks (workspace, the
/// space gate, the space's own permissions). An agent
/// tool passes the person its run acts for, so an agent never does what that
/// person could not.
///
/// A space the person may not reach answers as a missing one
/// (`WorkspaceMismatchException`, `AuthException`, `NotFoundException`).
abstract interface class SpaceControlPort {
  /// Creates a space and announces it (`SpaceCreated`), seated with
  /// [userId]. [repoIds] null checks out every workspace
  /// repository, an empty list none. A private space is the person's alone
  /// until shared.
  Future<Space> createSpace({
    required String workspaceId,
    required String userId,
    required String name,
    Mode mode = Mode.chat,
    bool isPrivate = false,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
    String? pipelineRunId,
  });

  /// The space, after the read gate for [userId].
  Future<Space> readableSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  });

  /// Refuses unless [userId] holds [permission] (`view`, `post`, `share`,
  /// `delete`) on the space.
  Future<void> checkSpacePermission({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String permission,
  });

  /// Renames a space (`post`).
  Future<void> renameSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String name,
  });

  /// Archives or restores a space (`post`). Archiving destroys nothing.
  Future<void> setSpaceArchived({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required bool archived,
  });

  /// What [deleteSpace] would remove, after the same `delete` check.
  Future<SpaceDeletionImpact> deletionImpact({
    required String workspaceId,
    required String userId,
    required String spaceId,
  });

  /// Deletes a space (`delete`) and announces it (`SpaceDeleted`).
  Future<void> deleteSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  });

  /// Sets which repositories a space checks out: null for all, empty for
  /// none. Worktrees of dropped repositories are released, added ones
  /// provisioned.
  Future<void> setSpaceRepos({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required List<String>? repoIds,
  });

  /// Removes the person [participantUserId] from a space (`post`; a seat
  /// other than the caller's own also takes `share`).
  Future<void> removeParticipant({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String participantUserId,
  });

  /// Grants ([revoke] false) or takes away a relation on a space for a
  /// person or a workspace's members (`share`).
  Future<void> shareSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String subjectType,
    required String subjectId,
    required String relation,
    bool revoke = false,
  });

  /// The conversations of a space, after the read gate; with [rootsOnly]
  /// none of its child conversations.
  Future<List<Conversation>> listConversations({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required bool rootsOnly,
  });

  /// Creates a conversation in a space. With [anchorMessageId] it is a
  /// thread on that message; [mode] null takes the anchored conversation's
  /// mode, or chat. [runSettings] (checked runnable by the caller) are the
  /// conversation's own; null runs it on the workspace default.
  Future<Conversation> createConversation({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String title,
    required RunSettings? runSettings,
    Mode? mode,
    String? anchorMessageId,
  });

  /// The conversation, after its space's read gate for [userId].
  Future<Conversation> readableConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
  });

  /// Renames a conversation.
  Future<void> renameConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required String title,
  });

  /// Sets the mode a conversation's runs work under.
  Future<void> setConversationMode({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required Mode mode,
  });

  /// Archives or reopens a conversation. Messages are kept.
  Future<void> setConversationArchived({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required bool archived,
  });
}
