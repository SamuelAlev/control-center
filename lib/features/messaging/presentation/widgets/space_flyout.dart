import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_hover_card.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/widgets.dart';

part 'space_flyout_panel.dart';

/// How long the pointer rests on a row before its flyout shows. A sweep
/// across the list restarts it on every row, so it shows nothing.
const Duration kSpaceFlyoutDwell = Duration(milliseconds: 350);

/// How long the flyout outlives the row it left: the time to reach the next
/// row across a gap or a folder heading without it blinking away.
const Duration kSpaceFlyoutLinger = Duration(milliseconds: 120);

/// Air between the sidebar's edge and the flyout.
const double kSpaceFlyoutGap = AppSpacing.sm;

/// A row whose hover raises the list's one flyout beside the sidebar.
///
/// The first row waits [kSpaceFlyoutDwell]. While the flyout is up, the next
/// row takes it at once and it slides there, as the hover wash does.
class SpaceFlyoutTarget extends StatefulWidget {
  /// Creates a [SpaceFlyoutTarget].
  const SpaceFlyoutTarget({super.key, required this.card, required this.child});

  /// What the flyout shows for this row. Reading only.
  final Widget card;

  /// The row.
  final Widget child;

  @override
  State<SpaceFlyoutTarget> createState() => _SpaceFlyoutTargetState();
}

class _SpaceFlyoutTargetState extends State<SpaceFlyoutTarget> {
  _SpaceFlyoutHost? _host;

  @override
  void didUpdateWidget(SpaceFlyoutTarget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The row's content changed under the pointer (a new message, a check
    // finishing): the open flyout follows on the next frame.
    final host = _host;
    if (host != null && host.current == this) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && host.current == this) {
          host.show(this);
        }
      });
    }
  }

  @override
  void dispose() {
    _host?.forget(this);
    super.dispose();
  }

  /// The row and the edge the flyout sits beyond, in the overlay's space.
  ({Rect row, double edge, bool rtl})? geometry(RenderBox overlay) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) {
      return null;
    }
    final row = MatrixUtils.transformRect(
      box.getTransformTo(overlay),
      Offset.zero & box.size,
    );
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // The sidebar's own edge where there is one: a row is inset from it,
    // and a nested row further still.
    final sidebar = context
        .getElementForInheritedWidgetOfExactType<CcSidebarScope>()
        ?.renderObject;
    var edge = rtl ? row.left : row.right;
    if (sidebar is RenderBox && sidebar.attached && sidebar.hasSize) {
      final bounds = MatrixUtils.transformRect(
        sidebar.getTransformTo(overlay),
        Offset.zero & sidebar.size,
      );
      edge = rtl ? bounds.left : bounds.right;
    }
    return (row: row, edge: edge, rtl: rtl);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: false,
      onEnter: (_) {
        final overlay = Overlay.maybeOf(context, rootOverlay: true);
        if (overlay != null) {
          (_host = _SpaceFlyoutHost.of(overlay)).enter(this);
        }
      },
      onExit: (_) => _host?.leave(this),
      child: Listener(
        // A press acts on the row: the flyout gets out of its way.
        onPointerDown: (_) => _host?.dismiss(),
        child: widget.child,
      ),
    );
  }
}

/// What the flyout draws and where.
typedef _Shown = ({Widget card, double top, double edge, bool rtl});

/// The one flyout of an overlay, shared by every row under it.
class _SpaceFlyoutHost {
  _SpaceFlyoutHost(this.overlay);

  static final Expando<_SpaceFlyoutHost> _hosts = Expando();

  static _SpaceFlyoutHost of(OverlayState overlay) =>
      _hosts[overlay] ??= _SpaceFlyoutHost(overlay);

  final OverlayState overlay;
  final ValueNotifier<_Shown?> _shown = ValueNotifier(null);
  OverlayEntry? _entry;
  Timer? _dwell;
  Timer? _linger;
  ScrollPosition? _scroll;

  /// The row whose dwell is running.
  _SpaceFlyoutTargetState? _waiting;

  /// The row the flyout is showing, or null while it is down.
  _SpaceFlyoutTargetState? current;

  void enter(_SpaceFlyoutTargetState target) {
    _linger?.cancel();
    _dwell?.cancel();
    if (current != null) {
      _waiting = null;
      show(target);
      return;
    }
    _waiting = target;
    _dwell = Timer(kSpaceFlyoutDwell, () {
      _waiting = null;
      if (target.mounted) {
        show(target);
      }
    });
  }

  void leave(_SpaceFlyoutTargetState target) {
    // The next row's enter can land before this row's exit.
    if (_waiting == target) {
      _dwell?.cancel();
      _waiting = null;
    }
    if (current == target) {
      _linger?.cancel();
      _linger = Timer(kSpaceFlyoutLinger, dismiss);
    }
  }

  /// A row left the tree: nothing of it may fire or stay up.
  void forget(_SpaceFlyoutTargetState target) {
    if (_waiting == target) {
      _dwell?.cancel();
      _waiting = null;
    }
    if (current == target) {
      dismiss();
    }
  }

  void show(_SpaceFlyoutTargetState target) {
    if (!overlay.mounted) {
      return;
    }
    final box = overlay.context.findRenderObject();
    final at = box is RenderBox ? target.geometry(box) : null;
    if (at == null) {
      dismiss();
      return;
    }
    current = target;
    _scroll?.removeListener(dismiss);
    // The row scrolls away from under a still pointer: the flyout would
    // point at whatever took its place.
    _scroll = Scrollable.maybeOf(target.context)?.position
      ?..addListener(dismiss);
    _shown.value = (
      card: InheritedTheme.captureAll(
        target.context,
        _FlyoutText(child: target.widget.card),
        to: overlay.context,
      ),
      top: at.row.top,
      edge: at.edge,
      rtl: at.rtl,
    );
    if (_entry == null) {
      overlay.insert(_entry = OverlayEntry(builder: (_) => _Flyout(_shown)));
    }
  }

  void dismiss() {
    _dwell?.cancel();
    _waiting = null;
    _linger?.cancel();
    _scroll?.removeListener(dismiss);
    _scroll = null;
    current = null;
    _entry?.remove();
    _entry = null;
    _shown.value = null;
  }
}
