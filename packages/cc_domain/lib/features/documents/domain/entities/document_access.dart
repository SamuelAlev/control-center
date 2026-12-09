import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';

/// Resolved Zanzibar capabilities for a caller on one [Document].
class DocumentCapabilities {
  /// Creates a [DocumentCapabilities].
  const DocumentCapabilities({
    this.canView = false,
    this.canEdit = false,
    this.canShare = false,
    this.canDelete = false,
  });

  /// All-denied sentinel.
  static const DocumentCapabilities none = DocumentCapabilities();

  /// Whether the caller may read the document.
  final bool canView;

  /// Whether the caller may edit the document.
  final bool canEdit;

  /// Whether the caller may manage ReBAC grants on the document.
  final bool canShare;

  /// Whether the caller may soft-delete, restore, or purge the document.
  final bool canDelete;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentCapabilities &&
          runtimeType == other.runtimeType &&
          canView == other.canView &&
          canEdit == other.canEdit &&
          canShare == other.canShare &&
          canDelete == other.canDelete;

  @override
  int get hashCode => Object.hash(canView, canEdit, canShare, canDelete);
}

/// One grant displayed in the Share dialog (direct or inherited from an ancestor).
class DocumentGrantView {
  /// Creates a [DocumentGrantView].
  const DocumentGrantView({
    required this.tuple,
    this.inherited = false,
    this.sourceDocumentId,
    this.sourceDocumentTitle,
  });

  /// Underlying ReBAC tuple.
  final RebacTuple tuple;

  /// True when inherited via `parent` edges from an ancestor document.
  final bool inherited;

  /// Ancestor document id when [inherited] is true.
  final String? sourceDocumentId;

  /// Ancestor document title when [inherited] is true.
  final String? sourceDocumentTitle;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentGrantView &&
          runtimeType == other.runtimeType &&
          tuple == other.tuple &&
          inherited == other.inherited &&
          sourceDocumentId == other.sourceDocumentId &&
          sourceDocumentTitle == other.sourceDocumentTitle;

  @override
  int get hashCode =>
      Object.hash(tuple, inherited, sourceDocumentId, sourceDocumentTitle);
}

/// Document list projection carrying caller capabilities and personal prefs.
class DocumentSummary {
  /// Creates a [DocumentSummary].
  const DocumentSummary({
    required this.document,
    required this.capabilities,
    this.prefs,
    this.childCount = 0,
    this.isShared = false,
    this.isWorkspaceShared = false,
    this.excerpt = '',
  });

  /// The document entity (list responses may keep `content` empty or full).
  final Document document;

  /// The opening lines of a text document's body ([documentExcerpt]): what a
  /// list shows of a document whose body it does not carry. Empty for a
  /// canvas, whose picture is its preview blob.
  final String excerpt;

  /// Caller's resolved permissions on [document].
  final DocumentCapabilities capabilities;

  /// Caller's personal prefs (`pinned`, `favorited`, `lastViewedAt`).
  final DocumentUserPrefs? prefs;

  /// Number of direct non-deleted child sub-pages visible to the caller.
  final int childCount;

  /// True when more than one principal or a group has access.
  final bool isShared;

  /// True when `workspace:<wsId>#member` holds at least `viewer`.
  final bool isWorkspaceShared;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentSummary &&
          runtimeType == other.runtimeType &&
          document == other.document &&
          capabilities == other.capabilities &&
          prefs == other.prefs &&
          childCount == other.childCount &&
          isShared == other.isShared &&
          isWorkspaceShared == other.isWorkspaceShared &&
          excerpt == other.excerpt;

  @override
  int get hashCode => Object.hash(
    document,
    capabilities,
    prefs,
    childCount,
    isShared,
    isWorkspaceShared,
    excerpt,
  );
}

/// Most characters of a text body a [DocumentHead] carries: enough for any
/// [documentExcerpt] of a body that opens with prose.
const int kDocumentHeadMaxLength = 4096;

/// A document as a list reads it: everything but its body.
///
/// [document] never carries the body here (`content` is empty), so a head
/// cannot be saved, copied or exported as if it were the document: read the
/// document itself for that. [bodyHead] is what a list may show of the body.
class DocumentHead {
  /// Creates a [DocumentHead]. [document] must carry no body.
  DocumentHead({required this.document, required this.bodyHead}) {
    if (document.content.isNotEmpty) {
      throw ArgumentError.value(
        document.id,
        'document',
        'a head carries no body',
      );
    }
  }

  /// The head of a whole [document]: its body removed, its opening kept when
  /// it is text.
  factory DocumentHead.of(Document document) => DocumentHead(
    document: document.copyWith(content: ''),
    bodyHead: document.kind != DocumentKind.text
        ? ''
        : document.content.length <= kDocumentHeadMaxLength
        ? document.content
        : document.content.substring(0, kDocumentHeadMaxLength),
  );

  /// The document without its body.
  final Document document;

  /// The first [kDocumentHeadMaxLength] characters of a text body; empty for
  /// a canvas or a block document.
  final String bodyHead;
}

/// Most lines a [documentExcerpt] keeps.
const int kDocumentExcerptMaxLines = 14;

/// Most characters a [documentExcerpt] keeps of one line.
const int kDocumentExcerptMaxLineLength = 120;

/// The opening of a text document for a list thumbnail: its first
/// [kDocumentExcerptMaxLines] non-blank lines, each cut to
/// [kDocumentExcerptMaxLineLength] characters, still in Markdown. Empty for
/// any other kind, whose body is not prose.
String documentExcerpt(DocumentKind kind, String body) {
  if (kind != DocumentKind.text) {
    return '';
  }
  final lines = <String>[];
  for (final raw in body.split('\n')) {
    final line = raw.trimRight();
    if (line.trim().isEmpty) {
      continue;
    }
    lines.add(
      line.length > kDocumentExcerptMaxLineLength
          ? String.fromCharCodes(line.runes.take(kDocumentExcerptMaxLineLength))
          : line,
    );
    if (lines.length == kDocumentExcerptMaxLines) {
      break;
    }
  }
  return lines.join('\n');
}
