// `@[doc:<id>:<label>]` in a SENT message, drawn as a chip with the
// document's title instead of the raw token.
//
// A parser plugin for the same reason as the `@[file:…]` reference: the token
// is ordinary text in the stored message, and only a node of its own can be
// styled and made clickable. Whether it opens anything is the transcript's
// call ([DocRefScope]): this layer cannot look a document up, and a chip that
// promises a document the reader cannot open is worse than a plain title.
library;

import 'package:cc_domain/core/domain/value_objects/document_reference.dart';
import 'package:cc_markdown/cc_markdown.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/markdown/markdown_style.dart';
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/widgets.dart';

/// AST node type of a parsed document reference. The key its builder
/// registers under, so the two cannot drift.
const String kDocRefNodeType = 'doc_ref';

/// One `@[doc:<id>:<label>]` reference, parsed out of a message body.
final class CcDocRefInline extends CcCustomInline {
  /// Creates a [CcDocRefInline] for document [id] titled [label].
  const CcDocRefInline(this.id, this.label);

  /// The referenced document's id.
  final String id;

  /// The title captured when the reference was written.
  final String label;

  @override
  String get nodeType => kDocRefNodeType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CcDocRefInline && id == other.id && label == other.label;

  @override
  int get hashCode => Object.hash(nodeType, id, label);
}

/// Claims `@[doc:<id>:<label>]` at parse time.
///
/// Dispatched on `@` and anchored at the index, so it falls through on any
/// other `@…` (an agent mention, an address, a file reference).
final class DocRefInlinePlugin extends CcInlinePlugin {
  /// Creates a [DocRefInlinePlugin].
  const DocRefInlinePlugin();

  @override
  String get id => 'cc_doc_ref';

  @override
  String get triggerCharacters => '@';

  @override
  bool canParse(String text, int index) => text.startsWith('@[doc:', index);

  @override
  CcInlineParseResult? parse(String text, int startIndex) {
    final match = docRefPattern.matchAsPrefix(text, startIndex);
    if (match == null) {
      return null;
    }
    return CcInlineParseResult(
      CcDocRefInline(match.group(1)!, match.group(2)!),
      match.end - startIndex,
    );
  }
}

/// Draws a parsed reference as a title chip, clickable only when the nearest
/// [DocRefScope] says the reader can open that document.
final class DocRefChipBuilder extends CcNodeBuilder {
  /// Creates a [DocRefChipBuilder].
  const DocRefChipBuilder();

  /// The chip reads as part of the sentence, so it sits on the baseline.
  @override
  PlaceholderAlignment get placeholderAlignment =>
      PlaceholderAlignment.baseline;

  @override
  Widget build(CcNode node, CcMarkdownStyle style, CcRenderContext context) {
    final ref = node as CcDocRefInline;
    return _DocRefChip(
      id: ref.id,
      label: ref.label,
      textStyle: style.paragraph ?? const TextStyle(),
    );
  }
}

/// Which referenced documents the reader can open, and how to open one, for
/// every chip drawn beneath it.
///
/// An [InheritedWidget] for the same reason as `FileRefScope`: the builder is
/// a process-global const, and only the transcript knows who is reading and
/// where a document lives. Without a scope every chip is an inert title.
class DocRefScope extends InheritedWidget {
  /// Creates a [DocRefScope].
  const DocRefScope({
    super.key,
    required this.openable,
    required this.onOpen,
    required super.child,
  });

  /// Ids of the referenced documents the reader can open now.
  final Set<String> openable;

  /// Opens document `id`.
  final ValueChanged<String> onOpen;

  /// Notifies only when what is openable changed: [onOpen] is a fresh closure
  /// on every build, and a chip reads it at tap time anyway.
  @override
  bool updateShouldNotify(DocRefScope oldWidget) =>
      !setEquals(openable, oldWidget.openable);
}

class _DocRefChip extends StatelessWidget {
  const _DocRefChip({
    required this.id,
    required this.label,
    required this.textStyle,
  });

  final String id;
  final String label;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final scope = context.dependOnInheritedWidgetOfExactType<DocRefScope>();
    final openable = scope?.openable.contains(id) ?? false;
    final color = openable ? tokens.accent : tokens.textSecondary;
    final chip = Container(
      padding: kInlineCodeChipPadding,
      decoration: BoxDecoration(
        color: openable ? tokens.accentSoft : tokens.bgSecondary,
        borderRadius: BorderRadius.circular(kInlineCodeChipRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppIcons.fileText, size: 12, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
    if (!openable) {
      return chip;
    }
    return CcTappable(
      onPressed: () =>
          context.getInheritedWidgetOfExactType<DocRefScope>()?.onOpen(id),
      borderRadius: BorderRadius.circular(kInlineCodeChipRadius),
      semanticLabel: label,
      builder: (context, _) => chip,
    );
  }
}
