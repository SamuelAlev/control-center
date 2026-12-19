import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The controls at the end of an embedded address's title band: open it in
/// the browser, copy it.
///
/// They sit on the band, which is the board's own, never over the page
/// under it. The rest of the band stays the board's: a click there picks
/// the node, a drag moves it.
class CanvasLiveBandButtons extends StatelessWidget {
  /// Creates the buttons for [node], whose address is [address].
  const CanvasLiveBandButtons({
    super.key,
    required this.board,
    required this.node,
    required this.address,
  });

  /// The board.
  final CanvasBoard board;

  /// The embedded address.
  final CanvasLinkNode node;

  /// Where it leads.
  final Uri address;

  /// The band has to be this tall on screen for the buttons to fit.
  static const double minBand = 22;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final box = board.view.rectToScreen(node.rect);
    final band = canvasLiveHeader * board.view.zoom;
    if (band < minBand || box.width < 120) {
      return const SizedBox.shrink();
    }
    final size = (band - 6).clamp(0.0, 26.0);
    // RTL carve-out: placed in the board's own left-to-right coordinates,
    // at the right end of the node's band.
    return Positioned(
      top: box.top + (band - size) / 2,
      right: board.size.width - box.right + 4,
      // The band's own colour, so the title ends where the buttons begin.
      child: ColoredBox(
        color: board.theme.card,
        child: Padding(
          padding: const EdgeInsets.only(left: AppSpacing.xs),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            // RTL carve-out: the same order wherever the board is read.
            textDirection: TextDirection.ltr,
            children: [
              CanvasChip(
                label: l10n.copyLink,
                icon: AppIcons.copy,
                size: size,
                tooltipPlacement: CcTooltipPlacement.top,
                onPressed: () async {
                  final toasts = CcToastScope.maybeOf(context);
                  await Clipboard.setData(
                    ClipboardData(text: address.toString()),
                  );
                  toasts?.show(l10n.linkCopied);
                },
              ),
              CanvasChip(
                label: l10n.openInBrowser,
                icon: AppIcons.arrowUpRight,
                size: size,
                tooltipPlacement: CcTooltipPlacement.top,
                onPressed: () => openExternalUrl(address.toString()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
