import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_editor_view.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_embed_view_native.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_live_band.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_live_layer.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_live_node.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_select_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_subject.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_surface.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

String _node(
  String id,
  double x,
  double y,
  double w,
  double h, {
  String text = '',
  String type = 'text',
  String more = '',
}) =>
    '{"id":"$id","type":"$type",${type == 'text' ? '"text":"$text",' : ''}'
    '"x":$x,"y":$y,"width":$w,"height":$h$more}';

String _body(List<String> nodes, [List<String> edges = const []]) =>
    '{"nodes":[${nodes.join(',')}],"edges":[${edges.join(',')}]}';

/// A hollow box with a labelled card inside it, and a second card beside.
final _nested = _body([
  _node('outer', 100, 100, 400, 300),
  _node('inner', 250, 200, 100, 60, text: 'Inner'),
  _node('beside', 600, 150, 100, 60, text: 'Beside'),
]);

void main() {
  late CanvasBoard board;
  var saves = 0;

  Future<void> pump(
    WidgetTester tester,
    String body, {
    bool canEdit = true,
  }) async {
    tester.view
      ..physicalSize = const Size(1000, 700)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    saves = 0;
    board = CanvasBoard(document: CanvasCodec.parse(body).document)
      ..readOnly = !canEdit;
    addTearDown(board.dispose);
    await tester.pumpWidget(
      testWrap(
        Directionality(
          textDirection: TextDirection.ltr,
          child: CanvasEditorView(
            board: board,
            canEdit: canEdit,
            onSave: () => saves++,
            onExportPng: () {},
            onImportImage: () {},
          ),
        ),
      ),
    );
    await tester.pump();
  }

  /// The screen point showing the board point ([x], [y]).
  Offset at(WidgetTester tester, double x, double y) =>
      tester.getTopLeft(find.byType(CanvasSurface)) +
      board.view.toScreen(CanvasPoint(x, y));

  Future<void> click(WidgetTester tester, double x, double y) async {
    final gesture = await tester.startGesture(
      at(tester, x, y),
      kind: PointerDeviceKind.mouse,
    );
    await gesture.up();
    await tester.pump();
  }

  Future<void> drag(
    WidgetTester tester,
    (double, double) from,
    (double, double) to,
  ) async {
    final a = at(tester, from.$1, from.$2);
    final b = at(tester, to.$1, to.$2);
    final gesture = await tester.startGesture(a, kind: PointerDeviceKind.mouse);
    for (var i = 1; i <= 4; i++) {
      await gesture.moveTo(Offset.lerp(a, b, i / 4)!);
      await tester.pump();
    }
    await gesture.up();
    await tester.pump();
  }

  CanvasRect rect(String id) => board.document.node(id)!.rect;

  group('selecting', () {
    testWidgets('a shape inside a hollow shape is picked, not the shape around '
        'it', (tester) async {
      await pump(tester, _nested);

      await click(tester, 300, 230);
      expect(board.selection, {'inner'});
    });

    testWidgets('the empty inside of a hollow shape picks it on a click and '
        'starts a selection box on a drag', (tester) async {
      await pump(tester, _nested);

      await click(tester, 150, 150);
      expect(board.selection, {'outer'});

      board.select(const {});
      await drag(tester, (240, 190), (360, 270));
      expect(board.selection, {'inner'}, reason: 'the box holds only inner');
      expect(rect('outer'), const CanvasRect(100, 100, 400, 300));
      expect(board.canUndo, isFalse, reason: 'selecting changes nothing');
    });

    testWidgets('once selected, a hollow shape is dragged from its inside, '
        'and what is drawn inside it is still picked first', (tester) async {
      await pump(tester, _nested);
      await click(tester, 150, 150);

      await drag(tester, (150, 150), (170, 180));
      expect(rect('outer').x, 120);
      expect(rect('outer').y, 130);
      expect(rect('inner').x, 250, reason: 'no group: it stays');

      await click(tester, 300, 230);
      expect(board.selection, {'inner'});
    });

    testWidgets('a hollow shape is picked by its outline', (tester) async {
      await pump(tester, _nested);

      await click(tester, 100, 250);
      expect(board.selection, {'outer'});
    });

    testWidgets('Shift adds to and takes from the selection', (tester) async {
      await pump(tester, _nested);
      await click(tester, 300, 230);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await click(tester, 650, 180);
      expect(board.selection, {'inner', 'beside'});
      await click(tester, 300, 230);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(board.selection, {'beside'});
    });

    testWidgets('a locked shape lets what is under it be picked, and is '
        'itself picked only to unlock it', (tester) async {
      await pump(
        tester,
        _body([
          _node('under', 100, 100, 200, 120, text: 'Under'),
          _node('lid', 80, 80, 400, 300, text: 'Lid', more: ',"locked":true'),
        ]),
      );

      await click(tester, 150, 150);
      expect(board.selection, {'under'});

      await drag(tester, (400, 300), (440, 330));
      expect(rect('lid').x, 80, reason: 'a locked shape is never dragged');

      await click(tester, 400, 300);
      expect(board.selection, {'lid'});
      expect(board.selectionLocked, isTrue);
      board.toggleLock();
      expect(board.document.node('lid')!.locked, isFalse);
    });
  });

  group('groups', () {
    final grouped = _body([
      _node('g', 80, 80, 440, 340, type: 'group', more: ',"label":"Team"'),
      _node('a', 120, 140, 100, 60, text: 'A'),
      _node('b', 300, 240, 100, 60, text: 'B'),
      _node('out', 700, 100, 100, 60, text: 'Out'),
    ]);

    testWidgets('a shape in a group is picked on its own', (tester) async {
      await pump(tester, grouped);

      await click(tester, 150, 160);
      expect(board.selection, {'a'});
    });

    testWidgets('dragging the frame takes what the group holds', (
      tester,
    ) async {
      await pump(tester, grouped);

      await drag(tester, (80, 300), (110, 320));
      expect(board.selection, {'g'});
      expect(rect('g').x, 110);
      expect(rect('a').x, 150);
      expect(rect('b').y, 260);
      expect(rect('out').x, 700);

      board.undo();
      expect(rect('a').x, 120, reason: 'one drag is one step');
      expect(rect('g').x, 80);
    });

    testWidgets('grouping draws a frame around the selection, and ungrouping '
        'takes only the frame away', (tester) async {
      await pump(
        tester,
        _body([
          _node('a', 120, 140, 100, 60, text: 'A'),
          _node('b', 300, 240, 100, 60, text: 'B'),
        ]),
      );
      board.select({'a', 'b'});

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyG);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();

      final frame = board.document.nodes.whereType<CanvasGroupNode>().single;
      expect(frame.rect.containsRect(rect('a')), isTrue);
      expect(frame.rect.containsRect(rect('b')), isTrue);
      expect(board.document.nodes.first, frame, reason: 'drawn underneath');

      board.select({frame.id});
      expect(board.canUngroup, isTrue);
      board.ungroup();
      expect(board.document.nodes.map((n) => n.id), ['a', 'b']);
    });
  });

  group('changing', () {
    testWidgets('a drag moves the selection and Ctrl+Z takes it back', (
      tester,
    ) async {
      await pump(tester, _nested);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await drag(tester, (650, 180), (680, 220));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(rect('beside'), const CanvasRect(630, 190, 100, 60));

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(rect('beside'), const CanvasRect(600, 150, 100, 60));
      expect(board.canRedo, isTrue);
    });

    testWidgets('a corner handle resizes the selected shape', (tester) async {
      await pump(tester, _nested);
      await click(tester, 650, 180);
      final box = board.handleBox!;

      await drag(
        tester,
        (box.right, box.bottom),
        (box.right + 40, box.bottom + 30),
      );
      expect(rect('beside').x, 600);
      expect(rect('beside').y, 150);
      expect(rect('beside').width, 140);
      expect(rect('beside').height, 90);
    });

    testWidgets('Delete removes the selection', (tester) async {
      await pump(tester, _nested);
      await click(tester, 650, 180);

      await tester.sendKeyEvent(LogicalKeyboardKey.delete);
      expect(board.document.node('beside'), isNull);
      expect(board.selection, isEmpty);
    });

    testWidgets('the eraser removes what it is dragged across, in one step', (
      tester,
    ) async {
      await pump(tester, _nested);
      board.switchTool(CanvasToolKind.eraser);

      await drag(tester, (580, 180), (720, 180));
      expect(board.document.node('beside'), isNull);
      expect(board.document.node('inner'), isNotNull);

      board.undo();
      expect(board.document.node('beside'), isNotNull);
    });

    testWidgets('Ctrl+S saves', (tester) async {
      await pump(tester, _nested);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(saves, 1);
    });
  });

  group('drawing', () {
    testWidgets('the rectangle tool draws a box and hands back the pointer', (
      tester,
    ) async {
      await pump(tester, CanvasCodec.emptyBody);

      await tester.sendKeyEvent(LogicalKeyboardKey.keyR);
      expect(board.tool, CanvasToolKind.rectangle);
      await drag(tester, (100, 100), (300, 220));

      final drawn = board.document.nodes.single as CanvasTextNode;
      expect(drawn.rect, const CanvasRect(100, 100, 200, 120));
      expect(drawn.style.shape, CanvasShape.rectangle);
      expect(board.tool, CanvasToolKind.select);
      expect(board.selection, {drawn.id});
      board.undo();
      expect(board.document.isEmpty, isTrue);
    });

    testWidgets('an arrow drawn from one shape to another holds on to both, '
        'and follows them', (tester) async {
      await pump(
        tester,
        _body([
          _node('a', 100, 100, 120, 80, text: 'A'),
          _node('b', 500, 300, 120, 80, text: 'B'),
        ]),
      );
      board.switchTool(CanvasToolKind.arrow);

      await drag(tester, (160, 140), (560, 340));

      final edge = board.document.edges.single;
      expect((edge.from as CanvasAttachedEnd).nodeId, 'a');
      expect((edge.to as CanvasAttachedEnd).nodeId, 'b');
      expect(edge.toHead, CanvasArrowhead.arrow);
      double gapToB() => distanceToOutline(
        CanvasShape.rectangle,
        rect('b'),
        board.pathOf(board.document.edges.single)!.points.last,
      );
      expect(gapToB(), closeTo(canvasEdgeGap, 0.5));

      board.select(const {});
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await drag(tester, (560, 340), (560, 440));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(rect('b').y, 400);
      // Still ending on B, wherever B went.
      expect(gapToB(), closeTo(canvasEdgeGap, 0.5));
    });

    testWidgets('an arrow let go on the bare board ends where it was let go', (
      tester,
    ) async {
      await pump(tester, CanvasCodec.emptyBody);
      board.switchTool(CanvasToolKind.arrow);

      await drag(tester, (100, 100), (300, 200));

      final edge = board.document.edges.single;
      expect((edge.from as CanvasFreeEnd).point, const CanvasPoint(100, 100));
      expect((edge.to as CanvasFreeEnd).point, const CanvasPoint(300, 200));
      // What is written is plain JSON Canvas: each end has its node.
      final written = CanvasCodec.encode(board.document);
      expect(CanvasCodec.parse(written).document, board.document);
    });

    testWidgets('the pen draws a stroke and stays in hand', (tester) async {
      await pump(tester, CanvasCodec.emptyBody);
      board.switchTool(CanvasToolKind.pen);

      await drag(tester, (100, 100), (220, 160));

      expect(board.document.nodes.single, isA<CanvasStrokeNode>());
      expect(board.tool, CanvasToolKind.pen);
    });

    testWidgets('a double click on the bare board starts text, kept when '
        'the board is clicked', (tester) async {
      await pump(tester, CanvasCodec.emptyBody);

      await click(tester, 200, 200);
      await click(tester, 200, 200);
      await tester.pump();
      expect(board.editing, isNotNull);

      await tester.enterText(find.byType(EditableText), 'Hello board');
      await tester.pump();
      await click(tester, 600, 400);

      expect(board.editing, isNull);
      final text = board.document.nodes.single as CanvasTextNode;
      expect(text.text, 'Hello board');
      expect(text.style.shape, CanvasShape.none);
      expect(text.rect.width, greaterThan(40));
    });

    testWidgets('text left empty leaves nothing behind', (tester) async {
      await pump(tester, CanvasCodec.emptyBody);

      await click(tester, 200, 200);
      await click(tester, 200, 200);
      await tester.pump();
      await click(tester, 600, 400);

      expect(board.document.isEmpty, isTrue);
      expect(board.canUndo, isFalse);
    });
  });

  group('looking', () {
    testWidgets('a reader pans with a drag and changes nothing', (
      tester,
    ) async {
      await pump(tester, _nested, canEdit: false);
      final before = board.document;

      final a = at(tester, 300, 230);
      final gesture = await tester.startGesture(
        a,
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveTo(a + const Offset(50, 30));
      await gesture.up();
      await tester.pump();

      expect(board.document, same(before));
      expect(board.view.origin, const CanvasPoint(-50, -30));
      expect(board.selection, isEmpty);

      await tester.sendKeyEvent(LogicalKeyboardKey.keyR);
      expect(board.tool, isNot(CanvasToolKind.rectangle));
    });

    testWidgets('the wheel pans, and zooms about the pointer with Control', (
      tester,
    ) async {
      await pump(tester, _nested);
      final where = at(tester, 300, 230);
      final pointer = TestPointer(1, PointerDeviceKind.mouse)..hover(where);

      await tester.sendEventToBinding(pointer.scroll(const Offset(0, 40)));
      expect(board.view.origin, const CanvasPoint(0, 40));

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      final under = board.view.toBoard(
        where - tester.getTopLeft(find.byType(CanvasSurface)),
      );
      await tester.sendEventToBinding(pointer.scroll(const Offset(0, -100)));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(board.view.zoom, greaterThan(1));
      final still = board.view.toBoard(
        where - tester.getTopLeft(find.byType(CanvasSurface)),
      );
      expect(still.x, closeTo(under.x, 1e-6));
      expect(still.y, closeTo(under.y, 1e-6));
    });
  });

  group('under the pointer', () {
    Future<TestPointer> hover(WidgetTester tester, double x, double y) async {
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      await tester.sendEventToBinding(pointer.hover(at(tester, x, y)));
      await tester.pump();
      return pointer;
    }

    testWidgets('what a click would pick is outlined: the small shape '
        'inside the large one, the large one around it, nothing on bare '
        'board, and never what is already picked', (tester) async {
      await pump(tester, _nested);
      expect(board.hoverId, isNull);

      await hover(tester, 300, 230);
      expect(board.hoverId, 'inner');
      await hover(tester, 150, 150);
      expect(board.hoverId, 'outer');
      await hover(tester, 850, 550);
      expect(board.hoverId, isNull);

      // The click picks what was outlined, and a picked thing has its
      // selection instead.
      await hover(tester, 300, 230);
      await click(tester, 300, 230);
      expect(board.selection, {'inner'});
      await hover(tester, 301, 231);
      expect(board.hoverId, isNull);
      await hover(tester, 650, 180);
      expect(board.hoverId, 'beside');
    });

    testWidgets('the bucket outlines what it would fill; another tool '
        'outlines nothing', (tester) async {
      await pump(tester, _nested);
      board.switchTool(CanvasToolKind.fill);
      await tester.pump();
      await hover(tester, 150, 150);
      expect(board.hoverId, 'outer');
      await hover(tester, 300, 230);
      expect(board.hoverId, 'inner');

      board.switchTool(CanvasToolKind.pen);
      await tester.pump();
      expect(board.hoverId, isNull);
      await hover(tester, 150, 150);
      expect(board.hoverId, isNull);
    });

    testWidgets("the eraser's ring follows the pointer while it is pressed, "
        'over bare board too', (tester) async {
      await pump(tester, _nested);
      board.switchTool(CanvasToolKind.eraser);
      await tester.pump();
      final ring = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is CanvasEraserRingPainter,
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: at(tester, 800, 500));
      await gesture.moveTo(at(tester, 810, 500));
      await tester.pump();
      expect(tester.getCenter(ring), at(tester, 810, 500));

      await gesture.down(at(tester, 810, 500));
      await tester.pump();
      // Following the pointer is the ring's business alone: the board and
      // its bars are not rebuilt for it.
      var told = 0;
      void count() => told++;
      board.addListener(count);
      await gesture.moveTo(at(tester, 860, 560));
      await tester.pump();
      expect(tester.getCenter(ring), at(tester, 860, 560));
      await gesture.moveTo(at(tester, 900, 600));
      await tester.pump();
      expect(tester.getCenter(ring), at(tester, 900, 600));
      expect(told, 0);
      board.removeListener(count);
      await gesture.up();
      await gesture.removePointer();
    });
  });

  group('the bucket', () {
    CanvasColor? fill(String id) => board.document.node(id)!.style.background;

    testWidgets('pours its colour into the shape under the pointer, the '
        'small one inside the large one included', (tester) async {
      await pump(tester, _nested);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyB);
      await tester.pump();
      expect(board.tool, CanvasToolKind.fill);

      await click(tester, 150, 150);
      expect(fill('outer'), board.bucketColor);
      expect(fill('inner'), isNull);

      await click(tester, 300, 230);
      expect(fill('inner'), board.bucketColor);
      // It stays in hand.
      expect(board.tool, CanvasToolKind.fill);
    });

    testWidgets('each pour is one step to undo, and bare board takes none', (
      tester,
    ) async {
      await pump(tester, _nested);
      board.switchTool(CanvasToolKind.fill);
      await tester.pump();

      await click(tester, 850, 550);
      expect(board.canUndo, isFalse);

      await click(tester, 150, 150);
      await click(tester, 300, 230);
      board.undo();
      expect(fill('inner'), isNull);
      expect(fill('outer'), isNotNull);
      board.undo();
      expect(fill('outer'), isNull);
    });

    testWidgets('the panel sets what it pours and nothing on the board', (
      tester,
    ) async {
      await pump(tester, _nested);
      board.switchTool(CanvasToolKind.fill);
      final subject = CanvasStyleSubject.of(board)!;
      expect(subject.fillOnly, isTrue);
      expect(subject.background, board.bucketColor);

      final blue = CanvasColor.hex('#c5e4ff');
      board.applyStyle(CanvasStyleChange(background: blue));
      expect(board.bucketColor, blue);
      expect(board.nodeDefaults.background, isNull);
      await tester.pump();

      await click(tester, 150, 150);
      expect(fill('outer'), blue);

      // "No colour" empties a shape.
      board.applyStyle(const CanvasStyleChange(clearBackground: true));
      await click(tester, 150, 150);
      expect(fill('outer'), isNull);
    });

    testWidgets('a locked shape is left alone', (tester) async {
      await pump(
        tester,
        _body([_node('box', 100, 100, 300, 200, more: ',"locked":true')]),
      );
      board.switchTool(CanvasToolKind.fill);
      await tester.pump();
      await click(tester, 200, 200);
      expect(fill('box'), isNull);
    });
  });

  group('embedded pages', () {
    const page = ',"url":"https://example.com/docs","embed":true';

    setUp(() {
      // No webview on Linux: the live view offers the browser instead, so
      // the test needs no platform view.
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    });
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    testWidgets('the embed tool draws a frame and asks for its address', (
      tester,
    ) async {
      await pump(tester, _body([]));
      await tester.sendKeyEvent(LogicalKeyboardKey.keyW);
      await tester.pump();
      expect(board.tool, CanvasToolKind.embed);

      await drag(tester, (100, 100), (500, 400));
      final node = board.document.nodes.single as CanvasLinkNode;
      expect(node.embed, isTrue);
      expect(node.rect, const CanvasRect(100, 100, 400, 300));
      expect(board.tool, CanvasToolKind.select);
      expect(board.selection, {node.id});
      expect(board.isLinkEditorOpen, isTrue);
      // Nothing to show until it has an address.
      expect(board.canGoLive(node), isFalse);

      board.setLink('https://example.com/docs');
      await tester.pump();
      expect(board.canGoLive(board.document.node(node.id)!), isTrue);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a page in view is shown on its card, and leaves the pointer '
        'with the board until it is clicked', (tester) async {
      await pump(
        tester,
        _body([_node('web', 100, 100, 400, 300, type: 'link', more: page)]),
      );
      expect(find.byType(CanvasLiveLayer), findsOneWidget);
      expect(board.liveNodes.map((n) => n.id), ['web']);
      expect(find.text('Open in browser'), findsOneWidget);
      expect(board.liveNodeId, isNull);

      // A drag that starts on the page moves the node.
      await drag(tester, (300, 250), (340, 250));
      expect(rect('web').x, 140);
      expect(board.liveNodeId, isNull);

      // Its header band only selects it.
      board.select(const {});
      await click(tester, 300, 115);
      expect(board.selection, {'web'});
      expect(board.liveNodeId, isNull);

      // A click on the page is for the page.
      await click(tester, 340, 250);
      expect(board.liveNodeId, 'web');

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(board.liveNodeId, isNull);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a page not in use is under a shield, and nothing of the '
        'board is painted over one in use', (tester) async {
      // On macOS the system gives a native page the pointer only where the
      // app has painted nothing over it, so both halves decide who gets the
      // click.
      await pump(
        tester,
        _body([
          _node('web', 100, 100, 400, 300, type: 'link', more: page),
          // A hollow shape around the page, listed after it.
          _node('ring', 80, 80, 440, 340),
        ]),
      );
      final overlay = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is CanvasOverlayPainter,
      );
      const above = ValueKey(('above', 'web'));
      expect(find.byKey(canvasLiveShieldKey), findsOneWidget);
      expect(find.byKey(above), findsOneWidget);
      expect(
        tester.getSize(find.byKey(canvasLiveShieldKey)),
        tester.getSize(find.byType(CanvasLiveNodeView)),
      );

      // Picked and not in use: outlined like anything else.
      board.select(const {'web'});
      await tester.pump();
      expect(overlay, paints..rect());

      await click(tester, 300, 250);
      expect(board.liveNodeId, 'web');
      expect(board.selection, {'web'});
      expect(find.byKey(canvasLiveShieldKey), findsNothing);
      expect(find.byKey(above), findsNothing);
      expect(
        overlay,
        paints..everything((method, _) => !method.toString().contains('draw')),
      );
      // Its frame is four strips along the edges, not a rectangle over it.
      final strips = AxisDirection.values
          .map(
            (side) =>
                tester.getSize(find.byKey(ValueKey(('live-frame', side)))),
          )
          .toList();
      expect(
        strips.map((s) => s.shortestSide),
        everyElement(canvasLiveFrameWidth),
      );
      // The pointer over it marks nothing.
      board.hoverOver('web');
      expect(board.hoverId, isNull);

      // Let go, what lies over it is back.
      board.closeLive();
      await tester.pump();
      expect(find.byKey(canvasLiveShieldKey), findsOneWidget);
      expect(find.byKey(above), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('its title band copies the address and leaves the rest of '
        'the band to the board', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await pump(
        tester,
        _body([_node('web', 100, 100, 400, 300, type: 'link', more: page)]),
      );
      final buttons = find.byType(CanvasLiveBandButtons);
      expect(buttons, findsOneWidget);
      final chips = find.descendant(
        of: buttons,
        matching: find.byType(CanvasChip),
      );
      expect(chips, findsNWidgets(2));
      // On the band, clear of the page under it.
      final band = tester
          .getRect(chips.first)
          .expandToInclude(tester.getRect(chips.last));
      final origin = tester.getTopLeft(find.byType(CanvasSurface));
      expect(
        band.bottom - origin.dy,
        lessThanOrEqualTo(100 + canvasLiveHeader),
      );
      expect(band.right - origin.dx, lessThanOrEqualTo(500));

      await tester.tap(chips.first);
      await tester.pump();
      expect(copied, (board.document.node('web')! as CanvasLinkNode).url);
      expect(board.selection, isEmpty, reason: 'the button is not the board');
      await tester.pump(const Duration(seconds: 5));

      // Too small to hold them, the band has none.
      board.view = CanvasView(origin: board.view.origin, zoom: 0.4);
      await tester.pump();
      expect(chips, findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a page picked with others is not put in use', (tester) async {
      await pump(
        tester,
        _body([
          _node('web', 100, 100, 400, 300, type: 'link', more: page),
          _node('box', 600, 100, 100, 100),
        ]),
      );
      board.select(const {'box'});
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await click(tester, 300, 250);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(board.selection, {'box', 'web'});
      expect(board.liveNodeId, isNull);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a click on the board takes the pointer back', (tester) async {
      await pump(
        tester,
        _body([_node('web', 100, 100, 400, 300, type: 'link', more: page)]),
      );
      board.showLive('web');
      await tester.pump();
      expect(board.liveNode?.id, 'web');

      await click(tester, 800, 600);
      expect(board.liveNodeId, isNull);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('someone who may only read uses it with one click', (
      tester,
    ) async {
      await pump(
        tester,
        _body([_node('web', 100, 100, 400, 300, type: 'link', more: page)]),
        canEdit: false,
      );
      expect(board.liveNodes, hasLength(1));
      await click(tester, 150, 250);
      expect(board.liveNodeId, 'web');
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('only what is in view and large enough is shown, a few at '
        'a time', (tester) async {
      await pump(
        tester,
        _body([
          _node('near', 100, 100, 400, 300, type: 'link', more: page),
          _node('far', 5000, 5000, 400, 300, type: 'link', more: page),
          _node('tiny', 600, 100, 100, 80, type: 'link', more: page),
          for (var i = 0; i < 12; i++)
            _node('n$i', 100, 100, 400, 300, type: 'link', more: page),
        ]),
      );
      final shown = board.liveNodes.map((n) => n.id).toSet();
      expect(shown, hasLength(CanvasBoardMedia.maxLiveNodes));
      expect(shown, isNot(contains('far')));
      expect(shown, isNot(contains('tiny')));
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets(
      'an address that is not a web address is never shown',
      (tester) async {
        for (final url in ['javascript:alert(1)', 'file:///etc/passwd']) {
          await pump(
            tester,
            _body([
              _node(
                'web',
                100,
                100,
                400,
                300,
                type: 'link',
                more: ',"url":"$url","embed":true',
              ),
            ]),
          );
          expect(board.canGoLive(board.document.node('web')!), isFalse);
          expect(board.liveNodes, isEmpty, reason: url);
          board.showLive('web');
          await click(tester, 300, 250);
          expect(board.liveNodeId, isNull, reason: url);
        }
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'a plain link card is not a page until it is made one',
      (tester) async {
        await pump(
          tester,
          _body([
            _node(
              'card',
              100,
              100,
              320,
              80,
              type: 'link',
              more: ',"url":"https://example.com"',
            ),
          ]),
        );
        expect(board.canGoLive(board.document.node('card')!), isFalse);

        board
          ..select({'card'})
          ..setLinkEmbedded(embed: true);
        final made = board.document.node('card')! as CanvasLinkNode;
        expect(made.embed, isTrue);
        expect(made.rect.width, 480);
        expect(made.rect.height, 320);
        expect(made.rect.center, const CanvasPoint(260, 140));
        expect(board.canGoLive(made), isTrue);

        board.undo();
        expect((board.document.node('card')! as CanvasLinkNode).embed, isFalse);
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets('an embedded address that is a file is shown as that file: '
        'a picture painted, a video played, a PDF opened', (tester) async {
      String embed(String id, String url, double x) => _node(
        id,
        x,
        0,
        300,
        200,
        type: 'link',
        more: ',"url":"$url","embed":true',
      );
      await pump(
        tester,
        _body([
          embed('pic', 'https://example.com/a/shot.PNG?v=2', 0),
          embed('vid', 'https://example.com/clip.mp4', 400),
          embed('doc', 'https://example.com/spec.pdf#page=2', 800),
          embed('page', 'https://example.com/pricing', 1200),
        ]),
      );
      CanvasLiveKind? live(String id) =>
          board.liveKindOf(board.document.node(id)!);
      expect(live('pic'), isNull);
      expect(live('vid'), CanvasLiveKind.video);
      expect(live('doc'), CanvasLiveKind.pdf);
      expect(live('page'), CanvasLiveKind.page);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a PDF the workspace holds is painted from pages the server '
        'renders, at the size it is shown, and never fetched whole', (
      tester,
    ) async {
      final blob = 'blob:sha256:${'d' * 64}';
      await pump(
        tester,
        _body([
          _node(
            'doc',
            100,
            100,
            400,
            500,
            type: 'file',
            more: ',"file":"$blob","name":"spec.pdf","mime":"application/pdf"',
          ),
        ]),
      );
      final asked = <(int, int)>[];
      final whole = <String>[];
      board.images
        ..pageUrlOf = (file, page, px) {
          expect(file, blob);
          asked.add((page, px));
          return null;
        }
        ..fileUrlOf = (file) {
          whole.add(file);
          return null;
        }
        ..pageCountOf = (file) async => 3;
      Future<void> repaint() async {
        board.touch();
        await tester.pump();
      }

      // Nothing is laid over it: the board paints the page itself.
      expect(board.liveNodes, isEmpty);
      await repaint();
      expect(asked.last, (1, 1024));

      // Shown small, it is asked for small.
      board.view = board.view.zoomTo(0.25, Offset.zero);
      await repaint();
      expect(asked.last, (1, 512));
      board.view = board.view.zoomTo(1, Offset.zero);

      // A click on the page puts it in use: its pager, its length.
      await click(tester, 300, 350);
      expect(board.liveNodeId, 'doc');
      expect(board.liveNodes.map((n) => n.id), ['doc']);
      await tester.pump();
      expect(find.text('1 / 3'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(board.images.pageShown('doc'), 2);
      expect(rect('doc').x, 100, reason: 'the arrow turned a page');
      expect(asked.last, (2, 1024));
      expect(find.text('2 / 3'), findsOneWidget);

      // The wheel turns it a page per notch's worth of travel, however
      // many events that travel arrives in.
      final onPage = at(tester, 300, 350);
      final wheel = TestPointer(1, PointerDeviceKind.mouse)..hover(onPage);
      for (var i = 0; i < 3; i++) {
        await tester.sendEventToBinding(wheel.scroll(const Offset(0, 30)));
      }
      expect(board.images.pageShown('doc'), 2);
      await tester.sendEventToBinding(wheel.scroll(const Offset(0, 30)));
      expect(board.images.pageShown('doc'), 3);
      await tester.sendEventToBinding(wheel.scroll(const Offset(0, -120)));
      expect(board.images.pageShown('doc'), 2);
      expect(board.view.zoom, 1, reason: 'the wheel went to the page');

      // It stops at both ends.
      expect(board.turnPage(5), isTrue);
      expect(board.images.pageShown('doc'), 3);
      board.turnPage(-9);
      expect(board.images.pageShown('doc'), 1);

      // Given back, the arrows move the node again.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(board.liveNodeId, isNull);
      expect(board.turnPage(1), isFalse);
      expect(whole, isEmpty);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('what the board lists after a page is painted over it: a '
        'shape brought to the front, a stroke drawn across', (tester) async {
      await pump(
        tester,
        _body([
          _node('under', 150, 150, 100, 60, text: 'Under'),
          _node('web', 100, 100, 400, 300, type: 'link', more: page),
          _node('over', 200, 200, 100, 60, text: 'Over'),
          _node('away', 700, 500, 100, 60, text: 'Away'),
        ]),
      );
      Set<String> above() => board.liveLayers.single.above;
      expect(board.liveLayers.single.node.id, 'web');
      // Listed before it: under it. Listed after but elsewhere: the board's
      // own painting already shows it.
      expect(above(), {'over'});

      board
        ..select({'under'})
        ..reorder(CanvasReorder.toFront);
      await tester.pump();
      expect(above(), {'over', 'under'});

      // The pen draws across the page, and the stroke is seen on it while
      // it is drawn and after.
      board.switchTool(CanvasToolKind.pen);
      await tester.pump();
      final gesture = await tester.startGesture(
        at(tester, 300, 320),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveTo(at(tester, 340, 340));
      await gesture.moveTo(at(tester, 380, 330));
      await tester.pump();
      expect(above(), hasLength(3));
      await gesture.up();
      await tester.pump();
      final stroke = board.document.nodes.whereType<CanvasStrokeNode>().single;
      expect(above(), contains(stroke.id));
      expect(board.liveNodeId, isNull, reason: 'the pen kept the pointer');

      // Sent behind it again, it is under the page.
      board
        ..switchTool(CanvasToolKind.select)
        ..select({stroke.id})
        ..reorder(CanvasReorder.toBack);
      await tester.pump();
      expect(above(), isNot(contains(stroke.id)));
      // An arrow drawn across the page, joined to nothing, is over it too.
      board.switchTool(CanvasToolKind.arrow);
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await drag(tester, (120, 300), (480, 380));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(above(), contains(board.document.edges.single.id));

      // Only the page's own area is painted over: the band above it is the
      // board's.
      expect(board.liveLayers.single.covered, [
        canvasLiveContentRect(const CanvasRect(100, 100, 400, 300)),
      ]);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a page on this device or its network waits for a click', (
      tester,
    ) async {
      String embed(String id, String url, double y) => _node(
        id,
        100,
        y,
        400,
        250,
        type: 'link',
        more: ',"url":"$url","embed":true',
      );
      await pump(
        tester,
        _body([
          embed('dev', 'http://localhost:3000/', 0),
          embed('lan', 'http://192.168.1.1/admin', 300),
        ]),
      );
      // Opening the board calls neither.
      expect(board.liveNodes, isEmpty);
      await click(tester, 300, 150);
      expect(board.liveNodes.map((n) => n.id), ['dev']);
      debugDefaultTargetPlatformOverride = null;
    });

    test('a framed page stays on the web, and a public one cannot go to '
        'a local address', () {
      final web = Uri.parse('https://example.com/a');
      final dev = Uri.parse('http://localhost:3000/');
      bool may(Uri from, String to) =>
          canvasEmbedMayNavigate(from, Uri.parse(to));
      expect(may(web, 'https://example.org/b'), isTrue);
      expect(may(web, 'http://localhost:8080/'), isFalse);
      expect(may(web, 'http://192.168.0.10/'), isFalse);
      expect(may(web, 'file:///etc/passwd'), isFalse);
      expect(may(web, 'controlcenter://open'), isFalse);
      expect(canvasEmbedMayNavigate(web, null), isFalse);
      // A page its viewer opened on their own machine may move about there.
      expect(may(dev, 'http://localhost:3000/next'), isTrue);
      expect(may(dev, 'file:///etc/passwd'), isFalse);
    });

    testWidgets('a PDF at an address is loaded only once it is asked for', (
      tester,
    ) async {
      await pump(
        tester,
        _body([
          _node(
            'doc',
            100,
            100,
            400,
            300,
            type: 'link',
            more: ',"url":"https://example.com/spec.pdf","embed":true',
          ),
        ]),
      );
      expect(board.liveNodes, isEmpty);
      await click(tester, 300, 250);
      expect(board.liveNodes.map((n) => n.id), ['doc']);
      // It has no pages of its own to turn: the viewer does that.
      expect(board.turnPage(1), isFalse);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a video or a PDF held by the workspace can be shown; a '
        'picture and a foreign file cannot', (tester) async {
      final blob = 'blob:sha256:${'e' * 64}';
      await pump(
        tester,
        _body([
          _node(
            'vid',
            0,
            0,
            200,
            100,
            type: 'file',
            more: ',"file":"$blob","name":"a.mp4","mime":"video/mp4"',
          ),
          _node(
            'pdf',
            0,
            200,
            200,
            100,
            type: 'file',
            more: ',"file":"$blob","mime":"application/pdf"',
          ),
          _node('pic', 300, 0, 200, 100, type: 'file', more: ',"file":"$blob"'),
          _node(
            'far',
            300,
            200,
            200,
            100,
            type: 'file',
            more: ',"file":"clips/a.mp4"',
          ),
        ]),
      );
      CanvasLiveKind? live(String id) =>
          board.liveKindOf(board.document.node(id)!);
      expect(live('vid'), CanvasLiveKind.video);
      expect(live('pdf'), CanvasLiveKind.pdf);
      expect(live('pic'), isNull);
      expect(live('far'), isNull);

      // With no address to play it from, a video stays its card; with one
      // it is the only thing laid over the board (the PDF is painted).
      board.view = board.view.zoomTo(2, Offset.zero);
      await tester.pump();
      expect(board.liveNodes, isEmpty);
      board.images.fileUrlOf = (file) => 'https://server.test/blob?h=$file';
      expect(board.liveNodes.map((n) => n.id), ['vid']);
      board.images.fileUrlOf = null;
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
