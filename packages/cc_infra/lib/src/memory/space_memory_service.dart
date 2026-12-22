import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException,
        ValidationException;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_attachment_reader.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_repository.dart';
import 'package:cc_domain/features/memory/domain/services/space_memory_prompt.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';

/// Whether [userId] may read ([write] false) or change ([write] true) the
/// space [spaceId] of [workspaceId]; throws the gate's own refusal when not.
///
/// The server wires the space gate its ops use (the space's grant and its
/// repositories' forge read for reading, the `post` permission for writing),
/// read as the person at the call, never a role carried from earlier.
/// [userId] is null only for a run that acts for nobody reading its own
/// space: such a run never changes a memory (the service refuses that
/// before the gate is asked).
typedef SpaceMemoryAccess =
    Future<void> Function({
      required String workspaceId,
      required String spaceId,
      required String? userId,
      required bool write,
    });

/// Who reads or changes a space memory: the principal recorded as its writer
/// and the person whose access decides.
class SpaceMemoryActor {
  /// Creates a [SpaceMemoryActor].
  const SpaceMemoryActor({required this.principal, required this.userId});

  /// A person acting through their own client.
  factory SpaceMemoryActor.person(String userId) =>
      SpaceMemoryActor(principal: UserPrincipal(userId).wire, userId: userId);

  /// An agent run: recorded as the agent, acting as its person.
  factory SpaceMemoryActor.run(AgentCaller caller) => SpaceMemoryActor(
    principal: AgentPrincipal(
      conversationId: caller.conversationId,
    ).wire,
    userId: caller.requestedByUserId,
  );

  /// The writer recorded on a save or an attachment (principal wire string).
  final String principal;

  /// The person whose access decides; null for a run that acts for nobody.
  final String? userId;
}

/// The one way a space memory is read and changed, by a person's op and by
/// a run's tool alike, and the source of the memory section of a run's
/// prompt.
///
/// Every call checks that the space is a space of the workspace, then the
/// space gate ([SpaceMemoryAccess]) as the acting person, then the limits
/// ([SpaceMemoryLimits]). Attaching also requires that the person may read
/// the ticket or document ([SpaceMemoryAttachmentReader]); a target they may
/// not read is not found, like one that does not exist. What anyone reads of
/// an attachment is only what they may read of its target.
class SpaceMemoryService implements SpaceMemoryPort, SpaceMemoryPromptPort {
  /// Creates the service.
  SpaceMemoryService({
    required this._memories,
    required this._reader,
    required this._spaces,
    required this._conversations,
    required this._access,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  final SpaceMemoryRepository _memories;
  final SpaceMemoryAttachmentReader _reader;
  final MessagingRepository _spaces;
  final ConversationRepository _conversations;
  final SpaceMemoryAccess _access;
  final DateTime Function() _clock;

  /// The memory of [spaceId] as [actor] sees it.
  Future<SpaceMemoryView> read({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryActor actor,
  }) async {
    await _admit(workspaceId, spaceId, actor, write: false);
    return _view(
      await _memories.get(workspaceId: workspaceId, spaceId: spaceId),
      actor,
    );
  }

  /// [read], again after every change of the memory. The gate is asked
  /// again before every frame: someone who lost read on the space gets the
  /// gate's refusal, which ends the stream, instead of the change.
  Stream<SpaceMemoryView> watch({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryActor actor,
  }) async* {
    await _admit(workspaceId, spaceId, actor, write: false);
    var first = true;
    yield* _memories.watch(workspaceId: workspaceId, spaceId: spaceId).asyncMap(
      (memory) async {
        if (!first) {
          await _admit(workspaceId, spaceId, actor, write: false);
        }
        first = false;
        return _view(memory, actor);
      },
    );
  }

  /// Replaces the text of [spaceId]'s memory with [content] when it is still
  /// at [expectedRevision]. Throws `SpaceMemoryConflictException` when it is
  /// not, `SpaceMemoryRefusedException` when [content] is too long.
  Future<SpaceMemoryView> save({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryActor actor,
    required String content,
    required int expectedRevision,
  }) async {
    if (expectedRevision < 0) {
      throw const ValidationException('revision must not be negative');
    }
    _checkLength(content);
    await _admit(workspaceId, spaceId, actor, write: true);
    return _save(workspaceId, spaceId, actor, content, expectedRevision);
  }

  /// Writes [content] at [expectedRevision], once the caller was admitted.
  Future<SpaceMemoryView> _save(
    String workspaceId,
    String spaceId,
    SpaceMemoryActor actor,
    String content,
    int expectedRevision,
  ) async => _view(
    await _memories.save(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: content,
      expectedRevision: expectedRevision,
      updatedBy: actor.principal,
      updatedAt: _clock(),
    ),
    actor,
  );

  /// Attaches the ticket or document [refId] of the workspace, which
  /// [actor]'s person must be able to read. Attaching a target the memory
  /// already holds changes nothing.
  Future<SpaceMemoryView> attach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryActor actor,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    final id = refId.trim();
    if (id.isEmpty) {
      throw const ValidationException('The id of the target is empty.');
    }
    await _admit(workspaceId, spaceId, actor, write: true);
    final attachment = SpaceMemoryAttachment(
      spaceId: spaceId,
      kind: kind,
      refId: id,
      addedBy: actor.principal,
      addedAt: _clock(),
    );
    final [target] = await _reader.read(
      workspaceId: workspaceId,
      actingUserId: actor.userId,
      attachments: [attachment],
    );
    if (!target.isReadable) {
      throw NotFoundException('No ${kind.wire} $id that can be read here.');
    }
    return _view(
      await _memories.attach(
        workspaceId: workspaceId,
        attachment: attachment,
        maxAttachments: SpaceMemoryLimits.maxAttachments,
      ),
      actor,
    );
  }

  /// Detaches the ticket or document [refId]; whatever became of the
  /// target, its attachment can be removed.
  Future<SpaceMemoryView> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryActor actor,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    await _admit(workspaceId, spaceId, actor, write: true);
    return _view(
      await _memories.detach(
        workspaceId: workspaceId,
        spaceId: spaceId,
        kind: kind,
        refId: refId.trim(),
      ),
      actor,
    );
  }

  @override
  Future<SpaceMemoryView> readForRun(AgentCaller caller) async => read(
    workspaceId: caller.workspaceId,
    spaceId: await _spaceOfRun(caller),
    actor: SpaceMemoryActor.run(caller),
  );

  @override
  Future<SpaceMemoryView> editForRun(
    AgentCaller caller,
    SpaceMemoryEdit edit,
  ) async {
    final spaceId = await _spaceOfRun(caller);
    final actor = SpaceMemoryActor.run(caller);
    switch (edit) {
      case SpaceMemoryReplace(:final content, :final expectedRevision):
        return save(
          workspaceId: caller.workspaceId,
          spaceId: spaceId,
          actor: actor,
          content: content,
          expectedRevision: expectedRevision,
        );
      case SpaceMemoryAppend(:final text, :final expectedRevision):
        if (text.trim().isEmpty) {
          throw const ValidationException('The text to append is empty.');
        }
        // The gate decides before anything of the memory is read.
        await _admit(caller.workspaceId, spaceId, actor, write: true);
        // Without a revision the append goes on top of whatever the text is
        // now: a save that raced it is read again once.
        for (var attempt = 0; ; attempt++) {
          final current = await _memories.get(
            workspaceId: caller.workspaceId,
            spaceId: spaceId,
          );
          if (expectedRevision != null &&
              expectedRevision != current.revision) {
            throw SpaceMemoryConflictException(
              currentRevision: current.revision,
            );
          }
          final next = current.content.trim().isEmpty
              ? text
              : '${current.content.trimRight()}'
                    '${SpaceMemoryLimits.appendSeparator}$text';
          _checkLength(next);
          try {
            return await _save(
              caller.workspaceId,
              spaceId,
              actor,
              next,
              current.revision,
            );
          } on SpaceMemoryConflictException {
            if (expectedRevision != null || attempt > 0) {
              rethrow;
            }
          }
        }
    }
  }

  @override
  Future<SpaceMemoryView> attachForRun(
    AgentCaller caller, {
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async => attach(
    workspaceId: caller.workspaceId,
    spaceId: await _spaceOfRun(caller),
    actor: SpaceMemoryActor.run(caller),
    kind: kind,
    refId: refId,
  );

  @override
  Future<SpaceMemoryView> detachForRun(
    AgentCaller caller, {
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async => detach(
    workspaceId: caller.workspaceId,
    spaceId: await _spaceOfRun(caller),
    actor: SpaceMemoryActor.run(caller),
    kind: kind,
    refId: refId,
  );

  @override
  Future<String?> promptSectionFor({
    required String workspaceId,
    required String conversationId,
    required String? actingUserId,
  }) async {
    final conversation = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    if (conversation == null) {
      return null;
    }
    final memory = await _memories.get(
      workspaceId: workspaceId,
      spaceId: conversation.spaceId,
    );
    if (memory.isEmpty) {
      return null;
    }
    return renderSpaceMemorySection(
      SpaceMemoryView(
        memory: memory,
        attachments: await _reader.read(
          workspaceId: workspaceId,
          actingUserId: actingUserId,
          attachments: memory.attachments,
        ),
      ),
    );
  }

  /// The space of the caller's own conversation.
  Future<String> _spaceOfRun(AgentCaller caller) async {
    final conversation = await _conversations.getById(
      workspaceId: caller.workspaceId,
      conversationId: caller.conversationId,
    );
    if (conversation == null) {
      throw const NotFoundException('The conversation of this run is gone.');
    }
    return conversation.spaceId;
  }

  /// The space must be one of the workspace's, and the space gate must let
  /// [actor] read it, or change it for a [write]. A run that acts for no
  /// person only reads: nobody's permission stands behind a change.
  Future<void> _admit(
    String workspaceId,
    String spaceId,
    SpaceMemoryActor actor, {
    required bool write,
  }) async {
    if (write && actor.userId == null) {
      throw const SpaceMemoryRefusedException(
        'This run acts for no person, so it may read the space memory but '
        'not change it. Say what should be remembered in your answer '
        'instead.',
        kind: SpaceMemoryRefusedException.requiresPersonKind,
      );
    }
    final space = await _spaces.getSpaceById(workspaceId, spaceId);
    if (space == null || space.workspaceId != workspaceId) {
      throw NotFoundException('Space $spaceId not found.');
    }
    await _access(
      workspaceId: workspaceId,
      spaceId: spaceId,
      userId: actor.userId,
      write: write,
    );
  }

  static void _checkLength(String content) {
    if (content.length > SpaceMemoryLimits.maxContentChars) {
      throw SpaceMemoryRefusedException(
        'The space memory text is ${content.length} characters long; it '
        'holds at most ${SpaceMemoryLimits.maxContentChars}. Keep it short '
        'and attach a document for longer material.',
        kind: SpaceMemoryRefusedException.tooLongKind,
      );
    }
  }

  Future<SpaceMemoryView> _view(
    SpaceMemory memory,
    SpaceMemoryActor actor,
  ) async => SpaceMemoryView(
    memory: memory,
    attachments: await _reader.read(
      workspaceId: memory.workspaceId,
      actingUserId: actor.userId,
      attachments: memory.attachments,
    ),
  );
}
