import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What became of text offered to the app's own focused field.
enum FocusedFieldInsert {
  /// Typed at the caret of the focused text field.
  inserted,

  /// The app is in front, but the keyboard is not in a text field.
  noField,

  /// Another app is in front: the text belongs there.
  appInBackground,
}

/// Types text into the app's own focused field, without the clipboard or a
/// synthesized keystroke. Overridden in tests.
final focusedFieldInserterProvider =
    Provider<FocusedFieldInsert Function(String text)>(
      (ref) => insertIntoFocusedField,
    );

/// Replaces the selection of the text field that has the keyboard with
/// [text], as typing would (undo, change callbacks and formatters included).
FocusedFieldInsert insertIntoFocusedField(String text) {
  if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
    return FocusedFieldInsert.appInBackground;
  }
  final field = FocusManager.instance.primaryFocus?.context
      ?.findAncestorStateOfType<EditableTextState>();
  if (field == null || field.widget.readOnly) {
    return FocusedFieldInsert.noField;
  }
  final value = field.textEditingValue;
  final selection = value.selection.isValid
      ? value.selection
      : TextSelection.collapsed(offset: value.text.length);
  field.userUpdateTextEditingValue(
    TextEditingValue(
      text:
          selection.textBefore(value.text) +
          text +
          selection.textAfter(value.text),
      selection: TextSelection.collapsed(offset: selection.start + text.length),
    ),
    SelectionChangedCause.keyboard,
  );
  return FocusedFieldInsert.inserted;
}
