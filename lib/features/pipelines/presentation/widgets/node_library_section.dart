import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_type_visuals.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// One accordion section of the palette: a header that toggles its rows.
class NodeLibrarySection extends StatelessWidget {
  /// Creates a [NodeLibrarySection].
  const NodeLibrarySection({
    super.key,
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.children,
  });

  /// Category name shown in the header.
  final String title;

  /// Whether the rows are shown.
  final bool expanded;

  /// Header press. Null while a search holds every section open.
  final VoidCallback? onToggle;

  /// The palette rows.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CcTappable(
          onPressed: onToggle,
          semanticLabel: title,
          semanticExpanded: expanded,
          borderRadius: AppRadii.brSm,
          builder: (context, states) {
            final hovered = states.contains(WidgetState.hovered);
            return AnimatedContainer(
              duration: CcMotion.fast,
              decoration: BoxDecoration(
                color: hovered ? tokens.hover : const Color(0x00000000),
                borderRadius: AppRadii.brSm,
              ),
              padding: const EdgeInsetsDirectional.fromSTEB(2, 6, 6, 6),
              child: Row(
                children: [
                  AnimatedRotation(
                    turns: expanded ? 0.25 : 0,
                    duration: CcMotion.resolveToggle(context, CcMotion.fast),
                    curve: CcMotion.standard,
                    child: Icon(
                      AppIcons.chevronRight,
                      size: 14,
                      color: tokens.fgTertiary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      title,
                      style: pipelineNodeEyebrowStyle(tokens),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        CcCollapsible(
          expanded: expanded,
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final child in children)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: child,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

/// Drag source for one palette row. Hover washes the card; the cursor is
/// grab at rest and grabbing while the payload is in flight.
class NodeLibraryDraggable<T extends Object> extends StatefulWidget {
  /// Creates a [NodeLibraryDraggable].
  const NodeLibraryDraggable({
    super.key,
    required this.data,
    required this.icon,
    required this.title,
    required this.description,
  });

  /// Drag payload.
  final T data;

  /// Leading glyph.
  final IconData icon;

  /// Row title.
  final String title;

  /// One-line explanation under the title.
  final String description;

  @override
  State<NodeLibraryDraggable<T>> createState() =>
      _NodeLibraryDraggableState<T>();
}

class _NodeLibraryDraggableState<T extends Object>
    extends State<NodeLibraryDraggable<T>> {
  bool _hovered = false;
  bool _dragging = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    Widget card({required bool washed}) {
      return CcCard(
        hovered: washed,
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(widget.icon, size: 16, color: tokens.textSecondary),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      color: tokens.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.description,
                    style: TextStyle(
                      color: tokens.textTertiary,
                      fontSize: 11,
                      height: 1.35,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final rest = card(washed: _hovered && !_dragging);
    return MouseRegion(
      cursor: _dragging ? SystemMouseCursors.grabbing : SystemMouseCursors.grab,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Draggable<T>(
        data: widget.data,
        dragAnchorStrategy: pointerDragAnchorStrategy,
        onDragStarted: () => setState(() => _dragging = true),
        onDragEnd: (_) => setState(() => _dragging = false),
        feedback: SizedBox(width: 220, child: card(washed: false)),
        childWhenDragging: Opacity(opacity: 0.4, child: card(washed: false)),
        child: rest,
      ),
    );
  }
}
