import 'package:cc_domain/features/documents/domain/canvas/canvas_address.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

/// Whether a webview exists on this platform.
bool get canvasEmbedSupported =>
    defaultTargetPlatform == TargetPlatform.macOS ||
    defaultTargetPlatform == TargetPlatform.windows ||
    defaultTargetPlatform == TargetPlatform.iOS ||
    defaultTargetPlatform == TargetPlatform.android;

/// A native app has no origin a page could share.
bool canvasEmbedIsOwnOrigin(Uri uri) => false;

/// Whether a page that started at [from] may go to [to]: a web address,
/// and never from the open web to this device or its network (a page its
/// viewer chose to open there may stay there).
bool canvasEmbedMayNavigate(Uri from, Uri? to) =>
    to != null &&
    (to.isScheme('http') || to.isScheme('https')) &&
    (canvasIsLocalAddress(from) || !canvasIsLocalAddress(to));

InAppWebViewSettings _settings() => InAppWebViewSettings(
  // Nothing the page stores outlives the view, and it sees no session
  // from any other webview of the app.
  incognito: true,
  javaScriptEnabled: true,
  javaScriptCanOpenWindowsAutomatically: false,
  supportMultipleWindows: false,
  useShouldOverrideUrlLoading: true,
  allowFileAccess: false,
  allowContentAccess: false,
  allowFileAccessFromFileURLs: false,
  allowUniversalAccessFromFileURLs: false,
  allowsInlineMediaPlayback: true,
  mediaPlaybackRequiresUserGesture: true,
  isInspectable: false,
);

// The page stays on the web: no file, app or custom scheme, and no way
// from a public page to a local one.
Future<NavigationActionPolicy> Function(
  InAppWebViewController,
  NavigationAction,
)
_stayOnTheWeb(Uri uri) =>
    (_, action) async => canvasEmbedMayNavigate(uri, action.request.url)
    ? NavigationActionPolicy.ALLOW
    : NavigationActionPolicy.CANCEL;

// No camera, microphone, location or anything else the device guards.
Future<PermissionResponse> _noPermission(
  InAppWebViewController _,
  PermissionRequest request,
) async => PermissionResponse(
  resources: request.resources,
  action: PermissionResponseAction.DENY,
);

Future<GeolocationPermissionShowPromptResponse> _noLocation(
  InAppWebViewController _,
  String origin,
) async => GeolocationPermissionShowPromptResponse(
  origin: origin,
  allow: false,
  retain: false,
);

// No new windows.
Future<bool> _noWindow(InAppWebViewController _, CreateWindowAction _) async =>
    false;

/// Builds the page at [uri].
///
/// Whether the page or the board has the pointer is not decided here. On
/// macOS a webview is a native view under the app's own drawing, and the
/// mouse reaches it only where the app draws nothing over it; the board
/// lays a shield over a page that is not in use and keeps its own drawing
/// off one that is (`CanvasLiveNodeView`).
Widget buildCanvasEmbed(Uri uri) => InAppWebView(
  initialUrlRequest: URLRequest(url: WebUri.uri(uri)),
  initialSettings: _settings(),
  shouldOverrideUrlLoading: _stayOnTheWeb(uri),
  onPermissionRequest: _noPermission,
  onGeolocationPermissionsShowPrompt: _noLocation,
  onCreateWindow: _noWindow,
);
