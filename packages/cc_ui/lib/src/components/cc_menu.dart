import 'dart:async';
import 'dart:math' as math;

import 'package:cc_ui/fuzzy.dart';
import 'package:cc_ui/src/components/cc_icons.dart';
import 'package:cc_ui/src/components/cc_truncated_text.dart';
import 'package:cc_ui/src/foundation/cc_component_tokens.dart';
import 'package:cc_ui/src/foundation/cc_elevation.dart';
import 'package:cc_ui/src/foundation/cc_fluid_hover.dart';
import 'package:cc_ui/src/foundation/cc_focus_trap.dart';
import 'package:cc_ui/src/foundation/cc_overlay_anchor.dart';
import 'package:cc_ui/src/foundation/cc_panel_search_field.dart';
import 'package:cc_ui/src/foundation/cc_row_reveal.dart';
import 'package:cc_ui/src/foundation/cc_tappable.dart';
import 'package:cc_ui/src/foundation/cc_trigger_wash.dart';
import 'package:cc_ui/src/foundation/cc_typeahead.dart';
import 'package:cc_ui/src/foundation/cc_typography.dart';
import 'package:cc_ui/src/theme/cc_fonts.dart';
import 'package:cc_ui/src/theme/cc_theme.dart';
import 'package:cc_ui/src/tokens/app_radii.dart';
import 'package:cc_ui/src/tokens/app_spacing.dart';
import 'package:cc_ui/src/tokens/design_system_tokens.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

part 'cc_menu_aim.dart';
part 'cc_menu_panel.dart';
part 'cc_menu_rows.dart';

/// One [CcMenu] row: action, select option, submenu, section heading, or divider.
/// Short verb labels; don't repeat the trigger's shared action. Put
/// [destructive] last, after a [CcMenuItem.divider].
///
/// [selected]: leading check; reserve check gutter for the whole column when any
/// sibling is selectable; [marker] fills that gutter on an unselected row.
/// [trailing]: only for a bound shortcut.
/// [trailingChild]: a short status chip in that same slot, used instead of
/// [trailing]. [searchText]: extra match terms (e.g. words lifted into a
/// [CcMenuItem.section] heading).
/// [CcMenuItem.submenu]: one nesting level max; omit shared parent terms from
/// child labels. [CcMenuItem.panel]: a flyout holding a custom widget (a
/// checklist, a short form) instead of rows; [CcMenu] only.
@immutable
class CcMenuItem {
  /// Creates an action / selectable [CcMenuItem].
  const CcMenuItem({
    required this.label,
    required this.onSelected,
    this.icon,
    this.leading,
    this.marker,
    this.trailing,
    this.trailingChild,
    this.searchText,
    this.selected = false,
    this.destructive = false,
    this.enabled = true,
  }) : isDivider = false,
       isSection = false,
       children = const [],
       panel = null,
       panelWidth = 0;

  /// Creates a row that opens a flyout of [children] (a nested menu).
  const CcMenuItem.submenu({
    required this.label,
    required this.children,
    this.icon,
    this.leading,
    this.searchText,
    this.enabled = true,
  }) : onSelected = _noop,
       marker = null,
       trailing = null,
       trailingChild = null,
       selected = false,
       destructive = false,
       isDivider = false,
       isSection = false,
       panel = null,
       panelWidth = 0;

  /// Creates a row that opens a flyout holding a custom widget instead of
  /// rows: a checklist, a short form, a picker. [CcMenu] only; one level.
  ///
  /// The flyout opens beside the row like a [CcMenuItem.submenu] and takes
  /// the panel chrome at [panelWidth]. Its content gets a bounded width and
  /// the room left on screen as its height, so a long list caps itself with a
  /// `Flexible` scroller. [panel] receives `close`, which closes the whole
  /// menu (a choice made in the panel that ends the task).
  ///
  /// Keyboard: a click, Enter, Space, Down or the arrow pointing at the
  /// flyout moves focus to the panel's first focusable control; a hover opens
  /// it without taking focus. With focus inside, the panel's controls own
  /// their keys (letters, Space, Enter, the caret arrows in a field); Up and
  /// Down move between controls; Escape, or the arrow pointing back outside a
  /// text field, closes the flyout and returns focus to the menu. While the
  /// panel holds focus, hovering a sibling row does not close it.
  const CcMenuItem.panel({
    required this.label,
    required Widget Function(BuildContext context, VoidCallback close)
    this.panel,
    this.panelWidth = 280,
    this.icon,
    this.leading,
    this.trailingChild,
    this.searchText,
    this.enabled = true,
  }) : onSelected = _noop,
       marker = null,
       trailing = null,
       selected = false,
       destructive = false,
       isDivider = false,
       isSection = false,
       children = const [];

  /// A non-interactive separator row — use it to set the destructive group
  /// apart at the end of the menu, or to group related actions.
  const CcMenuItem.divider()
    : label = '',
      onSelected = _noop,
      icon = null,
      leading = null,
      marker = null,
      trailing = null,
      trailingChild = null,
      searchText = null,
      selected = false,
      destructive = false,
      enabled = false,
      isDivider = true,
      isSection = false,
      children = const [],
      panel = null,
      panelWidth = 0;

  /// A non-interactive heading naming the group of rows beneath it, rendered
  /// as an eyebrow (the same treatment as `CcSidebarGroup`).
  ///
  /// A heading earns its place when it lets the rows below it SHED a word —
  /// five labels ending in "(VM)" become five plain names under one "Virtual
  /// machine" heading, which is the difference between reading to the end of
  /// every line and reading the first word. Pass [CcMenuItem.searchText] on
  /// those rows so the shed word still matches when the menu is searched.
  ///
  /// Give [label] in sentence case like any other string; it is painted as
  /// written.
  const CcMenuItem.section(this.label)
    : onSelected = _noop,
      icon = null,
      leading = null,
      marker = null,
      trailing = null,
      trailingChild = null,
      searchText = null,
      selected = false,
      destructive = false,
      enabled = false,
      isDivider = false,
      isSection = true,
      children = const [],
      panel = null,
      panelWidth = 0;

  static void _noop() {}

  /// The row's text.
  final String label;

  /// Invoked when the row is selected (the menu closes first).
  final VoidCallback onSelected;

  /// Optional leading icon (an [IconData] from the bundled icon font —
  /// declare app glyphs via `tool/gen_icon_seams.py`; see [CcIcons]).
  final IconData? icon;

  /// Optional leading WIDGET builder, taking precedence over [icon]. For
  /// leadings the bundled icon font cannot express (an SVG brand logo): the
  /// builder receives the row's resolved label color so the widget can tint
  /// itself like an icon.
  final Widget Function(Color color)? leading;

  /// Optional glyph drawn in the check gutter while the row is not
  /// [selected] (a status dot on a selectable row). The check takes its place
  /// when the row is selected, so the menu keeps one leading column instead
  /// of a check column beside a [leading] column.
  final Widget? marker;

  /// Optional right-aligned keyboard-shortcut hint (e.g. `⌘W`). Purely visual.
  final String? trailing;

  /// Optional right-aligned status chip. Drawn instead of [trailing].
  final Widget? trailingChild;

  /// Extra words a searchable menu matches this row on, never rendered
  /// (synonyms, or a term its section heading lifted out of the label).
  final String? searchText;

  /// Whether this row is selected — draws a leading check mark.
  final bool selected;

  /// Whether this is a destructive action — rendered in the danger color.
  final bool destructive;

  /// Whether the row can be selected.
  final bool enabled;

  /// Whether this entry renders as a hairline separator instead of a row.
  final bool isDivider;

  /// Whether this entry renders as a non-interactive group heading.
  final bool isSection;

  /// Child rows shown in a flyout submenu; empty for a leaf row.
  final List<CcMenuItem> children;

  /// The custom flyout content of a [CcMenuItem.panel] row; null otherwise.
  final Widget Function(BuildContext context, VoidCallback close)? panel;

  /// The flyout width of a [CcMenuItem.panel] row.
  final double panelWidth;

  /// Whether this row opens a flyout: rows of [children] or a [panel].
  bool get hasChildren => children.isNotEmpty || panel != null;

  /// Whether this row's flyout is a custom [panel].
  bool get hasPanel => panel != null;

  /// Whether the keyboard highlight may land on this row. Dividers, section
  /// headings and disabled rows are skipped.
  bool get isSelectable => !isDivider && !isSection && enabled;
}

// ─────────────────────────────────────────────────────────────────────────────
// Highlight + filtering (shared by the flat dropdown and the cascade overlay)
// ─────────────────────────────────────────────────────────────────────────────

/// Index of the first row the highlight may land on, or -1 when the list holds
/// no selectable row.
int _firstSelectable(List<CcMenuItem> items) {
  for (var i = 0; i < items.length; i++) {
    if (items[i].isSelectable) {
      return i;
    }
  }
  return -1;
}

/// Index of the last row the highlight may land on, or -1.
int _lastSelectable(List<CcMenuItem> items) {
  for (var i = items.length - 1; i >= 0; i--) {
    if (items[i].isSelectable) {
      return i;
    }
  }
  return -1;
}

/// The text typeahead matches row [index] on, or null for a row the
/// highlight may not land on.
String? _typeaheadLabel(List<CcMenuItem> items, int index) =>
    items[index].isSelectable ? items[index].label : null;

/// Moves a highlight index over [items] by [delta], wrapping around and
/// skipping dividers, section headings and disabled rows. Returns [from]
/// unchanged when nothing is selectable.
///
/// [from] may be -1 ("nothing highlighted"), in which case a downward step
/// lands on the first selectable row and an upward step on the last.
int _moveHighlight(List<CcMenuItem> items, int from, int delta) {
  final n = items.length;
  if (n == 0) {
    return -1;
  }
  var i = from;
  for (var step = 0; step < n; step++) {
    i = (i + delta) % n;
    if (i < 0) {
      i += n;
    }
    if (items[i].isSelectable) {
      return i;
    }
  }
  return from;
}

/// The rows a searchable menu shows for [query].
///
/// An empty query returns [items] verbatim — the authored order, headings and
/// dividers intact, because that grouped list IS the menu every time it opens
/// before anyone types.
///
/// A non-empty query returns a FLAT, globally ranked list with every heading
/// and divider dropped. Ranking across the whole menu is the point of typing;
/// keeping the groups would pin each match inside its section and bury the best
/// one. It also means a heading can never outlive the rows it named.
List<CcMenuItem> _filterItems(List<CcMenuItem> items, String query) {
  final q = query.trim();
  if (q.isEmpty) {
    return items;
  }
  final scored = <(CcMenuItem item, int score, int index)>[];
  for (var i = 0; i < items.length; i++) {
    final item = items[i];
    if (item.isDivider || item.isSection) {
      continue;
    }
    // Label and keywords are scored independently and the better one wins: a
    // combined string would let a match straddle the seam and would blunt the
    // shorter-target tiebreak, so a keyword hit could outrank a label hit.
    final byLabel = fuzzyScore(q, item.label);
    final byKeyword = item.searchText == null
        ? null
        : fuzzyScore(q, item.searchText!);
    final score = switch ((byLabel, byKeyword)) {
      (null, null) => null,
      (final a?, null) => a,
      (null, final b?) => b,
      (final a?, final b?) => math.max(a, b),
    };
    if (score == null) {
      continue;
    }
    scored.add((item, score, i));
  }
  // Stable on the authored order within an equal score.
  scored.sort(
    (a, b) => a.$2 != b.$2 ? b.$2.compareTo(a.$2) : a.$3.compareTo(b.$3),
  );
  return [for (final s in scored) s.$1];
}

/// Flat dropdown menu (Material `PopupMenuButton` replacement). Tap [target]
/// for a floating panel of [CcTappable] rows; destructive rows use `t.danger`.
/// Selection closes then calls `onSelected`.
///
/// Arrows move an index highlight (skip dividers/sections/disabled); Home/End
/// jump to the ends; Enter activates (Space too when not [searchable]); typed
/// letters jump to a matching row when not [searchable]; Esc dismisses and
/// focus returns to the trigger. Index (not focus) so [searchable] can keep
/// focus in the search field. A [CcMenuItem.submenu] row opens a flyout beside
/// it on hover, click, Enter/Space or the arrow key pointing at it; the other
/// arrow key or Esc steps back out. A pointer travelling from the row to its
/// flyout may cross sibling rows without closing it: the flyout holds while
/// the pointer moves toward it and lets go when it turns away or rests on a
/// sibling. Panel ≥ trigger width, grows to [maxWidth], then truncates with
/// tooltip.
class CcMenu extends StatefulWidget {
  /// Creates a [CcMenu].
  const CcMenu({
    super.key,
    required this.target,
    required this.items,
    this.controller,
    this.targetAnchor = AlignmentDirectional.bottomStart,
    this.followerAnchor = AlignmentDirectional.topStart,
    this.offset = const Offset(0, 6),
    this.minWidth = 180,
    this.maxWidth = 320,
    this.searchable = false,
    this.searchHint,
    this.emptySearchLabel,
    this.toggleOnTargetTap = true,
    this.washTarget = false,
    this.semanticLabel,
  });

  /// The trigger widget the menu anchors to.
  final Widget target;

  /// The menu rows.
  final List<CcMenuItem> items;

  /// Optional external open/close controller; an internal one is created when
  /// null. Tapping the target toggles it either way — pass one to OBSERVE the
  /// open state, which a hover-revealed trigger needs: the open panel's
  /// full-screen dismiss barrier ends the trigger's hover, so without this the
  /// trigger fades out from under its own menu.
  final CcOverlayController? controller;

  /// Point on the target the panel aligns to (directional — mirrors in RTL).
  final AlignmentGeometry targetAnchor;

  /// Point on the panel aligned to [targetAnchor].
  final AlignmentGeometry followerAnchor;

  /// Extra offset applied to the panel. With directional anchors the `dx` is
  /// logical (toward the reading direction's end) and mirrors under RTL.
  final Offset offset;

  /// Minimum width of the menu panel. The open panel is additionally floored
  /// to the trigger's width so it never reads narrower than its button.
  final double minWidth;

  /// Maximum width of the menu panel; longer row labels truncate with an
  /// ellipsis and disclose their full text in a tooltip. A [searchable] menu
  /// takes this as its DEFINITE width.
  final double maxWidth;

  /// Whether a prefocused search field is pinned above the rows, filtering
  /// them as you type (see [_filterItems] for what a query does to headings).
  ///
  /// Opt-in, and worth it somewhere past a dozen rows: a text field in a
  /// four-row dropdown is chrome nobody asked for. A searchable panel also
  /// takes a definite [maxWidth] instead of shrink-wrapping, because a menu
  /// that resizes on every keystroke cannot be read while typing.
  final bool searchable;

  /// Placeholder for the search field.
  final String? searchHint;

  /// Row shown when a query matches nothing. Omitted when null.
  final String? emptySearchLabel;

  /// Whether tapping the target toggles the menu.
  ///
  /// Turn this OFF when [target] is itself a button (a [CcIconButton] overflow
  /// trigger) and drive a [controller] from its own `onPressed`. Left on, the
  /// target is wrapped in a second tappable, so which of the two nested
  /// recognizers wins the gesture arena decides whether the menu opens — and
  /// the target renders none of the hover/press feedback that tells a user it
  /// is a button at all.
  final bool toggleOnTargetTap;

  /// Whether the trigger paints the ghost hover and press wash under [target],
  /// the way a [CcPopover] trigger does.
  ///
  /// Turn this on for an inert target with no feedback of its own (a
  /// [CcBadge]). Leave it off for a target that already draws its hover.
  /// Ignored when [toggleOnTargetTap] is off.
  final bool washTarget;

  /// Accessibility label for the trigger.
  final String? semanticLabel;

  @override
  State<CcMenu> createState() => _CcMenuState();
}

class _CcMenuState extends State<CcMenu> {
  CcOverlayController? _internal;

  CcOverlayController get _controller =>
      widget.controller ?? (_internal ??= CcOverlayController());

  // Focus scope for the open menu: `closedLoop` traps Tab/Shift-Tab within the
  // menu instead of leaking to the background. What holds primary focus is the
  // search field when searchable, and the panel's own key-handling node
  // otherwise — never a row, since rows run on the highlight index.
  final FocusScopeNode _panelScope = FocusScopeNode(
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );

  final TextEditingController _query = TextEditingController();
  final FocusNode _field = FocusNode(debugLabel: 'CcMenu.search');
  final ScrollController _scroll = ScrollController();

  /// Keeps the arrow-key highlight inside the scrolled viewport.
  final CcRowReveal _rows = CcRowReveal();

  final CcTypeahead _typeahead = CcTypeahead();

  int _highlight = -1;

  // The one open flyout (a [CcMenuItem.submenu] row's children). It lives in
  // a portal of its own above the panel and its dismiss barrier, while the
  // keys stay on the panel's focus node.
  final OverlayPortalController _flyout = OverlayPortalController();
  List<CcMenuItem> _flyoutItems = const [];
  int _flyoutRow = -1;
  int _flyoutHighlight = -1;

  // A [CcMenuItem.panel] flyout: its content and width, and the focus scope
  // its controls live in. Focus enters it on a click or key, never on hover.
  Widget Function(BuildContext context, VoidCallback close)? _flyoutPanel;
  double _flyoutPanelWidth = 0;
  final FocusScopeNode _flyoutScope = FocusScopeNode(
    debugLabel: 'CcMenu.flyoutPanel',
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );

  /// The panel's key-handling node: where focus returns from a panel flyout.
  final FocusNode _menuNode = FocusNode(debugLabel: 'CcMenu.panel');

  /// Global rect of the row the flyout hangs off.
  Rect? _flyoutAnchor;

  // Lets the pointer travel diagonally from the parent row to its flyout
  // across sibling rows.
  final _SubmenuAim _aim = _SubmenuAim();
  final GlobalKey _flyoutKey = GlobalKey();

  bool get _flyoutOpen => _flyoutRow >= 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onOpenChanged);
  }

  @override
  void didUpdateWidget(CcMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller == oldWidget.controller) {
      return;
    }
    (oldWidget.controller ?? _internal)?.removeListener(_onOpenChanged);
    _controller.addListener(_onOpenChanged);
  }

  @override
  void dispose() {
    // An externally supplied controller is the caller's to dispose; only the
    // lazily created internal one is ours.
    _controller.removeListener(_onOpenChanged);
    _aim.dispose();
    _internal?.dispose();
    _panelScope.dispose();
    _flyoutScope.dispose();
    _menuNode.dispose();
    _query.dispose();
    _field.dispose();
    _scroll.dispose();
    _typeahead.dispose();
    super.dispose();
  }

  /// Resets per-session state as the panel opens — a reopened menu must not
  /// inherit the last session's query or highlight. Rebuilds on close too,
  /// so the trigger reports it collapsed.
  void _onOpenChanged() {
    _typeahead.reset();
    _resetFlyout();
    if (!_controller.isOpen) {
      if (mounted) {
        setState(() {});
      }
      return;
    }
    _query.clear();
    setState(() => _highlight = _initialHighlight(widget.items));
  }

  /// Where the highlight starts. A searchable menu pre-highlights its first
  /// row so Enter fires the top result without pressing Down first; a plain
  /// dropdown starts with nothing highlighted, the conventional behaviour for
  /// a menu you opened with the mouse.
  int _initialHighlight(List<CcMenuItem> items) =>
      widget.searchable ? _firstSelectable(items) : -1;

  List<CcMenuItem> get _visibleItems => widget.searchable
      ? _filterItems(widget.items, _query.text)
      : widget.items;

  void _select(CcMenuItem item) {
    if (!item.isSelectable) {
      return;
    }
    _controller.hide();
    item.onSelected();
  }

  /// A click or Enter on row [index]: a submenu row opens its flyout with the
  /// first child highlighted, any other row is selected.
  void _activate(List<CcMenuItem> items, int index) {
    final item = items[index];
    if (item.hasChildren) {
      _openFlyout(items, index, highlightFirst: true);
      return;
    }
    _select(item);
  }

  /// The pointer reached row [index]. Beside an open flyout the row waits
  /// for the pointer to stop heading there (see [_SubmenuAim]); otherwise it
  /// takes the highlight at once.
  void _hoverRow(List<CcMenuItem> items, int index) {
    // A panel the person is working in stays put: the pointer drifting over a
    // sibling row must not throw away what they were typing or ticking.
    if (_flyoutOpen && index != _flyoutRow && _flyoutScope.hasFocus) {
      return;
    }
    if (!_flyoutOpen || index == _flyoutRow) {
      _aim.cancel();
      _applyHover(items, index);
      return;
    }
    _aim.hold(
      target: () => _globalRectOf(_flyoutKey),
      commit: () => _applyHover(items, index),
    );
  }

  void _applyHover(List<CcMenuItem> items, int index) {
    if (!mounted || index >= items.length) {
      return;
    }
    if (_highlight != index) {
      setState(() => _highlight = index);
    }
    final item = items[index];
    if (item.hasChildren && item.enabled) {
      _openFlyout(items, index);
    } else {
      _closeFlyout();
    }
  }

  Rect? _rowRect(int index) {
    final box = _rows.keyAt(index).currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return null;
    }
    return box.localToGlobal(Offset.zero) & box.size;
  }

  void _openFlyout(
    List<CcMenuItem> items,
    int index, {
    bool highlightFirst = false,
  }) {
    final item = items[index];
    final anchor = _rowRect(index);
    if (!item.hasChildren || !item.enabled || anchor == null) {
      return;
    }
    _aim.cancel();
    final leavingFocusedPanel = _flyoutRow != index && _flyoutScope.hasFocus;
    setState(() {
      _highlight = index;
      if (_flyoutRow != index) {
        _flyoutHighlight = -1;
      }
      _flyoutRow = index;
      _flyoutItems = item.children;
      _flyoutPanel = item.panel;
      _flyoutPanelWidth = item.panelWidth;
      _flyoutAnchor = anchor;
      if (highlightFirst) {
        _flyoutHighlight = _firstSelectable(item.children);
      }
    });
    if (!_flyout.isShowing) {
      _flyout.show();
    }
    if (leavingFocusedPanel) {
      _menuNode.requestFocus();
    }
    // A click or key on a panel row means "work in it": focus follows once
    // the panel is built. A hover only shows it.
    if (item.hasPanel && highlightFirst) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _focusPanel());
    }
  }

  void _resetFlyout() {
    _aim.cancel();
    if (_flyout.isShowing) {
      _flyout.hide();
    }
    _flyoutItems = const [];
    _flyoutPanel = null;
    _flyoutRow = -1;
    _flyoutHighlight = -1;
    _flyoutAnchor = null;
  }

  /// Closes the flyout. Focus inside a panel flyout returns to the menu, so
  /// the keys keep working one level up.
  void _closeFlyout() {
    if (!_flyoutOpen) {
      return;
    }
    final hadFocus = _flyoutScope.hasFocus;
    setState(_resetFlyout);
    if (hadFocus) {
      _menuNode.requestFocus();
    }
  }

  /// The pointer entered the open flyout: its parent row keeps the highlight.
  void _holdFlyoutRow() {
    _aim.cancel();
    if (_highlight != _flyoutRow) {
      setState(() => _highlight = _flyoutRow);
    }
  }

  void _setFlyoutHighlight(int next) {
    if (next >= 0 && next != _flyoutHighlight) {
      setState(() => _flyoutHighlight = next);
    }
  }

  /// Keys while the flyout is open: it is the active column until the arrow
  /// pointing back at the panel, or Escape, closes it.
  KeyEventResult _onFlyoutKey(KeyEvent event) {
    final key = event.logicalKey;
    final items = _flyoutItems;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    if (key == LogicalKeyboardKey.escape ||
        key ==
            (isRtl
                ? LogicalKeyboardKey.arrowRight
                : LogicalKeyboardKey.arrowLeft)) {
      _closeFlyout();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _setFlyoutHighlight(_moveHighlight(items, _flyoutHighlight, 1));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _setFlyoutHighlight(_moveHighlight(items, _flyoutHighlight, -1));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      _setFlyoutHighlight(_firstSelectable(items));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      _setFlyoutHighlight(_lastSelectable(items));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space) {
      if (_flyoutHighlight >= 0 && _flyoutHighlight < items.length) {
        _select(items[_flyoutHighlight]);
      }
      return KeyEventResult.handled;
    }
    final typed = _typeahead.match(
      event,
      count: items.length,
      current: _flyoutHighlight,
      labelAt: (index) => _typeaheadLabel(items, index),
    );
    if (typed != null) {
      _setFlyoutHighlight(typed);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _buildFlyout(BuildContext overlayContext) {
    final anchor = _flyoutAnchor;
    if (anchor == null) {
      return const SizedBox.shrink();
    }
    // The anchor is a global rect; the delegate lays out in the host
    // overlay's own coordinates.
    final overlayBox = Overlay.of(overlayContext).context.findRenderObject();
    final origin = overlayBox is RenderBox && overlayBox.attached
        ? overlayBox.localToGlobal(Offset.zero)
        : Offset.zero;
    final panel = _flyoutPanel;
    if (panel != null) {
      return _buildPanelFlyout(overlayContext, anchor.shift(-origin), panel);
    }
    return CustomSingleChildLayout(
      delegate: _SubmenuLayoutDelegate(
        anchor.shift(-origin),
        Directionality.of(overlayContext),
      ),
      child: PointerInterceptor(
        child: _CcMenuColumn(
          key: _flyoutKey,
          items: _flyoutItems,
          minWidth: widget.minWidth,
          maxWidth: math.max(widget.maxWidth, widget.minWidth),
          highlight: _flyoutHighlight,
          expandedRow: -1,
          onPointerMove: _aim.arrive,
          onRowHover: (row, _) {
            _aim.cancel();
            if (_flyoutHighlight != row || _highlight != _flyoutRow) {
              setState(() {
                _flyoutHighlight = row;
                // The pointer may have crossed a sibling on its way here.
                _highlight = _flyoutRow;
              });
            }
          },
          onRowActivate: (row, _) => _select(_flyoutItems[row]),
        ),
      ),
    );
  }

  void _onQueryChanged(String _) {
    _closeFlyout();
    setState(() => _highlight = _firstSelectable(_visibleItems));
    // A re-filtered list is a new list: show it from its first match rather
    // than from wherever the previous list was scrolled to.
    _rows.reveal(_highlight);
  }

  void _moveBy(int delta) {
    final items = _visibleItems;
    _moveTo(_moveHighlight(items, _highlight, delta));
  }

  void _moveTo(int next) {
    if (next < 0) {
      return;
    }
    final previous = _highlight;
    setState(() => _highlight = next);
    _rows.reveal(next, from: previous);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    // The keyboard took over: a row the pointer was holding must not land on
    // top of what the key did.
    _aim.cancel();

    if (_flyoutOpen) {
      return _flyoutPanel != null ? _onPanelKey(event) : _onFlyoutKey(event);
    }
    if (key == LogicalKeyboardKey.escape) {
      // Two-stage: a typed query is the thing Escape undoes first. Only an
      // already-empty field closes the menu, so a mistyped search never costs
      // the whole panel.
      if (widget.searchable && _query.text.isNotEmpty) {
        _query.clear();
        _onQueryChanged('');
        return KeyEventResult.handled;
      }
      _controller.hide();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _moveBy(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _moveBy(-1);
      return KeyEventResult.handled;
    }
    final items = _visibleItems;
    // In a search field Home/End move the caret and letters are the query.
    if (!widget.searchable) {
      if (key == LogicalKeyboardKey.home) {
        _moveTo(_firstSelectable(items));
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.end) {
        _moveTo(_lastSelectable(items));
        return KeyEventResult.handled;
      }
      final typed = _typeahead.match(
        event,
        count: items.length,
        current: _highlight,
        labelAt: (index) => _typeaheadLabel(items, index),
      );
      if (typed != null) {
        _moveTo(typed);
        return KeyEventResult.handled;
      }
      // The arrow pointing at the flyout side opens a submenu row. In a
      // search field that arrow moves the caret instead.
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      if (key ==
          (isRtl
              ? LogicalKeyboardKey.arrowLeft
              : LogicalKeyboardKey.arrowRight)) {
        if (_highlight >= 0 &&
            _highlight < items.length &&
            items[_highlight].hasChildren) {
          _openFlyout(items, _highlight, highlightFirst: true);
        }
        return KeyEventResult.handled;
      }
    }
    // Space activates only in a plain dropdown — in a search field it is a
    // character, and swallowing it would make two-word queries impossible.
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        (key == LogicalKeyboardKey.space && !widget.searchable)) {
      if (_highlight >= 0 && _highlight < items.length) {
        _activate(items, _highlight);
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return CcOverlayAnchor(
      controller: _controller,
      targetAnchor: widget.targetAnchor,
      followerAnchor: widget.followerAnchor,
      offset: widget.offset,
      target: widget.toggleOnTargetTap
          ? CcTappable(
              onPressed: _controller.toggle,
              semanticLabel: widget.semanticLabel,
              semanticExpanded: _controller.isOpen,
              borderRadius: widget.washTarget
                  ? AppRadii.brSm
                  : BorderRadius.zero,
              builder: (context, states) => widget.washTarget
                  ? CcTriggerWash(states: states, child: widget.target)
                  : widget.target,
            )
          : widget.target,
      overlayBuilder: _buildPanel,
      // The menu often floats over the IDE's embedded editor/browser iframe;
      // shield it so its rows stay clickable there (no-op off-web).
      interceptPointer: true,
    );
  }

  List<Widget> _buildItemRuns(
    List<CcMenuItem> items, {
    required bool showCheckGutter,
  }) {
    final result = <Widget>[];
    var run = <int>[];

    void flush() {
      if (run.isEmpty) {
        return;
      }
      final indices = run;
      result.add(
        CcFluidHover(
          itemCount: indices.length,
          isItemDisabled: (localIndex) => !items[indices[localIndex]].enabled,
          onActiveIndexChanged: (localIndex) {
            if (localIndex == null) {
              return;
            }
            _hoverRow(items, indices[localIndex]);
          },
          itemBuilder: (context, localIndex) {
            final index = indices[localIndex];
            return KeyedSubtree(
              key: _rows.keyAt(index),
              child: _CcMenuRow(
                item: items[index],
                showCheckGutter: showCheckGutter,
                highlighted: index == _highlight,
                expanded: index == _flyoutRow,
                focusable: false,
                onActivate: () => _activate(items, index),
              ),
            );
          },
          layoutBuilder: (context, registered) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: registered,
          ),
        ),
      );
      run = <int>[];
    }

    for (var index = 0; index < items.length; index++) {
      final item = items[index];
      if (item.isDivider || item.isSection) {
        flush();
        result.add(
          item.isDivider
              ? const _CcMenuDivider()
              : _CcMenuSection(label: item.label),
        );
      } else {
        run.add(index);
      }
    }
    flush();
    return result;
  }

  Widget _buildPanel(BuildContext context, Size? targetSize) {
    // Never render the panel narrower than its trigger; when the trigger is
    // wider than the cap, matching the trigger wins.
    final minWidth = math.max(widget.minWidth, targetSize?.width ?? 0);
    final maxWidth = math.max(widget.maxWidth, minWidth);
    final items = _visibleItems;
    _rows.resize(items.length);
    final showCheckGutter = items.any((i) => i.selected || i.marker != null);

    return CcFocusTrap(
      node: _panelScope,
      child: Focus(
        focusNode: _menuNode,
        // Exactly one autofocus per scope: the field claims it when there is
        // one, otherwise this node does so the arrow keys have a listener.
        autofocus: !widget.searchable,
        onKeyEvent: _onKey,
        child: OverlayPortal(
          controller: _flyout,
          overlayChildBuilder: _buildFlyout,
          child: _MenuSurface(
            onPointerMove: _aim.track,
            minWidth: minWidth,
            maxWidth: maxWidth,
            definiteWidth: widget.searchable,
            scrollController: widget.searchable ? _scroll : null,
            header: widget.searchable
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CcPanelSearchField(
                        controller: _query,
                        focusNode: _field,
                        hintText: widget.searchHint,
                        autofocus: true,
                        onChanged: _onQueryChanged,
                      ),
                      const _CcMenuDivider(flush: true),
                    ],
                  )
                : null,
            // Edge-to-edge rows: no panel padding, so the hover wash and the row
            // divider run the full width of the menu.
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (items.isEmpty && widget.emptySearchLabel != null)
                  _CcMenuEmpty(label: widget.emptySearchLabel!),
                ..._buildItemRuns(items, showCheckGutter: showCheckGutter),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows a cascading [CcMenu]-style floating panel at [position] (global
/// coordinates) — the cc_ui replacement for Material's `showMenu`, for
/// right-click context menus. Supports [CcMenuItem.submenu] flyouts,
/// [CcMenuItem.selected] check marks, [CcMenuItem.section] headings and
/// [CcMenuItem.trailing] shortcut hints.
///
/// Selecting a row closes the menu first, then calls its `onSelected`; clicking
/// away, right-clicking away, or pressing Escape dismisses it. Keyboard: up/down
/// move the highlight, Home/End jump to the ends, letters jump to a matching
/// row, right/Enter/Space open a submenu, left/Escape step back out. Focus
/// moves into the menu while it is open and returns where it was on close.
///
/// [onDismissed] fires exactly once when the panel closes, whichever way it
/// went — for callers that paint an "acting on this row" state on whatever they
/// opened the menu from (the pointer has left that element, so hover cannot
/// carry it) and need to know when to drop it. It runs BEFORE the selected
/// row's `onSelected`.
void showCcMenuAt({
  required BuildContext context,
  required Offset position,
  required List<CcMenuItem> items,
  double minWidth = 180,
  double maxWidth = 320,
  VoidCallback? onDismissed,
}) {
  assert(
    !items.any((i) => i.hasPanel),
    'CcMenuItem.panel rows are for CcMenu; the cascade opens rows only.',
  );
  final overlay = Overlay.of(context, rootOverlay: true);
  late final OverlayEntry entry;
  void dismiss() {
    if (entry.mounted) {
      entry.remove();
      onDismissed?.call();
    }
  }

  entry = OverlayEntry(
    builder: (_) => _CcCascadeMenuOverlay(
      position: position,
      items: items,
      minWidth: minWidth,
      maxWidth: math.max(maxWidth, minWidth),
      onDismiss: dismiss,
    ),
  );
  overlay.insert(entry);
}

/// One open column in a cascading menu: its [items], the global [anchor] rect of
/// the parent row that opened it (null for the root, which floats at the
/// pointer) and the keyboard-highlighted row index (-1 = none).
class _MenuColumnData {
  _MenuColumnData({required this.items, required this.anchor})
    : key = GlobalKey<_CcMenuColumnState>();

  final List<CcMenuItem> items;
  final Rect? anchor;
  final GlobalKey<_CcMenuColumnState> key;
  int highlight = -1;
}

class _CcCascadeMenuOverlay extends StatefulWidget {
  const _CcCascadeMenuOverlay({
    required this.position,
    required this.items,
    required this.minWidth,
    required this.maxWidth,
    required this.onDismiss,
  });

  final Offset position;
  final List<CcMenuItem> items;
  final double minWidth;
  final double maxWidth;
  final VoidCallback onDismiss;

  @override
  State<_CcCascadeMenuOverlay> createState() => _CcCascadeMenuOverlayState();
}

class _CcCascadeMenuOverlayState extends State<_CcCascadeMenuOverlay> {
  final FocusNode _focus = FocusNode(debugLabel: 'CcMenu');
  final CcTypeahead _typeahead = CcTypeahead();

  // Lets the pointer travel diagonally from a parent row to its flyout across
  // sibling rows.
  final _SubmenuAim _aim = _SubmenuAim();

  /// The column whose row [_aim] is holding; a pointer over any deeper column
  /// has arrived at that column's flyout.
  int _heldColumn = -1;

  late List<_MenuColumnData> _columns = [
    _MenuColumnData(items: widget.items, anchor: null),
  ];

  int get _active => _columns.length - 1;

  @override
  void dispose() {
    _aim.dispose();
    _focus.dispose();
    _typeahead.dispose();
    super.dispose();
  }

  // ── Column stack management ────────────────────────────────────────────────

  void _openSubmenu(int column, int row, Rect anchor) {
    final item = _columns[column].items[row];
    if (!item.hasChildren || !item.enabled) {
      return;
    }
    // Already open for this exact row → keep it (avoids flicker on re-hover).
    if (_columns.length > column + 1 &&
        _columns[column].highlight == row &&
        identical(_columns[column + 1].items, item.children)) {
      return;
    }
    setState(() {
      _columns[column].highlight = row;
      _columns = [
        ..._columns.sublist(0, column + 1),
        _MenuColumnData(items: item.children, anchor: anchor),
      ];
    });
  }

  void _truncateTo(int column) {
    if (_columns.length > column + 1) {
      setState(() => _columns = _columns.sublist(0, column + 1));
    }
  }

  /// The pointer reached [row] of [column]. Beside that column's open flyout
  /// the row waits for the pointer to stop heading there (see [_SubmenuAim]);
  /// otherwise it takes the highlight at once.
  void _hoverRow(int column, int row, Rect anchor) {
    final flyoutOpen = _columns.length > column + 1;
    if (!flyoutOpen || _columns[column].highlight == row) {
      _aim.cancel();
      _applyHover(column, row, anchor);
      return;
    }
    final flyoutKey = _columns[column + 1].key;
    _heldColumn = column;
    _aim.hold(
      target: () => _globalRectOf(flyoutKey),
      commit: () => _applyHover(column, row, anchor),
    );
  }

  void _applyHover(int column, int row, Rect anchor) {
    if (!mounted ||
        column >= _columns.length ||
        row >= _columns[column].items.length) {
      return;
    }
    final item = _columns[column].items[row];
    if (_columns[column].highlight != row) {
      setState(() => _columns[column].highlight = row);
    }
    if (item.hasChildren && item.enabled) {
      _openSubmenu(column, row, anchor);
    } else {
      _truncateTo(column);
    }
  }

  void _activateRow(int column, int row, Rect anchor) {
    final item = _columns[column].items[row];
    if (item.isDivider || item.isSection || !item.enabled) {
      return;
    }
    _aim.cancel();
    if (item.hasChildren) {
      _openSubmenu(column, row, anchor);
      _moveColumnHighlight(_active, 1); // land on the first row of the flyout
      return;
    }
    widget.onDismiss();
    item.onSelected();
  }

  // ── Keyboard ───────────────────────────────────────────────────────────────

  void _moveColumnHighlight(int column, int delta) {
    final data = _columns[column];
    _setColumnHighlight(
      column,
      _moveHighlight(data.items, data.highlight, delta),
    );
  }

  void _setColumnHighlight(int column, int next) {
    final data = _columns[column];
    if (next >= 0 && next != data.highlight) {
      setState(() => data.highlight = next);
    }
  }

  Rect? _rectOf(int column, int row) =>
      _columns[column].key.currentState?.rectOf(row);

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    // The keyboard took over: a row the pointer was holding must not land on
    // top of what the key did.
    _aim.cancel();
    final column = _active;
    final data = _columns[column];

    if (key == LogicalKeyboardKey.escape) {
      if (column > 0) {
        _truncateTo(column - 1);
      } else {
        widget.onDismiss();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _moveColumnHighlight(column, 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _moveColumnHighlight(column, -1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      _setColumnHighlight(column, _firstSelectable(data.items));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      _setColumnHighlight(column, _lastSelectable(data.items));
      return KeyEventResult.handled;
    }
    final typed = _typeahead.match(
      event,
      count: data.items.length,
      current: data.highlight,
      labelAt: (index) => _typeaheadLabel(data.items, index),
    );
    if (typed != null) {
      _setColumnHighlight(column, typed);
      return KeyEventResult.handled;
    }
    // Horizontal arrows follow reading direction: the key pointing toward the
    // submenu's fly-out side (end) opens, the other steps back out.
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final intoSubmenuKey = isRtl
        ? LogicalKeyboardKey.arrowLeft
        : LogicalKeyboardKey.arrowRight;
    final outOfSubmenuKey = isRtl
        ? LogicalKeyboardKey.arrowRight
        : LogicalKeyboardKey.arrowLeft;
    if (key == intoSubmenuKey) {
      final row = data.highlight;
      if (row >= 0 && data.items[row].hasChildren) {
        final rect = _rectOf(column, row);
        if (rect != null) {
          _openSubmenu(column, row, rect);
          _moveColumnHighlight(_active, 1);
        }
      }
      return KeyEventResult.handled;
    }
    if (key == outOfSubmenuKey) {
      if (column > 0) {
        _truncateTo(column - 1);
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space) {
      final row = data.highlight;
      if (row >= 0) {
        final rect = _rectOf(column, row) ?? Rect.zero;
        _activateRow(column, row, rect);
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // ── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // A raw OverlayEntry sits in the root overlay, outside any route's text
    // theme — the only ambient DefaultTextStyle there is WidgetsApp's error
    // fallback (48px, double yellow underline). Supply a complete design-system
    // base style, same discipline as showCcDialog.
    final theme = context.ccTheme;
    final t = theme?.tokens ?? DesignSystemTokens.light();
    final menuTextStyle = CcFonts.ui(
      family: theme?.fontFamily,
      textStyle: CcTypography.body.copyWith(
        color: t.textPrimary,
        decoration: TextDecoration.none,
      ),
    );

    // The entry sits in the root overlay, where an autofocus is dropped while
    // the page holds focus; the trap takes it explicitly and gives it back.
    return CcFocusTrap(
      child: Focus(
        focusNode: _focus,
        autofocus: true,
        onKeyEvent: _onKey,
        child: Stack(
          children: [
            // Dismiss barrier. The interceptor keeps it (and the panels) above
            // any embedded iframe on web (no-op elsewhere). A screen reader
            // gets the same close as a dismiss action.
            Positioned.fill(
              child: Semantics(
                container: true,
                label: context.ccStrings.dismiss,
                onDismiss: widget.onDismiss,
                child: PointerInterceptor(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onDismiss,
                    onSecondaryTap: widget.onDismiss,
                  ),
                ),
              ),
            ),
            for (var c = 0; c < _columns.length; c++)
              Positioned.fill(
                child: CustomSingleChildLayout(
                  delegate: c == 0
                      ? _CcMenuAtLayoutDelegate(widget.position)
                      : _SubmenuLayoutDelegate(
                          _columns[c].anchor!,
                          Directionality.of(context),
                        ),
                  child: PointerInterceptor(
                    child: DefaultTextStyle(
                      style: menuTextStyle,
                      child: _CcMenuColumn(
                        key: _columns[c].key,
                        items: _columns[c].items,
                        minWidth: widget.minWidth,
                        maxWidth: widget.maxWidth,
                        highlight: _columns[c].highlight,
                        expandedRow: c + 1 < _columns.length
                            ? _columns[c].highlight
                            : -1,
                        onPointerMove: (position) => c > _heldColumn
                            ? _aim.arrive(position)
                            : _aim.track(position),
                        onRowHover: (row, rect) => _hoverRow(c, row, rect),
                        onRowActivate: (row, rect) =>
                            _activateRow(c, row, rect),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One rendered column of menu rows (root panel or a flyout). Owns per-row keys
/// so it can report a row's global rect (to anchor a submenu / keyboard open).
class _CcMenuColumn extends StatefulWidget {
  const _CcMenuColumn({
    super.key,
    required this.items,
    required this.minWidth,
    required this.maxWidth,
    required this.highlight,
    required this.expandedRow,
    required this.onPointerMove,
    required this.onRowHover,
    required this.onRowActivate,
  });

  final List<CcMenuItem> items;
  final double minWidth;
  final double maxWidth;
  final int highlight;

  /// The row whose flyout is open, or -1.
  final int expandedRow;

  /// The pointer's global position as it moves over the column.
  final ValueChanged<Offset> onPointerMove;
  final void Function(int row, Rect globalRect) onRowHover;
  final void Function(int row, Rect globalRect) onRowActivate;

  @override
  State<_CcMenuColumn> createState() => _CcMenuColumnState();
}

class _CcMenuColumnState extends State<_CcMenuColumn> {
  List<GlobalKey> _keys = const [];

  void _ensureKeys(int count) {
    if (_keys.length != count) {
      _keys = List.generate(count, (_) => GlobalKey());
    }
  }

  /// Global rect of row [i], or null if it isn't laid out yet.
  Rect? rectOf(int i) {
    if (i < 0 || i >= _keys.length) {
      return null;
    }
    final box = _keys[i].currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      return null;
    }
    return box.localToGlobal(Offset.zero) & box.size;
  }

  List<Widget> _buildItemRuns(bool showCheckGutter) {
    final result = <Widget>[];
    var run = <int>[];

    void flush() {
      if (run.isEmpty) {
        return;
      }
      final indices = run;
      result.add(
        CcFluidHover(
          itemCount: indices.length,
          isItemDisabled: (localIndex) =>
              !widget.items[indices[localIndex]].enabled,
          onActiveIndexChanged: (localIndex) {
            if (localIndex == null) {
              return;
            }
            final row = indices[localIndex];
            final rect = rectOf(row);
            if (rect != null) {
              widget.onRowHover(row, rect);
            }
          },
          itemBuilder: (context, localIndex) {
            final row = indices[localIndex];
            return KeyedSubtree(
              key: _keys[row],
              child: _CcMenuRow(
                item: widget.items[row],
                showCheckGutter: showCheckGutter,
                highlighted: row == widget.highlight,
                expanded: row == widget.expandedRow,
                focusable: false,
                onActivate: () =>
                    widget.onRowActivate(row, rectOf(row) ?? Rect.zero),
              ),
            );
          },
          layoutBuilder: (context, registered) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: registered,
          ),
        ),
      );
      run = <int>[];
    }

    for (var row = 0; row < widget.items.length; row++) {
      final item = widget.items[row];
      if (item.isDivider || item.isSection) {
        flush();
        result.add(
          item.isDivider
              ? const _CcMenuDivider()
              : _CcMenuSection(label: item.label),
        );
      } else {
        run.add(row);
      }
    }
    flush();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    _ensureKeys(widget.items.length);
    final showCheckGutter = widget.items.any(
      (i) => i.selected || i.marker != null,
    );
    return _MenuSurface(
      minWidth: widget.minWidth,
      maxWidth: widget.maxWidth,
      onPointerMove: widget.onPointerMove,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: _buildItemRuns(showCheckGutter),
      ),
    );
  }
}

/// The floating panel chrome shared by every menu column: golden float, hairline
/// border, large radius; scrolls when taller than the viewport.
///
/// Two width modes. By default the panel shrink-wraps to its widest row (like
/// Material's PopupMenu) between [minWidth] and [maxWidth]. With
/// [definiteWidth] it takes [maxWidth] flat — what a searchable panel needs,
/// since shrink-wrapping would resize it on every keystroke as the result set
/// changes, and would let [header] and rows disagree about how wide they are.
class _MenuSurface extends StatelessWidget {
  const _MenuSurface({
    super.key,
    required this.minWidth,
    required this.maxWidth,
    required this.onPointerMove,
    required this.child,
    this.header,
    this.scrollController,
    this.definiteWidth = false,
    this.scrollable = true,
  });

  final double minWidth;
  final double maxWidth;

  /// The pointer's global position as it moves over the panel (what the
  /// submenu safety triangle is measured from).
  final ValueChanged<Offset> onPointerMove;
  final Widget child;

  /// Pinned above the scrolling rows (a search field); scrolls with nothing.
  final Widget? header;

  final ScrollController? scrollController;
  final bool definiteWidth;

  /// False for a [CcMenuItem.panel] flyout: its content gets the bounded
  /// height left on screen and scrolls what it chooses.
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final card = CcCardTokens.panel(t);
    final scroller = !scrollable
        ? child
        : SingleChildScrollView(
            controller: scrollController,
            // Shrink-wrap to the widest row's natural width instead of stretching to
            // the overlay's full width. At a definite width there is nothing to
            // shrink-wrap to and the extra layout pass is wasted.
            child: definiteWidth ? child : IntrinsicWidth(child: child),
          );
    return ConstrainedBox(
      constraints: definiteWidth
          ? BoxConstraints.tightFor(width: maxWidth)
          : BoxConstraints(minWidth: minWidth, maxWidth: maxWidth),
      child: Listener(
        onPointerHover: (event) => onPointerMove(event.position),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: card.bg,
            borderRadius: AppRadii.brLg,
            border: Border.all(color: card.border),
            boxShadow: CcElevation.floating,
          ),
          child: ClipRRect(
            borderRadius: AppRadii.brLg,
            child: header == null
                ? scroller
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      header!,
                      Flexible(child: scroller),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// Places the root panel at the pointer position, flipped/clamped to keep it
/// fully on screen with an 8px inset.
class _CcMenuAtLayoutDelegate extends SingleChildLayoutDelegate {
  const _CcMenuAtLayoutDelegate(this.position);

  final Offset position;

  static const double _inset = 8;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.deflate(const EdgeInsets.all(_inset)).loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final dx = position.dx.clamp(
      _inset,
      (size.width - childSize.width - _inset).clamp(_inset, size.width),
    );
    final dy = position.dy.clamp(
      _inset,
      (size.height - childSize.height - _inset).clamp(_inset, size.height),
    );
    return Offset(dx, dy);
  }

  @override
  bool shouldRelayout(_CcMenuAtLayoutDelegate oldDelegate) =>
      oldDelegate.position != position;
}

/// Places a flyout submenu on the END side of its parent row's [anchor] rect
/// (right in LTR, left in RTL), flipping to the start side when it would
/// overflow and clamped on screen.
class _SubmenuLayoutDelegate extends SingleChildLayoutDelegate {
  const _SubmenuLayoutDelegate(this.anchor, this.textDirection);

  final Rect anchor;
  final TextDirection textDirection;

  static const double _inset = 8;
  static const double _overlap = 4;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.deflate(const EdgeInsets.all(_inset)).loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    // Prefer opening toward the end side, slightly overlapping the parent's
    // edge; flip to the start side on overflow.
    double towardEnd() => anchor.right - _overlap;
    double towardStart() => anchor.left - childSize.width + _overlap;
    var dx = textDirection == TextDirection.rtl ? towardStart() : towardEnd();
    final overflows = textDirection == TextDirection.rtl
        ? dx < _inset
        : dx + childSize.width > size.width - _inset;
    if (overflows) {
      dx = textDirection == TextDirection.rtl ? towardEnd() : towardStart();
    }
    dx = dx.clamp(
      _inset,
      (size.width - childSize.width - _inset).clamp(_inset, size.width),
    );
    // Align the flyout's top with the parent row, then clamp on screen.
    final dy = (anchor.top - _overlap).clamp(
      _inset,
      (size.height - childSize.height - _inset).clamp(_inset, size.height),
    );
    return Offset(dx, dy);
  }

  @override
  bool shouldRelayout(_SubmenuLayoutDelegate oldDelegate) =>
      oldDelegate.anchor != anchor ||
      oldDelegate.textDirection != textDirection;
}
