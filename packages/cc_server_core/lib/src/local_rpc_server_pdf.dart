part of 'local_rpc_server.dart';

/// Renders page [page] (one-based) of the PDF in [file] as a picture no
/// larger than [maxDimension] on its long side, or only counts its pages
/// when [page] is null. Throws when [file] is not a PDF or has no such page.
typedef PdfPageRenderer =
    Future<({int pageCount, List<int>? bytes, String? contentType})> Function({
      required File file,
      required int? page,
      required int maxDimension,
      Future<void>? abandoned,
    });

/// The sizes a page is rendered at. A request is rounded up to one of them,
/// so a viewer cannot make the server render and keep a page at every width
/// there is.
const _pdfPageSizes = [512, 1024, 2048];

extension _PdfPageMethods on LocalRpcServer {
  /// Answers `GET /blob?…&page=N[&px=W]` with page N of a stored PDF as a
  /// picture, and `GET /blob?…&pages=1` with `{"pages": N}`.
  ///
  /// A viewer of a board sees a PDF without downloading it: one page, at the
  /// size it is shown, however large the file is. [_serveBlob] has already
  /// checked the device's signature over this blob and the caller's
  /// membership of its workspace; `page`, `pages` and `px` sit outside the
  /// signature because they only choose a rendering of bytes the caller may
  /// already read whole. [cacheKey] names the blob; a rendered page is kept
  /// in the media cache under it, so one render serves every later viewer.
  Future<void> _servePdfPage(
    HttpRequest request,
    File file,
    String cacheKey,
  ) async {
    final res = request.response;
    final q = request.uri.queryParameters;
    final render = pdfPages;
    if (render == null) {
      await _closeProxy(res, HttpStatus.notFound);
      return;
    }
    final transfer = _resourceTransfers[request];
    if (q['pages'] == '1') {
      try {
        final info = await render(
          file: file,
          page: null,
          maxDimension: _pdfPageSizes.first,
          abandoned: transfer?.cancelled,
        );
        await _serveBufferedMedia(
          res,
          'application/json',
          utf8.encode(jsonEncode({'pages': info.pageCount})),
        );
      } on Object {
        await _closeProxy(res, HttpStatus.notFound);
      }
      return;
    }
    final page = int.tryParse(q['page'] ?? '');
    if (page == null || page < 1 || page > 100000) {
      await _closeProxy(res, HttpStatus.badRequest);
      return;
    }
    final asked = int.tryParse(q['px'] ?? '') ?? 1024;
    final size = _pdfPageSizes.firstWhere(
      (s) => s >= asked,
      orElse: () => _pdfPageSizes.last,
    );

    Future<MediaFetchOutcome> rendered(Future<void>? abandoned) async {
      try {
        final out = await render(
          file: file,
          page: page,
          maxDimension: size,
          abandoned: abandoned,
        );
        final bytes = out.bytes;
        final type = out.contentType;
        if (bytes == null || type == null) {
          return const MediaFetchFailed();
        }
        // The blob behind a hash never changes, so neither does its page.
        return MediaFetchBuffered(
          bytes: bytes,
          contentType: type,
          maxAgeSeconds: 31536000,
        );
      } on Object catch (e) {
        _w('pdf page render failed for $cacheKey page $page: $e');
        return const MediaFetchFailed();
      }
    }

    final cache = _mediaCache;
    if (cache == null) {
      final out = await rendered(transfer?.cancelled);
      if (out is MediaFetchBuffered) {
        await _serveBufferedMedia(res, out.contentType, out.bytes);
      } else {
        await _closeProxy(res, HttpStatus.notFound);
      }
      return;
    }
    final found = await cache.resolve(
      MediaCache.keyFor('$cacheKey#$page', size),
      // One render serves everyone waiting for this page; it stops only
      // when the last of them has gone.
      ({etag, lastModified, required cancellation}) =>
          rendered(cancellation.cancelled),
      cancelled: transfer?.cancelled,
      isCancelled: () => transfer?.isCancelled ?? false,
    );
    switch (found) {
      case MediaCacheHit(:final bodyFile, :final contentType):
        await _serveCachedMediaFile(res, contentType, bodyFile);
      case MediaCacheUncached(:final bytes, :final contentType):
        await _serveBufferedMedia(res, contentType, bytes);
      case MediaCachePassthrough() || MediaCacheFailure():
        // No such page, not a PDF, or a PDF the renderer gave up on.
        await _closeProxy(res, HttpStatus.notFound);
    }
  }
}
