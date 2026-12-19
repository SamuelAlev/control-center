import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:test/test.dart';

CanvasTextNode _shape(
  String id,
  CanvasRect rect, {
  CanvasShape shape = CanvasShape.rectangle,
  String text = '',
  bool filled = false,
  bool locked = false,
}) => CanvasTextNode(
  id: id,
  rect: rect,
  text: text,
  locked: locked,
  style: CanvasNodeStyle(
    shape: shape,
    background: filled ? CanvasColor.preset(1) : null,
  ),
);

CanvasHit? _hit(
  CanvasDocument doc,
  double x,
  double y, {
  Set<String> selected = const {},
  double zoom = 1,
  bool includeLocked = false,
}) => CanvasHitTester(
  document: doc,
  selected: selected,
  zoom: zoom,
).hitAt(CanvasPoint(x, y), includeLocked: includeLocked);

void main() {
  group('a shape inside an unfilled shape', () {
    // The big outline is on top of the small one, the worst case: a
    // bounding-box test would give every click inside it to the big one.
    final doc = CanvasDocument(
      nodes: [
        _shape('inner', const CanvasRect(100, 100, 60, 40)),
        _shape('outer', const CanvasRect(0, 0, 300, 300)),
      ],
    );

    test('the inner outline is reachable through the outer shape', () {
      final hit = _hit(doc, 100, 120)!;
      expect(hit.id, 'inner');
      expect(hit.strength, CanvasHitStrength.drawn);
    });

    test('the outer shape is hit on its outline', () {
      final hit = _hit(doc, 0, 150)!;
      expect(hit.id, 'outer');
      expect(hit.strength, CanvasHitStrength.drawn);
    });

    test('empty space inside names the smallest outline around it', () {
      // Inside both: the inner one is the smaller.
      final both = _hit(doc, 130, 120)!;
      expect(both.id, 'inner');
      expect(both.strength, CanvasHitStrength.hollow);
      // Inside the outer one only.
      final outer = _hit(doc, 250, 250)!;
      expect(outer.id, 'outer');
      expect(outer.strength, CanvasHitStrength.hollow);
    });

    test('a filled or labelled inner shape is hit anywhere inside', () {
      for (final inner in [
        _shape('inner', const CanvasRect(100, 100, 60, 40), filled: true),
        _shape('inner', const CanvasRect(100, 100, 60, 40), text: 'Label'),
      ]) {
        final hit = _hit(doc.putNode(inner), 130, 120)!;
        expect(hit.id, 'inner');
        expect(hit.strength, CanvasHitStrength.drawn);
      }
    });

    test('the selected outer shape drags from its inside', () {
      final hit = _hit(doc, 250, 250, selected: {'outer'})!;
      expect(hit.id, 'outer');
      expect(hit.strength, CanvasHitStrength.selectedBox);
    });

    test('but what is drawn inside it still wins the click', () {
      final onOutline = _hit(doc, 100, 120, selected: {'outer'})!;
      expect(onOutline.id, 'inner');
      expect(onOutline.strength, CanvasHitStrength.drawn);
      final filled = doc.putNode(
        _shape('inner', const CanvasRect(100, 100, 60, 40), filled: true),
      );
      expect(_hit(filled, 130, 120, selected: {'outer'})!.id, 'inner');
    });

    test('bare board is nothing', () {
      expect(_hit(doc, 500, 500), isNull);
    });
  });

  group('real outlines', () {
    test('the empty corners of an ellipse are not the ellipse', () {
      final doc = CanvasDocument(
        nodes: [
          _shape(
            'oval',
            const CanvasRect(0, 0, 200, 100),
            shape: CanvasShape.ellipse,
            filled: true,
          ),
        ],
      );
      expect(_hit(doc, 100, 50)!.id, 'oval');
      expect(_hit(doc, 8, 8), isNull);
      expect(_hit(doc, 192, 92), isNull);
      // On the outline at the left-most point.
      expect(_hit(doc, 0, 50)!.id, 'oval');
    });

    test('the empty corners of a diamond are not the diamond', () {
      final doc = CanvasDocument(
        nodes: [
          _shape(
            'gem',
            const CanvasRect(0, 0, 200, 200),
            shape: CanvasShape.diamond,
            filled: true,
          ),
        ],
      );
      expect(_hit(doc, 100, 100)!.id, 'gem');
      expect(_hit(doc, 20, 20), isNull);
      // Midway along the top-right edge.
      expect(_hit(doc, 150, 50)!.id, 'gem');
    });

    test('bare text is hit across its box and has no outline', () {
      final doc = CanvasDocument(
        nodes: [
          _shape(
            'words',
            const CanvasRect(0, 0, 100, 30),
            shape: CanvasShape.none,
            text: 'Hello',
          ),
        ],
      );
      expect(_hit(doc, 50, 15)!.id, 'words');
      expect(_hit(doc, 104, 15), isNull);
    });

    test('a pen stroke is hit on its ink, not in its box', () {
      final doc = CanvasDocument(
        nodes: [
          CanvasStrokeNode.through(
            id: 'pen',
            absolute: const [
              CanvasPoint(0, 0),
              CanvasPoint(100, 0),
              CanvasPoint(100, 100),
            ],
          ),
        ],
      );
      expect(_hit(doc, 50, 2)!.id, 'pen');
      expect(_hit(doc, 30, 60), isNull);
      // Selected, it drags from anywhere in its box.
      expect(
        _hit(doc, 30, 60, selected: {'pen'})!.strength,
        CanvasHitStrength.selectedBox,
      );
    });

    test('the tolerance is in screen pixels, so it shrinks as you zoom in', () {
      final doc = CanvasDocument(
        nodes: [_shape('box', const CanvasRect(0, 0, 100, 100))],
      );
      // Five board pixels outside the outline.
      expect(_hit(doc, -5, 50)!.strength, CanvasHitStrength.drawn);
      expect(_hit(doc, -5, 50, zoom: 4), isNull);
      // Twenty away is reachable once zoomed far out.
      expect(_hit(doc, -20, 50), isNull);
      expect(_hit(doc, -20, 50, zoom: 0.25)!.id, 'box');
    });
  });

  group('a shape inside a group', () {
    final doc = CanvasDocument(
      nodes: [
        _shape('card', const CanvasRect(40, 40, 80, 50), text: 'Card'),
        // Written after the card, as another application might.
        CanvasGroupNode(
          id: 'frame',
          rect: const CanvasRect(0, 0, 300, 200),
          label: 'Area',
        ),
      ],
    );

    test('the card is hit, never the group over it', () {
      expect(_hit(doc, 80, 60)!.id, 'card');
    });

    test('the group is hit on its frame and its label', () {
      expect(_hit(doc, 300, 100)!.id, 'frame');
      final label = groupLabelRect(doc.node('frame')! as CanvasGroupNode);
      final onLabel = _hit(doc, label.center.x, label.center.y)!;
      expect(onLabel.id, 'frame');
      expect(onLabel.strength, CanvasHitStrength.drawn);
    });

    test('empty space inside a group is hollow, selected or not', () {
      expect(_hit(doc, 200, 150)!.strength, CanvasHitStrength.hollow);
      expect(
        _hit(doc, 200, 150, selected: {'frame'})!.strength,
        CanvasHitStrength.hollow,
      );
    });
  });

  group('a locked element over an unlocked one', () {
    final doc = CanvasDocument(
      nodes: [
        _shape('below', const CanvasRect(20, 20, 60, 60), filled: true),
        _shape(
          'backdrop',
          const CanvasRect(0, 0, 400, 400),
          filled: true,
          locked: true,
        ),
      ],
    );

    test('the click passes through to the unlocked one', () {
      expect(_hit(doc, 50, 50)!.id, 'below');
    });

    test('away from anything unlocked, a locked one is bare board', () {
      expect(_hit(doc, 300, 300), isNull);
    });

    test('unless the caller asks for locked ones', () {
      expect(_hit(doc, 300, 300, includeLocked: true)!.id, 'backdrop');
    });

    test('a selection box leaves locked things out', () {
      final ids = CanvasHitTester(
        document: doc,
      ).within(const CanvasRect(-10, -10, 500, 500));
      expect(ids, {'below'});
    });
  });

  group('edges', () {
    final doc = CanvasDocument(
      nodes: [
        _shape('a', const CanvasRect(0, 0, 100, 100), text: 'A'),
        _shape('b', const CanvasRect(300, 0, 100, 100), text: 'B'),
      ],
      edges: [
        CanvasEdge(
          id: 'ab',
          from: const CanvasAttachedEnd('a'),
          to: const CanvasAttachedEnd('b'),
          label: 'calls',
          style: const CanvasEdgeStyle(path: CanvasEdgePathKind.straight),
        ),
      ],
    );

    test('an edge is hit along its line and on its label', () {
      final onLine = _hit(doc, 150, 52)!;
      expect(onLine.id, 'ab');
      expect(onLine.isEdge, isTrue);
      expect(_hit(doc, 150, 80), isNull);
      expect(_hit(doc, 200, 50)!.id, 'ab');
    });

    test('a selection box takes an edge only when it holds all of it', () {
      final tester = CanvasHitTester(document: doc);
      expect(tester.within(const CanvasRect(90, -10, 220, 120)), {'ab'});
      expect(tester.within(const CanvasRect(-10, -10, 260, 120)), {'a'});
      expect(tester.within(const CanvasRect(-10, -10, 420, 120)), {
        'a',
        'b',
        'ab',
      });
    });

    test('a sweep reports what it crosses, and not a hollow inside', () {
      final hollow = doc.putNode(
        _shape('ring', const CanvasRect(120, 200, 100, 100)),
      );
      final tester = CanvasHitTester(document: hollow);
      expect(
        tester.crossedBy(
          const CanvasPoint(150, 20),
          const CanvasPoint(150, 90),
        ),
        {'ab'},
      );
      // Wholly inside the ring: nothing is crossed.
      expect(
        tester.crossedBy(
          const CanvasPoint(150, 230),
          const CanvasPoint(190, 270),
        ),
        isEmpty,
      );
      // Out through its side.
      expect(
        tester.crossedBy(
          const CanvasPoint(150, 250),
          const CanvasPoint(260, 250),
        ),
        {'ring'},
      );
    });
  });
}
