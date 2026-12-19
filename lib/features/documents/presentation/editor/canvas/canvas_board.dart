import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_snap.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tools.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// What a text field over the board is typing into.
enum CanvasEditKind {
  /// The text of a text node.
  nodeText,

  /// The label of a group.
  groupLabel,

  /// The label of an edge.
  edgeLabel,
}

/// A piece of board text being typed.
@immutable
class CanvasEditing {
  /// Creates a [CanvasEditing].
  const CanvasEditing({
    required this.id,
    required this.kind,
    required this.wasWrapping,
  });

  /// The node or edge.
  final String id;

  /// Which of its texts.
  final CanvasEditKind kind;

  /// Whether a bare text node was already wider than its text, and so keeps
  /// its width instead of hugging what is typed.
  final bool wasWrapping;
}

/// One board being looked at and drawn on: its document with undo, what is
/// selected, where it is viewed from, and the tool in hand.
///
/// The chrome around the board reads this and calls its commands; the tools
/// change the document through [begin], [preview] and [end].
class CanvasBoard extends ChangeNotifier {
  /// Creates a board showing [document].
  CanvasBoard({CanvasDocument? document})
    : _document = document ?? CanvasDocument.empty;

  static const _historyDepth = 200;
  static final _random = math.Random();

  // ── Document and history ────────────────────────────────────────────────

  CanvasDocument _document;
  final _undo = <(CanvasDocument, Set<String>)>[];
  final _redo = <(CanvasDocument, Set<String>)>[];
  (CanvasDocument, Set<String>)? _gesture;
  final _paths = <String, CanvasEdgePath?>{};

  /// The board as it stands, mid-gesture changes included.
  CanvasDocument get document => _document;

  /// Called after each finished change to the document: not on every move
  /// of a drag, only when it is let go.
  VoidCallback? onDocumentChanged;

  /// Whether there is a change to take back.
  bool get canUndo => _undo.isNotEmpty;

  /// Whether there is a change to put back.
  bool get canRedo => _redo.isNotEmpty;

  /// Whether a gesture is under way: a drag, or text being typed.
  bool get inGesture => _gesture != null;

  /// A fresh id in the form other JSON Canvas apps write.
  String newId() {
    while (true) {
      final id = [
        for (var i = 0; i < 16; i++) _random.nextInt(16).toRadixString(16),
      ].join();
      if (!_document.has(id)) {
        return id;
      }
    }
  }

  void _setDocument(CanvasDocument next) {
    if (identical(next, _document)) {
      return;
    }
    _document = next;
    _paths.clear();
    _selection = {
      for (final id in _selection)
        if (next.has(id)) id,
    };
  }

  /// Shows [document] in place of the board, forgetting its history.
  void load(CanvasDocument document) {
    _gesture = null;
    _editing = null;
    _undo.clear();
    _redo.clear();
    _selection = const {};
    _setDocument(document);
    clearOverlay();
    notifyListeners();
  }

  /// Makes [next] the board as one step that undo takes back, selecting
  /// [select] when given. Inside a gesture it joins that gesture's step.
  void apply(CanvasDocument next, {Set<String>? select}) {
    if (inGesture) {
      preview(next, select: select);
      return;
    }
    if (next == _document) {
      if (select != null) {
        this.select(select);
      }
      return;
    }
    _push(_undo, (_document, _selection));
    _redo.clear();
    _setDocument(next);
    if (select != null) {
      _selection = select;
    }
    notifyListeners();
    onDocumentChanged?.call();
  }

  void _push(
    List<(CanvasDocument, Set<String>)> stack,
    (CanvasDocument, Set<String>) entry,
  ) {
    stack.add(entry);
    if (stack.length > _historyDepth) {
      stack.removeAt(0);
    }
  }

  /// Starts a gesture: every [preview] until [end] is one undo step.
  void begin() => _gesture ??= (_document, _selection);

  /// Shows [next] as the gesture's result so far.
  void preview(CanvasDocument next, {Set<String>? select}) {
    _setDocument(next);
    if (select != null) {
      _selection = select;
    }
    notifyListeners();
  }

  /// Finishes the gesture, keeping what it did.
  void end() {
    final start = _gesture;
    _gesture = null;
    if (start == null || start.$1 == _document) {
      return;
    }
    _push(_undo, start);
    _redo.clear();
    notifyListeners();
    onDocumentChanged?.call();
  }

  /// Gives up the gesture, putting the board back as it was.
  void abort() {
    final start = _gesture;
    _gesture = null;
    if (start == null) {
      return;
    }
    _setDocument(start.$1);
    _selection = start.$2;
    notifyListeners();
  }

  /// Takes back the last change.
  void undo() => _step(_undo, _redo);

  /// Puts back the change last taken back.
  void redo() => _step(_redo, _undo);

  void _step(
    List<(CanvasDocument, Set<String>)> from,
    List<(CanvasDocument, Set<String>)> to,
  ) {
    if (from.isEmpty || readOnly) {
      return;
    }
    if (_editing != null) {
      cancelEdit();
    }
    abort();
    _push(to, (_document, _selection));
    final (document, selection) = from.removeLast();
    _setDocument(document);
    _selection = {
      for (final id in selection)
        if (document.has(id)) id,
    };
    clearOverlay();
    notifyListeners();
    onDocumentChanged?.call();
  }

  /// The line [edge] takes across the board as it stands.
  CanvasEdgePath? pathOf(CanvasEdge edge) =>
      _paths.putIfAbsent(edge.id, () => resolveEdgePath(edge, _document));

  // ── Looks ───────────────────────────────────────────────────────────────

  /// How the board's colours and fonts come out on the screen. The surface
  /// sets it as it builds.
  CanvasSceneTheme theme = const CanvasSceneTheme.export();

  /// The board's laid-out text.
  final CanvasTextLayouts layouts = CanvasTextLayouts();

  /// The board's pictures.
  late final CanvasImages images = CanvasImages()..addListener(notifyListeners);

  /// Measures labels as they are painted.
  CanvasLabelMeasure get measure => canvasLabelMeasure(theme, layouts);

  /// Something to hit-test the board with as it stands. [selected] defaults
  /// to the selection.
  CanvasHitTester tester({Set<String>? selected}) => CanvasHitTester(
    document: _document,
    zoom: view.zoom,
    selected: selected ?? _selection,
    measure: measure,
    edgePaths: _paths,
  );

  // ── Selection ───────────────────────────────────────────────────────────

  Set<String> _selection = const {};

  /// The ids of the selected nodes and edges.
  Set<String> get selection => _selection;

  /// The selected nodes, bottom to top.
  List<CanvasNode> get selectedNodes => [
    for (final node in _document.nodes)
      if (_selection.contains(node.id)) node,
  ];

  /// The selected edges.
  List<CanvasEdge> get selectedEdges => [
    for (final edge in _document.edges)
      if (_selection.contains(edge.id)) edge,
  ];

  /// Whether anything is selected.
  bool get hasSelection => _selection.isNotEmpty;

  /// Whether every selected thing is locked.
  bool get selectionLocked =>
      hasSelection &&
      selectedNodes.every((n) => n.locked) &&
      selectedEdges.every((e) => e.locked);

  /// Selects exactly [ids].
  void select(Set<String> ids) {
    final next = {
      for (final id in ids)
        if (_document.has(id)) id,
    };
    if (next.length == _selection.length && next.containsAll(_selection)) {
      return;
    }
    _selection = next;
    notifyListeners();
  }

  /// The box around the selection, or null for none.
  CanvasRect? get selectionBox => CanvasRect.unionAll([
    for (final node in selectedNodes) node.rect,
    for (final edge in selectedEdges) ?pathOf(edge)?.bounds,
  ]);

  // ── View ────────────────────────────────────────────────────────────────

  CanvasView _view = const CanvasView();

  /// The size of the surface, set as it is laid out.
  Size size = const Size(800, 600);

  /// Where the board is looked at from.
  CanvasView get view => _view;

  set view(CanvasView next) {
    if (next == _view) {
      return;
    }
    _view = next;
    notifyListeners();
  }

  /// The middle of the surface.
  Offset get _centre => size.center(Offset.zero);

  /// Zooms in a step about the middle.
  void zoomIn() => view = _view.zoomBy(1.25, _centre);

  /// Zooms out a step about the middle.
  void zoomOut() => view = _view.zoomBy(0.8, _centre);

  /// Back to actual size, keeping the middle where it is.
  void resetZoom() => view = _view.zoomTo(1, _centre);

  /// Shows the whole drawing.
  void zoomToFit() => view = CanvasView.fit(_document.bounds, size);

  /// Brings [box] into view if any of it is out of it.
  void reveal(CanvasRect box) {
    if (!_view.visible(size).containsRect(box)) {
      view = _view.centredOn(box.center, size);
    }
  }

  // ── Tool ────────────────────────────────────────────────────────────────

  CanvasToolKind _tool = CanvasToolKind.select;
  bool _toolLocked = false;
  bool _readOnly = false;
  bool _zen = false;
  late final Map<CanvasToolKind, CanvasTool> _tools = {};

  /// The tool in hand.
  CanvasToolKind get tool => _tool;

  /// The tool in hand, as the thing that takes the pointer. A board that
  /// may not be changed only ever pans.
  CanvasTool get activeTool {
    final kind = _readOnly ? CanvasToolKind.hand : _tool;
    return _tools[kind] ??= canvasToolFor(kind, this);
  }

  /// Whether a drawing tool stays in hand after it has drawn once.
  bool get toolLocked => _toolLocked;

  /// Whether the board may be looked at but not changed.
  bool get readOnly => _readOnly;

  set readOnly(bool value) {
    if (value == _readOnly) {
      return;
    }
    if (value) {
      commitPending();
    }
    _readOnly = value;
    notifyListeners();
  }

  /// Whether the chrome is put away.
  bool get zenMode => _zen;

  /// Puts the chrome away, or brings it back.
  void toggleZenMode() {
    _zen = !_zen;
    notifyListeners();
  }

  /// Whether the tool in hand makes something new, whose style the panel
  /// then sets ahead of drawing it.
  bool get isCreationTool => switch (_tool) {
    CanvasToolKind.select ||
    CanvasToolKind.hand ||
    CanvasToolKind.eraser ||
    CanvasToolKind.laser => false,
    _ => true,
  };

  /// Takes [kind] in hand.
  void switchTool(CanvasToolKind kind) {
    if (kind == _tool) {
      return;
    }
    commitPending();
    activeTool.cancel();
    liveNodeId = null;
    _tool = kind;
    if (kind != CanvasToolKind.select) {
      _selection = const {};
    }
    clearOverlay();
    notifyListeners();
  }

  /// After a tool has drawn: back to selecting, unless the tool is locked.
  void toolDone() {
    if (!_toolLocked) {
      switchTool(CanvasToolKind.select);
    }
  }

  /// Keeps drawing tools in hand, or stops keeping them.
  void toggleToolLocked() {
    _toolLocked = !_toolLocked;
    notifyListeners();
  }

  // ── What new things look like ───────────────────────────────────────────

  /// The colour the next thing is drawn in.
  CanvasColor? colorDefault;

  /// The style the next node is drawn in.
  CanvasNodeStyle nodeDefaults = CanvasNodeStyle.plain;

  /// The colour the bucket pours; null empties a shape.
  CanvasColor? bucketColor = canvasBackgroundQuickPicks[1];

  /// The node whose page, player or viewer takes the pointer. Set and read
  /// through `CanvasBoardMedia`.
  String? liveNodeId;

  /// The style the next edge is drawn in.
  CanvasEdgeStyle edgeDefaults = CanvasEdgeStyle.plain;

  /// The end the next arrow starts with.
  CanvasArrowhead fromHeadDefault = CanvasArrowhead.none;

  /// The end the next arrow finishes with.
  CanvasArrowhead toHeadDefault = CanvasArrowhead.arrow;

  // ── Passing visuals ─────────────────────────────────────────────────────

  /// The selection box being dragged out.
  CanvasRect? marquee;

  /// Guides for what the thing being moved lines up with.
  List<CanvasSnapGuide> guides = const [];

  /// The node an edge end being dragged would attach to.
  String? bindTargetId;

  /// What the eraser has passed over and will remove.
  Set<String> doomed = const {};

  /// The laser pointer's trail, each point with when it was made.
  final List<(CanvasPoint, Duration)> laser = [];

  /// The node or edge under the pointer that a click would act on, shown
  /// outlined so it is plain what the click is for. Null when there is
  /// none, or it is already selected.
  String? hoverId;

  /// Sets [hoverId], repainting when it changed.
  void hoverOver(String? id) {
    // Nothing is marked while a page is in use: the pointer inside it is
    // the page's, and an outline painted over it would take it away.
    final next = id != null && (_selection.contains(id) || liveNodeId != null)
        ? null
        : id;
    if (next != hoverId) {
      hoverId = next;
      notifyListeners();
    }
  }

  /// Clears every passing visual.
  void clearOverlay() {
    marquee = null;
    guides = const [];
    hoverId = null;
    bindTargetId = null;
    doomed = const {};
  }

  /// Repaints after a passing visual changed.
  void touch() => notifyListeners();

  // ── Find and links ──────────────────────────────────────────────────────

  /// Whether the find bar is up.
  bool isFindOpen = false;

  /// What is being looked for.
  String findQuery = '';

  /// The nodes and edges whose text holds [findQuery].
  List<String> findResults = const [];

  /// Which of [findResults] is shown.
  int findIndex = 0;

  /// Whether the bar that shows and changes a link node's address is up.
  bool isLinkEditorOpen = false;

  /// Where the pointer last was over the surface: where a paste lands, and
  /// where the eraser's ring is drawn. On its own, so that following the
  /// pointer rebuilds nothing but what is drawn at it.
  final ValueNotifier<Offset?> pointer = ValueNotifier(null);

  /// The value of [pointer].
  Offset? get pointerScreen => pointer.value;
  set pointerScreen(Offset? at) => pointer.value = at;

  // ── Typing ──────────────────────────────────────────────────────────────

  CanvasEditing? _editing;

  /// The text being typed, if any.
  CanvasEditing? get editing => _editing;

  /// The board's own keyboard focus, which its shortcuts listen on.
  final FocusNode keyboardFocusNode = FocusNode(debugLabel: 'canvas board');

  /// The focus of the field over the board while text is typed.
  final FocusNode textFocusNode = FocusNode(debugLabel: 'canvas text');

  /// Set while a popover of the chrome has taken the focus from the text
  /// field, which would otherwise take losing it as "done typing".
  bool holdTextCommit = false;

  /// Starts typing into [id]. Everything until [finishEdit] is one undo
  /// step, the making of the node included when a tool has just made it.
  void beginEdit(String id, CanvasEditKind kind, {bool wasWrapping = false}) {
    begin();
    _editing = CanvasEditing(id: id, kind: kind, wasWrapping: wasWrapping);
    _selection = {id};
    notifyListeners();
  }

  /// Ends typing. [change] turns the board and what was being typed into
  /// the board to keep.
  void finishEdit(
    CanvasDocument Function(CanvasDocument, CanvasEditing) change,
  ) {
    final editing = _editing;
    if (editing == null) {
      return;
    }
    _editing = null;
    holdTextCommit = false;
    _setDocument(change(_document, editing));
    end();
    notifyListeners();
    keyboardFocusNode.requestFocus();
  }

  /// Ends typing and throws away what was typed.
  void cancelEdit() {
    if (_editing == null) {
      return;
    }
    _editing = null;
    holdTextCommit = false;
    abort();
    notifyListeners();
    keyboardFocusNode.requestFocus();
  }

  /// Finishes whatever is half done (text being typed), before something
  /// else takes over the board.
  void commitPending() {
    if (_editing != null) {
      commitTyped?.call();
    }
  }

  /// Set by the text field: commits what it holds.
  VoidCallback? commitTyped;

  @override
  void dispose() {
    for (final tool in _tools.values) {
      tool.dispose();
    }
    images
      ..removeListener(notifyListeners)
      ..dispose();
    layouts.dispose();
    pointer.dispose();
    keyboardFocusNode.dispose();
    textFocusNode.dispose();
    super.dispose();
  }
}
