import 'dart:async';
import 'dart:io';

import 'package:cc_ui/cc_ui.dart' show CcFonts, FocusModality;
import 'package:control_center/core/storage/app_support_path_provider.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:flutter_test/flutter_test.dart'
    show TestWidgetsFlutterBinding, setUp;

/// Runs once before any test file: temp dir for [AppSupportPathProvider], no
/// script-companion FontLoads (see [CcFonts.loadScriptFonts]), and no real
/// system URL handler (see [debugOpenExternalUrlOverride]).
/// Do NOT call [TestWidgetsFlutterBinding.ensureInitialized] here — hangs the
/// suite. Prefer `flutter test --timeout 30s`.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Create a fake app-support directory in the system temp folder so
  // AppSupportPathProvider can resolve without hitting real user paths.
  final tempDir = Directory.systemTemp.createTempSync('control_center_test_');
  final appSupportDir = Directory('${tempDir.path}/app_support');
  if (!appSupportDir.existsSync()) {
    appSupportDir.createSync(recursive: true);
  }
  AppSupportPathProvider.setRealAppSupportDirForTesting(appSupportDir);
  CcFonts.loadScriptFonts = false;
  // No test hands a URL to the real system: on a desktop host that opens the
  // developer's browser. A test that checks the hand-off installs its own.
  debugOpenExternalUrlOverride = (_) => true;
  // Locales are deferred libraries (l10n.yaml): load them all once so every
  // test's localizations delegate and lookup answer synchronously.
  await AppLocalizationsLoader.preloadAll();

  // Every test starts with a keyboard/pointer tracker that is idle and still
  // listening, whichever test ran before it in the process.
  setUp(FocusModality.debugResetForTest);

  await testMain();

  // Best-effort cleanup.
  try {
    tempDir.deleteSync(recursive: true);
  } catch (_) {}
}
