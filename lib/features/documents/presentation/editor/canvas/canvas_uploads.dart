import 'dart:async';
import 'dart:math';

import 'package:control_center/features/documents/presentation/editor/document_canvas_upload_transport.dart';
import 'package:flutter/foundation.dart';

/// Where one upload stands.
enum CanvasUploadState {
  /// In line behind another.
  waiting,

  /// On its way.
  sending,

  /// Held by its owner; it goes on from where it stood.
  paused,

  /// The transfer failed; it can be tried again from where it stood.
  failed,

  /// Stored.
  done,
}

/// One file on its way from a board to the workspace.
class CanvasUpload {
  CanvasUpload._(this.id, this.name, this.mimeType, this._bytes, this.inPieces)
    : total = _bytes!.length;

  /// The name the server knows the upload by.
  final String id;

  /// The file's name.
  final String name;

  /// The file's media type.
  final String mimeType;

  /// The file's size.
  final int total;

  /// Whether it goes in pieces: its progress is known and it can be held
  /// part-way.
  final bool inPieces;

  /// Kept until the file is stored or given up, so a retry has them.
  Uint8List? _bytes;

  /// Where it stands.
  CanvasUploadState get state => _state;
  CanvasUploadState _state = CanvasUploadState.waiting;

  /// The bytes the server has confirmed.
  int get confirmed => _confirmed;
  int _confirmed = 0;

  /// Whether it has been at it long enough to be listed. A file that is
  /// stored at once is never shown.
  bool get listed => _listed;
  bool _listed = false;

  /// Whether it can be held now: part-way when it goes in pieces, and
  /// before it starts in any case.
  bool get canPause =>
      _state == CanvasUploadState.waiting ||
      (_state == CanvasUploadState.sending && inPieces);

  final _result = Completer<String?>();
  bool _given = false;
  Timer? _timer;
}

/// The files a board is sending to the workspace: one at a time, each of
/// which its owner can hold, take up again, try again or give up.
///
/// This is the editor's, never the document's. A file that is not stored is
/// no part of the board: nothing of it is saved, undone or seen by another
/// member. [send] answers once the file is stored, and only then is its node
/// placed.
class CanvasUploads extends ChangeNotifier {
  /// Creates a [CanvasUploads] sending through [transport].
  CanvasUploads(this.transport);

  /// How files reach the workspace.
  final CanvasUploadTransport transport;

  /// How long an upload runs before it is listed.
  static Duration listAfter = const Duration(milliseconds: 600);

  /// How long a finished list stays up.
  static Duration clearAfter = const Duration(seconds: 5);

  final _all = <CanvasUpload>[];
  final _random = Random.secure();
  CanvasUpload? _active;
  Timer? _clear;
  bool _disposed = false;

  /// The uploads worth showing, oldest first.
  List<CanvasUpload> get listed => [
    for (final upload in _all)
      if (upload.listed) upload,
  ];

  /// How many listed uploads are not stored yet.
  int get unfinished =>
      listed.where((u) => u.state != CanvasUploadState.done).length;

  /// Sends a file and answers with its blob reference once it is stored, or
  /// with null when its owner gave it up. A paused or failed upload keeps
  /// the answer waiting.
  Future<String?> send(Uint8List bytes, String name, String mimeType) {
    final id = [
      for (var i = 0; i < 16; i++)
        _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    final upload = CanvasUpload._(
      id,
      name,
      mimeType,
      bytes,
      bytes.length >= transport.piecesFromBytes,
    );
    if (_disposed) {
      return Future.value();
    }
    _all.add(upload);
    upload._timer = Timer(listAfter, () {
      if (upload.state != CanvasUploadState.done && !upload._given) {
        upload._listed = true;
        _clear?.cancel();
        notifyListeners();
      }
    });
    _pump();
    return upload._result.future;
  }

  /// Holds [upload]: at once when it waits, after the piece on its way when
  /// it is being sent.
  void pause(CanvasUpload upload) {
    if (!upload.canPause) {
      return;
    }
    upload._state = CanvasUploadState.paused;
    notifyListeners();
  }

  /// Takes a paused or failed [upload] up again, from where it stood.
  void resume(CanvasUpload upload) {
    if (upload.state != CanvasUploadState.paused &&
        upload.state != CanvasUploadState.failed) {
      return;
    }
    upload._state = upload == _active
        ? CanvasUploadState.sending
        : CanvasUploadState.waiting;
    notifyListeners();
    _pump();
  }

  /// Gives [upload] up: nothing is placed, and what the server holds of it
  /// is let go.
  void cancel(CanvasUpload upload) {
    if (upload._given || upload.state == CanvasUploadState.done) {
      return;
    }
    _give(upload, null);
    _all.remove(upload);
    _letGo(upload);
    _settle();
    notifyListeners();
  }

  /// Takes the stored uploads off the list.
  void clearDone() {
    _all.removeWhere((u) => u.state == CanvasUploadState.done);
    notifyListeners();
  }

  /// Tells the server to drop what it holds of [upload]. One whose request
  /// is on its way is let go of when that request has ended ([_pump]): a
  /// piece that reached the server after it was told would begin the upload
  /// again there, and it would sit until it is dropped for idling.
  void _letGo(CanvasUpload upload) {
    if (upload.inPieces && upload.confirmed > 0 && upload != _active) {
      unawaited(transport.abandon(upload.id, upload.name));
    }
  }

  void _give(CanvasUpload upload, String? ref) {
    upload
      .._given = true
      .._bytes = null
      .._timer?.cancel();
    if (!upload._result.isCompleted) {
      upload._result.complete(ref);
    }
  }

  /// Clears the list a while after its last upload is stored.
  void _settle() {
    _clear?.cancel();
    if (_all.isNotEmpty &&
        _all.every((u) => u.state == CanvasUploadState.done)) {
      _clear = Timer(clearAfter, clearDone);
    }
  }

  Future<void> _pump() async {
    if (_active != null || _disposed) {
      return;
    }
    final upload = _all
        .where((u) => u.state == CanvasUploadState.waiting)
        .firstOrNull;
    final bytes = upload?._bytes;
    if (upload == null || bytes == null) {
      return;
    }
    _active = upload;
    upload._state = CanvasUploadState.sending;
    notifyListeners();
    ({String ref, String fileId})? stored;
    var failed = false;
    try {
      stored = await transport.send(
        bytes,
        uploadId: upload.id,
        name: upload.name,
        mimeType: upload.mimeType,
        from: upload.confirmed,
        onConfirmed: (confirmed) {
          if (!upload._given && !_disposed) {
            upload._confirmed = confirmed;
            notifyListeners();
          }
        },
        hold: () => upload._given || upload.state == CanvasUploadState.paused,
      );
    } on Object {
      failed = true;
    }
    _active = null;
    if (upload._given || _disposed) {
      // Given up while its last request was on its way: a file stored by
      // then is nobody's.
      if (stored != null) {
        unawaited(transport.discard(stored.fileId));
      } else if (upload.inPieces) {
        unawaited(transport.abandon(upload.id, upload.name));
      }
    } else if (stored != null) {
      upload
        .._state = CanvasUploadState.done
        .._confirmed = upload.total;
      _give(upload, stored.ref);
      if (!upload.listed) {
        _all.remove(upload);
      }
      _settle();
    } else if (failed) {
      upload._state = CanvasUploadState.failed;
      // A failure is always worth showing.
      upload._listed = true;
    } else if (upload.state == CanvasUploadState.sending) {
      // Held and taken up again before the transfer noticed.
      upload._state = CanvasUploadState.waiting;
    }
    if (_disposed) {
      return;
    }
    notifyListeners();
    unawaited(_pump());
  }

  /// Gives up everything that is not stored: the board is gone, and a file
  /// has nowhere to be placed.
  @override
  void dispose() {
    _disposed = true;
    _clear?.cancel();
    for (final upload in _all) {
      if (upload.state == CanvasUploadState.done) {
        continue;
      }
      _letGo(upload);
      _give(upload, null);
    }
    _all.clear();
    super.dispose();
  }
}
