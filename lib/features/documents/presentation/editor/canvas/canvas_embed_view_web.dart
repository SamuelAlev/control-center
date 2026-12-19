import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

/// A browser can always frame a page (the page may still refuse).
bool get canvasEmbedSupported => true;

/// Whether [uri] is the app's own origin.
bool canvasEmbedIsOwnOrigin(Uri uri) => uri.origin == Uri.base.origin;

/// Builds the frame for [uri].
Widget buildCanvasEmbed(Uri uri) => _EmbedFrame(uri: uri);

class _EmbedFrame extends StatefulWidget {
  const _EmbedFrame({required this.uri});

  final Uri uri;

  @override
  State<_EmbedFrame> createState() => _EmbedFrameState();
}

class _EmbedFrameState extends State<_EmbedFrame> {
  // One frame and one registered view per instance.
  static int _seq = 0;
  late final String _viewType = 'cc-canvas-embed-${_seq++}';

  /// Set when the page this app was served with forbids framing the
  /// address (its Content-Security-Policy `frame-src`): the frame would
  /// stay blank, so the page is offered in the browser instead.
  bool _refused = false;
  late final JSFunction _onViolation = ((web.Event event) {
    final violation = event as web.SecurityPolicyViolationEvent;
    final blocked = Uri.tryParse(violation.blockedURI);
    if (mounted &&
        violation.effectiveDirective == 'frame-src' &&
        blocked != null &&
        blocked.host == widget.uri.host) {
      setState(() => _refused = true);
    }
  }).toJS;

  @override
  void initState() {
    super.initState();
    web.document.addEventListener('securitypolicyviolation', _onViolation);
    final frame = web.document.createElement('iframe') as web.HTMLIFrameElement
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      // Scripts and the page's own storage, so ordinary pages work; no
      // top-level navigation, no downloads, no pointer lock, no modals. A
      // window the page opens is an ordinary tab with no handle back here.
      ..setAttribute(
        'sandbox',
        'allow-scripts allow-same-origin allow-forms allow-popups '
            'allow-popups-to-escape-sandbox allow-presentation',
      )
      // No device feature is delegated to the page.
      ..setAttribute('allow', 'fullscreen')
      ..setAttribute('referrerpolicy', 'no-referrer')
      ..setAttribute('loading', 'eager')
      ..src = widget.uri.toString();
    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int _) => frame,
    );
  }

  @override
  void dispose() {
    web.document.removeEventListener('securitypolicyviolation', _onViolation);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _refused
      ? Center(
          child: CcButton(
            variant: CcButtonVariant.secondary,
            onPressed: () => openExternalUrl(widget.uri.toString()),
            child: Text(AppLocalizations.of(context).openInBrowser),
          ),
        )
      : HtmlElementView(viewType: _viewType);
}
