import 'package:control_center/shared/utils/open_url_io.dart'
    if (dart.library.js_interop) 'package:control_center/shared/utils/open_url_web.dart';
import 'package:meta/meta.dart';

/// Stands in for the system handler under test. `test/flutter_test_config.dart`
/// installs one for every test file, so no test can open a real browser on the
/// machine that runs it; a test that cares what was opened installs its own.
@visibleForTesting
bool Function(String url)? debugOpenExternalUrlOverride;

/// Hands [url] to the operating system's default external handler (browser for
/// http/https, mail client for mailto, etc.) and returns whether the system
/// accepted it.
///
/// Routes through a conditional-import seam so the desktop build uses nativeapi's
/// `UrlOpener` (synchronous, system handler) while the web build opens a new
/// browser tab — keeping the `dart:ffi`-laden nativeapi off the web graph.
bool openExternalUrl(String url) =>
    (debugOpenExternalUrlOverride ?? openUrlImpl)(url);
