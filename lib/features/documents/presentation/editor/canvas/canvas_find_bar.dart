import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Find on the board: a field, the match count, and the two steps.
///
/// The board does the matching and moves the view to each result; this bar
/// only feeds it the query. Enter goes forward, Shift+Enter back, Escape
/// closes.
class CanvasFindBar extends StatefulWidget {
  /// Creates a [CanvasFindBar].
  const CanvasFindBar({super.key, required this.board});

  /// The board being searched. The parent rebuilds this widget when it
  /// changes.
  final CanvasBoard board;

  @override
  State<CanvasFindBar> createState() => _CanvasFindBarState();
}

class _CanvasFindBarState extends State<CanvasFindBar> {
  final _text = TextEditingController();
  final _focus = FocusNode();
  Timer? _debounce;

  CanvasBoard get _board => widget.board;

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
      () => _board.updateFindQuery(value),
    );
  }

  void _step({required bool forward}) {
    _debounce?.cancel();
    // A step taken before the pause that follows typing searches first, and
    // that search already shows the first match.
    final fresh = _text.text.trim().toLowerCase() != _board.findQuery;
    _board.updateFindQuery(_text.text);
    if (!fresh) {
      _board.findStep(forward: forward);
    }
  }

  void _close() {
    _board
      ..closeFind()
      ..keyboardFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final total = _board.findResults.length;
    final count = _board.findQuery.isEmpty
        ? null
        : total == 0
        ? l10n.documentCanvasFindNoResults
        : l10n.documentCanvasFindCount(_board.findIndex + 1, total);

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
