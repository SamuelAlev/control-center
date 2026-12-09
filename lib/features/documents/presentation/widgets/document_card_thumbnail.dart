import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas_dark_mapping.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';

/// One line of a text document's thumbnail: its words without their Markdown
/// marks, and whether it was a heading.
typedef DocumentExcerptLine = ({String text, bool heading});

final RegExp _fence = RegExp(r'^\s*(```|~~~)');
final RegExp _rule = RegExp(r'^\s*([-*_])(\s*\1){2,}\s*$');
final RegExp _heading = RegExp(r'^\s{0,3}#{1,6}\s+');
final RegExp _quote = RegExp(r'^\s*>\s?');
final RegExp _task = RegExp(r'^(\s*)[-*+]\s+\[[ xX]\]\s+');
final RegExp _bullet = RegExp(r'^(\s*)[-*+]\s+');
final RegExp _image = RegExp(r'!\[[^\]]*\]\([^)]*\)');
final RegExp _link = RegExp(r'\[([^\]]+)\]\([^)]*\)');
final RegExp _strong = RegExp(r'\*\*|__|~~|`');
final RegExp _emphasis = RegExp(r'\*(\S[^*]*)\*');

/// The lines a thumbnail draws for [excerpt] (a `DocumentSummary.excerpt`,
/// still Markdown): marks dropped, list items bulleted, headings flagged.
/// Lines that are only syntax (a fence, a rule, a lone image) are left out.
List<DocumentExcerptLine> documentExcerptLines(String excerpt) {
  final out = <DocumentExcerptLine>[];
  for (final raw in excerpt.split('\n')) {
    if (_fence.hasMatch(raw) || _rule.hasMatch(raw)) {
      continue;
    }
    final heading = _heading.hasMatch(raw);
    var line = raw.replaceFirst(_heading, '').replaceFirst(_quote, '');
    line = line.replaceFirstMapped(_task, (m) => '${m[1]}• ');
    line = line.replaceFirstMapped(_bullet, (m) => '${m[1]}• ');
    line = line
        .replaceAll(_image, '')
        .replaceAllMapped(_link, (m) => m[1]!)
        .replaceAll(_strong, '')
        .replaceAllMapped(_emphasis, (m) => m[1]!)
        .trimRight();
    if (line.trim().isEmpty || line.trim() == '•') {
      continue;
    }
    out.add((text: line, heading: heading));
  }
  return out;
}

/// What a document card shows of the document itself: the opening lines of a
/// text document set as a miniature page, or a canvas's stored board picture.
/// A document with neither yet (an empty page, a board nobody has opened
/// since it last changed) shows its icon.
///
/// A picture of the content, not the content: it is left out of the
/// semantics tree and ignores the text scale.
class DocumentCardThumbnail extends StatelessWidget {
  /// Creates a [DocumentCardThumbnail].
  const DocumentCardThumbnail({
    super.key,
    required this.summary,
    required this.workspaceId,
  });

  /// The document and its list excerpt.
  final DocumentSummary summary;

  /// The workspace whose blob store holds a canvas preview.
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final doc = summary.document;
    final placeholder = Center(
      child: Opacity(
        opacity: 0.45,
        child: DocumentIconBadge(icon: doc.icon, kind: doc.kind, size: 28),
      ),
    );

    Widget content = placeholder;
    if (doc.kind == DocumentKind.canvas) {
      final ref = doc.previewBlobRef;
      final url = ref == null || ref.isEmpty
          ? null
          : MediaProxyScope.blobUrlOf(
              context,
              workspaceId: workspaceId,
              ref: ref,
            );
      if (url != null) {
        content = _BoardPicture(url: url, placeholder: placeholder);
        // The picture is stored in the board's light colours, as the board
        // is: under the dark theme it is mapped the way the editor maps it.
        if (context.ccTheme?.isDark ?? false) {
          content = ColorFiltered(
            colorFilter: canvasPictureDarkFilter(t.panel),
            child: content,
          );
        }
      }
    } else {
      final lines = documentExcerptLines(summary.excerpt);
      if (lines.isNotEmpty) {
        content = _MiniaturePage(lines: lines, tokens: t);
      }
    }
    return ExcludeSemantics(
      child: ColoredBox(
        color: t.panel,
        child: ClipRect(child: content),
      ),
    );
  }
}

class _BoardPicture extends StatelessWidget {
  const _BoardPicture({required this.url, required this.placeholder});

  final String url;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final dpr = MediaQuery.devicePixelRatioOf(context);
      return Image(
        // Decoded near the size it is drawn, not the board's own: the export
        // is a 2x picture of the whole board. Twice the frame's width leaves
        // room for a wide board that the frame crops to its height.
        image: ResizeImage(
          NetworkImage(url),
          width: (constraints.maxWidth * dpr * 2).round().clamp(1, 4096),
          policy: ResizeImagePolicy.fit,
        ),
        width: constraints.maxWidth,
        height: constraints.maxHeight,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => placeholder,
      );
    },
  );
}

class _MiniaturePage extends StatelessWidget {
  const _MiniaturePage({required this.lines, required this.tokens});

  final List<DocumentExcerptLine> lines;
  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    final body = CcTypography.caption.copyWith(
      fontSize: 8.5,
      height: 1.5,
      letterSpacing: 0.1,
      color: tokens.textSecondary,
    );
    final heading = body.copyWith(
      fontSize: 10,
      height: 1.6,
      fontWeight: FontWeight.w700,
      color: tokens.textPrimary,
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            0,
          ),
          child: Align(
            alignment: AlignmentDirectional.topStart,
            child: Text.rich(
              TextSpan(
                children: [
                  for (final (i, line) in lines.indexed)
                    TextSpan(
                      text: i == lines.length - 1
                          ? line.text
                          : '${line.text}\n',
                      style: line.heading ? heading : body,
                    ),
                ],
              ),
              textScaler: TextScaler.noScaling,
              overflow: TextOverflow.clip,
            ),
          ),
        ),
        // The page runs on past the frame: its last lines sink into the
        // paper instead of being cut mid-letter.
        PositionedDirectional(
          start: 0,
          end: 0,
          bottom: 0,
          height: AppSpacing.xl,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [tokens.panel.withValues(alpha: 0), tokens.panel],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
