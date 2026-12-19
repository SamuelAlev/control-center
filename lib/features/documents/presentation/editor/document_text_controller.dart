import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/markdown/markdown_list_continuation.dart';
import 'package:control_center/shared/widgets/markdown/markdown_syntax_actions.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Input formatter that continues Markdown bullets, numbered items, and
/// checkboxes when pressing Enter, identical to the composer experience.
class DocumentListContinuationFormatter extends TextInputFormatter {
  /// Creates a [DocumentListContinuationFormatter].
  const DocumentListContinuationFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final checklist = _continueChecklist(oldValue, newValue);
    if (checklist != null) {
      return checklist;
    }
    return continueMarkdownList(oldValue, newValue) ?? newValue;
  }

  static final RegExp _checklistLine = RegExp(
    r'^(\s*)[-*+]\s+\[[ xX]\](\s+)(.*)$',
  );

  static TextEditingValue? _continueChecklist(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (!newValue.selection.isCollapsed) {
      return null;
    }
    final caret = newValue.selection.baseOffset;
    if (caret <= 0 ||
        caret > newValue.text.length ||
        newValue.text.length != oldValue.text.length + 1 ||
        newValue.text[caret - 1] != '\n') {
      return null;
    }
    final before = newValue.text.substring(0, caret - 1);
    final lineStart = before.lastIndexOf('\n') + 1;
    final line = before.substring(lineStart);
    final match = _checklistLine.firstMatch(line);
    if (match == null) {
      return null;
    }

    final indent = match.group(1)!;
    final content = match.group(3)!;
    if (content.trim().isEmpty) {
      final cleared =
          newValue.text.substring(0, lineStart) +
          newValue.text.substring(caret);
      return TextEditingValue(
        text: cleared,
        selection: TextSelection.collapsed(offset: lineStart),
      );
    }
    final marker = '$indent- [ ] ';
    final updated =
        newValue.text.substring(0, caret) +
        marker +
        newValue.text.substring(caret);
    return TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: caret + marker.length),
    );
  }
}

/// Active `/` slash block-insert query detected near the caret.
@immutable
class DocumentSlashQuery {
  /// Creates a [DocumentSlashQuery].
  const DocumentSlashQuery({
    required this.partial,
    required this.start,
    required this.end,
  });

  /// Filter text typed after `/`.
  final String partial;

  /// Character index of `/`.
  final int start;

  /// Exclusive caret end index.
  final int end;

  /// Detects a slash trigger on the current line when `/` opens a token.
  static DocumentSlashQuery? detect(TextEditingValue value) {
    final sel = value.selection;
    if (!sel.isValid || !sel.isCollapsed) {
      return null;
    }
    final caret = sel.baseOffset;
    if (caret <= 0 || caret > value.text.length) {
      return null;
    }
    final text = value.text;
    final lineStart = text.lastIndexOf('\n', caret - 1) + 1;
    final lineBefore = text.substring(lineStart, caret);
    final match = _slashQuery.firstMatch(lineBefore);
    if (match == null) {
      return null;
    }
    final token = match.group(1)!;
    final slashOffset = lineStart + lineBefore.length - token.length;
    return DocumentSlashQuery(
      partial: token.substring(1),
      start: slashOffset,
      end: caret,
    );
  }
}

/// A Markdown block or inline insert triggered from `/` or toolbar actions.
@immutable
class DocumentBlockItem {
  /// Creates a [DocumentBlockItem].
  const DocumentBlockItem({
    required this.id,
    required this.hint,
    required this.icon,
    required this.snippet,
    this.caretBack = 0,
  });

  /// Stable key.
  final String id;

  /// Syntax hint shown beside the label.
  final String hint;

  /// Leading vector icon from [AppIcons].
  final IconData icon;

  /// Text snippet inserted when chosen.
  final String snippet;

  /// How many characters before the snippet end to place the caret.
  final int caretBack;
}

/// Built-in slash-menu block items matching Markdown editor capabilities.
const List<DocumentBlockItem> kDocumentSlashBlocks = [
  DocumentBlockItem(
    id: 'h1',
    hint: '# ',
    icon: AppIcons.heading,
    snippet: '# ',
  ),
  DocumentBlockItem(
    id: 'h2',
    hint: '## ',
    icon: AppIcons.heading,
    snippet: '## ',
  ),
  DocumentBlockItem(
    id: 'h3',
    hint: '### ',
    icon: AppIcons.heading,
    snippet: '### ',
  ),
  DocumentBlockItem(
    id: 'bullet',
    hint: '- item',
    icon: AppIcons.list,
    snippet: '- ',
  ),
  DocumentBlockItem(
    id: 'numbered',
    hint: '1. item',
    icon: AppIcons.listTodo,
    snippet: '1. ',
  ),
  DocumentBlockItem(
    id: 'checklist',
    hint: '- [ ] task',
    icon: AppIcons.listChecks,
    snippet: '- [ ] ',
  ),
  DocumentBlockItem(
    id: 'code',
    hint: '```',
    icon: AppIcons.code,
    snippet: '```\n\n```',
    caretBack: 4,
  ),
  DocumentBlockItem(
    id: 'quote',
    hint: '> quote',
    icon: AppIcons.quote,
    snippet: '> ',
  ),
  DocumentBlockItem(
    id: 'callout',
    hint: '> [!NOTE]',
    icon: AppIcons.info,
    snippet: '> [!NOTE]\n> ',
  ),
  DocumentBlockItem(
    id: 'table',
    hint: '| col |',
    icon: AppIcons.columns3,
    snippet: '| Column A | Column B |\n| --- | --- |\n|  |  |',
    caretBack: 6,
  ),
  DocumentBlockItem(
    id: 'divider',
    hint: '---',
    icon: AppIcons.minus,
    snippet: '\n---\n',
  ),
];

/// The name of slash block [id] in the person's language.
String documentBlockLabel(AppLocalizations l10n, String id) => switch (id) {
  'h1' => l10n.documentBlockHeading(1),
  'h2' => l10n.documentBlockHeading(2),
  'h3' => l10n.documentBlockHeading(3),
  'bullet' => l10n.documentFormatBulletList,
  'numbered' => l10n.documentFormatNumberedList,
  'checklist' => l10n.documentFormatChecklist,
  'code' => l10n.documentFormatCodeBlock,
  'quote' => l10n.documentFormatQuote,
  'callout' => l10n.documentBlockCallout,
  'table' => l10n.documentFormatTable,
  'divider' => l10n.documentFormatDivider,
  _ => id,
};

/// Filters [kDocumentSlashBlocks] for a typed slash [partial], by the name
/// the person sees ([l10n]), the block's id and its Markdown.
List<DocumentBlockItem> filterDocumentSlashBlocks(
  String partial,
  AppLocalizations l10n,
) {
  final q = partial.trim().toLowerCase();
  if (q.isEmpty) {
    return kDocumentSlashBlocks;
  }
  return kDocumentSlashBlocks
      .where(
        (b) =>
            documentBlockLabel(l10n, b.id).toLowerCase().contains(q) ||
            b.id.toLowerCase().contains(q) ||
            b.hint.toLowerCase().contains(q),
      )
      .toList();
}

/// Replaces [query] in [controller] with [block]'s snippet.
void insertDocumentSlashBlock(
  TextEditingController controller,
  DocumentSlashQuery query,
  DocumentBlockItem block,
) {
  final val = controller.value;
  final start = query.start.clamp(0, val.text.length);
  final end = query.end.clamp(start, val.text.length);
  final updated = val.text.replaceRange(start, end, block.snippet);
  final caret = (start + block.snippet.length - block.caretBack).clamp(
    0,
    updated.length,
  );
  controller.value = TextEditingValue(
    text: updated,
    selection: TextSelection.collapsed(offset: caret),
  );
}

/// Inserts a Markdown image tag at the current selection (or end).
void insertMarkdownImageRef(
  TextEditingController controller, {
  required String alt,
  required String url,
}) {
  final val = controller.value;
  final sel = val.selection;
  final start = sel.isValid
      ? sel.start.clamp(0, val.text.length)
      : val.text.length;
  final end = sel.isValid ? sel.end.clamp(start, val.text.length) : start;
  final md = '![$alt]($url)';
  final nextText = val.text.replaceRange(start, end, md);
  controller.value = TextEditingValue(
    text: nextText,
    selection: TextSelection.collapsed(offset: start + md.length),
  );
}

void _applyValue(
  TextEditingController controller,
  TextEditingValue Function(TextEditingValue) transform,
) {
  controller.value = transform(controller.value);
}

/// Shared Markdown toolbar actions backed by `markdown_syntax_actions.dart`.
void applyDocumentFormat(TextEditingController controller, String actionId) {
  switch (actionId) {
    case 'bold':
      _applyValue(controller, (v) => wrapSelection(v, '**', '**'));
    case 'italic':
      _applyValue(controller, (v) => wrapSelection(v, '_', '_'));
    case 'strike':
      _applyValue(controller, (v) => wrapSelection(v, '~~', '~~'));
    case 'code':
      _applyValue(controller, (v) => wrapSelection(v, '`', '`'));
    case 'h1':
      _applyValue(controller, (v) => toggleLinePrefix(v, '# '));
    case 'h2':
      _applyValue(controller, (v) => toggleLinePrefix(v, '## '));
    case 'h3':
      _applyValue(controller, (v) => toggleLinePrefix(v, '### '));
    case 'bullet':
      _applyValue(controller, (v) => toggleLinePrefix(v, '- '));
    case 'numbered':
      _applyValue(controller, (v) => toggleLinePrefix(v, '1. '));
    case 'checklist':
      _applyValue(controller, (v) => toggleLinePrefix(v, '- [ ] '));
    case 'quote':
      _applyValue(controller, (v) => toggleLinePrefix(v, '> '));
    case 'codeBlock':
      _applyValue(controller, (v) => wrapSelection(v, '```\n', '\n```'));
    case 'link':
      _applyValue(controller, insertLink);
    case 'divider':
      insertMarkdownSnippet(controller, '\n---\n');
    case 'table':
      insertMarkdownSnippet(
        controller,
        '\n| Column A | Column B |\n| --- | --- |\n|  |  |\n',
      );
  }
}

/// Inserts raw [snippet] at the current selection (replacing any selection).
void insertMarkdownSnippet(TextEditingController controller, String snippet) {
  final val = controller.value;
  final sel = val.selection;
  final start = sel.isValid
      ? sel.start.clamp(0, val.text.length)
      : val.text.length;
  final end = sel.isValid ? sel.end.clamp(start, val.text.length) : start;
  final updated = val.text.replaceRange(start, end, snippet);
  controller.value = TextEditingValue(
    text: updated,
    selection: TextSelection.collapsed(offset: start + snippet.length),
  );
}

/// A `/command` token ending at the caret, at line start or after whitespace.
final RegExp _slashQuery = RegExp(r'(?:^|\s)(/[^\s/]*)$');

final RegExp _blobMdImage = RegExp(
  r'!\[([^\]]*)\]\((blob:sha256:[0-9a-fA-F]+)\)',
);

/// Rewrites `![alt](blob:sha256:...)` references into signed `/blob` URLs so
/// `StyledMarkdownBody` renders pasted workspace images smoothly.
String resolveBlobImageMarkdown(
  String markdown,
  String workspaceId,
  MediaProxyConfig? proxy,
) {
  if (proxy == null || !markdown.contains('blob:sha256:')) {
    return markdown;
  }
  return markdown.replaceAllMapped(_blobMdImage, (m) {
    final alt = m.group(1) ?? '';
    final ref = m.group(2)!;
    final resolved = proxy.blobUrl(workspaceId: workspaceId, ref: ref);
    return '![$alt]($resolved)';
  });
}
