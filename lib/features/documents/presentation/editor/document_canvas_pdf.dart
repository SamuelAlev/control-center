import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:control_center/features/documents/presentation/editor/canvas/canvas_deflate.dart';
import 'package:flutter/foundation.dart' show compute;

/// CSS pixels to PDF points (96 → 72 per inch).
const double _pointsPerPixel = 0.75;

/// The longest page side a PDF reader has to accept, in points.
const double _maxPageSide = 14400;

/// One page showing the board picture [png], which was rendered at [scale]
/// device pixels per board pixel. The page takes the drawing's own size, so
/// nothing is cropped and nothing is padded.
Future<Uint8List> canvasPngToPdf(Uint8List png, {required double scale}) async {
  final codec = await ui.instantiateImageCodec(png);
  final frame = await codec.getNextFrame();
  final image = frame.image;
  final width = image.width;
  final height = image.height;
  final rgba = await image.toByteData(
    format: ui.ImageByteFormat.rawStraightRgba,
  );
  image.dispose();
  codec.dispose();
  if (rgba == null) {
    throw StateError('The board picture could not be read back.');
  }
  return compute(
    _buildPdf,
    _PdfJob(
      rgba: rgba.buffer.asUint8List(rgba.offsetInBytes, rgba.lengthInBytes),
      width: width,
      height: height,
      scale: scale,
    ),
  );
}

class _PdfJob {
  const _PdfJob({
    required this.rgba,
    required this.width,
    required this.height,
    required this.scale,
  });

  final Uint8List rgba;
  final int width;
  final int height;
  final double scale;
}

Future<Uint8List> _buildPdf(_PdfJob job) => buildImagePdf(
  rgb: flattenRgbaOnWhite(job.rgba),
  width: job.width,
  height: job.height,
  pageWidth: job.width / job.scale * _pointsPerPixel,
  pageHeight: job.height / job.scale * _pointsPerPixel,
);

/// Straight-alpha RGBA to RGB over white: a PDF image has no alpha of its
/// own, and paper is white.
Uint8List flattenRgbaOnWhite(Uint8List rgba) {
  final pixels = rgba.length ~/ 4;
  final rgb = Uint8List(pixels * 3);
  for (var i = 0, o = 0; i < pixels * 4; i += 4, o += 3) {
    final alpha = rgba[i + 3];
    if (alpha == 255) {
      rgb[o] = rgba[i];
      rgb[o + 1] = rgba[i + 1];
      rgb[o + 2] = rgba[i + 2];
    } else {
      final rest = 255 * (255 - alpha);
      rgb[o] = (rgba[i] * alpha + rest) ~/ 255;
      rgb[o + 1] = (rgba[i + 1] * alpha + rest) ~/ 255;
      rgb[o + 2] = (rgba[i + 2] * alpha + rest) ~/ 255;
    }
  }
  return rgb;
}

/// A one-page PDF 1.4 file whose page is filled by a [width]×[height] 8-bit
/// RGB picture. A page longer than a reader accepts is scaled down whole.
Future<Uint8List> buildImagePdf({
  required Uint8List rgb,
  required int width,
  required int height,
  required double pageWidth,
  required double pageHeight,
}) async {
  if (rgb.length != width * height * 3) {
    throw ArgumentError.value(rgb.length, 'rgb', 'is not width × height × 3');
  }
  final longest = pageWidth > pageHeight ? pageWidth : pageHeight;
  final fit = longest > _maxPageSide ? _maxPageSide / longest : 1.0;
  final w = (pageWidth * fit).toStringAsFixed(2);
  final h = (pageHeight * fit).toStringAsFixed(2);

  final pixels = await zlibDeflate(rgb);
  final content = ascii.encode('q $w 0 0 $h 0 0 cm /Im0 Do Q');

  final out = BytesBuilder(copy: false);
  final offsets = <int>[];
  void text(String value) => out.add(ascii.encode(value));
  void object(String dictionary, [List<int>? stream]) {
    offsets.add(out.length);
    text('${offsets.length} 0 obj\n$dictionary\n');
    if (stream != null) {
      text('stream\n');
      out.add(stream);
      text('\nendstream\n');
    }
    text('endobj\n');
  }

  text('%PDF-1.4\n');
  // A comment of high bytes marks the file as binary for transfer tools.
  out.add(const [0x25, 0xE2, 0xE3, 0xCF, 0xD3, 0x0A]);
  object('<< /Type /Catalog /Pages 2 0 R >>');
  object('<< /Type /Pages /Kids [3 0 R] /Count 1 >>');
  object(
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 $w $h] '
    '/Resources << /XObject << /Im0 4 0 R >> >> /Contents 5 0 R >>',
  );
  object(
    '<< /Type /XObject /Subtype /Image /Width $width /Height $height '
    '/ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /FlateDecode '
    '/Length ${pixels.length} >>',
    pixels,
  );
  object('<< /Length ${content.length} >>', content);

  final xref = out.length;
  text('xref\n0 ${offsets.length + 1}\n0000000000 65535 f \n');
  for (final offset in offsets) {
    text('${offset.toString().padLeft(10, '0')} 00000 n \n');
  }
  text(
    'trailer\n<< /Size ${offsets.length + 1} /Root 1 0 R >>\n'
    'startxref\n$xref\n%%EOF\n',
  );
  return out.takeBytes();
}
