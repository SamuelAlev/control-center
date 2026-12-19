part of 'local_rpc_server.dart';

/// One file on its way to the store in pieces.
class _BlobUpload {
  _BlobUpload(this.member, this.total) : touched = DateTime.now();

  /// The workspace and the member it belongs to.
  final String member;

  /// The size it was announced with, which it must reach exactly.
  final int total;

  final received = BytesBuilder(copy: false);

  /// When a piece last arrived.
  DateTime touched;

  /// Whether a piece is being read now: a second one is told to wait.
  bool busy = false;
}

/// The files that are part-way up (`POST /blob?…&u=<id>`).
///
/// A piece is appended only when it starts where the last one ended, so a
/// client that lost its connection asks where to go on instead of sending
/// everything again, and a client that paused simply sends nothing for a
/// while. What is held is bounded three ways: each upload by the one-blob
/// ceiling, each member by [perMember] uploads, the server by [overall]; an
/// upload nobody added to for [idle] is dropped.
class _BlobUploads {
  /// The largest piece taken.
  static const pieceMax = 4 * 1024 * 1024;

  /// How many uploads one member may have part-way up in one workspace.
  static const perMember = 4;

  /// How many uploads may be part-way up at all.
  static const overall = 16;

  /// How long a paused upload is kept.
  static const idle = Duration(minutes: 30);

  final _open = <String, _BlobUpload>{};

  _BlobUpload? operator [](String key) => _open[key];

  void remove(String key) => _open.remove(key);

  /// Drops what was abandoned, then opens [key] for [member] if there is
  /// room for one more.
  _BlobUpload? open(String key, String member, int total) {
    final now = DateTime.now();
    _open.removeWhere((_, upload) => now.difference(upload.touched) > idle);
    if (_open.length >= overall ||
        _open.values.where((u) => u.member == member).length >= perMember) {
      return null;
    }
    return _open[key] = _BlobUpload(member, total);
  }
}

extension _BlobUploadMethods on LocalRpcServer {
  Future<void> _answerJson(HttpResponse res, int status, Object body) async {
    try {
      res
        ..statusCode = status
        ..headers.contentType = ContentType.json
        ..write(jsonEncode(body));
      await res.close();
    } on Object {
      // Connection already gone.
    }
  }

  /// Reads a request body of at most [max] bytes. Null when it was refused,
  /// which has been answered.
  Future<List<int>?> _readBlobBody(HttpRequest request, int max) async {
    final res = request.response;
    // Bounded BEFORE the body is buffered. The store refuses an over-sized
    // blob too, but that check happens after the bytes are already in
    // memory: this one is what stops an unbounded read.
    if (request.contentLength > max) {
      await _closeProxy(res, HttpStatus.requestEntityTooLarge);
      return null;
    }
    final bytes = BytesBuilder(copy: false);
    try {
      await for (final chunk in request) {
        bytes.add(chunk);
        if (bytes.length > max) {
          await _closeProxy(res, HttpStatus.requestEntityTooLarge);
          return null;
        }
      }
    } on Object catch (e) {
      _w('blob upload read failed: $e');
      await _closeProxy(res, HttpStatus.badRequest);
      return null;
    }
    if (bytes.isEmpty) {
      await _closeProxy(res, HttpStatus.badRequest);
      return null;
    }
    return bytes.takeBytes();
  }

  /// Stores [bytes] as a blob of [workspaceId] and answers with its receipt.
  Future<void> _finishBlob(
    HttpResponse res,
    String workspaceId,
    String userId,
    String name,
    List<int> bytes,
    String mediaType,
  ) async {
    ({String ref, int bytes, String mediaType, String fileId})? stored;
    try {
      stored = await blobPut!(
        workspaceId: workspaceId,
        uploaderUserId: userId,
        name: name,
        bytes: bytes,
        mediaType: mediaType,
      );
    } on Object catch (e) {
      _w('blob upload failed for $workspaceId: $e');
      await _closeProxy(res, HttpStatus.internalServerError);
      return;
    }
    if (stored == null) {
      await _closeProxy(res, HttpStatus.requestEntityTooLarge);
      return;
    }
    await _answerJson(res, HttpStatus.ok, {
      'ref': stored.ref,
      'bytes': stored.bytes,
      'media_type': stored.mediaType,
      'file_id': stored.fileId,
    });
  }

  /// Takes one piece of a file (`POST /blob?…&u=<id>&o=<offset>&n=<size>`),
  /// or lets go of what has arrived of it (`&x=1`).
  ///
  /// [_storeBlob] has checked the device's signature, the caller's
  /// membership, the name and the type, exactly as for a file sent whole;
  /// `u`, `o`, `n` and `x` sit outside the signature because they only say
  /// how the bytes of that one permitted upload arrive. An upload belongs
  /// to the member who began it: its key holds the workspace and the member,
  /// so nobody else's request can add to it, read where it stands or drop
  /// it.
  ///
  /// Answers: `202 {"offset": n}` after a piece, the usual receipt after
  /// the last one, `409 {"offset": n}` for a piece that does not start
  /// where the upload stands (the client goes on from `n`), `429` when the
  /// member has too many uploads part-way up, `204` after `x=1`.
  Future<void> _storeBlobPiece(
    HttpRequest request,
    String workspaceId,
    String userId,
    String name,
    String mediaType,
  ) async {
    final res = request.response;
    final q = request.uri.queryParameters;
    final id = q['u'] ?? '';
    if (!RegExp(r'^[A-Za-z0-9_-]{16,64}$').hasMatch(id)) {
      await _closeProxy(res, HttpStatus.badRequest);
      return;
    }
    final member = '$workspaceId\n$userId';
    final key = '$member\n$id';
    if (q['x'] == '1') {
      _blobUploads.remove(key);
      await _closeProxy(res, HttpStatus.noContent);
      return;
    }
    final offset = int.tryParse(q['o'] ?? '');
    final total = int.tryParse(q['n'] ?? '');
    if (offset == null || total == null || offset < 0 || total < 1) {
      await _closeProxy(res, HttpStatus.badRequest);
      return;
    }
    if (total > LocalRpcServer._maxBlobUploadBytes) {
      await _closeProxy(res, HttpStatus.requestEntityTooLarge);
      return;
    }
    var upload = _blobUploads[key];
    if (upload == null) {
      if (offset != 0) {
        // Dropped, or never begun: the client starts it again.
        await _answerJson(res, HttpStatus.conflict, {'offset': 0});
        return;
      }
      upload = _blobUploads.open(key, member, total);
      if (upload == null) {
        await _closeProxy(res, HttpStatus.tooManyRequests);
        return;
      }
    }
    if (upload.total != total) {
      _blobUploads.remove(key);
      await _closeProxy(res, HttpStatus.badRequest);
      return;
    }
    if (upload.busy || offset != upload.received.length) {
      await _answerJson(res, HttpStatus.conflict, {
        'offset': upload.received.length,
      });
      return;
    }
    upload.busy = true;
    final List<int>? piece;
    try {
      piece = await _readBlobBody(request, _BlobUploads.pieceMax);
    } finally {
      upload.busy = false;
    }
    if (piece == null) {
      // Refused and answered; what had arrived before stays.
      return;
    }
    if (upload.received.length + piece.length > total) {
      _blobUploads.remove(key);
      await _closeProxy(res, HttpStatus.badRequest);
      return;
    }
    upload.received.add(piece);
    upload.touched = DateTime.now();
    if (upload.received.length < total) {
      await _answerJson(res, HttpStatus.accepted, {
        'offset': upload.received.length,
      });
      return;
    }
    _blobUploads.remove(key);
    await _finishBlob(
      res,
      workspaceId,
      userId,
      name,
      upload.received.takeBytes(),
      mediaType,
    );
  }
}
