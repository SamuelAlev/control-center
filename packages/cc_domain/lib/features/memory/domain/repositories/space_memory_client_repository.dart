import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';

/// A space memory as the signed-in person sees it, and whether they may
/// change it.
class SpaceMemorySnapshot {
  /// Creates a [SpaceMemorySnapshot].
  const SpaceMemorySnapshot({required this.view, required this.canEdit});

  /// The memory, each attachment as the person may read it.
  final SpaceMemoryView view;

  /// Whether the server lets the person save, attach and detach.
  final bool canEdit;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceMemorySnapshot &&
          other.view == view &&
          other.canEdit == canEdit;

  @override
  int get hashCode => Object.hash(view, canEdit);
}

/// How a client reads and changes a space's memory over the server's
/// `spaceMemory.*` ops. The server decides who may do what; a refusal is an
/// exception (`SpaceMemoryConflictException`, `SpaceMemoryRefusedException`,
/// or the transport's own error).
abstract interface class SpaceMemoryClientRepository {
  /// The live memory of [spaceId] in [workspaceId].
  Stream<SpaceMemorySnapshot> watch({
    required String workspaceId,
    required String spaceId,
  });

  /// Saves [content] when the memory is still at [revision] (0 for a memory
  /// nobody wrote yet).
  Future<SpaceMemorySnapshot> save({
    required String workspaceId,
    required String spaceId,
    required String content,
    required int revision,
  });

  /// Attaches the ticket or document [refId] of the workspace.
  Future<SpaceMemorySnapshot> attach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  });

  /// Detaches the ticket or document [refId].
  Future<SpaceMemorySnapshot> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  });
}
