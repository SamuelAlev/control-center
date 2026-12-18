import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_info_card.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_suggestion_panel.dart';
import 'package:flutter/widgets.dart';

/// What floats over a variable field: the list of what is available while
/// the author is typing a reference, under the line being typed, else the
/// card of the reference the pointer rests on. Either stays inside the
/// window.
class VariableFieldOverlay extends StatelessWidget {
  /// Creates a [VariableFieldOverlay].
  const VariableFieldOverlay({
    super.key,
    required this.info,
    required this.triggerLabel,
    required this.hovered,
    required this.anchor,
    required this.suggestions,
    required this.highlighted,
    required this.onPick,
    required this.onHighlight,
  });

  /// Where the field sits in the overlay, and how large each is.
  final OverlayChildLayoutInfo info;

  /// Names a trigger event type.
  final String Function(String eventType) triggerLabel;

  /// The reference the pointer rests on, or null.
  final VariableReference? hovered;

  /// What the panel hangs from, in the field's coordinates: the line of the
  /// reference being typed, at its braces, or the box of [hovered]. Null
  /// when the text could not be measured, and the panel hangs from the field.
  final Rect? anchor;

  /// The variables to list, or null when the list is closed.
  final List<PipelineVariable>? suggestions;

  /// Index of the row Enter would pick.
  final int highlighted;

  /// Called with the variable picked.
  final ValueChanged<PipelineVariable> onPick;

  /// Called with the row the pointer moves onto.
  final ValueChanged<int> onHighlight;

  /// The widest the list gets: room for a key and the step that wrote it.
  static const double _listMaxWidth = 400;

  @override
  Widget build(BuildContext context) {
    final list = suggestions;
    final field = MatrixUtils.transformRect(
      info.childPaintTransform,
      Offset.zero & info.childSize,
    );
    final window = (Offset.zero & info.overlaySize).deflate(kCcOverlayMargin);
    final Widget child;
    if (list != null) {
      child = SizedBox(
        width: field.width.clamp(0.0, _listMaxWidth),
        child: TextFieldTapRegion(
          child: VariableSuggestionPanel(
            variables: list,
            highlighted: highlighted,
            triggerLabel: triggerLabel,
            onPick: onPick,
            onHighlight: onHighlight,
          ),
        ),
      );
    } else if (hovered case final VariableReference reference) {
      child = IgnorePointer(
        child: VariableInfoCard(
          reference: reference,
          triggerLabel: triggerLabel,
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
    // A line scrolled out of a long field still hangs its panel off the
    // field's edge, not off text that is not on screen.
    final local = anchor ?? Offset.zero & info.childSize;
    final target = MatrixUtils.transformRect(
      info.childPaintTransform,
      Rect.fromLTRB(
        local.left,
        local.top.clamp(0.0, info.childSize.height),
        local.right,
        local.bottom.clamp(0.0, info.childSize.height),
      ),
    );
    return CustomSingleChildLayout(
      delegate: _HangFromAnchor(
        target: target,
        // The list stays over the field it completes; the card, which only
        // explains, may use the whole window.
        bounds: list != null ? field.intersect(window) : window,
        window: window,
      ),
      child: child,
    );
  }
}

/// Hangs the panel under [target], its left edge on the target's: above it
/// when there is no room below, and slid sideways to stay inside [bounds].
///
/// RTL carve-out: a reference is LTR code, so the panel starts at its left,
/// a physical point the text painter chose.
class _HangFromAnchor extends SingleChildLayoutDelegate {
  _HangFromAnchor({
    required this.target,
    required this.bounds,
    required this.window,
  });

  /// What the panel hangs from, in the overlay's coordinates.
  final Rect target;

  /// The horizontal room the panel keeps to.
  final Rect bounds;

  /// The overlay, less its margin.
  final Rect window;

  static const double _gap = AppSpacing.xs;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints.loose(
        Size(
          window.width.clamp(0.0, double.infinity),
          window.height.clamp(0.0, double.infinity),
        ),
      );

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final below = target.bottom + _gap;
    final above = target.top - _gap - childSize.height;
    final fitsBelow = below + childSize.height <= window.bottom;
    final y = fitsBelow || above < window.top ? below : above;
    final maxX = bounds.right - childSize.width;
    final x = maxX <= bounds.left
        ? bounds.left
        : target.left.clamp(bounds.left, maxX);
    return Offset(x, y);
  }

  @override
  bool shouldRelayout(_HangFromAnchor old) =>
      old.target != target || old.bounds != bounds || old.window != window;
}
