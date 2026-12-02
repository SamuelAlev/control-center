import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/legacy_material_bridge.dart'
    show legacySystemThemeMode;
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_actions_bar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_find_bar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_link_bar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_panel.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_surface.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_toolbar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_zoom_bar.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// The whiteboard and its chrome: markdraw's board and controller under the
/// app's own tool bar, style panel, zoom readout, link bar and find bar.
class CanvasEditorView extends StatefulWidget {
  /// Creates a [CanvasEditorView].
  const CanvasEditorView({
    super.key,
    required this.controller,
    required this.canEdit,
    required this.onSave,
    required this.onExportPng,
    required this.onImportImage,
    required this.onSceneChanged,
  });

  /// The board's controller, owned by the caller.
  final MarkdrawController controller;

  /// Whether the editing chrome shows. The caller also holds the controller
  /// in view mode when this is false.
  final bool canEdit;

  /// Saves now (the save shortcut).
  final VoidCallback onSave;

  /// Exports the board as a PNG (the export shortcut).
  final VoidCallback onExportPng;

  /// Opens the picker that places images on the board.
  final VoidCallback onImportImage;

  /// Called whenever the scene changes.
  final void Function(Scene scene) onSceneChanged;

  @override
  State<CanvasEditorView> createState() => _CanvasEditorViewState();
}

class _CanvasEditorViewState extends State<CanvasEditorView> {
  /// Below this width the board is laid out for touch.
  static const _compactWidth = 600.0;

  /// Below this width the zoom readout would run into the tool bar.
  static const _zoomBarWidth = 720.0;
  static const _edge = AppSpacing.md;

  Size _size = const Size(800, 600);
  bool _compactStyleOpen = false;

  MarkdrawController get _canvas => widget.controller;

  @override
  void initState() {
    super.initState();
    _attach(_canvas);
    _canvas.keyboardFocusNode.requestFocus();
  }

  @override
  void didUpdateWidget(CanvasEditorView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != _canvas) {
      oldWidget.controller.removeListener(_onChanged);
      _attach(_canvas);
    } else {
      _canvas.onSceneChanged = widget.onSceneChanged;
    }
  }

  @override
  void dispose() {
    _canvas.removeListener(_onChanged);
    super.dispose();
  }

  void _attach(MarkdrawController controller) {
    controller
      ..addListener(_onChanged)
      ..onSceneChanged = widget.onSceneChanged;
  }

  void _onChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _noop() {}

  /// Board shortcuts this app does not offer: markdraw's own help dialog and
  /// theme switch, and leaving view mode, which here follows permission.
  bool _isWithheld(KeyEvent event) {
    final keys = HardwareKeyboard.instance;
    final key = event.logicalKey;
    final ctrl = keys.isControlPressed || keys.isMetaPressed;
    if (!ctrl && key.keyLabel == '?') {
      return true;
    }
    if (!keys.isAltPressed || ctrl) {
      return false;
    }
    return keys.isShiftPressed
        ? key == LogicalKeyboardKey.keyD
        : key == LogicalKeyboardKey.keyR;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    // Keys typed into a field in the chrome are that field's.
    if (!node.hasPrimaryFocus || _isWithheld(event)) {
      return KeyEventResult.ignored;
    }
    final handled = handleKeyEvent(
      event: event,
      controller: _canvas,
      getCanvasSize: () => _size,
      onSave: widget.onSave,
      onSaveAs: _noop,
      onOpen: _noop,
      onExportPng: widget.onExportPng,
      onImportImage: widget.canEdit ? widget.onImportImage : _noop,
      onThemeToggle: (_) {},
      getCurrentThemeMode: () => legacySystemThemeMode,
      context: context,
      onShowLinkDialog: (_) => _canvas.openLinkEditor(),
    );
    return handled ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  /// The link bar sits above the one selected element.
  Widget _buildLinkBar() {
    final element = _canvas.selectedElements.first;
    final viewport = _canvas.editorState.viewport;
    final start = viewport.sceneToScreen(Offset(element.x, element.y));
    final end = viewport.sceneToScreen(
      Offset(element.x + element.width, element.y + element.height),
    );
    final maxLeft = _size.width - CanvasLinkBar.width - _edge;
    return Positioned(
      left: ((start.dx + end.dx - CanvasLinkBar.width) / 2).clamp(
        _edge,
        maxLeft < _edge ? _edge : maxLeft,
      ),
      top: (start.dy - 56).clamp(_edge, double.infinity),
      child: CanvasLinkBar(controller: _canvas, canvasSize: _size),
    );
  }

  Widget _buildChrome(BuildContext context, BoxConstraints constraints) {
    _size = constraints.biggest;
    _canvas.lastCanvasSize = _size;
    final compact = _size.width < _compactWidth;
    if (compact != _canvas.isCompact) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _canvas.isCompact = compact;
        }
      });
    }
    final zen = _canvas.zenMode;
    final editing = widget.canEdit && !zen && !_canvas.viewMode;
    final hasStyle = canvasHasStyleSubject(_canvas);
    // Height of the two bars at the bottom, which the style panel clears.
    final bars = 2 * (compact ? 44 : 32) + 4 * AppSpacing.xs + _edge;

    return Stack(
      children: [
        Positioned.fill(child: CanvasSurface(controller: _canvas)),
        if (!zen && _size.width >= _zoomBarWidth)
          Positioned(
            left: _edge,
            bottom: _edge,
            child: CanvasZoomBar(controller: _canvas, canvasSize: _size),
          ),
        if (editing && hasStyle && (!compact || _compactStyleOpen))
          Positioned(
            top: _edge,
            right: _edge,
            bottom: bars + _edge,
            child: Align(
              // RTL carve-out: the board is a physical LTR surface, and its
              // chrome is placed against the board's own edges.
              alignment: compact ? Alignment.bottomRight : Alignment.topRight,
              child: CanvasStylePanel(controller: _canvas),
            ),
          ),
        if (editing)
          Positioned(
            left: 0,
            right: 0,
            bottom: _edge,
            child: Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: _edge),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // One shared hairline between the strip and the bar.
                    Transform.translate(
                      offset: const Offset(0, 1),
                      child: CanvasActionsBar(
                        controller: _canvas,
                        compact: compact,
                        styleOpen: compact ? _compactStyleOpen : null,
                        onToggleStyle: compact
                            ? () => setState(
                                () => _compactStyleOpen = !_compactStyleOpen,
                              )
                            : null,
                      ),
                    ),
                    CanvasToolbar(
                      controller: _canvas,
                      compact: compact,
                      onImportImage: widget.onImportImage,
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (_canvas.isFindOpen)
          Positioned(
            top: _edge,
            left: 0,
            right: 0,
            child: Center(
              child: CanvasFindBar(controller: _canvas, canvasSize: _size),
            ),
          ),
        if (_canvas.isLinkEditorOpen && _canvas.selectedElements.length == 1)
          _buildLinkBar(),
        if (zen)
          Positioned(
            top: _edge,
            right: _edge,
            child: CcButton(
              variant: CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              onPressed: _canvas.toggleZenMode,
              child: Text(
                AppLocalizations.of(context).documentCanvasExitZenMode,
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // The board keeps the keyboard while its chrome is clicked, so tool and
    // style shortcuts go on working between clicks.
    return CcFocusKeeper(
      child: CallbackShortcuts(
        bindings: buildShortcutBindings(
          onSave: widget.onSave,
          onSaveAs: _noop,
          onOpen: _noop,
          onUndo: _canvas.undo,
          onRedo: _canvas.redo,
          onExportPng: widget.onExportPng,
          onZoomIn: () => _canvas.zoomIn(_size),
          onZoomOut: () => _canvas.zoomOut(_size),
          onResetZoom: _canvas.resetZoom,
          onFind: _canvas.openFind,
        ),
        child: Focus(
          focusNode: _canvas.keyboardFocusNode,
          autofocus: true,
          onKeyEvent: _onKey,
          child: LayoutBuilder(builder: _buildChrome),
        ),
      ),
    );
  }
}
