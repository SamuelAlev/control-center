import 'package:control_center/features/documents/presentation/editor/canvas/canvas_embed_view_native.dart'
    if (dart.library.js_interop) 'package:control_center/features/documents/presentation/editor/canvas/canvas_embed_view_web.dart'
    as platform;
import 'package:flutter/widgets.dart';

/// Whether this build can show a web page inside the board at all. Where it
/// cannot, the reader is offered the page in their browser instead.
bool get canvasEmbedSupported => platform.canvasEmbedSupported;

/// Whether [uri] may be shown inside the board: a web address, and never
/// one that is the app itself (a page of the app's own origin, framed with
/// scripts on, could reach into the app around it).
bool canvasEmbedAllowed(Uri uri) =>
    (uri.isScheme('http') || uri.isScheme('https')) &&
    uri.host.isNotEmpty &&
    !platform.canvasEmbedIsOwnOrigin(uri);

/// A web page shown inside the board.
///
/// The page is someone else's: it gets no way into the app, no stored
/// session, no device permission and no way to open windows or leave the
/// web. On the web it is a sandboxed frame; elsewhere a webview with a
/// throwaway data store.
class CanvasEmbedView extends StatelessWidget {
  /// Creates a [CanvasEmbedView] showing [uri], which must pass
  /// [canvasEmbedAllowed].
  const CanvasEmbedView({super.key, required this.uri});

  /// The page.
  final Uri uri;

  @override
  Widget build(BuildContext context) => platform.buildCanvasEmbed(uri);
}
