import 'dart:io' show zlib;
import 'dart:typed_data';

/// [bytes] as a zlib stream.
Future<Uint8List> zlibDeflate(Uint8List bytes) async {
  final out = zlib.encode(bytes);
  return out is Uint8List ? out : Uint8List.fromList(out);
}
