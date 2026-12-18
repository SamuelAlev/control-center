import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/pipeline_variable_scope.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_field_overlay.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_hover_tracker.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_insert_button.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A node field that knows the variables its node can read.
///
/// It is the panel's text field or text area with three things added. Each
/// `{{reference}}` is painted as a variable, and resting the pointer on one
/// says where it comes from and what it holds. Typing `{{` opens the list of
/// what is available here: arrows move, Enter or Tab picks, Escape closes.
/// A reference nothing provides is named under the field.
///
/// The text is still the template the node saves; nothing is hidden in it.
class VariableField extends StatefulWidget {
  /// Creates a single-line [VariableField].
  const VariableField({super.key, required this.controller, this.hintText})
    : minLines = 1,
      maxLines = 1;

  /// Creates a multi-line [VariableField].
  const VariableField.area({
    super.key,
    required this.controller,
    this.hintText,
    this.minLines = 3,
    this.maxLines,
  });

  /// The field's controller, which paints the references.
  final TemplateTextController controller;

  /// Placeholder shown while the field is empty.
  final String? hintText;

  /// Minimum visible lines; 1 for the single-line field.
  final int minLines;

  /// Maximum visible lines; 1 makes the single-line field.
  final int? maxLines;

  @override
  State<VariableField> createState() => _VariableFieldState();
}

class _VariableFieldState extends State<VariableField> {
  static final RegExp _open = RegExp(r'\{\{\s*(\$?[a-zA-Z0-9_.]*)$');
  static final RegExp _close = RegExp(r'^\s*\}\}');

  final _overlay = OverlayPortalController();
  final _focus = FocusNode();
  late VariableHoverTracker _hover;

  int _tokenStart = -1;
  String _query = '';
  int _highlighted = 0;
  String? _dismissedFor;
  List<PipelineVariable> _matches = const [];

  TemplateTextController get _controller => widget.controller;

  bool get _suggesting => _tokenStart >= 0;

  @override
  void initState() {
    super.initState();
    _hover = VariableHoverTracker(
      controller: _controller,
      fieldContext: () => context,
    )..addListener(_sync);
    _controller.addListener(_onText);
    _focus
      ..onKeyEvent = _onKey
      ..addListener(_onFocus);
  }

  @override
  void didUpdateWidget(covariant VariableField old) {
    super.didUpdateWidget(old);
    if (!identical(old.controller, widget.controller)) {
      old.controller.removeListener(_onText);
      _controller.addListener(_onText);
      _hover.controller = _controller;
      _closeList();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onText);
    _hover.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _sync() {
    if (!mounted) {
      return;
    }
    final show = _suggesting || _hover.reference != null;
    if (show != _overlay.isShowing) {
      show ? _overlay.show() : _overlay.hide();
    }
    setState(() {});
  }

  void _onFocus() {
    if (!_focus.hasFocus) {
      _closeList();
    }
  }

  void _onText() {
    _hover.clear();
    final value = _controller.value;
    final caret = value.selection.baseOffset;
    final match = _focus.hasFocus && value.selection.isCollapsed && caret >= 0
        ? _open.firstMatch(value.text.substring(0, caret))
        : null;
    if (match == null || value.text == _dismissedFor) {
      _closeList();
      return;
    }
    _dismissedFor = null;
    final query = match.group(1)!;
    if (_tokenStart != match.start || query != _query) {
      _highlighted = 0;
    }
    _tokenStart = match.start;
    _query = query;
    _sync();
  }

  void _closeList() {
    if (_suggesting) {
      _tokenStart = -1;
      _sync();
    }
  }

  /// The variables whose name contains what is typed after the braces, in
  /// the order the panel lists them.
  List<PipelineVariable> _filter(List<PipelineVariable> all) {
    final scoped = _query.startsWith(r'$trigger.')
        ? r'$trigger.'
        : _query.startsWith(r'$state.')
        ? r'$state.'
        : '';
    final q = _query.substring(scoped.length).toLowerCase();
    bool inScope(PipelineVariable v) => switch (scoped) {
      r'$trigger.' =>
        v.source == PipelineVariableSource.trigger ||
            v.source == PipelineVariableSource.input,
      r'$state.' => v.source == PipelineVariableSource.step,
      _ => true,
    };
    return [
      for (final v in all)
        if (inScope(v) && v.key.toLowerCase().contains(q)) v,
    ];
  }

  void _pick(PipelineVariable variable) {
    final text = _controller.text;
    final caret = _controller.selection.baseOffset;
    if (!_suggesting || caret < _tokenStart || caret > text.length) {
      return;
    }
    final scoped = RegExp(r'^\$(trigger|state)\.').stringMatch(_query) ?? '';
    final insert = '{{$scoped${variable.key}}}';
    // Braces already closed after the caret are replaced, not doubled.
    final tail = text.substring(caret);
    final end = caret + (_close.firstMatch(tail)?.end ?? 0);
    _controller.value = TextEditingValue(
      text: text.replaceRange(_tokenStart, end, insert),
      selection: TextSelection.collapsed(offset: _tokenStart + insert.length),
    );
    _closeList();
  }

  /// Opens the list at the caret, for the button and for a field whose
  /// author does not know the braces.
  void _insertBraces() {
    final text = _controller.text;
    final sel = _controller.selection;
    final at = sel.isValid ? sel.baseOffset : text.length;
    _focus.requestFocus();
    _dismissedFor = null;
    _controller.value = TextEditingValue(
      text: text.replaceRange(at, sel.isValid ? sel.extentOffset : at, '{{'),
      selection: TextSelection.collapsed(offset: at + 2),
    );
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (!_suggesting || event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final count = _matches.length;
    if (key == LogicalKeyboardKey.escape) {
      _dismissedFor = _controller.text;
      _closeList();
      return KeyEventResult.handled;
    }
    if (count == 0) {
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.arrowUp) {
      final step = key == LogicalKeyboardKey.arrowDown ? 1 : -1;
      setState(() => _highlighted = (_highlighted + step + count) % count);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.tab) {
      _pick(_matches[_highlighted.clamp(0, count - 1)]);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = PipelineVariableScope.maybeOf(context);
    final controller = _controller..tokens = context.designSystem;
    if (scope != null) {
      controller.variables = scope.variables;
    }
    _matches = _suggesting
        ? _filter(controller.variables.all)
        : const <PipelineVariable>[];
    final problems = {
      for (final r in controller.references)
        if (r.isProblem) '{{${r.ref}}}',
    };
    final warn = problems.isEmpty
        ? null
        : l10n.variableFieldWarning(problems.join(', '));
    final single = widget.maxLines == 1;

    return OverlayPortal.overlayChildLayoutBuilder(
      controller: _overlay,
      // Runs in the overlay's layout, after the field's own: where the
      // reference being typed sits is read from the text as now laid out.
      overlayChildBuilder: (overlayContext, info) => VariableFieldOverlay(
        info: info,
        triggerLabel: scope?.triggerLabel ?? (eventType) => eventType,
        hovered: _hover.reference,
        anchor: _suggesting ? _hover.lineAt(_tokenStart) : _hover.anchor,
        suggestions: _suggesting ? _matches : null,
        highlighted: _highlighted,
        onPick: _pick,
        onHighlight: (i) => setState(() => _highlighted = i),
      ),
      // The text scrolling under an open list moves its line: lay it out
      // again. A card would point at text that has moved on, so it goes.
      child: NotificationListener<ScrollNotification>(
        onNotification: (_) {
          _suggesting ? setState(() {}) : _hover.clear();
          return false;
        },
        child: MouseRegion(
          onHover: (e) => _suggesting ? null : _hover.pointerAt(e.position),
          onExit: (_) => _hover.clear(),
          child: single
              ? CcTextField(
                  controller: controller,
                  focusNode: _focus,
                  hintText: widget.hintText,
                  warnText: warn,
                  suffix: scope == null
                      ? null
                      : VariableInsertButton(
                          label: l10n.variableInsert,
                          onPressed: _insertBraces,
                        ),
                )
              : CcTextArea(
                  controller: controller,
                  focusNode: _focus,
                  hintText: widget.hintText,
                  warnText: warn,
                  minLines: widget.minLines,
                  maxLines: widget.maxLines,
                ),
        ),
      ),
    );
  }
}
