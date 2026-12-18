import 'dart:async';

import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Follows the pointer over a variable field and reports the `{{reference}}`
/// it rests on, with where that reference sits, so the field can float a card
/// under it.
///
/// The references are characters of an editable text, not widgets, so there
/// is nothing to wrap in a hover target: the pointer is mapped to a text
/// offset through the field's [RenderEditable].
class VariableHoverTracker extends ChangeNotifier {
  /// Creates a tracker over [controller], for the field at [fieldContext].
  VariableHoverTracker({required this.controller, required this.fieldContext});

  /// The field's controller.
  TemplateTextController controller;

  /// Reads the context of the widget the card is anchored to.
  final BuildContext Function() fieldContext;

  /// How long the pointer rests on a reference before its card shows.
  static const Duration dwell = Duration(milliseconds: 350);

  Timer? _timer;
  VariableReference? _pending;

  /// The reference whose card is showing, or null.
  VariableReference? get reference => _reference;
  VariableReference? _reference;

  /// The box of [reference] on the line under the pointer, in the field's
  /// own coordinates.
  Rect get anchor => _anchor;
  Rect _anchor = Rect.zero;

  /// The line holding the character at [offset], as a box of no width at
  /// that character, in the field's own coordinates. Null when the text is
  /// not laid out.
  ///
  /// Call it after the field is laid out: the overlay's layout does.
  Rect? lineAt(int offset) {
    final context = fieldContext();
    final field = context.findRenderObject();
    final editable = _editable(field);
    if (editable == null || field is! RenderBox || !editable.attached) {
      return null;
    }
    final at = offset.clamp(0, controller.text.length);
    // The endpoint is the bottom of the line. (The caret-rect getter reads
    // the editable's size, which another box's layout may not.)
    final bottom = MatrixUtils.transformPoint(
      editable.getTransformTo(field),
      editable
          .getEndpointsForSelection(TextSelection.collapsed(offset: at))
          .first
          .point,
    );
    return Rect.fromLTRB(
      bottom.dx,
      bottom.dy - editable.preferredLineHeight,
      bottom.dx,
      bottom.dy,
    );
  }

  /// Call with each pointer position over the field.
  void pointerAt(Offset global) {
    final hit = _hit(global);
    final ref = hit?.$1;
    if (ref?.start == _pending?.start && ref?.ref == _pending?.ref) {
      return;
    }
    _pending = ref;
    _timer?.cancel();
    if (ref == null) {
      _show(null, Rect.zero);
      return;
    }
    // Moving from one reference straight onto the next swaps the card
    // without making the reader wait again.
    if (_reference != null) {
      _show(ref, hit!.$2);
    } else {
      _timer = Timer(dwell, () => _show(ref, hit!.$2));
    }
  }

  /// Hides the card: the pointer left, or the text is being edited.
  void clear() {
    _timer?.cancel();
    _pending = null;
    _show(null, Rect.zero);
  }

  void _show(VariableReference? ref, Rect anchor) {
    if (_reference == null && ref == null) {
      return;
    }
    _reference = ref;
    _anchor = anchor;
    notifyListeners();
  }

  (VariableReference, Rect)? _hit(Offset global) {
    final context = fieldContext();
    final field = context.findRenderObject();
    final editable = _editable(field);
    if (editable == null || field is! RenderBox || !editable.attached) {
      return null;
    }
    final offset = editable.getPositionForPoint(global).offset;
    final ref =
        controller.referenceAt(offset) ?? controller.referenceAt(offset - 1);
    if (ref == null) {
      return null;
    }
    final local = editable.globalToLocal(global);
    final boxes = editable.getBoxesForSelection(
      TextSelection(baseOffset: ref.start, extentOffset: ref.end),
    );
    for (final box in boxes) {
      final rect = box.toRect();
      if (rect.inflate(2).contains(local)) {
        return (
          ref,
          MatrixUtils.transformRect(editable.getTransformTo(field), rect),
        );
      }
    }
    return null;
  }

  // Walks the render tree, not the element tree: the overlay asks from
  // inside its layout, where the element tree is locked and visiting it
  // throws.
  static RenderEditable? _editable(RenderObject? field) {
    RenderEditable? found;
    void visit(RenderObject object) {
      if (found != null) {
        return;
      }
      if (object is RenderEditable) {
        found = object;
        return;
      }
      object.visitChildren(visit);
    }

    field?.visitChildren(visit);
    return found;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
