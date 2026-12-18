import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_title_bar_menu_provider.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The pull request menu's "…" button and the menu hung from it: under the
/// button on a click, at the pointer when the breadcrumb asks for it with a
/// right-click (`PrBreadcrumbMenuRegion`).
///
/// The owner holds [controller] and rebuilds this when it opens or closes.
class PrMenuAnchor extends ConsumerStatefulWidget {
  /// Creates a [PrMenuAnchor].
  const PrMenuAnchor({
    super.key,
    required this.prRef,
    required this.controller,
    required this.tooltip,
    required this.items,
  });

  /// The pull request whose breadcrumb can ask for the menu.
  final PrRef prRef;

  /// The menu's open state.
  final CcOverlayController controller;

  /// The button's tooltip and accessible name.
  final String tooltip;

  /// The rows, built only while the menu is open.
  final List<CcMenuItem> Function() items;

  @override
  ConsumerState<PrMenuAnchor> createState() => _PrMenuAnchorState();
}

class _PrMenuAnchorState extends ConsumerState<PrMenuAnchor> {
  final GlobalKey _triggerKey = GlobalKey();

  /// Where the open menu hangs, from the button's bottom start corner (dx
  /// toward the reading direction's end). Null hangs it under the button;
  /// a right-click on the breadcrumb sets the pointer's spot.
  Offset? _pointerOffset;

  void _toggleUnderButton() {
    if (!widget.controller.isOpen) {
      _pointerOffset = null;
    }
    widget.controller.toggle();
  }

  /// Opens the menu at [position] (global): the breadcrumb's right-click.
  void _openAt(Offset position) {
    final box = _triggerKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final button = box.localToGlobal(Offset.zero) & box.size;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    _pointerOffset = Offset(
      rtl ? button.right - position.dx : position.dx - button.left,
      position.dy - button.bottom,
    );
    widget.controller.show();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(prTitleBarMenuRequestProvider(widget.prRef), (previous, next) {
      if (next != null) {
        _openAt(next.position);
      }
    });
    return CcMenu(
      controller: widget.controller,
      toggleOnTargetTap: false,
      followerAnchor: AlignmentDirectional.topStart,
      targetAnchor: AlignmentDirectional.bottomStart,
      offset: _pointerOffset ?? const Offset(0, 6),
      items: widget.controller.isOpen ? widget.items() : const [],
      target: CcIconButton(
        key: _triggerKey,
        onPressed: _toggleUnderButton,
        icon: AppIcons.moreHorizontal,
        tooltip: widget.tooltip,
      ),
    );
  }
}
