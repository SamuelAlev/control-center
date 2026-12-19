import 'dart:typed_data';

/// How a board's files reach the workspace.
class CanvasUploadTransport {
  /// Creates a [CanvasUploadTransport].
  const CanvasUploadTransport({
    required this.piecesFromBytes,
    required this.send,
    required this.abandon,
    required this.discard,
  });

  /// The size from which [send] goes in pieces, each confirmed by the
  /// server: such an upload reports how far it is and can be held. A smaller
  /// file is one request, done or not.
  final int piecesFromBytes;

  /// Sends the bytes under the name `uploadId`, going on from `from`, and
  /// answers with the stored file; or with null when `hold` asked it to
  /// stop, which keeps what has arrived for a later call. Throws when the
  /// transfer failed.
  final Future<({String ref, String fileId})?> Function(
    Uint8List bytes, {
    required String uploadId,
    required String name,
    required String mimeType,
    required int from,
    required void Function(int confirmed) onConfirmed,
    required bool Function() hold,
  })
  send;

  /// Lets go of what has arrived of an upload on the server.
  final Future<void> Function(String uploadId, String name) abandon;

  /// Lets go of a stored file nobody will use.
  final Future<void> Function(String fileId) discard;
}
