import 'package:cc_gallery/showcase.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

part 'primitive.stories.g.dart';

/// Foundation stories for the design system **primitives** — the low-level
/// building blocks the components are assembled from.
///
/// - [FocusRing]: the overlay focus ring that draws *outside* layout (no shift)
///   and only appears for keyboard focus (see `FocusModality`).
///
/// `CcSegmentedToggle` used to live here; it is a component like any other
/// (`Components → Inputs`), not a primitive the components are built from.

const _path = '[Foundations]/Primitives';

const component = ComponentMeta(name: 'FocusRing', path: _path);

const meta = Meta(Showcase.new);

final $FocusedField = _Story(
  name: 'Focused field',
  args: _Args.fixed(preview: focusRingStory),
);

Widget focusRingStory(BuildContext context) => const _FocusRingPreview();

/// Owns the preview's focus node, so a rebuild neither leaks one nor swaps the
/// ring onto a fresh, unfocused node.
class _FocusRingPreview extends StatefulWidget {
  const _FocusRingPreview();

  @override
  State<_FocusRingPreview> createState() => _FocusRingPreviewState();
}

class _FocusRingPreviewState extends State<_FocusRingPreview> {
  final FocusNode _node = FocusNode(debugLabel: 'gallery-focus-ring');

  @override
  void initState() {
    super.initState();
    // Focus once the node is attached, so the ring is visible as soon as the
    // preview renders.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _node.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem!;
    return Center(
      child: Focus(
        focusNode: _node,
        child: FocusRing(
          focusNode: _node,
          color: t.accent,
          child: Container(
            width: 240,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: AppRadii.brSm,
              border: Border.all(color: t.borderPrimary),
            ),
            child: Text(
              'Focused field',
              style: TextStyle(color: t.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
