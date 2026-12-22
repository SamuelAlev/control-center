import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';

/// A change of a space memory's text.
sealed class SpaceMemoryEdit {
  const SpaceMemoryEdit();
}

/// Replaces the text with [content] when its revision is still
/// [expectedRevision].
final class SpaceMemoryReplace extends SpaceMemoryEdit {
  /// Creates a [SpaceMemoryReplace].
  const SpaceMemoryReplace({
    required this.content,
    required this.expectedRevision,
  });

  /// The new text.
  final String content;

  /// The revision the writer read.
  final int expectedRevision;
}

/// Adds [text] at the end of the memory text, after
/// [SpaceMemoryLimits.appendSeparator]. With [expectedRevision] the append
/// is refused when someone saved since; without it, it goes on top of
/// whatever the text is.
final class SpaceMemoryAppend extends SpaceMemoryEdit {
  /// Creates a [SpaceMemoryAppend].
  const SpaceMemoryAppend({required this.text, this.expectedRevision});

  /// The text to add.
  final String text;

  /// The revision the writer read, or null to append to the latest.
  final int? expectedRevision;
}

/// How a run's tools reach the memory of the run's own space: the space of
/// the caller's conversation, never one the call names.
///
/// Each method acts as the person the run acts for
/// ([AgentCaller.requestedByUserId]; null for a run nobody asked for) and
/// records the agent (`agent:<conversationId>`) as the writer.
/// Refusals are `AppException`s: `SpaceMemoryConflictException`,
/// `SpaceMemoryRefusedException`, `NotFoundException` for a target the
/// person may not read, `ValidationException` for a bad argument.
abstract interface class SpaceMemoryPort {
  /// The memory as the run's person sees it.
  Future<SpaceMemoryView> readForRun(AgentCaller caller);

  /// Applies [edit] to the memory text.
  Future<SpaceMemoryView> editForRun(AgentCaller caller, SpaceMemoryEdit edit);

  /// Attaches the ticket or document [refId].
  Future<SpaceMemoryView> attachForRun(
    AgentCaller caller, {
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  });

  /// Detaches the ticket or document [refId].
  Future<SpaceMemoryView> detachForRun(
    AgentCaller caller, {
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  });
}

/// The space-memory section of a run's prompt.
abstract interface class SpaceMemoryPromptPort {
  /// The section for a run of [conversationId] acting for [actingUserId]
  /// (null: a run that acts for nobody), rendered as data; null when the
  /// conversation's space keeps no memory.
  Future<String?> promptSectionFor({
    required String workspaceId,
    required String conversationId,
    required String? actingUserId,
  });
}
