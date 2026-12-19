import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The bar over a selected link node: its address, which opens in the
/// browser, and a field to change it.
///
/// Only an `http` or `https` address is ever opened. A board is something
/// an agent or another app may have written, and its link is not trusted
/// to name any other kind of place.
class CanvasLinkBar extends StatefulWidget {
  /// Creates a [CanvasLinkBar].
  const CanvasLinkBar({super.key, required this.board});

  /// The board. The parent rebuilds this widget when it changes.
  final CanvasBoard board;

  /// Width of the bar.
  static const double width = 320;

  @override
  State<CanvasLinkBar> createState() => _CanvasLinkBarState();
}

class _CanvasLinkBarState extends State<CanvasLinkBar> {
  final _text = TextEditingController();
  final _focus = FocusNode();
  late bool _editing;

  CanvasBoard get _board => widget.board;

  String get _url => _board.selectedLink?.url ?? '';

  static bool _opens(String url) {
    final uri = Uri.tryParse(url);
    return uri != null &&
        uri.host.isNotEmpty &&
        (uri.isScheme('http') || uri.isScheme('https'));
  }

  @override
  void initState() {
    super.initState();
    // A link just made has nothing to show yet: straight to the field.
    _editing = !_opens(_url);
    if (_editing) {
      _startEditing();
    }
  }

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _startEditing() {
    final url = _url;
    _text
      ..text = url
      ..selection = TextSelection(baseOffset: 0, extentOffset: url.length);
    _editing = true;
    _focus.requestFocus();
  }

  void _close() {
    _board
      ..closeLinkEditor()
      ..keyboardFocusNode.requestFocus();
  }

  void _save() {
    _board
      ..setLink(_text.text)
      ..keyboardFocusNode.requestFocus();
  }

  CanvasChip _chip(String label, IconData icon, VoidCallback onPressed) =>
      CanvasChip(
        label: label,
        icon: icon,
        tooltipPlacement: CcTooltipPlacement.top,
        onPressed: onPressed,
      );

  Widget _buildInfo(AppLocalizations l10n, DesignSystemTokens t) {
    final url = _url;
    return Row(
      children: [
        const SizedBox(width: AppSpacing.xs),
        Icon(AppIcons.link, size: 16, color: t.textTertiary),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: CcTappable(
            onPressed: _opens(url) ? () => openExternalUrl(url) : null,
            builder: (context, states) => Text(
              url,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              // RTL carve-out: a URL reads left to right.
              textDirection: TextDirection.ltr,
              style: CcFonts.code(textStyle: CcTypography.bodySm).copyWith(
                color: t.accentText,
                decoration: states.contains(WidgetState.hovered)
                    ? TextDecoration.underline
                    : TextDecoration.none,
                decorationColor: t.accentText,
              ),
            ),
          ),
        ),
        if (!_board.readOnly)
          CanvasChip(
            label: l10n.documentCanvasToolEmbed,
            icon: AppIcons.browser,
            selected: _board.selectedLink?.embed ?? false,
            tooltipPlacement: CcTooltipPlacement.top,
            onPressed: () => _board.setLinkEmbedded(
              embed: !(_board.selectedLink?.embed ?? false),
            ),
          ),
        _chip(
          l10n.documentCanvasLinkEdit,
          AppIcons.pencil,
          () => setState(_startEditing),
        ),
        _chip(l10n.close, AppIcons.x, _close),
      ],
    );
  }

  Widget _buildEditor(AppLocalizations l10n) {
    return Row(
      spacing: AppSpacing.xs,
      children: [
        Expanded(
          child: CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.escape): _close,
            },
            child: CcTextField(
              controller: _text,
              focusNode: _focus,
              size: CcTextFieldSize.sm,
              hintText: 'https://',
              textStyle: CcFonts.code(textStyle: CcTypography.bodySm),
              onSubmitted: (_) => _save(),
            ),
          ),
        ),
        CcButton(
          size: CcButtonSize.sm,
          onPressed: _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SizedBox(
      width: CanvasLinkBar.width,
      child: CanvasChromeSurface(
        child: _editing ? _buildEditor(l10n) : _buildInfo(l10n, context.ds),
      ),
    );
  }
}
