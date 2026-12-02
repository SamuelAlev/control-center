import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_shape_rows.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart';

String _arrowheadLabel(AppLocalizations l10n, Arrowhead? head) =>
    switch (head) {
      null => l10n.documentCanvasArrowheadNone,
      Arrowhead.arrow => l10n.documentCanvasToolArrow,
      Arrowhead.bar => l10n.documentCanvasArrowheadBar,
      Arrowhead.dot => l10n.documentCanvasArrowheadDot,
      Arrowhead.triangle => l10n.documentCanvasArrowheadTriangle,
      Arrowhead.triangleOutline => l10n.documentCanvasArrowheadTriangleOutline,
      Arrowhead.circle => l10n.documentCanvasArrowheadCircle,
      Arrowhead.circleOutline => l10n.documentCanvasArrowheadCircleOutline,
      Arrowhead.diamond => l10n.documentCanvasToolDiamond,
      Arrowhead.diamondOutline => l10n.documentCanvasArrowheadDiamondOutline,
      Arrowhead.crowfootOne => l10n.documentCanvasArrowheadCrowfootOne,
      Arrowhead.crowfootMany => l10n.documentCanvasArrowheadCrowfootMany,
      Arrowhead.crowfootOneOrMany =>
        l10n.documentCanvasArrowheadCrowfootOneOrMany,
    };

/// Arrow path and arrowhead rows.
class CanvasArrowStyleRows extends StatelessWidget {
  /// Creates the rows for [style].
  const CanvasArrowStyleRows({
    super.key,
    required this.controller,
    required this.style,
  });

  /// The board's controller.
  final MarkdrawController controller;

  /// The style of the selection, or of the arrow tool.
  final ElementStyle style;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const types = {
      ArrowType.sharp: 'sharp',
      ArrowType.round: 'round',
      ArrowType.sharpElbow: 'elbow',
      ArrowType.roundElbow: 'round-elbow',
    };
    String typeLabel(ArrowType type) => switch (type) {
      ArrowType.sharp => l10n.documentCanvasSharp,
      ArrowType.round => l10n.documentCanvasRound,
      ArrowType.sharpElbow => l10n.documentCanvasArrowSharpElbow,
      ArrowType.roundElbow => l10n.documentCanvasArrowRoundElbow,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        CanvasOptionRow(
          label: l10n.documentCanvasArrowType,
          children: [
            for (final type in ArrowType.values)
              CanvasPaintedOption(
                label: typeLabel(type),
                selected: style.arrowType == type,
                onPressed: () => controller
                  ..pushHistory()
                  ..applyStyleChange(
                    ElementStyle(hasArrows: true, arrowType: type),
                  ),
                painter: (color) => ArrowTypeIcon(types[type]!, color: color),
              ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xxs,
          children: [
            _ArrowheadPicker(
              controller: controller,
              label: l10n.documentCanvasArrowheadStart,
              isStart: true,
              current: style.startArrowheadNone ? null : style.startArrowhead,
              known: style.startArrowheadNone || style.startArrowhead != null,
            ),
            _ArrowheadPicker(
              controller: controller,
              label: l10n.documentCanvasArrowheadEnd,
              isStart: false,
              current: style.endArrowheadNone ? null : style.endArrowhead,
              known: style.endArrowheadNone || style.endArrowhead != null,
            ),
          ],
        ),
      ],
    );
  }
}

/// A button showing one end's arrowhead; opens the full set.
class _ArrowheadPicker extends StatefulWidget {
  const _ArrowheadPicker({
    required this.controller,
    required this.label,
    required this.isStart,
    required this.current,
    required this.known,
  });

  final MarkdrawController controller;
  final String label;
  final bool isStart;
  final Arrowhead? current;

  /// False when the selection mixes several arrowheads at this end.
  final bool known;

  @override
  State<_ArrowheadPicker> createState() => _ArrowheadPickerState();
}

class _ArrowheadPickerState extends State<_ArrowheadPicker> {
  late final CanvasOverlayFocus _focus = CanvasOverlayFocus(widget.controller);

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _select(Arrowhead? head) {
    _focus.overlay.hide();
    final start = widget.isStart;
    widget.controller.applyStyleChange(
      ElementStyle(
        hasLines: true,
        startArrowhead: start ? head : null,
        startArrowheadNone: start && head == null,
        endArrowhead: start ? null : head,
        endArrowheadNone: !start && head == null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    return CcTooltip(
      message: widget.label,
      placement: CcTooltipPlacement.start,
      child: CcPopover(
        controller: _focus.overlay,
        semanticLabel: widget.label,
        targetAnchor: AlignmentDirectional.bottomEnd,
        followerAnchor: AlignmentDirectional.topEnd,
        target: SizedBox(
          width: 52,
          height: 32,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.xxs,
            children: [
              CustomPaint(
                size: const Size.square(20),
                painter: ArrowheadIcon(
                  widget.current,
                  isStart: widget.isStart,
                  color: t.textPrimary,
                ),
              ),
              Icon(AppIcons.chevronDown, size: 12, color: t.textTertiary),
            ],
          ),
        ),
        overlayBuilder: (context, _) => Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: SizedBox(
            width: 5 * 32 + 4 * AppSpacing.xxs,
            child: CanvasOptionRow(
              label: widget.label,
              children: [
                for (final head in <Arrowhead?>[null, ...Arrowhead.values])
                  CanvasPaintedOption(
                    label: _arrowheadLabel(l10n, head),
                    selected: widget.known && widget.current == head,
                    onPressed: () => _select(head),
                    painter: (color) => ArrowheadIcon(
                      head,
                      isStart: widget.isStart,
                      color: color,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
