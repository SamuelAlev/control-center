import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';

/// A `@<document>` reference resolved on the server after verifying the
/// sender's ReBAC `view` permission, carried onto the agent dispatch so each
/// target agent decides between vision PNG injection and Markdown or JSON
/// Canvas text.
class MentionedDocumentContext {
  /// Creates a [MentionedDocumentContext].
  const MentionedDocumentContext({
    required this.id,
    required this.title,
    required this.kind,
    required this.content,
    this.revisionId,
    this.previewBlobRef,
    this.hasFreshPreview = false,
  });

  /// Builds from a live [Document].
  factory MentionedDocumentContext.fromDocument(Document doc) =>
      MentionedDocumentContext(
        id: doc.id,
        title: doc.title,
        kind: doc.kind,
        content: doc.content,
        revisionId: doc.currentRevisionId,
        previewBlobRef: doc.previewBlobRef,
        hasFreshPreview: doc.hasFreshPreview,
      );

  /// Document identifier.
  final String id;

  /// Display title.
  final String title;

  /// Document kind (`text`, `canvas`, or `blocks`).
  final DocumentKind kind;

  /// Canonical body (Markdown or JSON Canvas).
  final String content;

  /// Current revision id, if known.
  final String? revisionId;

  /// Cached `blob:sha256:...` PNG snapshot for canvas documents.
  final String? previewBlobRef;

  /// True when [previewBlobRef] matches [revisionId].
  final bool hasFreshPreview;

  static final RegExp _closingWrapperTag = RegExp(
    r'</(attached_document|mentioned_documents)',
    caseSensitive: false,
  );

  /// Formats this document as a bounded XML-tagged text block for non-vision
  /// models or `text` documents.
  String toPromptTextBlock({int maxChars = 48000}) {
    final truncated = content.length > maxChars
        ? '${content.substring(0, maxChars)}\n... [truncated at $maxChars chars; use read_document for full content]'
        : content;
    final body = truncated.replaceAllMapped(
      _closingWrapperTag,
      (m) => '&lt;/${m.group(1)}',
    );
    final format = switch (kind) {
      DocumentKind.text => 'markdown',
      DocumentKind.canvas => 'jsoncanvas',
      DocumentKind.blocks => 'blocks',
    };
    return '<attached_document id="$id" title="${_escapeAttr(title)}" '
        'kind="${kind.storageName}" format="$format"'
        '${revisionId != null ? ' revision="$revisionId"' : ''}>\n'
        '$body\n'
        '</attached_document>';
  }

  /// Short metadata note emitted when a canvas PNG screenshot is attached as
  /// an image input rather than inline JSON Canvas source.
  String toCanvasImageNote() =>
      '<attached_document id="$id" title="${_escapeAttr(title)}" '
      'kind="canvas" format="image"'
      '${revisionId != null ? ' revision="$revisionId"' : ''}>'
      'Canvas screenshot attached as image. Use read_document if you need the JSON Canvas source.'
      '</attached_document>';

  static String _escapeAttr(String value) => value
      .replaceAll('&', '&amp;')
      .replaceAll('"', '&quot;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MentionedDocumentContext &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          kind == other.kind &&
          content == other.content &&
          revisionId == other.revisionId &&
          previewBlobRef == other.previewBlobRef &&
          hasFreshPreview == other.hasFreshPreview;

  @override
  int get hashCode => Object.hash(
    id,
    title,
    kind,
    content,
    revisionId,
    previewBlobRef,
    hasFreshPreview,
  );
}

/// Formatted `@<document>` prompt contribution for a single agent turn.
typedef FormattedDocumentContexts = ({String textBlock, List<String> imageRefs});

/// Formats [docs] for an agent turn: canvas documents with a fresh PNG
/// preview attach their blob ref + image note when [supportsImageInput] is true;
/// otherwise text and JSON Canvas source are inlined.
FormattedDocumentContexts formatMentionedDocumentsForPrompt(
  List<MentionedDocumentContext> docs, {
  required bool supportsImageInput,
}) {
  if (docs.isEmpty) {
    return (textBlock: '', imageRefs: const <String>[]);
  }
  final textBlocks = <String>[];
  final imageRefs = <String>[];
  for (final doc in docs) {
    final blobRef = doc.previewBlobRef;
    if (supportsImageInput &&
        doc.kind == DocumentKind.canvas &&
        doc.hasFreshPreview &&
        blobRef != null &&
        blobRef.isNotEmpty) {
      imageRefs.add(blobRef);
      textBlocks.add(doc.toCanvasImageNote());
    } else {
      textBlocks.add(doc.toPromptTextBlock());
    }
  }
  return (
    textBlock: '<mentioned_documents>\n${textBlocks.join('\n\n')}\n</mentioned_documents>',
    imageRefs: imageRefs,
  );
}
