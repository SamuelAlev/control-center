import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_groups.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_snap.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_stroke.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:test/test.dart';

CanvasTextNode _box(
  String id,
  double x,
  double y, {
  double w = 100,
  double h = 100,
  CanvasShape shape = CanvasShape.rectangle,
}) => CanvasTextNode(
  id: id,
  rect: CanvasRect(x, y, w, h),
  style: CanvasNodeStyle(shape: shape),
);

CanvasEdgePath _path(
  CanvasDocument doc,
  CanvasEdgeEnd from,
  CanvasEdgeEnd to,
  CanvasEdgePathKind kind,
) => resolveEdgePath(
  CanvasEdge(
    id: 'e',
    from: from,
    to: to,
    style: CanvasEdgeStyle(path: kind),
  ),
  doc,
)!;

Matcher _near(CanvasPoint p) =>
    predicate<CanvasPoint>((q) => q.distanceTo(p) < 0.01, 'within 0.01 of $p');

void main() {
  group('edge paths', () {
    final doc = CanvasDocument(
      nodes: [_box('a', 0, 0), _box('b', 300, 0), _box('c', 300, 300)],
    );

    test('a straight edge stops at each outline, a gap short of it', () {
      final path = _path(
        doc,
        const CanvasAttachedEnd('a'),
        const CanvasAttachedEnd('b'),
        CanvasEdgePathKind.straight,
      );
      expect(path.start, _near(const CanvasPoint(100 + canvasEdgeGap, 50)));
      expect(path.end, _near(const CanvasPoint(300 - canvasEdgeGap, 50)));
      expect(path.endDirection, _near(const CanvasPoint(1, 0)));
      expect(path.startDirection, _near(const CanvasPoint(-1, 0)));
      expect(path.midpoint, _near(const CanvasPoint(200, 50)));
    });

    test('a straight edge meets an ellipse on its curve, not its box', () {
      final round = doc.putNode(
        _box('c', 300, 300, shape: CanvasShape.ellipse),
      );
      final path = _path(
        round,
        const CanvasAttachedEnd('a'),
        const CanvasAttachedEnd('c'),
        CanvasEdgePathKind.straight,
      );
      // Along the diagonal the ellipse's edge is 50 from its middle, and
      // the box's corner is 70.7: the end must sit just outside the curve.
      final fromCenter = path.end.distanceTo(const CanvasPoint(350, 350));
      expect(fromCenter, closeTo(50 + canvasEdgeGap, 0.2));
    });

    test('a named side is where the edge leaves', () {
      final path = _path(
        doc,
        const CanvasAttachedEnd('a', side: CanvasSide.bottom),
        const CanvasFreeEnd(CanvasPoint(50, 400)),
        CanvasEdgePathKind.straight,
      );
      expect(path.start, _near(const CanvasPoint(50, 100 + canvasEdgeGap)));
      expect(path.end, const CanvasPoint(50, 400));
    });

    test('a curve leaves each node at a right angle to its side', () {
      final path = _path(
        doc,
        const CanvasAttachedEnd('a', side: CanvasSide.right),
        const CanvasAttachedEnd('c', side: CanvasSide.top),
        CanvasEdgePathKind.curved,
      );
      expect(path.kind, CanvasEdgePathKind.curved);
      expect(path.start, _near(const CanvasPoint(100 + canvasEdgeGap, 50)));
      expect(path.end, _near(const CanvasPoint(350, 300 - canvasEdgeGap)));
      expect(path.startDirection.x, closeTo(-1, 0.01));
      expect(path.endDirection.y, closeTo(1, 0.01));
    });

    test('a curve with no side picks the sides that face each other', () {
      final path = _path(
        doc,
        const CanvasAttachedEnd('a'),
        const CanvasAttachedEnd('b'),
        CanvasEdgePathKind.curved,
      );
      expect(path.start.x, closeTo(100 + canvasEdgeGap, 0.01));
      expect(path.end.x, closeTo(300 - canvasEdgeGap, 0.01));
    });

    test('an elbow edge has only horizontal and vertical pieces', () {
      for (final (from, to) in [
        (
          const CanvasAttachedEnd('a', side: CanvasSide.right),
          const CanvasAttachedEnd('c', side: CanvasSide.top),
        ),
        (
          const CanvasAttachedEnd('a', side: CanvasSide.bottom),
          const CanvasAttachedEnd('b', side: CanvasSide.bottom),
        ),
        (
          const CanvasAttachedEnd('a', side: CanvasSide.left),
          const CanvasAttachedEnd('c', side: CanvasSide.right),
        ),
        (const CanvasAttachedEnd('c'), const CanvasAttachedEnd('a')),
      ]) {
        final path = _path(doc, from, to, CanvasEdgePathKind.elbow);
        final points = path.polyline;
        expect(points.length, greaterThanOrEqualTo(2));
        for (var i = 0; i < points.length - 1; i++) {
          final dx = (points[i + 1].x - points[i].x).abs();
          final dy = (points[i + 1].y - points[i].y).abs();
          expect(
            dx < 1e-6 || dy < 1e-6,
            isTrue,
            reason: '$from → $to: $points',
          );
        }
      }
    });

    test('an elbow edge leaves and arrives square to its sides', () {
      final path = _path(
        doc,
        const CanvasAttachedEnd('a', side: CanvasSide.right),
        const CanvasAttachedEnd('c', side: CanvasSide.top),
        CanvasEdgePathKind.elbow,
      );
      expect(path.startDirection, _near(const CanvasPoint(-1, 0)));
      expect(path.endDirection, _near(const CanvasPoint(0, 1)));
      // One turn is enough here.
      expect(path.polyline, hasLength(3));
    });

    test('an edge to a node that is gone has no path', () {
      final edge = CanvasEdge(
        id: 'e',
        from: const CanvasAttachedEnd('a'),
        to: const CanvasAttachedEnd('ghost'),
      );
      expect(resolveEdgePath(edge, doc), isNull);
    });
  });

  group('shape geometry', () {
    test('a line leaves a diamond on its slanted edge', () {
      final exit = outlineExit(
        CanvasShape.diamond,
        const CanvasRect(0, 0, 100, 100),
        const CanvasPoint(200, 200),
      );
      expect(exit, _near(const CanvasPoint(75, 75)));
    });

    test('the facing side follows the box proportions', () {
      const wide = CanvasRect(0, 0, 400, 40);
      expect(sideFacing(wide, const CanvasPoint(260, 200)), CanvasSide.bottom);
      expect(sideFacing(wide, const CanvasPoint(900, 60)), CanvasSide.right);
    });
  });

  group('groups', () {
    final doc = CanvasDocument(
      nodes: [
        CanvasGroupNode(id: 'outer', rect: const CanvasRect(0, 0, 500, 500)),
        CanvasGroupNode(id: 'inner', rect: const CanvasRect(20, 20, 200, 200)),
        _box('in', 40, 40),
        _box('edge', 450, 450),
        _box('out', 600, 0),
      ],
      edges: [
        CanvasEdge(
          id: 'half',
          from: const CanvasAttachedEnd('in'),
          to: const CanvasFreeEnd(CanvasPoint(180, 180)),
        ),
        CanvasEdge(
          id: 'far',
          from: const CanvasAttachedEnd('out'),
          to: const CanvasFreeEnd(CanvasPoint(700, 300)),
        ),
      ],
    );

    test('what lies wholly inside a group belongs to it', () {
      final outer = doc.node('outer')! as CanvasGroupNode;
      expect(CanvasGroups.membersOf(doc, outer).map((n) => n.id), [
        'inner',
        'in',
      ]);
      expect(CanvasGroups.containing(doc, doc.node('in')!.rect)!.id, 'inner');
    });

    test('moving a group carries its contents and loose ends inside it', () {
      final set = CanvasGroups.moveSet(doc, {'inner'});
      expect(set.nodeIds, {'inner', 'in'});
      expect(set.freeEnds.keys, ['half']);
      final moved = CanvasGroups.translate(doc, set, 10, 5);
      expect(moved.node('in')!.rect, const CanvasRect(50, 45, 100, 100));
      expect(moved.node('inner')!.rect.topLeft, const CanvasPoint(30, 25));
      expect(moved.node('out')!.rect, doc.node('out')!.rect);
      expect(
        moved.edge('half')!.to,
        const CanvasFreeEnd(CanvasPoint(190, 185)),
      );
      expect(moved.edge('far'), doc.edge('far'));
    });

    test('a new group is drawn around its members with room to spare', () {
      expect(
        CanvasGroups.boxAround(doc, {'in', 'out'}),
        const CanvasRect(20, -20, 700, 180),
      );
    });

    test('removing a node takes the edges attached to it', () {
      final without = doc.remove({'in'});
      expect(without.edge('half'), isNull);
      expect(without.edge('far'), isNotNull);
    });
  });

  group('resizing', () {
    const start = CanvasRect(100, 100, 200, 100);

    test('a corner moves two edges and the opposite corner stays', () {
      final r = resizeRect(
        start,
        CanvasHandle.bottomRight,
        const CanvasPoint(50, 20),
      );
      expect(r, const CanvasRect(100, 100, 250, 120));
      final l = resizeRect(
        start,
        CanvasHandle.topLeft,
        const CanvasPoint(-50, -20),
      );
      expect(l, const CanvasRect(50, 80, 250, 120));
    });

    test('keeping proportions follows the larger pull', () {
      final r = resizeRect(
        start,
        CanvasHandle.bottomRight,
        const CanvasPoint(100, 0),
        keepAspect: true,
      );
      expect(r, const CanvasRect(100, 100, 300, 150));
    });

    test('from the centre both sides move', () {
      final r = resizeRect(
        start,
        CanvasHandle.right,
        const CanvasPoint(30, 0),
        fromCenter: true,
      );
      expect(r, const CanvasRect(70, 100, 260, 100));
    });

    test('a box never turns inside out', () {
      final r = resizeRect(
        start,
        CanvasHandle.right,
        const CanvasPoint(-500, 0),
      );
      expect(r.width, canvasMinSize);
      expect(r.left, 100);
    });

    test('a selection scales its nodes, strokes and loose ends together', () {
      final doc = CanvasDocument(
        nodes: [
          _box('a', 0, 0),
          CanvasStrokeNode.through(
            id: 'pen',
            absolute: const [CanvasPoint(100, 100), CanvasPoint(200, 200)],
          ),
        ],
        edges: [
          CanvasEdge(
            id: 'e',
            from: const CanvasFreeEnd(CanvasPoint(0, 200)),
            to: const CanvasFreeEnd(CanvasPoint(200, 0)),
          ),
        ],
      );
      final scaled = resizeSelection(
        doc,
        nodeIds: {'a', 'pen'},
        edgeIds: {'e'},
        from: const CanvasRect(0, 0, 200, 200),
        to: const CanvasRect(0, 0, 400, 100),
      );
      expect(scaled.node('a')!.rect, const CanvasRect(0, 0, 200, 50));
      final pen = scaled.node('pen')! as CanvasStrokeNode;
      expect(pen.rect, const CanvasRect(200, 50, 200, 50));
      expect(pen.absolutePoints.last, const CanvasPoint(400, 100));
      expect(scaled.edge('e')!.from, const CanvasFreeEnd(CanvasPoint(0, 100)));
    });

    test('Shift pulls a line onto the nearest fifteen degrees', () {
      final snapped = snapAngle(CanvasPoint.zero, const CanvasPoint(100, 6));
      expect(snapped.y.abs(), lessThan(1e-9));
      expect(snapped.x, closeTo(100.18, 0.01));
    });

    test('a dragged box can be square and can grow from its middle', () {
      expect(
        dragBox(CanvasPoint.zero, const CanvasPoint(80, -30), square: true),
        const CanvasRect(0, -80, 80, 80),
      );
      expect(
        dragBox(
          const CanvasPoint(100, 100),
          const CanvasPoint(130, 110),
          fromCenter: true,
        ),
        const CanvasRect(70, 90, 60, 20),
      );
    });
  });

  group('stacking order', () {
    final doc = CanvasDocument(
      nodes: [
        _box('a', 0, 0),
        _box('b', 0, 0),
        _box('c', 0, 0),
        _box('d', 0, 0),
      ],
    );
    List<String> order(CanvasDocument d) => [for (final n in d.nodes) n.id];

    test('forward and backward step past one neighbour', () {
      expect(order(doc.reorder({'a'}, CanvasReorder.forward)), [
        'b',
        'a',
        'c',
        'd',
      ]);
      expect(order(doc.reorder({'d'}, CanvasReorder.backward)), [
        'a',
        'b',
        'd',
        'c',
      ]);
      expect(doc.reorder({'d'}, CanvasReorder.forward), same(doc));
      expect(doc.reorder({'a'}, CanvasReorder.backward), same(doc));
    });

    test('to front and to back keep the picked nodes in order', () {
      expect(order(doc.reorder({'a', 'c'}, CanvasReorder.toFront)), [
        'b',
        'd',
        'a',
        'c',
      ]);
      expect(order(doc.reorder({'b', 'd'}, CanvasReorder.toBack)), [
        'b',
        'd',
        'a',
        'c',
      ]);
    });
  });

  group('pen strokes', () {
    test('points on a straight run are dropped, corners are kept', () {
      final simplified = simplifyStroke([
        for (var x = 0; x <= 100; x += 5) CanvasPoint(x.toDouble(), 0),
        for (var y = 5; y <= 100; y += 5) CanvasPoint(100, y.toDouble()),
      ]);
      expect(simplified, const [
        CanvasPoint(0, 0),
        CanvasPoint(100, 0),
        CanvasPoint(100, 100),
      ]);
    });

    test('a very long stroke simplifies without running out of stack', () {
      final points = [
        for (var i = 0; i < 20000; i++)
          CanvasPoint(i.toDouble(), (i % 2) * 3.0),
      ];
      expect(simplifyStroke(points).length, greaterThan(2));
    });

    test('the smoothed path starts and ends on the stroke', () {
      const points = [
        CanvasPoint(0, 0),
        CanvasPoint(10, 10),
        CanvasPoint(20, 0),
        CanvasPoint(30, 10),
      ];
      final smooth = smoothStroke(points);
      expect(smooth.start, points.first);
      expect(smooth.curves.last.end, points.last);
      expect(smooth.curves.first.end, const CanvasPoint(15, 5));
    });
  });

  group('snapping', () {
    test('a box lines up with a neighbour and reports the guide', () {
      final snap = snapToBoxes(const CanvasRect(203, 300, 50, 50), [
        const CanvasRect(200, 0, 100, 100),
      ], threshold: 5);
      expect(snap.dx, -3);
      expect(snap.dy, 0);
      expect(snap.guides.single.from, const CanvasPoint(200, 0));
      expect(snap.guides.single.to, const CanvasPoint(200, 350));
    });

    test('nothing near means no nudge', () {
      final snap = snapToBoxes(const CanvasRect(0, 0, 10, 10), [
        const CanvasRect(500, 500, 10, 10),
      ], threshold: 5);
      expect(snap.dx, 0);
      expect(snap.guides, isEmpty);
    });
  });
}
