import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_option_icons.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_shape_rows.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_subject.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

String _headLabel(AppLocalizations l10n, CanvasArrowhead head) =>
    switch (head) {
      CanvasArrowhead.none => l10n.documentCanvasArrowheadNone,
      CanvasArrowhead.arrow => l10n.documentCanvasToolArrow,
      CanvasArrowhead.triangle => l10n.documentCanvasArrowheadTriangle,
      CanvasArrowhead.dot => l10n.documentCanvasArrowheadDot,
      CanvasArrowhead.bar => l10n.documentCanvasArrowheadBar,
      CanvasArrowhead.diamond => l10n.documentCanvasToolDiamond,
    };

/// The edge rows of the style panel: the route an edge takes, and what
/// each of its ends looks like.
class CanvasEdgeStyleRows extends StatelessWidget {
  /// Creates a [CanvasEdgeStyleRows].
  const CanvasEdgeStyleRows({
    super.key,
    required this.board,
    required this.subject,
  });

  /// The board the rows apply changes to.
  final CanvasBoard board;

  /// What is being styled.
  final CanvasStyleSubject subject;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final routes = [
      (CanvasEdgePathKind.straight, l10n.documentCanvasSharp),
      (CanvasEdgePathKind.curved, l10n.documentCanvasRound),
      (CanvasEdgePathKind.elbow, l10n.documentCanvasArrowSharpElbow),
    ];
    return CanvasStyleSection(
      label: l10n.documentCanvasArrowType,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.xs,
        children: [
          CanvasOptionRow(
            children: [
              for (final (kind, label) in routes)
                CanvasPaintedOption(
                  label: label,
                  selected: subject.path == kind,
                  onPressed: () =>
                      board.applyStyle(CanvasStyleChange(path: kind)),
                  painter: (color) => CanvasPathIcon(color: color, kind: kind),
                ),
            ],
          ),
          if (subject.hasHeads)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.xs,
              children: [
                _HeadPicker(
                  board: board,
                  label: l10n.documentCanvasArrowheadStart,
                  isStart: true,
                  current: subject.fromHead,
                ),
                _HeadPicker(
                  board: board,
                  label: l10n.documentCanvasArrowheadEnd,
                  isStart: false,
                  current: subject.toHead,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// One end of an edge: a button showing the end's current look, opening
/// the looks it can take.
class _HeadPicker extends StatefulWidget {
  const _HeadPicker({
    required this.board,
    required this.label,
    required this.isStart,
    required this.current,
  });

  final CanvasBoard board;
  final String label;
  final bool isStart;

  /// The end's look, or null when the selection does not agree on one.
  final CanvasArrowhead? current;

  @override
  State<_HeadPicker> createState() => _HeadPickerState();
}

class _HeadPickerState extends State<_HeadPicker> {
  late final CanvasOverlayFocus _focus = CanvasOverlayFocus(widget.board);

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _select(CanvasArrowhead head) {
    _focus.overlay.hide();
    widget.board.applyStyle(
      widget.isStart
          ? CanvasStyleChange(fromHead: head)
          : CanvasStyleChange(toHead: head),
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
        target: Container(
          width: 52,
          height: 32,
          color: t.hover,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.xxs,
            children: [
              CustomPaint(
                size: const Size.square(20),
                painter: CanvasHeadIcon(
                  color: t.textPrimary,
                  head: widget.current ?? CanvasArrowhead.none,
                  isStart: widget.isStart,
                ),
              ),
              Icon(AppIcons.chevronDown, size: 12, color: t.textTertiary),
            ],
          ),
        ),
        overlayBuilder: (context, _) => Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: SizedBox(
            width: 3 * 32 + 2 * AppSpacing.xs,
            child: CanvasOptionRow(
              children: [
                for (final head in CanvasArrowhead.values)
                  CanvasPaintedOption(
                    label: _headLabel(l10n, head),
                    selected: widget.current == head,
                    onPressed: () => _select(head),
                    painter: (color) => CanvasHeadIcon(
                      color: color,
                      head: head,
                      isStart: widget.isStart,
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
