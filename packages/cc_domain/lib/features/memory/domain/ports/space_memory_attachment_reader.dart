import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';

/// Looks up what a space memory's attachments point at, as one person may
/// see it.
///
/// [read] answers one view per attachment, in order: the target's title,
/// state and a bounded excerpt when the person may read it
/// ([SpaceMemoryAttachmentView.readable]), [SpaceMemoryAttachmentView.missing]
/// when the target is gone and [SpaceMemoryAttachmentView.notReadable] when
/// they may not read it. `actingUserId` null is a run that acts for nobody:
/// it reads only what is open to every member of the workspace.
abstract interface class SpaceMemoryAttachmentReader {
  /// The views of [attachments] for [actingUserId] in [workspaceId].
  Future<List<SpaceMemoryAttachmentView>> read({
    required String workspaceId,
    required String? actingUserId,
    required List<SpaceMemoryAttachment> attachments,
  });
}
