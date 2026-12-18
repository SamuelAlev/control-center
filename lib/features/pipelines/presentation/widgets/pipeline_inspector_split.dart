import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// A pipeline graph with the inspector of what is selected docked at its end
/// edge, the seam between them draggable.
///
/// The width lives here, not with the panel, so it survives closing the panel
/// and choosing another node. [child] keeps its place in the tree whether or
/// not a panel is open, so the graph's pan and zoom survive a selection.
class PipelineInspectorSplit extends StatefulWidget {
  /// Creates a [PipelineInspectorSplit].
  const PipelineInspectorSplit({
    super.key,
    required this.child,
    required this.panel,
  });

  /// The graph, which takes the room the panel leaves.
  final Widget child;

  /// The inspector, or null while nothing is selected.
  final Widget? panel;

  /// The narrowest the panel is dragged.
  static const double minWidth = 280;

  /// The widest the panel is dragged.
  static const double maxWidth = 620;

  /// The panel's width until the seam is dragged.
  static const double initialWidth = 360;

  @override
  State<PipelineInspectorSplit> createState() => _PipelineInspectorSplitState();
}

class _PipelineInspectorSplitState extends State<PipelineInspectorSplit> {
  static const double _thickness = 1;
  static const double _hitSize = 8;

  double _width = PipelineInspectorSplit.initialWidth;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final panel = widget.panel;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, constraints) {
        // The graph keeps at least two fifths of a narrow window.
        final total = constraints.maxWidth;
        final most = (total * 0.6).clamp(
          PipelineInspectorSplit.minWidth,
          PipelineInspectorSplit.maxWidth,
        );
        final width = _width.clamp(PipelineInspectorSplit.minWidth, most);
        // Spoken as CcResizable speaks a seam: the share of the region before
        // it, here the graph.
        String percent(double panel) {
          final w = panel.clamp(PipelineInspectorSplit.minWidth, most);
          return '${total <= 0 ? 0 : ((total - w) / total * 100).round()}%';
        }

        return Stack(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: widget.child),
                if (panel != null) SizedBox(width: width, child: panel),
              ],
            ),
            if (panel != null)
              // The handle floats on the seam and takes no room, like
              // CcResizable's: only the hairline's own half reaches back over
              // the graph.
              PositionedDirectional(
                top: 0,
                bottom: 0,
                end:
                    width -
                    _hitSize +
                    CcResizableDivider.startOverlap(
                      thickness: _thickness,
                      hitSize: _hitSize,
                    ),
                width: _hitSize,
                child: CcResizableDivider(
                  axis: Axis.horizontal,
                  thickness: _thickness,
                  hitSize: _hitSize,
                  color: t.lineStrong,
                  activeColor: t.fgBrandPrimary,
                  semanticValue: percent(width),
                  semanticIncreasedValue: percent(
                    width - CcResizableDivider.keyboardStep,
                  ),
                  semanticDecreasedValue: percent(
                    width + CcResizableDivider.keyboardStep,
                  ),
                  // The delta is physical. The panel sits at the end edge, so
                  // a drag toward the start widens it. Several deltas arrive
                  // between frames: each adds to the state, not to this build.
                  onDrag: (delta) => setState(() {
                    final from = _width.clamp(
                      PipelineInspectorSplit.minWidth,
                      most,
                    );
                    _width = (from + (rtl ? delta : -delta)).clamp(
                      PipelineInspectorSplit.minWidth,
                      most,
                    );
                  }),
                ),
              ),
          ],
        );
      },
    );
  }
}
