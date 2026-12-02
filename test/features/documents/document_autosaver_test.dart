import 'dart:async';

import 'package:control_center/features/documents/presentation/editor/document_autosaver.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

class _Conflict implements Exception {}

/// An editor and a server the test drives by hand.
class _Rig {
  _Rig({String content = 'a', String? revision = 'r1', String? baseline})
    : text = baseline ?? content {
    saver = DocumentAutosaver(
      content: content,
      revisionId: revision,
      baseline: baseline,
      read: () => text,
      save: _save,
      isConflict: (e) => e is _Conflict,
    );
  }

  late final DocumentAutosaver saver;
  String text;
  final calls = <(String, String?, bool)>[];
  final _pending = <Completer<String?>>[];
  int _minted = 1;

  Future<String?> _save(
    String content,
    String? base, {
    required bool newRevision,
  }) {
    calls.add((content, base, newRevision));
    final c = Completer<String?>();
    _pending.add(c);
    return c.future;
  }

  void type(String next) {
    text = next;
    saver.edited();
  }

  /// The oldest save in flight succeeds; the server mints the next revision.
  String land() {
    final revision = 'r${++_minted}';
    _pending.removeAt(0).complete(revision);
    return revision;
  }

  void fail(Object error) => _pending.removeAt(0).completeError(error);
}

void main() {
  test('saves run one at a time, each on the revision the last returned', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('ab');
      async.elapse(const Duration(milliseconds: 650));
      expect(rig.calls, [('ab', 'r1', false)]);
      expect(rig.saver.status, DocumentSaveStatus.saving);

      // Typed on while the first save is out: no second save overlaps it.
      rig.type('abc');
      async.elapse(const Duration(seconds: 2));
      expect(rig.calls, hasLength(1));

      rig.land();
      async.flushMicrotasks();
      expect(rig.calls.last, ('abc', 'r2', false));
      rig.land();
      async.flushMicrotasks();
      expect(rig.saver.status, DocumentSaveStatus.saved);
      expect(rig.saver.revisionId, 'r3');
    });
  });

  test('an undo back to the saved text is not unsaved work', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('ab');
      rig.type('a');
      expect(rig.saver.status, DocumentSaveStatus.saved);
      async.elapse(const Duration(seconds: 2));
      expect(rig.calls, isEmpty);
    });
  });

  test('frames: own echoes and renames are ignored, a clean editor takes '
      'someone else\'s body, a dirty one keeps its text', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('ab');
      async.elapse(const Duration(milliseconds: 650));
      final first = rig.land();
      async.flushMicrotasks();
      rig.type('abc');
      async.elapse(const Duration(milliseconds: 650));
      rig.land();
      async.flushMicrotasks();

      // The frame of the first save arrives late: not someone else's edit.
      expect(rig.saver.offerRemote('ab', first), isFalse);
      expect(rig.saver.revisionId, 'r3');

      // A rename: same body under a new revision id. Nothing to show, and
      // the next save is based on it.
      expect(rig.saver.offerRemote('abc', 'r-renamed'), isFalse);
      expect(rig.saver.revisionId, 'r-renamed');

      // Someone else's body while clean: shown.
      expect(rig.saver.offerRemote('theirs', 'r-theirs'), isTrue);
      rig.text = 'theirs';
      expect(rig.saver.status, DocumentSaveStatus.saved);

      // And while dirty: refused, the text stays.
      rig.type('theirs + mine');
      expect(rig.saver.offerRemote('theirs again', 'r-theirs-2'), isFalse);
      expect(rig.text, 'theirs + mine');
      async.elapse(const Duration(milliseconds: 650));
      expect(rig.calls.last, ('theirs + mine', 'r-theirs', false));
    });
  });

  test('a conflict holds every save until a side is picked', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('mine');
      async.elapse(const Duration(milliseconds: 650));
      rig.fail(_Conflict());
      async.flushMicrotasks();
      expect(rig.saver.status, DocumentSaveStatus.conflict);

      rig.type('mine, more');
      async.elapse(const Duration(minutes: 1));
      expect(rig.calls, hasLength(1));

      unawaited(rig.saver.keepMine());
      async.flushMicrotasks();
      // Over whatever the head is, and as a history entry of its own.
      expect(rig.calls.last, ('mine, more', null, true));
      rig.land();
      async.flushMicrotasks();
      expect(rig.saver.status, DocumentSaveStatus.saved);
    });
  });

  test('adopting the server\'s version drops the edits', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('mine');
      async.elapse(const Duration(milliseconds: 650));
      rig.fail(_Conflict());
      async.flushMicrotasks();

      rig.saver.adoptRemote('theirs', 'r9');
      rig.text = 'theirs';
      expect(rig.saver.status, DocumentSaveStatus.saved);
      async.elapse(const Duration(minutes: 1));
      expect(rig.calls, hasLength(1));
      rig.type('theirs!');
      async.elapse(const Duration(milliseconds: 650));
      expect(rig.calls.last, ('theirs!', 'r9', false));
    });
  });

  test('a failed save is retried, then waits for the next edit', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('ab');
      async.elapse(const Duration(milliseconds: 650));
      rig.fail(StateError('offline'));
      async.flushMicrotasks();
      expect(rig.saver.status, DocumentSaveStatus.failed);

      async.elapse(const Duration(seconds: 3));
      expect(rig.calls, hasLength(2));
      rig.land();
      async.flushMicrotasks();
      expect(rig.saver.status, DocumentSaveStatus.saved);
    });
  });

  test('close saves the last text after the save in flight, on its revision',
      () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('ab');
      async.elapse(const Duration(milliseconds: 650));
      rig.type('abc');
      var closed = false;
      unawaited(rig.saver.close().then((_) => closed = true));
      // The editor is gone; what it held at close is what is saved.
      rig.text = 'changed after close';
      async.flushMicrotasks();
      expect(rig.calls, hasLength(1));
      rig.land();
      async.flushMicrotasks();
      expect(rig.calls.last, ('abc', 'r2', false));
      rig.land();
      async.flushMicrotasks();
      expect(closed, isTrue);
    });
  });

  test('close with nothing unsaved sends nothing; a viewer never saves', () {
    fakeAsync((async) {
      final clean = _Rig();
      unawaited(clean.saver.close());
      async.flushMicrotasks();
      expect(clean.calls, isEmpty);

      final viewer = _Rig()..saver.editable = false;
      viewer.type('typed by a viewer');
      async.elapse(const Duration(seconds: 2));
      unawaited(viewer.saver.close());
      async.flushMicrotasks();
      expect(viewer.calls, isEmpty);
    });
  });

  test('a conflict met while closing is saved as a revision, not lost', () {
    fakeAsync((async) {
      final rig = _Rig();
      rig.type('mine');
      unawaited(rig.saver.close());
      async.flushMicrotasks();
      expect(rig.calls.last, ('mine', 'r1', false));
      rig.fail(_Conflict());
      async.flushMicrotasks();
      expect(rig.calls.last, ('mine', null, true));
    });
  });

  test('opening is not editing when the editor rewrites what it loads', () {
    fakeAsync((async) {
      // A canvas serializes the body it loaded differently.
      final rig = _Rig(content: 'raw', baseline: 'canonical');
      rig.saver.edited();
      async.elapse(const Duration(seconds: 2));
      expect(rig.saver.status, DocumentSaveStatus.saved);
      expect(rig.calls, isEmpty);
    });
  });
}
