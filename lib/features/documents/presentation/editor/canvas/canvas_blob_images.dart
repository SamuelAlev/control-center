import 'package:control_center/core/media/pdf_page_count.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_images.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';

final _blobRef = RegExp(r'^blob:sha256:[0-9a-f]{64}$');

/// Whether [file] is a workspace blob reference: the only value of a file
/// node a board ever fetches. A board is untrusted input, and a path or an
/// address written into a file node is never followed.
bool isCanvasBlobRef(String file) => _blobRef.hasMatch(file);

/// The resolver a board's pictures are fetched through: [workspaceId]'s own
/// blobs over the connection at [context], and nothing else.
String? Function(String file) canvasBlobUrls(
  BuildContext context,
  String workspaceId,
) {
  final config = MediaProxyScope.configOf(context);
  return (file) {
    if (config == null || !isCanvasBlobRef(file)) {
      return null;
    }
    final url = config.blobUrl(workspaceId: workspaceId, ref: file);
    return url.isEmpty ? null : url;
  };
}

/// The resolver of an open board: workspace blobs as [canvasBlobUrls], and
/// an http(s) address through the server's media proxy, which fetches it
/// under the server's rules for member-chosen addresses, so this device
/// never calls the address itself. With [maxWidth] the proxy also scales a
/// picture down to that many pixels before sending it.
String? Function(String file) canvasMediaUrls(
  BuildContext context,
  String workspaceId, {
  int? maxWidth,
}) {
  final config = MediaProxyScope.configOf(context);
  final blobs = canvasBlobUrls(context, workspaceId);
  return (file) {
    if (isCanvasBlobRef(file)) {
      return blobs(file);
    }
    final uri = Uri.tryParse(file);
    if (config == null ||
        uri == null ||
        uri.host.isEmpty ||
        !(uri.isScheme('http') || uri.isScheme('https'))) {
      return null;
    }
    final url = config.resolve(file, maxWidth: maxWidth);
    // Unchanged means the proxy did not take it: never fetch it direct.
    return url.isEmpty || url == file ? null : url;
  };
}

/// Points [images] of an open board at [workspaceId]'s blobs and the media
/// proxy.
void bindCanvasMedia(
  BuildContext context,
  String workspaceId,
  CanvasImages images,
) {
  final blobs = canvasBlobUrls(context, workspaceId);
  images
    ..urlOf = canvasMediaUrls(
      context,
      workspaceId,
      maxWidth: CanvasImages.maxDecodedWidth,
    )
    ..fileUrlOf = canvasMediaUrls(context, workspaceId)
    ..pageUrlOf = canvasPdfPageUrls(context, workspaceId)
    ..pageCountOf = (file) async {
      final url = blobs(file);
      return url == null ? null : fetchPdfPageCount(_with(url, {'pages': '1'}));
    };
}

/// The resolver of a PDF's pages as pictures: a workspace blob the server
/// renders one page of, so a board never downloads the PDF to show it.
/// Only a blob has pages here: the server renders what it holds.
String? Function(String file, int page, int px) canvasPdfPageUrls(
  BuildContext context,
  String workspaceId,
) {
  final blobs = canvasBlobUrls(context, workspaceId);
  return (file, page, px) {
    final url = blobs(file);
    return url == null
        ? null
        : _with(url, {'page': '$page', 'px': '$px'}).toString();
  };
}

Uri _with(String url, Map<String, String> more) {
  final uri = Uri.parse(url);
  return uri.replace(queryParameters: {...uri.queryParameters, ...more});
}
