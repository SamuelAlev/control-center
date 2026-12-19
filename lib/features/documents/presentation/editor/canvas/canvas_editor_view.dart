import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_actions_bar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_find_bar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_keys.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_link_bar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_panel.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_surface.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_toolbar.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_upload_list.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_uploads.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_zoom_bar.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The canvas editor: the board with the app's own chrome laid over it.
///
/// The board fills the frame. The tool bar sits centred at the bottom with
/// the actions strip on top of it, the style panel floats at the top-right
/// while something is selected or a drawing tool is active, and the zoom
/// readout sits at the bottom-left. In a narrow frame the style panel is
/// summoned from the actions strip instead of opening on its own.
class CanvasEditorView extends StatefulWidget {
  /// Creates a [CanvasEditorView].
  const CanvasEditorView({
    super.key,
    required this.board,
    required this.canEdit,
    required this.onSave,
    required this.onExportPng,
    required this.onImportImage,
    this.uploads,
  });

  /// The board this view renders and drives.
  final CanvasBoard board;

  /// Whether the member may change the board.
  final bool canEdit;

  /// Saves the board now.
  final VoidCallback onSave;

  /// Exports the board as a PNG.
  final VoidCallback onExportPng;

  /// Picks image files and places them on the board.
  final VoidCallback onImportImage;

  /// The files on their way to the workspace, listed while there are any.
  final CanvasUploads? uploads;

  @override
  State<CanvasEditorView> createState() => _CanvasEditorViewState();
}

class _CanvasEditorViewState extends State<CanvasEditorView> {
  static const _compactWidth = 600.0;

  /// Width below which the zoom bar would run under the centred tool bar.
  static const _zoomBarWidth = 720.0;

  /// Width from which the upload list fits beside the centred tool bar.
  static const _uploadsBesideWidth = 1000.0;
  static const _edge = AppSpacing.md;

  Size _size = const Size(800, 600);
  bool _compactStyleOpen = false;

  CanvasBoard get _board => widget.board;

  @override
  void initState() {
    super.initState();
    _board
      ..addListener(_onChanged)
      ..keyboardFocusNode.requestFocus();
  }

  @override
  void didUpdateWidget(CanvasEditorView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.board != _board) {
      oldWidget.board.removeListener(_onChanged);
      _board.addListener(_onChanged);
    }
  }

  @override
  void dispose() {
    _board.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    // Keys typed into a field in the chrome are that field's.
    if (!node.hasPrimaryFocus) {
      return KeyEventResult.ignored;
    }
    return handleCanvasKey(
      _board,
      event,
      onSave: widget.onSave,
      onExportPng: widget.onExportPng,
      onImportImage: widget.onImportImage,
    );
  }

  Widget _buildLinkBar() {
    final box = _board.view.rectToScreen(_board.selectedLink!.rect);
    final maxLeft = _size.width - CanvasLinkBar.width - _edge;
    return Positioned(
      left: (box.center.dx - CanvasLinkBar.width / 2).clamp(
        _edge,
        maxLeft < _edge ? _edge : maxLeft,
      ),
      top: (box.top - 56).clamp(_edge, double.infinity),
      child: CanvasLinkBar(board: _board),
    );
  }

  Widget _buildChrome(BuildContext context, BoxConstraints constraints) {
    _size = constraints.biggest;
    _board.size = _size;
    final compact = _size.width < _compactWidth;
    final zen = _board.zenMode;
    final editing = widget.canEdit && !zen && !_board.readOnly;
    final hasStyle = canvasHasStyleSubject(_board);
    // Height of the two bars at the bottom, which the style panel clears.
    final bars = 2 * (compact ? 44 : 32) + 4 * AppSpacing.xs + _edge;

    return Stack(
      children: [
        Positioned.fill(child: CanvasSurface(board: _board)),
        if (!zen && _size.width >= _zoomBarWidth)
          Positioned(
            left: _edge,
            bottom: _edge,
            child: CanvasZoomBar(board: _board),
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
              child: CanvasStylePanel(board: _board),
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
                        board: _board,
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
                      board: _board,
                      compact: compact,
                      onImportImage: widget.onImportImage,
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (widget.uploads case final uploads?)
          Positioned(
            right: _edge,
            // Above the bars where the board is too narrow for the list to
            // sit beside them.
            bottom: _size.width < _uploadsBesideWidth ? bars + _edge : _edge,
            child: CanvasUploadList(uploads: uploads),
          ),
        if (_board.isFindOpen)
          Positioned(
            top: _edge,
            left: 0,
            right: 0,
            child: Center(child: CanvasFindBar(board: _board)),
          ),
        if (_board.isLinkEditorOpen && _board.selectedLink != null)
          _buildLinkBar(),
        if (zen)
          Positioned(
            top: _edge,
            right: _edge,
            child: CcButton(
              variant: CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              onPressed: _board.toggleZenMode,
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
      child: Focus(
        focusNode: _board.keyboardFocusNode,
        autofocus: true,
        onKeyEvent: _onKey,
        child: LayoutBuilder(builder: _buildChrome),
      ),
    );
  }
}
