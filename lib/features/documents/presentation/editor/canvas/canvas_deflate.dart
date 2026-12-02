/// zlib (RFC 1950) compression from the platform, for the Canvas PDF export's
/// image stream: `dart:io` natively, the browser's `CompressionStream` on web.
/// The app links no compression package of its own.
library;

export 'canvas_deflate_io.dart'
    if (dart.library.js_interop) 'canvas_deflate_web.dart';
