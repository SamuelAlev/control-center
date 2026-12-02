import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart' show ZLibDecoder;
import 'package:control_center/features/documents/presentation/editor/document_canvas_pdf.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('flattens straight alpha over white', () {
    final rgb = flattenRgbaOnWhite(
      Uint8List.fromList([10, 20, 30, 255, 0, 0, 0, 0, 0, 0, 0, 128]),
    );
    expect(rgb, [10, 20, 30, 255, 255, 255, 127, 127, 127]);
  });

  test('writes a one-page PDF whose xref points at every object and whose '
      'image stream inflates back to the pixels', () {
    final rgb = Uint8List.fromList([for (var i = 0; i < 2 * 3 * 3; i++) i]);
    final pdf = buildImagePdf(
      rgb: rgb,
      width: 2,
      height: 3,
      pageWidth: 150,
      pageHeight: 225,
    );
    final text = latin1.decode(pdf);

    expect(text, startsWith('%PDF-1.4\n'));
    expect(text, endsWith('%%EOF\n'));
    expect(text, contains('/MediaBox [0 0 150.00 225.00]'));
    expect(text, contains('/Width 2 /Height 3'));

    final xref = int.parse(
      RegExp(r'startxref\n(\d+)\n').firstMatch(text)!.group(1)!,
    );
    expect(text.substring(xref), startsWith('xref\n0 6\n'));
    final entries = RegExp(
      r'(\d{10}) 00000 n ',
    ).allMatches(text.substring(xref)).toList();
    expect(entries, hasLength(5));
    for (var i = 0; i < entries.length; i++) {
      final offset = int.parse(entries[i].group(1)!);
      expect(text.substring(offset), startsWith('${i + 1} 0 obj\n'));
    }

    final image = RegExp(
      r'/Filter /FlateDecode /Length (\d+) >>\nstream\n',
    ).firstMatch(text)!;
    final length = int.parse(image.group(1)!);
    final stream = pdf.sublist(image.end, image.end + length);
    expect(const ZLibDecoder().decodeBytes(stream), rgb);
    expect(text.substring(image.end + length), startsWith('\nendstream\n'));
  });

  test('scales an oversized page down whole', () {
    final pdf = buildImagePdf(
      rgb: Uint8List(3),
      width: 1,
      height: 1,
      pageWidth: 28800,
      pageHeight: 7200,
    );
    expect(latin1.decode(pdf), contains('/MediaBox [0 0 14400.00 3600.00]'));
  });

  test('refuses pixels that do not match the stated size', () {
    expect(
      () => buildImagePdf(
        rgb: Uint8List(5),
        width: 1,
        height: 1,
        pageWidth: 1,
        pageHeight: 1,
      ),
      throwsArgumentError,
    );
  });
}
