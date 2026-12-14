part of 'cc_menu.dart';

/// A [CcMenuItem.panel] row's flyout: custom content (a field, a checklist)
/// in a focus scope of its own beside the menu. Hover shows it; a click or a
/// key that would enter a submenu moves focus into it. Inside, its controls
/// own the keys but Up and Down (move between controls), Escape (close it)
/// and the back arrow outside a text field (step out).
extension _CcMenuPanelFlyout on _CcMenuState {
  /// Moves focus to the panel flyout's first (or, [last], final) control.
  void _focusPanel({bool last = false}) {
    if (!mounted || _flyoutPanel == null || _flyoutScope.context == null) {
      return;
    }
    if (last) {
      _flyoutScope.previousFocus();
    } else {
      _flyoutScope.nextFocus();
    }
  }

  /// Keys while a panel flyout is open. Outside it (opened by hover) the keys
  /// that would enter a submenu move focus into it; inside it, its controls
  /// own every key but those that move between them or step back out.
  KeyEventResult _onPanelKey(KeyEvent event) {
    final key = event.logicalKey;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final back = isRtl
        ? LogicalKeyboardKey.arrowRight
        : LogicalKeyboardKey.arrowLeft;
    final forward = isRtl
        ? LogicalKeyboardKey.arrowLeft
        : LogicalKeyboardKey.arrowRight;
    if (key == LogicalKeyboardKey.escape) {
      _closeFlyout();
      _menuNode.requestFocus();
      return KeyEventResult.handled;
    }
    if (!_flyoutScope.hasFocus) {
      if (key == back) {
        _closeFlyout();
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowUp) {
        _focusPanel(last: true);
        return KeyEventResult.handled;
      }
      if (key == forward ||
          key == LogicalKeyboardKey.arrowDown ||
          key == LogicalKeyboardKey.enter ||
          key == LogicalKeyboardKey.numpadEnter ||
          key == LogicalKeyboardKey.space) {
        _focusPanel();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      primaryFocus?.nextFocus();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      primaryFocus?.previousFocus();
      return KeyEventResult.handled;
    }
    // In a text field the arrows move the caret.
    final editing =
        primaryFocus?.context?.findAncestorStateOfType<EditableTextState>() !=
        null;
    if (key == back && !editing) {
      _closeFlyout();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// The panel flyout beside [anchor] (in the overlay's coordinates), its
  /// content built with a close that dismisses the whole menu.
  Widget _buildPanelFlyout(
    BuildContext overlayContext,
    Rect anchor,
    Widget Function(BuildContext context, VoidCallback close) panel,
  ) {
    return CustomSingleChildLayout(
      delegate: _SubmenuLayoutDelegate(
        anchor,
        Directionality.of(overlayContext),
      ),
      child: PointerInterceptor(
        child: MouseRegion(
          onEnter: (_) => _holdFlyoutRow(),
          child: FocusScope(
            node: _flyoutScope,
            child: _MenuSurface(
              key: _flyoutKey,
              minWidth: _flyoutPanelWidth,
              maxWidth: _flyoutPanelWidth,
              definiteWidth: true,
              scrollable: false,
              onPointerMove: _aim.arrive,
              child: Builder(
                builder: (context) => panel(context, _controller.hide),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
