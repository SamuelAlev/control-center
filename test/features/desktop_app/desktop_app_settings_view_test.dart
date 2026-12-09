import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/desktop/desktop_shell.dart';
import 'package:control_center/features/desktop_app/presentation/settings/desktop_app_settings_view.dart';
import 'package:control_center/features/desktop_app/providers/desktop_shell_state_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

class _FixedLogin extends LaunchAtLoginNotifier {
  _FixedLogin(this.status);

  final LaunchAtLoginStatus status;

  @override
  LaunchAtLoginStatus build() => status;
}

Future<void> _pump(WidgetTester tester, {required bool opensAtLogin}) async {
  tester.view.physicalSize = const Size(1100, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // On macOS the Dock brings a hidden app back, so starting hidden never
  // needs the tray icon: the only thing that gates it here is the parent.
  debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        launchAtLoginProvider.overrideWith(
          () => _FixedLogin(
            LaunchAtLoginStatus(
              state: opensAtLogin
                  ? LaunchAtLoginState.enabled
                  : LaunchAtLoginState.disabled,
            ),
          ),
        ),
      ],
      child: testWrap(const DesktopAppSettingsView()),
    ),
  );
  await tester.pump();
}

CcSwitch _switchIn(WidgetTester tester, Finder scope) =>
    tester.widget<CcSwitch>(
      find.descendant(of: scope, matching: find.byType(CcSwitch)),
    );

void main() {
  testWidgets('start hidden hangs under open at login', (tester) async {
    await _pump(tester, opensAtLogin: true);

    final dependents = find.byType(SettingsDependents);
    expect(dependents, findsOneWidget);
    expect(
      find.descendant(
        of: dependents,
        matching: find.text('Start in the background'),
      ),
      findsOneWidget,
    );
    expect(_switchIn(tester, dependents).onChanged, isNotNull);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('start hidden stays visible and disabled while login is off', (
    tester,
  ) async {
    await _pump(tester, opensAtLogin: false);

    final dependents = find.byType(SettingsDependents);
    expect(
      find.descendant(
        of: dependents,
        matching: find.text('Start in the background'),
      ),
      findsOneWidget,
    );
    final dependent = _switchIn(tester, dependents);
    expect(dependent.onChanged, isNull);
    expect(dependent.value, isFalse);
    debugDefaultTargetPlatformOverride = null;
  });
}
