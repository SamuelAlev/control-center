import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable_catalog.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// What a `{{reference}}` in a node field reads.
enum VariableReferenceStatus {
  /// Something before the node provides it.
  known,

  /// Nothing listed provides it, but a trigger leading here sends a payload
  /// that cannot be listed, so it may still arrive.
  unverified,

  /// A step writes it, but does not run before the node.
  notUpstream,

  /// Nothing provides it.
  unknown,
}

/// One `{{reference}}` in a field: where it sits and what it reads.
class VariableReference {
  /// Creates a [VariableReference].
  const VariableReference({
    required this.start,
    required this.end,
    required this.ref,
    required this.status,
    this.variable,
    this.writer,
  });

  /// Offset of the opening brace.
  final int start;

  /// Offset after the closing brace.
  final int end;

  /// The text between the braces.
  final String ref;

  /// What the reference reads.
  final VariableReferenceStatus status;

  /// The variable read, when [status] is known.
  final PipelineVariable? variable;

  /// The step that writes the key out of reach, when [status] is
  /// [VariableReferenceStatus.notUpstream].
  final PipelineVariable? writer;

  /// Whether the author should be told about it.
  bool get isProblem =>
      status == VariableReferenceStatus.unknown ||
      status == VariableReferenceStatus.notUpstream;
}

/// A text controller that paints each `{{reference}}` as a variable: the key
/// in the code face on a quiet fill, the braces receded, and a reference that
/// reads nothing underlined in the warning color.
///
/// Styling only. The characters are the template the node saves, so the
/// caret, selection, undo and the input connection see exactly what was
/// typed, and a reference can be edited like any other text.
class TemplateTextController extends TextEditingController {
  /// Creates a [TemplateTextController].
  TemplateTextController({super.text});

  static final RegExp _pattern = RegExp(r'\{\{\s*(\$?[a-zA-Z0-9_.]+)\s*\}\}');

  /// What the node can read. Set by the field showing this controller.
  PipelineStepVariables variables = PipelineStepVariables.none;

  /// The color family references are painted in; null paints plain text.
  DesignSystemTokens? tokens;

  String? _scannedText;
  PipelineStepVariables? _scannedFor;
  List<VariableReference> _references = const [];

  /// Every reference in the text, in order.
  List<VariableReference> get references {
    if (_scannedText == text && identical(_scannedFor, variables)) {
      return _references;
    }
    _scannedText = text;
    _scannedFor = variables;
    return _references = [
      for (final m in _pattern.allMatches(text))
        _reference(m.start, m.end, m.group(1)!),
    ];
  }

  /// The reference the text offset [offset] falls inside, or null.
  VariableReference? referenceAt(int offset) {
    for (final r in references) {
      if (offset >= r.start && offset < r.end) {
        return r;
      }
    }
    return null;
  }

  VariableReference _reference(int start, int end, String ref) {
    final variable = variables.resolve(ref);
    final writer = variable == null ? variables.writtenElsewhere(ref) : null;
    final status = variable != null || variables.writesItself(ref)
        ? VariableReferenceStatus.known
        : writer != null
        ? VariableReferenceStatus.notUpstream
        : variables.openPayload
        ? VariableReferenceStatus.unverified
        : VariableReferenceStatus.unknown;
    return VariableReference(
      start: start,
      end: end,
      ref: ref,
      status: status,
      variable: variable,
      writer: writer,
    );
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final t = tokens;
    final refs = references;
    // While an input method is composing, the platform owns the underline;
    // paint plainly until it commits.
    final composing = withComposing && value.isComposingRangeValid;
    if (t == null || refs.isEmpty || composing) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    final children = <InlineSpan>[];
    var cursor = 0;
    for (final r in refs) {
      if (r.start > cursor) {
        children.add(TextSpan(text: text.substring(cursor, r.start)));
      }
      final problem = r.isProblem;
      final fill = problem ? t.warnSoft : t.hoverStrong;
      final code = CcFonts.code(
        textStyle: TextStyle(
          fontSize: style?.fontSize,
          height: style?.height,
          backgroundColor: fill,
          color: problem ? t.textWarningPrimary : t.textPrimary,
          decoration: problem ? TextDecoration.underline : null,
          decorationStyle: TextDecorationStyle.wavy,
          decorationColor: t.warn,
        ),
      );
      final brace = code.copyWith(
        color: problem ? t.textWarningPrimary : t.textTertiary,
      );
      final inner = text.substring(r.start + 2, r.end - 2);
      children
        ..add(TextSpan(text: '{{', style: brace))
        ..add(TextSpan(text: inner, style: code))
        ..add(TextSpan(text: '}}', style: brace));
      cursor = r.end;
    }
    if (cursor < text.length) {
      children.add(TextSpan(text: text.substring(cursor)));
    }
    return TextSpan(style: style, children: children);
  }
}
