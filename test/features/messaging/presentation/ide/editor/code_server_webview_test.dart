import 'package:cc_domain/features/ide/domain/code_server_session.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/code_server_webview.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';

/// `flutter test` has no web view platform. This one renders nothing and keeps
/// the creation params so a test can fire the callbacks the native side would.
class _FakeInAppWebViewPlatform extends InAppWebViewPlatform {
  PlatformInAppWebViewWidgetCreationParams? params;

  @override
  PlatformInAppWebViewWidget createPlatformInAppWebViewWidget(
    PlatformInAppWebViewWidgetCreationParams params,
  ) {
    this.params = params;
    return _FakeInAppWebViewWidget(params);
  }
}

class _FakeInAppWebViewWidget extends PlatformInAppWebViewWidget {
  _FakeInAppWebViewWidget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();

  @override
  T controllerFromPlatform<T>(PlatformInAppWebViewController controller) =>
      throw UnimplementedError();

  @override
  void dispose() {}
}

class _FakeController extends PlatformInAppWebViewController {
  _FakeController()
    : super.implementation(
        const PlatformInAppWebViewControllerCreationParams(id: 0),
      );

  final List<String> loadedUrls = [];

  @override
  Future<void> loadUrl({
    required URLRequest urlRequest,
    @Deprecated('Use allowingReadAccessTo instead')
    Uri? iosAllowingReadAccessTo,
    WebUri? allowingReadAccessTo,
  }) async {
    loadedUrls.add(urlRequest.url.toString());
  }
}

const _coverKey = Key('cover');

void main() {
  late _FakeInAppWebViewPlatform platform;
  late _FakeController fakeController;
  late InAppWebViewController controller;

  setUp(() {
    platform = _FakeInAppWebViewPlatform();
    fakeController = _FakeController();
    controller = InAppWebViewController.fromPlatform(platform: fakeController);
    InAppWebViewPlatform.instance = platform;
  });

  Future<void> pumpWebView(
    WidgetTester tester, {
    String url = 'http://127.0.0.1:1/proxy/vscode/sid/',
    bool forceCovered = false,
  }) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: CodeServerWebView(
          url: url,
          cover: const SizedBox(key: _coverKey),
          forceCovered: forceCovered,
        ),
      ),
    );
  }

  void log(String message) => platform.params!.onConsoleMessage!(
    controller,
    ConsoleMessage(message: message),
  );

  void failLoad({required bool mainFrame}) => platform.params!.onReceivedError!(
    controller,
    WebResourceRequest(
      url: WebUri('http://127.0.0.1:1/proxy/vscode/sid/'),
      isForMainFrame: mainFrame,
    ),
    WebResourceError(
      type: WebResourceErrorType.CANNOT_CONNECT_TO_HOST,
      description: 'refused',
    ),
  );

  testWidgets('stays covered until the bridge reports chrome hidden', (
    tester,
  ) async {
    await pumpWebView(tester);
    expect(find.byKey(_coverKey), findsOneWidget);

    log('%c[Extension Host] %cDart activated color: blue color: ');
    await tester.pump();
    expect(find.byKey(_coverKey), findsOneWidget);

    log(
      '%c[Extension Host] %c$codeServerChromeHiddenMarker '
      'color: blue color: ',
    );
    await tester.pump();
    expect(find.byKey(_coverKey), findsNothing);
  });

  testWidgets('the page reporting a clean editor uncovers it', (tester) async {
    await pumpWebView(tester);
    expect(find.byKey(_coverKey), findsOneWidget);

    log(codeServerEditorReadyMarker);
    await tester.pump();
    expect(find.byKey(_coverKey), findsNothing);
  });

  testWidgets('a failed main-frame load uncovers its error page', (
    tester,
  ) async {
    await pumpWebView(tester);

    failLoad(mainFrame: false);
    await tester.pump();
    expect(find.byKey(_coverKey), findsOneWidget);

    failLoad(mainFrame: true);
    await tester.pump();
    expect(find.byKey(_coverKey), findsNothing);
  });

  testWidgets('uncovers after the timeout when no marker arrives', (
    tester,
  ) async {
    await pumpWebView(tester);

    await tester.pump(const Duration(seconds: 9));
    expect(find.byKey(_coverKey), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(_coverKey), findsNothing);
  });

  testWidgets('changing url navigates in-place and re-covers until ready', (
    tester,
  ) async {
    await pumpWebView(tester);
    platform.params!.onWebViewCreated!(controller);
    log(codeServerEditorReadyMarker);
    await tester.pump();
    expect(find.byKey(_coverKey), findsNothing);

    await pumpWebView(
      tester,
      url: 'http://127.0.0.1:1/proxy/vscode/sid/?folder=%2Fw2',
    );
    expect(find.byKey(_coverKey), findsOneWidget);
    expect(fakeController.loadedUrls, [
      'http://127.0.0.1:1/proxy/vscode/sid/?folder=%2Fw2',
    ]);

    log(codeServerEditorReadyMarker);
    await tester.pump();
    expect(find.byKey(_coverKey), findsNothing);
  });

  testWidgets('forceCovered keeps the cover visible even after ready', (
    tester,
  ) async {
    await pumpWebView(tester);
    log(codeServerEditorReadyMarker);
    await tester.pump();
    expect(find.byKey(_coverKey), findsNothing);

    await pumpWebView(tester, forceCovered: true);
    expect(find.byKey(_coverKey), findsOneWidget);
  });
}
