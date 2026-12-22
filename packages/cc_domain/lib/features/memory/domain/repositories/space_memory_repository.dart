import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';

/// Storage of each space's memory: its text and its attachments, in the
/// space's workspace database.
///
/// Every method names the workspace, which picks the database file; a space
/// of another workspace is simply not there. Deleting a space deletes its
/// memory, and deleting a ticket or a document (for good) deletes the
/// attachments that point at it, in the same statement.
abstract interface class SpaceMemoryRepository {
  /// The memory of [spaceId] with its attachments; [SpaceMemory.empty] when
  /// nobody wrote to it yet.
  Future<SpaceMemory> get({
    required String workspaceId,
    required String spaceId,
  });

  /// [get], again after every change of the text or the attachments.
  Stream<SpaceMemory> watch({
    required String workspaceId,
    required String spaceId,
  });

  /// Replaces the text of [spaceId]'s memory with [content], written by
  /// [updatedBy] at [updatedAt], when its revision is still
  /// [expectedRevision] (0 for a memory never saved). Returns the memory at
  /// its new revision (`expectedRevision + 1`).
  ///
  /// Throws `SpaceMemoryConflictException` (with the revision found) when
  /// the stored revision is another one: someone saved in between.
  Future<SpaceMemory> save({
    required String workspaceId,
    required String spaceId,
    required String content,
    required int expectedRevision,
    required String updatedBy,
    required DateTime updatedAt,
  });

  /// Adds [attachment] to its space's memory and returns the memory. An
  /// attachment of the same target is kept as it was (who added it and
  /// when). Throws `SpaceMemoryRefusedException`
  /// (`SpaceMemoryRefusedException.attachmentsFullKind`) when the memory
  /// already holds [maxAttachments] others; the count and the insert are one
  /// transaction.
  Future<SpaceMemory> attach({
    required String workspaceId,
    required SpaceMemoryAttachment attachment,
    required int maxAttachments,
  });

  /// Removes the attachment of [kind] [refId] from [spaceId]'s memory (a
  /// no-op when it holds none) and returns the memory.
  Future<SpaceMemory> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  });
}
