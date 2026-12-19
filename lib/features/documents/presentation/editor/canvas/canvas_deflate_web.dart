import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// [bytes] as a zlib stream. `deflate` is the Compression Streams name for
/// the zlib format, which is what a PDF `/FlateDecode` stream holds.
Future<Uint8List> zlibDeflate(Uint8List bytes) async {
  final compressed = web.Blob(<web.BlobPart>[bytes.toJS].toJS)
      .stream()
      .pipeThrough(
        web.CompressionStream('deflate') as web.ReadableWritablePair,
      );
  final buffer = await web.Response(compressed).arrayBuffer().toDart;
  return buffer.toDart.asUint8List();
}
