import 'dart:convert';

import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:test/test.dart';

/// The sample file published with the JSON Canvas 1.0 spec, trimmed.
const _specSample = '''
{
  "nodes": [
    {"id":"g","type":"group","x":-300,"y":-460,"width":610,"height":200,"label":"JSON Canvas"},
    {"id":"t","type":"text","text":"# Hello\\n\\nA **card**.","x":-280,"y":-200,"width":570,"height":560,"color":"3"},
    {"id":"f","type":"file","file":"Images/logo.png","x":-280,"y":-440,"width":217,"height":80},
    {"id":"l","type":"link","url":"https://jsoncanvas.org","x":-28,"y":-440,"width":317,"height":80,"color":"#ff0000"}
  ],
  "edges": [
    {"id":"e1","fromNode":"f","fromSide":"right","toNode":"l","toSide":"left","label":"is"},
    {"id":"e2","fromNode":"t","toNode":"l","fromEnd":"arrow","toEnd":"none","color":"6"}
  ]
}
''';

void main() {
  group('reading JSON Canvas 1.0', () {
    test('reads the four node types and edges with their defaults', () {
      final result = CanvasCodec.parse(_specSample);
      expect(result.isCanvas, isTrue);
      expect(result.issues, isEmpty);
      final doc = result.document;
      expect(doc.nodes.map((n) => n.id), ['g', 't', 'f', 'l']);

      final group = doc.node('g')! as CanvasGroupNode;
      expect(group.label, 'JSON Canvas');
      expect(group.rect, const CanvasRect(-300, -460, 610, 200));

      final text = doc.node('t')! as CanvasTextNode;
      expect(text.text, '# Hello\n\nA **card**.');
      expect(text.color, CanvasColor.preset(3));
      expect(text.style, CanvasNodeStyle.plain);

      expect((doc.node('f')! as CanvasFileNode).file, 'Images/logo.png');
      final link = doc.node('l')! as CanvasLinkNode;
      expect(link.url, 'https://jsoncanvas.org');
      expect(link.color!.hex, '#ff0000');

      final e1 = doc.edge('e1')!;
      expect(e1.from, const CanvasAttachedEnd('f', side: CanvasSide.right));
      expect(e1.to, const CanvasAttachedEnd('l', side: CanvasSide.left));
      // The format's defaults: nothing at the start, an arrow at the end.
      expect(e1.fromHead, CanvasArrowhead.none);
      expect(e1.toHead, CanvasArrowhead.arrow);
      expect(e1.label, 'is');

      final e2 = doc.edge('e2')!;
      expect(e2.fromHead, CanvasArrowhead.arrow);
      expect(e2.toHead, CanvasArrowhead.none);
      expect(e2.from, const CanvasAttachedEnd('t'));
    });

    test('keeps attributes it does not know', () {
      final result = CanvasCodec.parse('''
{"nodes":[{"id":"g","type":"group","x":0,"y":0,"width":10,"height":10,
  "background":"bg.png","backgroundStyle":"cover","styleAttributes":{"shape":"pill"}}],
 "edges":[],"metadata":{"version":"1.0-1.0"}}''');
      final again = jsonDecode(CanvasCodec.encode(result.document)) as Map;
      final node = (again['nodes'] as List).single as Map;
      expect(node['background'], 'bg.png');
      expect(node['backgroundStyle'], 'cover');
      expect(node['styleAttributes'], {'shape': 'pill'});
      expect(again['metadata'], {'version': '1.0-1.0'});
    });
  });

  group('untrusted bodies', () {
    test('anything that is not a JSON object is not a canvas', () {
      for (final body in ['', '   ', 'not json', '[]', '"x"', '42', 'null']) {
        final result = CanvasCodec.parse(body);
        expect(result.isCanvas, isFalse, reason: body);
        expect(result.document.isEmpty, isTrue);
        expect(result.issues, isNotEmpty);
      }
    });

    test('an empty object is an empty canvas', () {
      final result = CanvasCodec.parse('{}');
      expect(result.isCanvas, isTrue);
      expect(result.document.isEmpty, isTrue);
      expect(result.issues, isEmpty);
    });

    test('drops what cannot be placed and says why, without throwing', () {
      final result = CanvasCodec.parse(
        jsonEncode({
          'nodes': [
            'not an object',
            {'type': 'text', 'x': 0, 'y': 0, 'width': 1, 'height': 1},
            {
              'id': 'nan',
              'type': 'text',
              'x': 'a',
              'y': 0,
              'width': 1,
              'height': 1,
            },
            {
              'id': 'far',
              'type': 'text',
              'x': 1e12,
              'y': 0,
              'width': 1,
              'height': 1,
            },
            {
              'id': 'odd',
              'type': 'video',
              'x': 0,
              'y': 0,
              'width': 1,
              'height': 1,
            },
            {
              'id': 'nofile',
              'type': 'file',
              'x': 0,
              'y': 0,
              'width': 1,
              'height': 1,
            },
            {
              'id': 'nourl',
              'type': 'link',
              'x': 0,
              'y': 0,
              'width': 1,
              'height': 1,
            },
            {
              'id': 'ok',
              'type': 'text',
              'text': 'a',
              'x': 0,
              'y': 0,
              'width': 5,
              'height': 5,
            },
            {
              'id': 'ok',
              'type': 'text',
              'text': 'twice',
              'x': 9,
              'y': 9,
              'width': 5,
              'height': 5,
            },
            {
              'id': 'neg',
              'type': 'text',
              'x': 0,
              'y': 0,
              'width': -8,
              'height': -4,
            },
          ],
          'edges': [
            {'id': 'dangling', 'fromNode': 'ok', 'toNode': 'ghost'},
            {'id': 'loop', 'fromNode': 'ok', 'toNode': 'ok'},
            {'id': 'noend', 'fromNode': 'ok'},
            {'id': 'ok', 'fromNode': 'ok', 'toNode': 'neg'},
            {
              'id': 'fine',
              'fromNode': 'ok',
              'toNode': 'neg',
              'fromSide': 'sideways',
            },
          ],
        }),
      );
      expect(result.isCanvas, isTrue);
      expect(result.document.nodes.map((n) => n.id), ['ok', 'neg']);
      expect((result.document.node('ok')! as CanvasTextNode).text, 'a');
      // A negative size is read as its magnitude.
      expect(result.document.node('neg')!.rect, const CanvasRect(0, 0, 8, 4));
      expect(result.document.edges.map((e) => e.id), ['fine']);
      // A side that is not a side is no side.
      expect(result.document.edge('fine')!.from, const CanvasAttachedEnd('ok'));
      expect(result.issues, hasLength(12));
    });

    test('non-finite and absurd style values fall back or are held in', () {
      final result = CanvasCodec.parse(
        jsonEncode({
          'nodes': [
            {
              'id': 'a',
              'type': 'text',
              'text': '',
              'x': 0,
              'y': 0,
              'width': 10,
              'height': 10,
              'color': 'red',
              'style': {
                'shape': 'star',
                'strokeWidth': 9999,
                'opacity': -3,
                'fontSize': 'big',
                'background': '#12',
              },
            },
          ],
        }),
      );
      final node = result.document.node('a')!;
      expect(node.color, isNull);
      expect(node.style.shape, CanvasShape.rectangle);
      expect(node.style.strokeWidth, 64);
      expect(node.style.opacity, 0);
      expect(node.style.fontSize, 16);
      expect(node.style.background, isNull);
    });

    test('caps the number of nodes', () {
      final result = CanvasCodec.parse(
        jsonEncode({
          'nodes': [
            for (var i = 0; i < CanvasCodec.maxNodes + 5; i++)
              {
                'id': 'n$i',
                'type': 'text',
                'text': '',
                'x': i,
                'y': 0,
                'width': 1,
                'height': 1,
              },
          ],
        }),
      );
      expect(result.document.nodes, hasLength(CanvasCodec.maxNodes));
      expect(result.issues.single, contains('${CanvasCodec.maxNodes}'));
    });
  });

  group('writing', () {
    final drawn = CanvasDocument(
      nodes: [
        CanvasGroupNode(
          id: 'frame',
          rect: const CanvasRect(-20, -20, 400, 300),
          label: 'Flow',
        ),
        CanvasTextNode(
          id: 'box',
          rect: const CanvasRect(0.4, 0.6, 120.2, 60),
          text: 'Start',
          color: CanvasColor.preset(4),
          style: CanvasNodeStyle(
            shape: CanvasShape.ellipse,
            background: CanvasColor.hex('#FFEC99'),
            strokeWidth: 4,
            strokeStyle: CanvasStrokeStyle.dashed,
            corners: CanvasCorners.sharp,
            opacity: 0.5,
            fontSize: 20,
            font: CanvasFont.code,
            textAlign: CanvasTextAlign.center,
            verticalAlign: CanvasVerticalAlign.middle,
          ),
          locked: true,
        ),
        CanvasFileNode(
          id: 'pic',
          rect: const CanvasRect(200, 0, 100, 80),
          file: 'blob:sha256:${'ab' * 32}',
        ),
        CanvasStrokeNode.through(
          id: 'pen',
          absolute: const [
            CanvasPoint(10, 100),
            CanvasPoint(15.25, 110.04),
            CanvasPoint(40, 105),
          ],
          style: const CanvasNodeStyle(strokeWidth: 4),
        ),
      ],
      edges: [
        CanvasEdge(
          id: 'bound',
          from: const CanvasAttachedEnd('box', side: CanvasSide.right),
          to: const CanvasAttachedEnd('pic'),
          toHead: CanvasArrowhead.triangle,
          label: 'then',
          style: const CanvasEdgeStyle(path: CanvasEdgePathKind.elbow),
        ),
        CanvasEdge(
          id: 'loose',
          from: const CanvasFreeEnd(CanvasPoint(5.6, 200.2)),
          to: const CanvasAttachedEnd('box'),
          fromHead: CanvasArrowhead.dot,
          toHead: CanvasArrowhead.none,
          locked: true,
        ),
        CanvasEdge(
          id: 'line',
          from: const CanvasFreeEnd(CanvasPoint(0, 250)),
          to: const CanvasFreeEnd(CanvasPoint(90, 260)),
          toHead: CanvasArrowhead.none,
          style: const CanvasEdgeStyle(path: CanvasEdgePathKind.straight),
        ),
      ],
    );

    test('every file is valid JSON Canvas 1.0', () {
      final json = jsonDecode(CanvasCodec.encode(drawn)) as Map;
      final nodes = (json['nodes'] as List).cast<Map<String, dynamic>>();
      final ids = {for (final n in nodes) n['id']};
      for (final node in nodes) {
        expect(node['id'], isA<String>());
        expect(node['type'], isIn(['text', 'file', 'link', 'group']));
        for (final key in ['x', 'y', 'width', 'height']) {
          expect(node[key], isA<int>(), reason: '${node['id']}.$key');
        }
        if (node['type'] == 'text') {
          expect(node['text'], isA<String>());
        }
      }
      for (final edge in (json['edges'] as List).cast<Map<String, dynamic>>()) {
        // A node at both ends, as the format requires, loose ends included.
        expect(ids, contains(edge['fromNode']));
        expect(ids, contains(edge['toNode']));
        expect(edge['fromEnd'], anyOf(isNull, 'none', 'arrow'));
        expect(edge['toEnd'], anyOf(isNull, 'none', 'arrow'));
      }
    });

    test('reads back what it wrote, whole pixels aside', () {
      final back = CanvasCodec.parse(CanvasCodec.encode(drawn));
      expect(back.issues, isEmpty);
      final doc = back.document;
      expect(doc.nodes.map((n) => n.id), ['frame', 'box', 'pic', 'pen']);

      final box = doc.node('box')! as CanvasTextNode;
      expect(box.rect, const CanvasRect(0, 1, 121, 60));
      expect(
        box.style,
        drawn
            .node('box')!
            .style
            .copyWith(background: CanvasColor.hex('#ffec99')),
      );
      expect(box.locked, isTrue);
      expect(box.color, CanvasColor.preset(4));

      final pen = doc.node('pen')! as CanvasStrokeNode;
      expect(pen.rect, const CanvasRect(10, 100, 30, 10));
      expect(pen.points, const [
        CanvasPoint(0, 0),
        CanvasPoint(5.3, 10),
        CanvasPoint(30, 5),
      ]);

      final bound = doc.edge('bound')!;
      expect(bound.toHead, CanvasArrowhead.triangle);
      expect(bound.style.path, CanvasEdgePathKind.elbow);
      expect(bound.label, 'then');

      final loose = doc.edge('loose')!;
      expect(loose.from, const CanvasFreeEnd(CanvasPoint(6, 200)));
      expect(loose.to, const CanvasAttachedEnd('box'));
      expect(loose.fromHead, CanvasArrowhead.dot);
      expect(loose.toHead, CanvasArrowhead.none);
      expect(loose.locked, isTrue);

      final line = doc.edge('line')!;
      expect(line.from, const CanvasFreeEnd(CanvasPoint(0, 250)));
      expect(line.to, const CanvasFreeEnd(CanvasPoint(90, 260)));
    });

    test('writing is a fixed point: opening a board does not change it', () {
      final once = CanvasCodec.encode(drawn);
      final twice = CanvasCodec.encode(CanvasCodec.parse(once).document);
      expect(twice, once);
      final spec = CanvasCodec.encode(CanvasCodec.parse(_specSample).document);
      expect(CanvasCodec.encode(CanvasCodec.parse(spec).document), spec);
    });

    test('a plain node is written with no extension attributes', () {
      final body = CanvasCodec.encode(
        CanvasDocument(
          nodes: [
            CanvasTextNode(
              id: 'a',
              rect: const CanvasRect(1, 2, 3, 4),
              text: 'hi',
            ),
          ],
        ),
      );
      expect(
        body,
        '{\n\t"nodes":[\n\t\t{"id":"a","type":"text","text":"hi","x":1,"y":2,'
        '"width":3,"height":4}\n\t],\n\t"edges":[]\n}',
      );
    });

    test('a dropped file keeps its name and media type', () {
      final blob = 'blob:sha256:${'c' * 64}';
      final written = CanvasCodec.encode(
        CanvasDocument(
          nodes: [
            CanvasFileNode(
              id: 'v',
              rect: const CanvasRect(0, 0, 480, 270),
              file: blob,
              name: 'demo.mp4',
              mime: 'video/mp4',
            ),
          ],
        ),
      );
      final nodes = (jsonDecode(written) as Map)['nodes'] as List;
      final node = nodes[0] as Map;
      expect(node['type'], 'file');
      expect(node['name'], 'demo.mp4');
      expect(node['mime'], 'video/mp4');
      final read =
          CanvasCodec.parse(written).document.nodes.single as CanvasFileNode;
      expect(read.name, 'demo.mp4');
      expect(read.kind, CanvasMediaKind.video);
      expect(CanvasCodec.encode(CanvasCodec.parse(written).document), written);
    });

    test('what a file is comes from its type, then its name', () {
      CanvasMediaKind kind(String file, {String? name, String? mime}) =>
          CanvasFileNode(
            id: 'f',
            rect: const CanvasRect(0, 0, 10, 10),
            file: file,
            name: name,
            mime: mime,
          ).kind;
      final blob = 'blob:sha256:${'d' * 64}';
      expect(kind(blob, mime: 'application/pdf'), CanvasMediaKind.pdf);
      expect(kind(blob, mime: 'IMAGE/PNG'), CanvasMediaKind.image);
      expect(kind(blob, mime: 'application/zip'), CanvasMediaKind.other);
      // The type wins over a name that says otherwise.
      expect(
        kind(blob, name: 'x.png', mime: 'video/webm'),
        CanvasMediaKind.video,
      );
      expect(kind(blob, name: 'Report.PDF'), CanvasMediaKind.pdf);
      expect(kind('notes/clip.mov'), CanvasMediaKind.video);
      expect(kind('notes/plan.md'), CanvasMediaKind.other);
      // A blob that says nothing is a picture.
      expect(kind(blob), CanvasMediaKind.image);
    });

    test('an embedded page is a link node with one more attribute', () {
      final written = CanvasCodec.encode(
        CanvasDocument(
          nodes: [
            CanvasLinkNode(
              id: 'e',
              rect: const CanvasRect(0, 0, 480, 320),
              url: 'https://example.com/a',
              embed: true,
            ),
            CanvasLinkNode(
              id: 'c',
              rect: const CanvasRect(0, 400, 320, 80),
              url: 'https://example.com/b',
            ),
          ],
        ),
      );
      final nodes = (jsonDecode(written) as Map)['nodes'] as List;
      expect((nodes[0] as Map)['type'], 'link');
      expect((nodes[0] as Map)['embed'], true);
      expect((nodes[1] as Map).containsKey('embed'), isFalse);
      final read = CanvasCodec.parse(written).document.nodes;
      expect((read[0] as CanvasLinkNode).embed, isTrue);
      expect((read[1] as CanvasLinkNode).embed, isFalse);
      // Anything but the literal true is a plain card.
      final odd = CanvasCodec.parse(
        '{"nodes":[{"id":"x","type":"link","url":"https://a.example",'
        '"x":0,"y":0,"width":10,"height":10,"embed":"yes"}],"edges":[]}',
      );
      expect((odd.document.nodes.single as CanvasLinkNode).embed, isFalse);
    });

    test('only an http or https address with a host is a web address', () {
      Uri? web(String url) => CanvasLinkNode(
        id: 'l',
        rect: const CanvasRect(0, 0, 10, 10),
        url: url,
      ).webUri;
      expect(web('https://example.com/x')?.host, 'example.com');
      expect(web(' http://example.com ')?.scheme, 'http');
      for (final url in [
        'javascript:alert(1)',
        'file:///etc/passwd',
        'data:text/html,<b>x</b>',
        'about:blank',
        'https://',
        'example.com',
        '',
      ]) {
        expect(web(url), isNull, reason: url);
      }
    });

    test('the empty body is an empty board', () {
      expect(CanvasCodec.encode(CanvasDocument.empty), CanvasCodec.emptyBody);
      expect(CanvasCodec.parse(CanvasCodec.emptyBody).document.isEmpty, isTrue);
    });
  });
}
