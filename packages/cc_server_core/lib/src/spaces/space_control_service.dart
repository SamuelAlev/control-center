import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        AgentBusRefusedException,
        AuthException,
        ChildConversationRefusedException,
        NotFoundException,
        SpaceArchivedException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_control_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/messaging/domain/services/space_factory.dart';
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

  /// Archives and reopens a conversation tree with its runs: stops them
  /// first. Wired once by the host that runs child conversations; unset (a
  /// host without a dispatch stack, so without runs), the tree's rows are
  /// archived or reopened alone.
  SubAgentPort? trees;

  final AgentBusLimits _busLimits = const AgentBusLimits();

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

  /// Whether [userId] may post in [spaceId] ([requirePermission] `post`).
  Future<bool> mayPost(
    String workspaceId,
    String spaceId,
    String userId,
  ) async {
    try {
      await requirePermission(workspaceId, spaceId, userId, 'post');
      return true;
    } on AuthException {
      return false;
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
    // Through [SpaceFactory], the same chokepoint the in-process
    // `MessagingService` uses, so the row and its `SpaceCreated` stay one
    // operation. A space created without the event never provisions its
    // checkout: the room sits behind the "preparing workspace" gate forever
    // and the composer's sends stay parked.
    Future<Space> create() =>
        SpaceFactory(repository: _messaging, eventBus: _eventBus).create(
          workspaceId,
          name,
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
      // The trees the space's archive took reopen first; one archived before
      // it stays archived. The space's own mark goes only once they did, so
      // a restore that failed half-way is retried whole.
      await _carryTrees(workspaceId, spaceId, archive: false);
      await _messaging.unarchiveSpace(workspaceId, spaceId);
      return;
    }
    // Stamped once: an archive repeated or retried keeps the first time.
    await _messaging.archiveSpace(workspaceId, spaceId);
    // Its conversation trees go with it, through the one chokepoint: their
    // runs stop, their wakes end, and nothing starts in them until the
    // space is restored ([SpaceArchivedException]). Each is marked as the
    // space's archive, which is what its restore reopens.
    await _carryTrees(workspaceId, spaceId, archive: true);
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

  /// Archives every conversation tree of [spaceId] through the tree
  /// chokepoint ([SubAgentPort.setTreeArchived]), marked as the space's
  /// archive (`withSpace`), or, when not [archive], reopens every tree that
  /// mark is on (the trees the space's archive took; one a person archived
  /// before it, or while it was archived, is not marked and stays archived).
  /// An archive goes through the trees already archived too: their marks
  /// stay, and a run an earlier archive failed to stop is stopped now, so a
  /// repeated archive converges. Every tree is tried even when one fails;
  /// the first failure is thrown at the end. Without the chokepoint
  /// ([trees], always wired by the server) nothing is carried.
  Future<void> _carryTrees(
    String workspaceId,
    String spaceId, {
    required bool archive,
  }) async {
    final conversations = _conversations;
    final trees = this.trees;
    if (conversations == null || trees == null) {
      return;
    }
    final failures = <(Object, StackTrace)>[];
    for (final root in await conversations.listForSpace(
      workspaceId: workspaceId,
      spaceId: spaceId,
      rootsOnly: true,
    )) {
      if (!archive && !(root.isArchived && root.archivedWithSpace)) {
        continue;
      }
      try {
        await trees.setTreeArchived(
          workspaceId: workspaceId,
          conversationId: root.id,
          archived: archive,
          withSpace: true,
        );
      } on Object catch (e, st) {
        failures.add((e, st));
      }
    }
    if (failures.isNotEmpty) {
      Error.throwWithStackTrace(failures.first.$1, failures.first.$2);
    }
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
    // Its conversation trees go with it: their runs stop and their wakes end
    // first, as an archive does, so nothing keeps working in a deleted space.
    await _carryTrees(workspaceId, spaceId, archive: true);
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
  Future<void> removeParticipant({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String participantUserId,
  }) async {
    await _asMember(workspaceId, userId, write: true);
    await requirePermission(workspaceId, spaceId, userId, 'post');
    // A person's seat is their access: taking someone else's away is
    // sharing in reverse.
    if (participantUserId != userId) {
      final seats = await _rebacRepository.tuplesForObject(
        workspaceId,
        RebacObject.space(spaceId),
      );
      if (seats.any(
        (t) => t.subject.type == 'user' && t.subject.id == participantUserId,
      )) {
        await _spaceRepoAccess.requirePermission(
          workspaceId,
          userId,
          spaceId,
          'share',
        );
      }
    }
    await _messaging.removeParticipant(workspaceId, spaceId, participantUserId);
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
    required bool rootsOnly,
  }) async {
    await _asMember(workspaceId, userId, write: false);
    await requireSpace(workspaceId, spaceId, userId);
    return _conversationRepo.listForSpace(
      workspaceId: workspaceId,
      spaceId: spaceId,
      rootsOnly: rootsOnly,
    );
  }

  @override
  Future<Conversation> createConversation({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String title,
    required RunSettings? runSettings,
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
      // Without settings the workspace default runs it.
      runSettings: runSettings,
      instructions: null,
      skills: null,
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
    final conversation = await requireConversation(
      workspaceId,
      conversationId,
      userId,
    );
    final parentId = conversation?.parentConversationId;
    if (parentId != null) {
      // A child's title is its address: the rules of a spawn's title hold
      // (length, reserved names, one key among its siblings); the index is
      // the backstop for a race.
      final refusal = _busLimits.checkTitle(
        title,
        siblings: await _conversationRepo.childrenOf(
          workspaceId: workspaceId,
          parentConversationId: parentId,
        ),
        exceptConversationId: conversationId,
      );
      if (refusal != null) {
        throw AgentBusRefusedException(refusal.message, kind: refusal.kind);
      }
    }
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
    final conversation = await requireConversation(
      workspaceId,
      conversationId,
      userId,
    );
    if (conversation?.isChild ?? false) {
      throw const ChildConversationRefusedException(
        'A child conversation is always a chat.',
        kind: ChildConversationRefusedException.childModeKind,
      );
    }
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
    final conversation = await requireConversation(
      workspaceId,
      conversationId,
      userId,
    );
    // The one chokepoint for the op and the agent tool: a tree goes as one,
    // its runs stopped first; a child alone is refused.
    if (conversation?.isChild ?? false) {
      throw const ChildConversationRefusedException(
        'A child conversation is archived and reopened with its root.',
        kind: ChildConversationRefusedException.childArchiveKind,
      );
    }
    // A tree of an archived space reopens with the space, never alone.
    if (!archived &&
        conversation != null &&
        (await _messaging.getSpaceById(
              workspaceId,
              conversation.spaceId,
            ))?.archivedAt !=
            null) {
      throw const SpaceArchivedException();
    }
    final trees = this.trees;
    if (trees != null) {
      try {
        await trees.setTreeArchived(
          workspaceId: workspaceId,
          conversationId: conversationId,
          archived: archived,
          withSpace: false,
        );
      } on AgentBusRefusedException catch (e) {
        if (e.code != AgentBusRefusal.busyKind) {
          rethrow;
        }
        throw const AgentBusRefusedException(
          'This conversation is busy starting or stopping work; try again in '
          'a moment.',
          kind: AgentBusRefusal.busyKind,
        );
      }
    } else if (archived) {
      await _conversationRepo.archiveTree(
        workspaceId: workspaceId,
        rootConversationId: conversationId,
      );
    } else {
      await _conversationRepo.reopenTree(
        workspaceId: workspaceId,
        rootConversationId: conversationId,
      );
    }
  }
}
