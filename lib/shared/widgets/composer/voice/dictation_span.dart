import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:flutter/widgets.dart';

/// The stretch of a text field that a live dictation is writing.
///
/// While a session is live its words occupy one tracked range, anchored at
/// the caret when the session began. Every update from the recognizer
/// replaces that range in a single edit (never a re-parse of the field), and
/// the range is painted muted on a [ComposerTextController], because its
/// words are still the recognizer's to rewrite. [reset] lets go of the range
/// once the session has settled, leaving the words as ordinary text.
///
/// Shared by every field that takes dictation: the composer and the document
/// editor.
class DictationSpan {
  /// Creates a span over the field the given getter returns; a getter, since a
  /// host may swap its controller.
  DictationSpan(this._controller);

  final TextEditingController Function() _controller;

  int? _base;
  int _length = 0;

  /// Whether a dictation currently owns a range of the field.
  bool get isActive => _base != null;

  /// Replaces the span with [text] (separated from the text before it by a
  /// single space when needed), anchoring at the caret on first use.
  void splice(String text) {
    final controller = _controller();
    final full = controller.text;
    final sel = controller.selection;
    if (_base == null) {
      final caret = sel.isValid ? sel.baseOffset : full.length;
      _base = caret.clamp(0, full.length);
      _length = 0;
    }
    final base = _base!.clamp(0, full.length);
    final end = (base + _length).clamp(base, full.length);
    final trimmed = text.trim();
    final needsSep =
        trimmed.isNotEmpty &&
        base > 0 &&
        !_isWhitespace(full.codeUnitAt(base - 1));
    final content = trimmed.isEmpty ? '' : (needsSep ? ' $trimmed' : trimmed);
    final newText = full.substring(0, base) + content + full.substring(end);
    // The span is rewritten several times a second. The caret follows its end
    // only while it sits there; a caret or selection the person has put
    // elsewhere keeps its place, shifted when the span before it grows.
    final follows = !sel.isValid || (sel.isCollapsed && sel.baseOffset == end);
    int moved(int offset) => offset <= base
        ? offset
        : offset >= end
        ? offset + base + content.length - end
        : base + content.length;
    _base = base;
    _length = content.length;
    controller.value = TextEditingValue(
      text: newText,
      selection: follows
          ? TextSelection.collapsed(offset: base + content.length)
          : TextSelection(
              baseOffset: moved(sel.baseOffset),
              extentOffset: moved(sel.extentOffset),
            ),
    );
    _paint();
  }

  /// Lets go of the span: its words stay, as ordinary text.
  void reset() {
    _base = null;
    _length = 0;
    _paint();
  }

  void _paint() {
    final controller = _controller();
    if (controller is ComposerTextController) {
      final base = _base;
      controller.pendingRange = base == null
          ? null
          : (start: base, end: base + _length);
    }
  }

  static bool _isWhitespace(int codeUnit) =>
      codeUnit == 0x20 || // space
      codeUnit == 0x09 || // tab
      codeUnit == 0x0A || // newline
      codeUnit == 0x0D;
}
