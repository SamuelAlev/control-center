import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_fill.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:test/test.dart';

CanvasTextNode _shape(
  String id,
  CanvasRect rect, {
  CanvasShape shape = CanvasShape.rectangle,
  bool filled = false,
  bool locked = false,
  String text = '',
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

String? _target(List<CanvasNode> nodes, double x, double y) =>
    canvasFillTargetAt(CanvasDocument(nodes: nodes), CanvasPoint(x, y));

/// A loop drawn with the pen around (50, 50), its ends [gap] apart.
CanvasStrokeNode _loop(String id, {double gap = 0, bool filled = false}) {
  final node = CanvasStrokeNode.through(
    id: id,
    absolute: [
      const CanvasPoint(0, 0),
      const CanvasPoint(100, 0),
      const CanvasPoint(100, 100),
      const CanvasPoint(0, 100),
      CanvasPoint(0, gap),
    ],
  );
  return filled
      ? node.withBase(
              style: node.style.copyWith(background: CanvasColor.preset(2)),
            )
            as CanvasStrokeNode
      : node;
}

void main() {
  group('what the bucket fills', () {
    test('bare board has nothing to fill', () {
      expect(_target([], 10, 10), isNull);
      expect(
        _target([_shape('a', const CanvasRect(0, 0, 100, 100))], 300, 300),
        isNull,
      );
    });

    test('a shape is filled from anywhere inside its outline', () {
      final box = _shape('box', const CanvasRect(0, 0, 100, 100));
      expect(_target([box], 50, 50), 'box');
      expect(_target([box], 2, 2), 'box');
    });

    test('the corner of an ellipse or a diamond box is outside it', () {
      for (final shape in [CanvasShape.ellipse, CanvasShape.diamond]) {
        final node = _shape(
          'n',
          const CanvasRect(0, 0, 100, 100),
          shape: shape,
        );
        expect(_target([node], 50, 50), 'n');
        expect(_target([node], 4, 4), isNull, reason: '$shape');
      }
    });

    test('a small box inside an empty one is found, whichever is on top', () {
      final outer = _shape('outer', const CanvasRect(0, 0, 300, 300));
      final inner = _shape('inner', const CanvasRect(100, 100, 50, 50));
      expect(_target([outer, inner], 120, 120), 'inner');
      expect(_target([inner, outer], 120, 120), 'inner');
      expect(_target([inner, outer], 20, 20), 'outer');
    });

    test('a filled shape hides what is under it', () {
      final under = _shape('under', const CanvasRect(100, 100, 50, 50));
      final over = _shape(
        'over',
        const CanvasRect(0, 0, 300, 300),
        filled: true,
      );
      expect(_target([under, over], 120, 120), 'over');
      // Drawn the other way round, the small one is on top and is seen.
      expect(_target([over, under], 120, 120), 'under');
    });

    test('an empty outline over a filled shape is the one filled', () {
      final under = _shape(
        'under',
        const CanvasRect(0, 0, 300, 300),
        filled: true,
      );
      final over = _shape('over', const CanvasRect(100, 100, 50, 50));
      expect(_target([under, over], 120, 120), 'over');
    });

    test('a picture or a card hides what is under it and takes no fill', () {
      final box = _shape('box', const CanvasRect(0, 0, 300, 300));
      final picture = CanvasFileNode(
        id: 'pic',
        rect: const CanvasRect(100, 100, 50, 50),
        file: 'blob:sha256:${'a' * 64}',
      );
      final card = CanvasLinkNode(
        id: 'card',
        rect: const CanvasRect(200, 200, 50, 50),
        url: 'https://example.com',
      );
      expect(_target([box, picture, card], 120, 120), isNull);
      expect(_target([box, picture, card], 220, 220), isNull);
      expect(_target([box, picture, card], 20, 20), 'box');
    });

    test('text with no box is seen through', () {
      final box = _shape('box', const CanvasRect(0, 0, 300, 300));
      final words = _shape(
        'words',
        const CanvasRect(100, 100, 80, 30),
        shape: CanvasShape.none,
        text: 'hello',
      );
      expect(_target([box, words], 120, 110), 'box');
      expect(_target([words], 120, 110), isNull);
    });

    test('a locked shape is never filled, and still hides if it is filled', () {
      final box = _shape('box', const CanvasRect(0, 0, 300, 300));
      final lockedEmpty = _shape(
        'locked',
        const CanvasRect(100, 100, 50, 50),
        locked: true,
      );
      expect(_target([box, lockedEmpty], 120, 120), 'box');
      final lockedFull = _shape(
        'locked',
        const CanvasRect(100, 100, 50, 50),
        locked: true,
        filled: true,
      );
      expect(_target([box, lockedFull], 120, 120), isNull);
    });

    test('a group is filled where nothing in it is', () {
      final group = CanvasGroupNode(
        id: 'group',
        rect: const CanvasRect(0, 0, 400, 400),
      );
      final box = _shape('box', const CanvasRect(100, 100, 50, 50));
      // A group is painted under everything, wherever it sits in the file.
      expect(_target([box, group], 120, 120), 'box');
      expect(_target([box, group], 300, 300), 'group');
    });
  });

  group('pen strokes', () {
    test('a loop that closes holds a fill', () {
      expect(strokeEncloses(_loop('s')), isTrue);
      expect(_target([_loop('s')], 50, 50), 's');
      expect(_target([_loop('s')], 150, 50), isNull);
    });

    test('a stroke whose ends are far apart holds none', () {
      final open = _loop('s', gap: 95);
      expect(strokeEncloses(open), isFalse);
      expect(_target([open], 50, 50), isNull);
      final line = CanvasStrokeNode.through(
        id: 'line',
        absolute: const [CanvasPoint(0, 0), CanvasPoint(100, 0)],
      );
      expect(strokeEncloses(line), isFalse);
    });

    test(
      'a filled loop is picked from inside, an empty one only on its line',
      () {
        CanvasHit? hit(CanvasStrokeNode node) => CanvasHitTester(
          document: CanvasDocument(nodes: [node]),
        ).hitAt(const CanvasPoint(50, 50));
        expect(
          hit(_loop('s', filled: true))?.strength,
          CanvasHitStrength.drawn,
        );
        expect(hit(_loop('s')), isNull);
      },
    );
  });
}
