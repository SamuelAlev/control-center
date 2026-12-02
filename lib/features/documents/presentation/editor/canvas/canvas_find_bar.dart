import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart' show MarkdrawController;

/// Finds text on the board: text elements, shape labels and frame names.
class CanvasFindBar extends StatefulWidget {
  /// Creates a [CanvasFindBar].
  const CanvasFindBar({
    super.key,
    required this.controller,
    required this.canvasSize,
  });

  /// The board's controller. The parent rebuilds this widget when it changes.
  final MarkdrawController controller;

  /// Size of the board on screen, for scrolling a match into view.
  final Size canvasSize;

  @override
  State<CanvasFindBar> createState() => _CanvasFindBarState();
}

class _CanvasFindBarState extends State<CanvasFindBar> {
  final _text = TextEditingController();
  final _focus = FocusNode();
  Timer? _debounce;

  MarkdrawController get _canvas => widget.controller;

  @override
  void initState() {
    super.initState();
    _focus.requestFocus();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => _canvas.updateFindQuery(value),
    );
  }

  void _step({required bool forward}) {
    _debounce?.cancel();
    _canvas.updateFindQuery(_text.text);
    if (forward) {
      _canvas.findNext(widget.canvasSize);
    } else {
      _canvas.findPrevious(widget.canvasSize);
    }
  }

  void _close() {
    _canvas
      ..closeFind()
      ..keyboardFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final total = _canvas.findResults.length;
    final count = _canvas.findQuery.isEmpty
        ? null
        : total == 0
        ? l10n.documentCanvasFindNoResults
        : l10n.documentCanvasFindCount(_canvas.findCurrentIndex + 1, total);

    CanvasChip chip(String label, IconData icon, VoidCallback? onPressed) =>
        CanvasChip(label: label, icon: icon, onPressed: onPressed);

    return SizedBox(
      width: 340,
      child: CanvasChromeSurface(
        child: Row(
          children: [
            Expanded(
              child: CallbackShortcuts(
                bindings: {
                  const SingleActivator(LogicalKeyboardKey.escape): _close,
                  const SingleActivator(
                    LogicalKeyboardKey.enter,
                    shift: true,
                  ): () =>
                      _step(forward: false),
                },
                child: CcTextField(
                  controller: _text,
                  focusNode: _focus,
                  size: CcTextFieldSize.sm,
                  hintText: l10n.documentCanvasFindHint,
                  onChanged: _onChanged,
                  onSubmitted: (_) => _step(forward: true),
                ),
              ),
            ),
            if (count != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: AppSpacing.sm),
                child: Text(
                  count,
                  style: CcFonts.numeric(
                    textStyle: CcTypography.caption.copyWith(
                      color: t.textSecondary,
                    ),
                  ),
                ),
              ),
            const SizedBox(width: AppSpacing.xs),
            chip(
              l10n.documentCanvasFindPrevious,
              AppIcons.chevronUp,
              total == 0 ? null : () => _step(forward: false),
            ),
            chip(
              l10n.documentCanvasFindNext,
              AppIcons.chevronDown,
              total == 0 ? null : () => _step(forward: true),
            ),
            chip(l10n.close, AppIcons.x, _close),
          ],
        ),
      ),
    );
  }
}
