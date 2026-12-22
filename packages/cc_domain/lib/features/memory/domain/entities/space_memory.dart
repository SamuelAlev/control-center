import 'package:collection/collection.dart';

/// What a space memory attachment points at: a ticket or a document of the
/// space's workspace.
enum SpaceMemoryAttachmentKind {
  /// A ticket.
  ticket,

  /// A document (text, board or blocks).
  document;

  /// The stored and wire name.
  String get wire => name;

  /// Parses [raw], or null when it names no kind.
  static SpaceMemoryAttachmentKind? tryFromWire(String? raw) =>
      values.where((k) => k.name == raw).firstOrNull;
}

/// The limits of a space memory, enforced by the service that writes it and
/// by the renderer that puts it into a run's prompt.
abstract final class SpaceMemoryLimits {
  /// The longest memory text, in characters. A memory is curated context,
  /// not a document: longer material belongs in a document attached to it.
  static const int maxContentChars = 65536;

  /// The most attachments one space memory holds.
  static const int maxAttachments = 20;

  /// The most memory text a run's prompt carries; the rest is cut with a
  /// note naming `read_space_memory`.
  static const int promptContentChars = 12000;

  /// The longest excerpt of one attachment in a run's prompt.
  static const int excerptChars = 600;

  /// The longest attachment title in a run's prompt.
  static const int titleChars = 200;

  /// The most characters the attachments of one memory take in a run's
  /// prompt (titles, states and excerpts); attachments past it are counted,
  /// not shown.
  static const int promptAttachmentChars = 12000;

  /// What `append` puts between the memory text and the appended text.
  static const String appendSeparator = '\n\n';
}

/// One reference a space memory holds: a ticket or a document of the same
/// workspace, added by [addedBy] (a principal wire string: `user:<id>` or
/// `agent:<conversationId>`).
class SpaceMemoryAttachment {
  /// Creates a [SpaceMemoryAttachment].
  SpaceMemoryAttachment({
    required this.spaceId,
    required this.kind,
    required this.refId,
    required this.addedBy,
    required this.addedAt,
  }) {
    if (spaceId.trim().isEmpty) {
      throw ArgumentError.value(spaceId, 'spaceId', 'Must not be empty');
    }
    if (refId.trim().isEmpty) {
      throw ArgumentError.value(refId, 'refId', 'Must not be empty');
    }
    if (addedBy.trim().isEmpty) {
      throw ArgumentError.value(addedBy, 'addedBy', 'Must not be empty');
    }
  }

  /// The space whose memory holds it.
  final String spaceId;

  /// What [refId] names.
  final SpaceMemoryAttachmentKind kind;

  /// The ticket's or the document's id.
  final String refId;

  /// Who attached it (principal wire string).
  final String addedBy;

  /// When it was attached.
  final DateTime addedAt;

  /// Whether this names the same target as [kind] and [refId].
  bool names(SpaceMemoryAttachmentKind kind, String refId) =>
      this.kind == kind && this.refId == refId;

  /// The order attachments are listed and rendered in: oldest first, then by
  /// kind and id, so the same set always reads the same.
  static int compare(SpaceMemoryAttachment a, SpaceMemoryAttachment b) {
    final byTime = a.addedAt.compareTo(b.addedAt);
    if (byTime != 0) {
      return byTime;
    }
    final byKind = a.kind.index.compareTo(b.kind.index);
    return byKind != 0 ? byKind : a.refId.compareTo(b.refId);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceMemoryAttachment &&
          spaceId == other.spaceId &&
          kind == other.kind &&
          refId == other.refId &&
          addedBy == other.addedBy &&
          addedAt == other.addedAt;

  @override
  int get hashCode => Object.hash(spaceId, kind, refId, addedBy, addedAt);
}

/// A space's memory: a markdown text every run in the space receives as data,
/// plus attachments that point at tickets and documents.
///
/// [revision] is the text's optimistic-concurrency token: 0 while the space
/// has no text yet, then one more per save. Attaching and detaching do not
/// move it. [attachments] are kept in [SpaceMemoryAttachment.compare] order.
class SpaceMemory {
  /// Creates a [SpaceMemory].
  SpaceMemory({
    required this.workspaceId,
    required this.spaceId,
    required this.content,
    required this.revision,
    this.updatedBy,
    this.updatedAt,
    List<SpaceMemoryAttachment> attachments = const [],
  }) : attachments = List.unmodifiable(
         <SpaceMemoryAttachment>[...attachments]
           ..sort(SpaceMemoryAttachment.compare),
       ) {
    if (workspaceId.trim().isEmpty) {
      throw ArgumentError.value(
        workspaceId,
        'workspaceId',
        'Must not be empty',
      );
    }
    if (spaceId.trim().isEmpty) {
      throw ArgumentError.value(spaceId, 'spaceId', 'Must not be empty');
    }
    if (revision < 0) {
      throw ArgumentError.value(revision, 'revision', 'Must not be negative');
    }
    if (revision == 0 && (content.isNotEmpty || updatedBy != null)) {
      throw ArgumentError.value(
        revision,
        'revision',
        'A memory that was never saved has no text and no author',
      );
    }
    for (final attachment in this.attachments) {
      if (attachment.spaceId != spaceId) {
        throw ArgumentError.value(
          attachment.spaceId,
          'attachments',
          'An attachment of another space',
        );
      }
    }
  }

  /// The memory of a space nobody wrote to yet: no text, revision 0.
  factory SpaceMemory.empty({
    required String workspaceId,
    required String spaceId,
    List<SpaceMemoryAttachment> attachments = const [],
  }) => SpaceMemory(
    workspaceId: workspaceId,
    spaceId: spaceId,
    content: '',
    revision: 0,
    attachments: attachments,
  );

  /// The space's workspace.
  final String workspaceId;

  /// The space.
  final String spaceId;

  /// The memory text (markdown).
  final String content;

  /// The text's revision (0 before the first save).
  final int revision;

  /// Who saved the text last (principal wire string); null before the first
  /// save.
  final String? updatedBy;

  /// When the text was saved last; null before the first save.
  final DateTime? updatedAt;

  /// The tickets and documents the memory points at, in
  /// [SpaceMemoryAttachment.compare] order.
  final List<SpaceMemoryAttachment> attachments;

  /// Whether there is nothing to show: no text and no attachment.
  bool get isEmpty => content.trim().isEmpty && attachments.isEmpty;

  /// This memory with [attachments] instead of its own.
  SpaceMemory withAttachments(List<SpaceMemoryAttachment> attachments) =>
      SpaceMemory(
        workspaceId: workspaceId,
        spaceId: spaceId,
        content: content,
        revision: revision,
        updatedBy: updatedBy,
        updatedAt: updatedAt,
        attachments: attachments,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceMemory &&
          workspaceId == other.workspaceId &&
          spaceId == other.spaceId &&
          content == other.content &&
          revision == other.revision &&
          updatedBy == other.updatedBy &&
          updatedAt == other.updatedAt &&
          const ListEquality<SpaceMemoryAttachment>().equals(
            attachments,
            other.attachments,
          );

  @override
  int get hashCode => Object.hash(
    workspaceId,
    spaceId,
    content,
    revision,
    updatedBy,
    updatedAt,
    Object.hashAll(attachments),
  );
}

/// Whether the person a reader asks for can see an attachment's target.
enum SpaceMemoryAttachmentAvailability {
  /// The target exists and the person may read it.
  readable,

  /// The target is gone (deleted, or in the trash).
  missing,

  /// The target exists but the person may not read it (or the run acts for
  /// nobody and the target is not open to every member).
  notReadable;

  /// The wire name.
  String get wire => switch (this) {
    readable => 'readable',
    missing => 'missing',
    notReadable => 'not_readable',
  };

  /// The availability [raw] names, or null for an unknown name.
  static SpaceMemoryAttachmentAvailability? tryFromWire(String raw) =>
      values.where((a) => a.wire == raw).firstOrNull;
}

/// An attachment as one person sees it: its target's title, state and a
/// bounded excerpt when they may read it, nothing of the target otherwise.
class SpaceMemoryAttachmentView {
  /// A readable target: its [title], [state] (a ticket's status, a
  /// document's kind) and an [excerpt] (null when the target has no readable
  /// text, such as a board).
  SpaceMemoryAttachmentView.readable({
    required this.attachment,
    required String this.title,
    required String this.state,
    this.excerpt,
  }) : availability = SpaceMemoryAttachmentAvailability.readable;

  /// A target that is gone.
  SpaceMemoryAttachmentView.missing(this.attachment)
    : availability = SpaceMemoryAttachmentAvailability.missing,
      title = null,
      state = null,
      excerpt = null;

  /// A target the person may not read.
  SpaceMemoryAttachmentView.notReadable(this.attachment)
    : availability = SpaceMemoryAttachmentAvailability.notReadable,
      title = null,
      state = null,
      excerpt = null;

  /// The attachment.
  final SpaceMemoryAttachment attachment;

  /// Whether the person may read the target.
  final SpaceMemoryAttachmentAvailability availability;

  /// The target's title; null unless [isReadable].
  final String? title;

  /// The target's state; null unless [isReadable].
  final String? state;

  /// The start of the target's text; null unless [isReadable] and the
  /// target has text.
  final String? excerpt;

  /// Whether the person may read the target.
  bool get isReadable =>
      availability == SpaceMemoryAttachmentAvailability.readable;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceMemoryAttachmentView &&
          attachment == other.attachment &&
          availability == other.availability &&
          title == other.title &&
          state == other.state &&
          excerpt == other.excerpt;

  @override
  int get hashCode =>
      Object.hash(attachment, availability, title, state, excerpt);
}

/// A space memory as one person (or the person a run acts for) sees it.
class SpaceMemoryView {
  /// Creates a [SpaceMemoryView]. [attachments] follow
  /// `memory.attachments`, one view each.
  SpaceMemoryView({
    required this.memory,
    required List<SpaceMemoryAttachmentView> attachments,
  }) : attachments = List.unmodifiable(attachments) {
    if (attachments.length != memory.attachments.length) {
      throw ArgumentError.value(
        attachments.length,
        'attachments',
        'One view per attachment of the memory',
      );
    }
  }

  /// The memory.
  final SpaceMemory memory;

  /// One view per attachment, in the memory's order.
  final List<SpaceMemoryAttachmentView> attachments;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceMemoryView &&
          memory == other.memory &&
          const ListEquality<SpaceMemoryAttachmentView>().equals(
            attachments,
            other.attachments,
          );

  @override
  int get hashCode => Object.hash(memory, Object.hashAll(attachments));
}
