import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// The link bar beside a selected element: shows its link, edits it, or
/// waits for the element the link should point to.
class CanvasLinkBar extends StatefulWidget {
  /// Creates a [CanvasLinkBar].
  const CanvasLinkBar({
    super.key,
    required this.controller,
    required this.canvasSize,
  });

  /// The board's controller. The parent rebuilds this widget when it changes.
  final MarkdrawController controller;

  /// Size of the board on screen, for scrolling a linked element into view.
  final Size canvasSize;

  /// Width of the bar.
  static const double width = 320;

  @override
  State<CanvasLinkBar> createState() => _CanvasLinkBarState();
}

class _CanvasLinkBarState extends State<CanvasLinkBar> {
  final _text = TextEditingController();
  final _focus = FocusNode();
  bool _wasEditing = false;

  MarkdrawController get _canvas => widget.controller;

  Element? get _element {
    final selected = _canvas.selectedElements;
    return selected.length == 1 ? selected.first : null;
  }

  @override
  void initState() {
    super.initState();
    _syncEditing();
  }

  @override
  void didUpdateWidget(CanvasLinkBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncEditing();
  }

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Entering the editor loads the element's link and selects it.
  void _syncEditing() {
    final editing = _canvas.isLinkEditorEditing && !_canvas.linkToElementMode;
    if (editing && !_wasEditing) {
      final link = _element?.link ?? '';
      _text
        ..text = link
        ..selection = TextSelection(baseOffset: 0, extentOffset: link.length);
      _focus.requestFocus();
    }
    _wasEditing = editing;
  }

  void _close() {
    _canvas
      ..closeLinkEditor()
      ..keyboardFocusNode.requestFocus();
  }

  void _setLink(String? link) {
    final element = _element;
    if (element != null) {
      _canvas.setElementLink(element.id, link);
    }
    _close();
  }

  void _save() {
    final url = _text.text.trim();
    _setLink(url.isEmpty ? null : url);
  }

  CanvasChip _chip(String label, IconData icon, VoidCallback onPressed) =>
      CanvasChip(
        label: label,
        icon: icon,
        tooltipPlacement: CcTooltipPlacement.top,
        onPressed: onPressed,
      );

  Widget _buildInfo(AppLocalizations l10n, DesignSystemTokens t) {
    final link = _element?.link ?? '';
    // A link to another element stores its id, which says nothing to a
    // reader; name what it is instead.
    final toElement = link.startsWith('#');
    return Row(
      children: [
        const SizedBox(width: AppSpacing.xs),
        Icon(AppIcons.link, size: 16, color: t.textTertiary),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: CcTappable(
            onPressed: link.isEmpty
                ? null
                : () => _canvas.followLink(link, widget.canvasSize),
            builder: (context, states) => Text(
              toElement ? l10n.documentCanvasLinkedElement : link,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              // RTL carve-out: a URL reads left to right.
              textDirection: toElement ? null : TextDirection.ltr,
              style:
                  (toElement
                          ? CcTypography.bodySm
                          : CcFonts.code(textStyle: CcTypography.bodySm))
                      .copyWith(
                        color: t.accentText,
                        decoration: states.contains(WidgetState.hovered)
                            ? TextDecoration.underline
                            : TextDecoration.none,
                        decorationColor: t.accentText,
                      ),
            ),
          ),
        ),
        _chip(l10n.documentCanvasLinkEdit, AppIcons.pencil, () {
          _canvas.openLinkEditor();
        }),
        _chip(
          l10n.documentCanvasLinkRemove,
          AppIcons.unlink,
          () => _setLink(null),
        ),
        _chip(l10n.close, AppIcons.x, _close),
      ],
    );
  }

  Widget _buildEditor(AppLocalizations l10n) {
    final hasLink = _text.text.isNotEmpty || _element?.link != null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        CallbackShortcuts(
          bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
          child: CcTextField(
            controller: _text,
            focusNode: _focus,
            size: CcTextFieldSize.sm,
            hintText: 'https://',
            textStyle: CcFonts.code(textStyle: CcTypography.bodySm),
            onSubmitted: (_) => _save(),
          ),
        ),
        Row(
          children: [
            CcButton(
              variant: CcButtonVariant.ghost,
              size: CcButtonSize.sm,
              onPressed: _canvas.enterLinkToElementMode,
              child: Text(l10n.documentCanvasLinkToElement),
            ),
            const Spacer(),
            if (hasLink)
              _chip(
                l10n.documentCanvasLinkRemove,
                AppIcons.unlink,
                () => _setLink(null),
              ),
            const SizedBox(width: AppSpacing.xs),
            CcButton(
              size: CcButtonSize.sm,
              onPressed: _save,
              child: Text(l10n.save),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final Widget content;
    if (_canvas.linkToElementMode) {
      content = Row(
        children: [
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(l10n.documentCanvasLinkPickElement)),
          _chip(l10n.cancel, AppIcons.x, _close),
        ],
      );
    } else if (_canvas.isLinkEditorEditing) {
      content = _buildEditor(l10n);
    } else {
      content = _buildInfo(l10n, t);
    }
    return SizedBox(
      width: CanvasLinkBar.width,
      child: CanvasChromeSurface(child: content),
    );
  }
}
