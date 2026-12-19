import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_control_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/space_factory.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/catalog/rebac_ops.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:cc_server_core/src/pipelines/control_plane_caller.dart';

/// What happens after a space's repository selection was stored: release the
/// worktrees of dropped repositories, provision the added ones. [before] is
/// the selection the edit replaced.
typedef SpaceReposChanged =
    Future<void> Function({
      required String workspaceId,
      required String spaceId,
      required List<String>? before,
      required List<String>? repoIds,
    });

/// Spaces and conversations, changed as one person: the implementation of
/// [SpaceControlPort] behind the `messaging.*` and `conversation.*` client
/// ops and the agent tools.
///
/// Every gate a caller passes lives here, so the op and the tool cannot
/// differ: the workspace, the space read gate ([PrDataGate.requireSpace]),
/// the space's own permissions ([SpaceRepoAccess.requirePermission]) and
/// `run` on an agent.
class SpaceControlService implements SpaceControlPort {
  /// Creates the service.
  SpaceControlService({
    required this._messaging,
    required this._spaceData,
    required this._spaceRepoAccess,
    required this._rebac,
    required this._rebacRepository,
    this._conversations,
    this._documents,
    this._eventBus,
    this.repoLessSpacesOnly = false,
    this._roleOf,
  });

  /// Reads a member's role at the call. The RPC dispatcher has already
  /// checked a person's own call; an agent's tool call reaches this service
  /// with only the member its run acts for, who may since have been removed
  /// or made read-only. Null on a host without identity wiring.
  final WorkspaceRoleOf? _roleOf;

  /// Refuses a [userId] who is no longer a member, and a read-only member
  /// on a [write].
  Future<void> _asMember(
    String workspaceId,
    String userId, {
    required bool write,
  }) => requireWorkspaceMember(_roleOf, workspaceId, userId, write: write);

  final MessagingRepository _messaging;
  final PrDataGate _spaceData;
  final SpaceRepoAccess _spaceRepoAccess;
  final RebacEngine _rebac;
  final RebacRepository _rebacRepository;
  final ConversationRepository? _conversations;
  final DocumentRepository? _documents;
  final DomainEventBus? _eventBus;

  /// Whether this host checks out no repositories at all (the demo): a space
  /// naming any is refused.
  final bool repoLessSpacesOnly;

  /// Run after [setSpaceRepos] stored a selection. Wired once by the host
  /// that owns the provisioner; unset, the selection is stored and nothing
  /// else happens.
  SpaceReposChanged? reposChanged;

  /// An indexed point lookup: this gates every messaging op and watch.
  Future<bool> spaceInWorkspace(String workspaceId, String spaceId) async =>
      await _messaging.getSpaceById(workspaceId, spaceId) != null;

  /// The space gate: [workspaceId]'s, a review space only for a caller who
  /// may see its pull request, and any space only for a caller who may read
  /// every repository it exposes.
  Future<void> requireSpace(
    String workspaceId,
    String spaceId,
    String userId,
  ) async {
    if (!await spaceInWorkspace(workspaceId, spaceId)) {
      throw const WorkspaceMismatchException(
        'Space belongs to a different workspace',
      );
    }
    await _spaceData.requireSpace(workspaceId, userId, spaceId);
  }

  /// One of the space's own permissions: reading a space (`view`) is not
  /// posting to it (`post`), handing it to someone (`share`) or removing it
  /// (`delete`).
  ///
  /// Posting is also reading, so it passes the whole space gate first.
  /// Managing is not: a workspace admin may hand over or remove a private
  /// space they cannot read (the schema gives them `share` and `delete`, not
  /// `view`), and neither returns the space's content.
  Future<void> requirePermission(
    String workspaceId,
    String spaceId,
    String userId,
    String permission,
  ) async {
    if (permission == 'share' || permission == 'delete') {
      if (!await spaceInWorkspace(workspaceId, spaceId)) {
        throw const WorkspaceMismatchException(
          'Space belongs to a different workspace',
        );
      }
    } else {
      await requireSpace(workspaceId, spaceId, userId);
    }
    await _spaceRepoAccess.requirePermission(
      workspaceId,
      userId,
      spaceId,
      permission,
    );
  }

  /// Putting an agent to work needs `run` on it: a private agent is its
  /// owner's (and the admins'), not something to seat by knowing its id.
  Future<void> requireAgentRun(
    String workspaceId,
    String agentId,
    String userId,
  ) async {
    if (!await _rebac.check(
      workspaceId,
      RebacSubject.user(userId),
      RebacObject.agent(agentId),
      'run',
    )) {
      throw const AuthException('You cannot run this agent.');
    }
  }

  /// A conversation's content is its space's: [workspaceId]'s, and the space
  /// gate for [userId] over the space the conversation itself names, never
  /// one the caller names. Null when this host keeps no conversations.
  Future<Conversation?> requireConversation(
    String workspaceId,
    String conversationId,
    String userId,
  ) async {
    final repo = _conversations;
    if (repo == null) {
      return null;
    }
    final conv = await repo.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (conv == null || conv.workspaceId != workspaceId) {
      throw const WorkspaceMismatchException(
        'Conversation belongs to a different workspace',
      );
    }
    await requireSpace(workspaceId, conv.spaceId, userId);
    return conv;
  }

  ConversationRepository get _conversationRepo =>
      _conversations ??
      (throw const ValidationException('This server keeps no conversations.'));

  @override
  Future<Space> createSpace({
    required String workspaceId,
    required String userId,
    required String name,
    required List<String> agentIds,
    Mode mode = Mode.chat,
    bool isPrivate = false,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
    String? pipelineRunId,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    if (repoLessSpacesOnly &&
        ((repoIds?.isNotEmpty ?? false) ||
            (repoBranches?.isNotEmpty ?? false))) {
      throw const ValidationException(
        'Repository worktrees require a real server.',
      );
    }
    for (final agentId in agentIds) {
      await requireAgentRun(workspaceId, agentId, userId);
    }
    // Through [SpaceFactory], the same chokepoint the in-process
    // `MessagingService` uses, so the row and its `SpaceCreated` stay one
    // operation. A space created without the event never provisions its
    // checkout: the room sits behind the "preparing workspace" gate forever
    // and the composer's sends stay parked.
    Future<Space> create() =>
        SpaceFactory(repository: _messaging, eventBus: _eventBus).create(
          workspaceId,
          name,
          agentIds,
          mode: mode,
          pipelineRunId: pipelineRunId,
          // The creating human joins as a first-class participant (their own
          // read cursor); identity comes from the caller's session or the
          // run's grant, never an argument.
          createdByUserId: userId,
          // Absent: all workspace repos. An EMPTY list: none at all.
          repoIds: repoLessSpacesOnly ? const <String>[] : repoIds,
          // The base branch each selected repo's worktree is cut from, keyed
          // by repo id. Absent: the repo's own default branch.
          repoBranches: repoBranches,
          isHidden: isHidden,
        );
    // One unit with the row: a private space is never, not even for the
    // length of a second write, listed to the whole workspace, and a failure
    // leaves no public space behind.
    return !isPrivate
        ? create()
        : _rebacRepository.transaction(workspaceId, () async {
            final created = await create();
            await _rebacRepository.deleteTuple(
              workspaceId,
              RebacObject.space(created.id),
              'editor',
              RebacSubject.workspaceMembers(workspaceId),
            );
            return created;
          });
  }

  @override
  Future<Space> readableSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    await _asMember(workspaceId, userId, write: false);
    await requireSpace(workspaceId, spaceId, userId);
    return (await _messaging.getSpaceById(workspaceId, spaceId)) ??
        (throw const NotFoundException('Space not found.'));
  }

  @override
  Future<void> checkSpacePermission({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String permission,
  }) async {
    await _asMember(workspaceId, userId, write: false);
    return requirePermission(workspaceId, spaceId, userId, permission);
  }

  @override
  Future<void> renameSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String name,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requirePermission(workspaceId, spaceId, userId, 'post');
    await _messaging.updateSpaceName(workspaceId, spaceId, name);
  }

  @override
  Future<void> setSpaceArchived({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required bool archived,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requirePermission(workspaceId, spaceId, userId, 'post');
    if (!archived) {
      await _messaging.unarchiveSpace(workspaceId, spaceId);
      return;
    }
    await _messaging.archiveSpace(workspaceId, spaceId);
    // Deliberately no SpaceDeleted: archiving is a reversible hide, so
    // nothing (worktree GC, retention sweeps) may tear the space's resources
    // down, since restore expects them intact. SpaceArchived only lets a
    // running environment stop; it destroys nothing.
    _eventBus?.publish(
      SpaceArchived(
        spaceId: spaceId,
        workspaceId: workspaceId,
        occurredAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<SpaceDeletionImpact> deletionImpact({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    await _asMember(workspaceId, userId, write: false);
    await requirePermission(workspaceId, spaceId, userId, 'delete');
    final space = await _messaging.getSpaceById(workspaceId, spaceId);
    if (space == null) {
      throw const NotFoundException('Space not found.');
    }
    final conversations = await _conversations?.listForSpace(
      workspaceId: workspaceId,
      spaceId: spaceId,
    );
    final participants = await _messaging.getParticipants(workspaceId, spaceId);
    return SpaceDeletionImpact(
      spaceName: space.name,
      conversations: conversations?.length ?? 0,
      participants: participants.length,
    );
  }

  @override
  Future<void> deleteSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requirePermission(workspaceId, spaceId, userId, 'delete');
    await _messaging.deleteSpace(workspaceId, spaceId);
    // Let listeners (worktree GC) tear down per-conversation resources.
    _eventBus?.publish(
      SpaceDeleted(
        spaceId: spaceId,
        workspaceId: workspaceId,
        occurredAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> setSpaceRepos({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required List<String>? repoIds,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requireSpace(workspaceId, spaceId, userId);
    // What the space checked out BEFORE the edit, so an unchanged save costs
    // nothing.
    final before = await _messaging.spaceRepoSelection(workspaceId, spaceId);
    await _messaging.setSpaceRepos(workspaceId, spaceId, repoIds);
    await reposChanged?.call(
      workspaceId: workspaceId,
      spaceId: spaceId,
      before: before,
      repoIds: repoIds,
    );
  }

  @override
  Future<void> addAgent({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String agentId,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requirePermission(workspaceId, spaceId, userId, 'post');
    await requireAgentRun(workspaceId, agentId, userId);
    await _messaging.addParticipant(workspaceId, spaceId, agentId);
  }

  @override
  Future<void> removeParticipant({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String principalId,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requirePermission(workspaceId, spaceId, userId, 'post');
    // An agent's seat goes with `post`. A person's seat is their access:
    // taking someone else's away is sharing in reverse.
    if (principalId != userId) {
      final seats = await _rebacRepository.tuplesForObject(
        workspaceId,
        RebacObject.space(spaceId),
      );
      if (seats.any(
        (t) => t.subject.type == 'user' && t.subject.id == principalId,
      )) {
        await _spaceRepoAccess.requirePermission(
          workspaceId,
          userId,
          spaceId,
          'share',
        );
      }
    }
    await _messaging.removeParticipant(workspaceId, spaceId, principalId);
  }

  @override
  Future<void> shareSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String subjectType,
    required String subjectId,
    required String relation,
    bool revoke = false,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    if (!await spaceInWorkspace(workspaceId, spaceId)) {
      throw const WorkspaceMismatchException(
        'Space belongs to a different workspace',
      );
    }
    final args = <String, dynamic>{
      'object_type': 'space',
      'object_id': spaceId,
      'relation': relation,
      'subject_type': subjectType,
      'subject_id': subjectId,
    };
    // The `rebac.grant` / `rebac.revoke` door itself: the share permission,
    // the schema's own rules for who may hold which relation, and a subject
    // that belongs to this workspace.
    await (revoke ? rebacRevoke : rebacGrant)(
      rebac: _rebac,
      rebacRepository: _rebacRepository,
      documentRepository: _documents,
      eventBus: _eventBus,
      workspaceId: workspaceId,
      userId: userId,
      args: args,
    );
  }

  @override
  Future<List<Conversation>> listConversations({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    await _asMember(workspaceId, userId, write: false);
    await requireSpace(workspaceId, spaceId, userId);
    return _conversationRepo.listForSpace(
      workspaceId: workspaceId,
      spaceId: spaceId,
    );
  }

  @override
  Future<Conversation> createConversation({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String title,
    Mode? mode,
    String? anchorMessageId,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requireSpace(workspaceId, spaceId, userId);
    final repo = _conversationRepo;
    // Thread anchoring (validated here, one chokepoint): the anchor message
    // must live in a conversation OF THIS space, and that conversation must
    // itself be unanchored, since threads never nest. Without a named mode a
    // thread works under the conversation it hangs off (a thread in a review
    // stays read-only) and any other conversation starts in chat.
    var resolved = mode ?? Mode.chat;
    if (anchorMessageId != null) {
      final anchor = await _messaging.getMessageById(
        workspaceId,
        anchorMessageId,
      );
      if (anchor == null || anchor.spaceId != spaceId) {
        throw const NotFoundException(
          'Anchor message not found in this space.',
        );
      }
      final parent = await repo.getById(
        workspaceId: workspaceId,
        conversationId: anchor.conversationId,
      );
      if (parent == null) {
        throw const NotFoundException(
          'Anchor message not found in this space.',
        );
      }
      if (parent.anchorMessageId != null) {
        throw const ValidationException('Threads cannot nest.');
      }
      if (mode == null) {
        resolved = parent.mode;
      }
    }
    return repo.create(
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: resolved,
      anchorMessageId: anchorMessageId,
      createdByPrincipalId: userId,
    );
  }

  @override
  Future<Conversation> readableConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
  }) async {
    await _asMember(workspaceId, userId, write: false);
    return await requireConversation(workspaceId, conversationId, userId) ??
        (throw const ValidationException(
          'This server keeps no conversations.',
        ));
  }

  @override
  Future<void> renameConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required String title,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requireConversation(workspaceId, conversationId, userId);
    await _conversationRepo.rename(
      workspaceId: workspaceId,
      conversationId: conversationId,
      title: title,
    );
  }

  @override
  Future<void> setConversationMode({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required Mode mode,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requireConversation(workspaceId, conversationId, userId);
    await _conversationRepo.setMode(
      workspaceId: workspaceId,
      conversationId: conversationId,
      mode: mode,
    );
  }

  @override
  Future<void> setConversationArchived({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required bool archived,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requireConversation(workspaceId, conversationId, userId);
    await _conversationRepo.setStatus(
      workspaceId: workspaceId,
      conversationId: conversationId,
      status: archived
          ? ConversationStatus.archived
          : ConversationStatus.active,
    );
  }
}
