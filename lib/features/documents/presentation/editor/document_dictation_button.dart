import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/widgets/composer/voice/dictation_span.dart';
import 'package:control_center/shared/widgets/composer/voice/voice_button.dart';
import 'package:flutter/widgets.dart';

/// Dictates into a document: the editor toolbar's microphone button.
///
/// The words land at the caret as they are spoken, in the same muted range
/// the composer uses, and become ordinary text when the session settles. The
/// push-to-talk shortcut answers while the editor's field has focus.
class DocumentDictationButton extends StatefulWidget {
  /// Creates a [DocumentDictationButton] writing into [controller].
  const DocumentDictationButton({
    super.key,
    required this.controller,
    required this.focusNode,
  });

  /// The editor's text.
  final TextEditingController controller;

  /// The editor field's focus, which gates the keyboard shortcut.
  final FocusNode focusNode;

  @override
  State<DocumentDictationButton> createState() =>
      _DocumentDictationButtonState();
}

class _DocumentDictationButtonState extends State<DocumentDictationButton> {
  late final DictationSpan _span = DictationSpan(() => widget.controller);

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(DocumentDictationButton old) {
    super.didUpdateWidget(old);
    if (!identical(old.focusNode, widget.focusNode)) {
      old.focusNode.removeListener(_onFocusChanged);
      widget.focusNode.addListener(_onFocusChanged);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    // Leaving mid-dictation (switching to the preview, closing the document)
    // ends the session with the button; the words heard so far stay, as
    // ordinary text. After this frame, since repainting notifies the editor.
    if (_span.isActive) {
      scheduleMicrotask(_span.reset);
    }
    super.dispose();
  }

  void _onFocusChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return VoiceButton(
      size: CcButtonSize.sm,
      composerFocused: widget.focusNode.hasFocus,
      onPartial: (text, {required isFinal}) {
        _span.splice(text);
        if (isFinal) {
          _span.reset();
        }
      },
    );
  }
}
