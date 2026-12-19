import 'dart:async';
import 'dart:io';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_revision_preview.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

const _editorDir = 'lib/features/documents/presentation/editor';

/// The files the web build loads on demand: the Canvas editor, the revision
/// preview and what only they use.
bool _isCanvasCode(String path) =>
    path.startsWith('$_editorDir/canvas/') ||
    path == '$_editorDir/document_canvas_editor.dart' ||
    path == '$_editorDir/document_canvas_io.dart' ||
    path == '$_editorDir/document_canvas_media.dart' ||
    path == '$_editorDir/document_canvas_preview.dart' ||
    path == '$_editorDir/document_canvas_pdf.dart';

/// The two seams allowed to name the Canvas code: the web one defers it, the
/// native one is never part of a web build.
const _seams = {
  '$_editorDir/canvas_library.dart',
  '$_editorDir/canvas_library_io.dart',
};

final _directive = RegExp(
  r'''^\s*(?:import|export)\s+['"]([^'"]+)['"]([^;]*);''',
  multiLine: true,
);

void main() {
  // The web host refuses a file over 25 MiB, and `main.dart.js` crossed that
  // the day the Canvas editor was imported from the document page. The editor
  // is a deferred library on web; one eager import from anywhere else puts it
  // back into the main bundle.
  test('the Canvas editor is reached only through the deferred seam', () {
    final offenders = <String>[];
    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'));
    for (final file in dartFiles) {
      final path = file.path.replaceAll(r'\', '/');
      if (_isCanvasCode(path)) {
        continue;
      }
      for (final m in _directive.allMatches(file.readAsStringSync())) {
        final uri = m.group(1)!;
        final target = uri.startsWith('package:control_center/')
            ? uri.replaceFirst('package:control_center/', 'lib/')
            : uri.startsWith('package:') || uri.startsWith('dart:')
            ? uri
            : File('${file.parent.path}/$uri').absolute.uri
                  .normalizePath()
                  .toFilePath()
                  .replaceFirst('${Directory.current.path}/', '');
        if (!_isCanvasCode(target)) {
          continue;
        }
        final deferred = RegExp(r'\bdeferred\s+as\b').hasMatch(m.group(2)!);
        if (_seams.contains(path) &&
            (deferred || path.endsWith('canvas_library_io.dart'))) {
          continue;
        }
        offenders.add('$path imports $uri');
      }
    }
    expect(
      offenders,
      isEmpty,
      reason:
          'Reach the Canvas editor through CanvasLibraryGate '
          '(document_canvas_loader.dart), never by importing it.',
    );
  });

  test('the web seam defers every Canvas import', () {
    final source = File('$_editorDir/canvas_library.dart').readAsStringSync();
    final canvasImports = _directive
        .allMatches(source)
        .where(
          (m) => _isCanvasCode(
            m.group(1)!.replaceFirst('package:control_center/', 'lib/'),
          ),
        )
        .toList();
    expect(canvasImports, hasLength(2));
    for (final m in canvasImports) {
      expect(m.group(2), contains('deferred as'), reason: m.group(1));
    }
  });

  group('CanvasLibraryGate', () {
    Widget gate(Future<void> Function() load) => testWrap(
      CanvasLibraryGate(
        isLoaded: () => false,
        load: load,
        builder: (context, _, revisionPreview) =>
            revisionPreview(
          workspaceId: 'ws',
          source: '',
          semanticLabel: 'Revision 1',
        ),
      ),
    );

    testWidgets('builds at once when the library is linked in', (tester) async {
      await tester.pumpWidget(
        testWrap(
          CanvasLibraryGate(
            builder: (context, _, revisionPreview) =>
                revisionPreview(
          workspaceId: 'ws',
          source: '',
          semanticLabel: 'Revision 1',
        ),
          ),
        ),
      );
      expect(find.byType(CanvasRevisionPreview), findsOneWidget);
      expect(find.byType(CcSpinner), findsNothing);
    });

    testWidgets('waits behind a spinner, then builds', (tester) async {
      final fetch = Completer<void>();
      await tester.pumpWidget(gate(() => fetch.future));
      expect(find.byType(CcSpinner), findsOneWidget);
      expect(find.byType(CanvasRevisionPreview), findsNothing);

      fetch.complete();
      await tester.pump();
      expect(find.byType(CanvasRevisionPreview), findsOneWidget);
    });

    testWidgets('a failed fetch offers another try', (tester) async {
      var calls = 0;
      await tester.pumpWidget(
        gate(() async {
          calls++;
          if (calls == 1) {
            throw StateError('part file gone');
          }
        }),
      );
      await tester.pump();
      expect(find.byType(CanvasRevisionPreview), findsNothing);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pump();
      await tester.pump();
      expect(calls, 2);
      expect(find.byType(CanvasRevisionPreview), findsOneWidget);
    });
  });
}
