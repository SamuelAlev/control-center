import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_upload_list.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_uploads.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_io.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_upload_transport.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

const _ref =
    'blob:sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';

/// One call of the transport, answered by the test.
class _Call {
  _Call(this.uploadId, this.from, this.onConfirmed, this.hold);

  final String uploadId;
  final int from;
  final void Function(int) onConfirmed;
  final bool Function() hold;
  final answer = Completer<({String ref, String fileId})?>();

  void store() => answer.complete((ref: _ref, fileId: 'file-$uploadId'));
  void fail() => answer.completeError(StateError('connection lost'));

  /// What a transfer in pieces does between two of them.
  void yieldIfHeld() {
    if (hold()) {
      answer.complete(null);
    }
  }
}

void main() {
  late List<_Call> calls;
  late List<String> abandoned;
  late List<String> discarded;
  late CanvasUploads uploads;

  setUp(() {
    calls = [];
    abandoned = [];
    discarded = [];
    CanvasUploads.listAfter = const Duration(milliseconds: 600);
    CanvasUploads.clearAfter = const Duration(seconds: 5);
    uploads = CanvasUploads(
      CanvasUploadTransport(
        piecesFromBytes: 100,
        send:
            (
              bytes, {
              required uploadId,
              required name,
              required mimeType,
              required from,
              required onConfirmed,
              required hold,
            }) {
              final call = _Call(uploadId, from, onConfirmed, hold);
              calls.add(call);
              return call.answer.future;
            },
        abandon: (uploadId, _) async => abandoned.add(uploadId),
        discard: (fileId) async => discarded.add(fileId),
      ),
    );
  });

  Uint8List file(int size) => Uint8List(size);

  test('a file stored at once is never listed', () {
    FakeAsync().run((async) {
      String? ref;
      unawaited(
        uploads.send(file(10), 'a.png', 'image/png').then((r) {
          ref = r;
        }),
      );
      async.flushMicrotasks();
      expect(uploads.listed, isEmpty);
      calls.single.store();
      async.elapse(const Duration(seconds: 1));
      expect(ref, _ref);
      expect(uploads.listed, isEmpty);
    });
  });

  test('a file that takes a while is listed with how far it is, one at a '
      'time, and the list clears a while after the last is stored', () {
    FakeAsync().run((async) {
      final refs = <String?>[];
      unawaited(
        uploads.send(file(400), 'talk.mp4', 'video/mp4').then(refs.add),
      );
      unawaited(
        uploads.send(file(300), 'deck.pdf', 'application/pdf').then(refs.add),
      );
      async.elapse(const Duration(milliseconds: 700));
      expect(calls, hasLength(1), reason: 'one at a time');
      final [first, second] = uploads.listed;
      expect(first.state, CanvasUploadState.sending);
      expect(second.state, CanvasUploadState.waiting);
      expect(uploads.unfinished, 2);

      calls[0].onConfirmed(200);
      expect(first.confirmed, 200);
      calls[0].store();
      async.flushMicrotasks();
      expect(first.state, CanvasUploadState.done);
      expect(refs, [_ref]);
      expect(calls, hasLength(2));
      expect(second.state, CanvasUploadState.sending);

      calls[1].store();
      async.flushMicrotasks();
      expect(uploads.unfinished, 0);
      expect(uploads.listed, hasLength(2));
      async.elapse(const Duration(seconds: 6));
      expect(uploads.listed, isEmpty);
    });
  });

  test('a held upload stops between two pieces, keeps its answer waiting, '
      'and goes on from where it stood', () {
    FakeAsync().run((async) {
      String? ref = 'unset';
      unawaited(
        uploads.send(file(400), 'talk.mp4', 'video/mp4').then((r) {
          ref = r;
        }),
      );
      async.elapse(const Duration(seconds: 1));
      final upload = uploads.listed.single;
      expect(upload.canPause, isTrue);
      calls[0].onConfirmed(100);

      uploads.pause(upload);
      expect(upload.state, CanvasUploadState.paused);
      calls[0].yieldIfHeld();
      async.flushMicrotasks();
      expect(upload.state, CanvasUploadState.paused);
      expect(ref, 'unset');
      expect(calls, hasLength(1));
      expect(abandoned, isEmpty);

      uploads.resume(upload);
      async.flushMicrotasks();
      expect(calls, hasLength(2));
      expect(calls[1].uploadId, calls[0].uploadId);
      expect(calls[1].from, 100);
      calls[1].store();
      async.flushMicrotasks();
      expect(ref, _ref);
    });
  });

  test('a failed upload says so and is tried again from where it stood', () {
    FakeAsync().run((async) {
      String? ref = 'unset';
      unawaited(
        uploads.send(file(400), 'talk.mp4', 'video/mp4').then((r) {
          ref = r;
        }),
      );
      async.flushMicrotasks();
      calls[0]
        ..onConfirmed(300)
        ..fail();
      async.flushMicrotasks();
      // A failure is listed at once, however quick it was.
      final upload = uploads.listed.single;
      expect(upload.state, CanvasUploadState.failed);
      expect(ref, 'unset');

      uploads.resume(upload);
      async.flushMicrotasks();
      expect(calls[1].from, 300);
      calls[1].store();
      async.flushMicrotasks();
      expect(ref, _ref);
    });
  });

  test('a file given up places nothing: what the server holds of it is let '
      'go, and one stored in the meantime is discarded', () {
    FakeAsync().run((async) {
      final refs = <String?>[];
      unawaited(
        uploads.send(file(400), 'talk.mp4', 'video/mp4').then(refs.add),
      );
      unawaited(uploads.send(file(40), 'pic.png', 'image/png').then(refs.add));
      unawaited(
        uploads.send(file(400), 'late.mp4', 'video/mp4').then(refs.add),
      );
      async.elapse(const Duration(seconds: 1));
      final [talk, pic, late] = uploads.listed;

      // One still in line: nothing of it reached the server.
      uploads.cancel(late);
      async.flushMicrotasks();
      expect(refs, [null]);
      expect(abandoned, isEmpty);

      // One on its way, in pieces.
      calls[0].onConfirmed(100);
      uploads.cancel(talk);
      expect(abandoned, isEmpty, reason: 'its piece is still on its way');
      calls[0].yieldIfHeld();
      async.flushMicrotasks();
      expect(refs, [null, null]);
      expect(abandoned, [talk.id]);
      expect(uploads.listed, [pic]);

      // One sent whole cannot be stopped; stored after it was given up, it
      // is nobody's.
      expect(calls, hasLength(2));
      uploads.cancel(pic);
      calls[1].store();
      async.flushMicrotasks();
      expect(refs, [null, null, null]);
      expect(discarded, ['file-${pic.id}']);
      expect(uploads.listed, isEmpty);
    });
  });

  test('closing the board gives up what is not stored', () {
    FakeAsync().run((async) {
      final refs = <String?>[];
      unawaited(
        uploads.send(file(400), 'talk.mp4', 'video/mp4').then(refs.add),
      );
      unawaited(uploads.send(file(400), 'two.mp4', 'video/mp4').then(refs.add));
      async.elapse(const Duration(seconds: 1));
      final first = uploads.listed.first;
      calls[0].onConfirmed(100);
      uploads.dispose();
      async.flushMicrotasks();
      expect(refs, [null, null]);
      // The server is told only once the piece on its way has ended: told
      // before, that piece could begin the upload again there.
      expect(abandoned, isEmpty);
      calls[0].yieldIfHeld();
      async.flushMicrotasks();
      expect(abandoned, [first.id]);
      expect(discarded, isEmpty);
    });
  });

  testWidgets('the list shows each file with what can be done to it', (
    tester,
  ) async {
    CanvasUploads.listAfter = Duration.zero;
    addTearDown(() {
      CanvasUploads.listAfter = const Duration(milliseconds: 600);
      uploads.dispose();
    });
    await tester.pumpWidget(
      testWrap(Center(child: CanvasUploadList(uploads: uploads))),
    );
    expect(find.byType(Text), findsNothing);

    unawaited(uploads.send(file(4 * 1024 * 1024), 'talk.mp4', 'video/mp4'));
    unawaited(uploads.send(file(1024), 'deck.pdf', 'application/pdf'));
    await tester.pump(const Duration(milliseconds: 10));
    calls[0].onConfirmed(1024 * 1024);
    await tester.pump();
    await tester.pump();
    expect(find.text('Uploading 2 files'), findsOneWidget);
    expect(find.text('talk.mp4'), findsOneWidget);
    expect(find.text('1 MB of 4 MB'), findsOneWidget);
    expect(find.text('Waiting'), findsOneWidget);

    await tester.tap(find.byIcon(AppIcons.pause).first);
    calls[0].yieldIfHeld();
    await tester.pump();
    await tester.pump();
    expect(find.text('Paused'), findsOneWidget);
    // The next in line goes meanwhile.
    expect(calls, hasLength(2));

    await tester.tap(find.byIcon(AppIcons.play));
    await tester.pump();
    await tester.pump();
    calls[1].fail();
    await tester.pump();
    await tester.pump();
    expect(find.text('Upload failed'), findsOneWidget);
    await tester.tap(find.byIcon(AppIcons.refreshCw));
    await tester.pump();
    await tester.pump();
    expect(find.text('Upload failed'), findsNothing);

    // The paused one took its turn again when the failed one fell out.
    calls[2].store();
    await tester.pump();
    await tester.pump();
    calls[3].store();
    await tester.pump();
    await tester.pump();
    expect(find.text('2 files uploaded'), findsOneWidget);
    await tester.tap(find.byIcon(AppIcons.x));
    await tester.pump();
    await tester.pump();
    expect(find.byType(Text), findsNothing);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a file that arrives late waits for a drag to end and takes '
      'neither the tool nor the selection', (tester) async {
    final board = CanvasBoard()..size = const Size(800, 600);
    addTearDown(board.dispose);
    CanvasFileNode node(String id) => CanvasFileNode(
      id: id,
      rect: const CanvasRect(10, 10, 100, 80),
      file: _ref,
      name: 'talk.mp4',
      mime: 'video/mp4',
    );

    // Mid-drag: placed only once the drag is over, on top of its result.
    final start = board.document;
    board
      ..begin()
      ..preview(start.putNode(node('dragged')));
    var placed = false;
    unawaited(putCanvasFile(board, node('late')).then((_) => placed = true));
    await tester.pump();
    expect(placed, isFalse);
    expect(board.document.node('late'), isNull);
    board.end();
    await tester.pump();
    expect(placed, isTrue);
    expect(board.document.node('late'), isNotNull);
    expect(board.document.node('dragged'), isNotNull);

    // With the pen in hand it is added and nothing else changes.
    board.switchTool(CanvasToolKind.pen);
    await putCanvasFile(board, node('quiet'));
    expect(board.tool, CanvasToolKind.pen);
    expect(board.selection, isEmpty);

    // With the arrow in hand and nothing picked, it is picked.
    board.switchTool(CanvasToolKind.select);
    await putCanvasFile(board, node('picked'));
    expect(board.selection, {'picked'});
    // And it leaves another selection alone.
    await putCanvasFile(board, node('other'));
    expect(board.selection, {'picked'});
  });
}
