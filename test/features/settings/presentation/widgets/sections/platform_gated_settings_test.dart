import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/server_build_provider.dart';
import 'package:control_center/core/server/server_connection_config.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/server_connection_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/about_section.dart';
import 'package:control_center/features/settings/providers/server_connection_provider.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/shared/widgets/desktop_update_action.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/test_wrap.dart';

/// Desktop-only settings stay in view in the browser, disabled, saying where
/// they work.

class _RemoteOnly extends ServerListNotifier {
  @override
  ServerListState build() => const ServerListState(
    mode: ServerConnectionMode.remote,
    entries: [],
    activeServerId: null,
  );
}

Future<void> _pump(
  WidgetTester tester,
  Widget section, {
  required bool inBrowser,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        runsInBrowserProvider.overrideWithValue(inBrowser),
        serverBuildProvider.overrideWithValue(null),
        serverListProvider.overrideWith(_RemoteOnly.new),
      ],
      child: testWrap(Scaffold(body: SingleChildScrollView(child: section))),
    ),
  );
  await tester.pump();
}

void main() {
  group('about', () {
    const reason =
        'The browser runs the version this site serves, so updates arrive '
        'when the site is updated.';

    testWidgets('in the browser the update check is disabled, with why', (
      tester,
    ) async {
      await _pump(tester, const AboutSection(), inBrowser: true);

      expect(find.byType(DesktopUpdateAction), findsNothing);
      final button = find.ancestor(
        of: find.text('Check for updates'),
        matching: find.byType(CcButton),
      );
      expect(button, findsOneWidget);
      expect(tester.widget<CcButton>(button).onPressed, isNull);
      expect(find.text(reason), findsOneWidget);
    });

    testWidgets('the desktop app checks for updates, with no reason', (
      tester,
    ) async {
      await _pump(tester, const AboutSection(), inBrowser: false);

      expect(find.byType(DesktopUpdateAction), findsOneWidget);
      expect(find.text(reason), findsNothing);
    });
  });

  group('server connection', () {
    testWidgets('in the browser the local server is inert, with why', (
      tester,
    ) async {
      await _pump(tester, const ServerConnectionSection(), inBrowser: true);

      expect(find.text('Run in this app'), findsOneWidget);
      expect(find.text('Available in the desktop app.'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.text('Run in this app'),
          matching: find.byType(SettingsUnavailable),
        ),
        findsOneWidget,
      );
    });

    testWidgets('the desktop app offers the local server, with no reason', (
      tester,
    ) async {
      await _pump(tester, const ServerConnectionSection(), inBrowser: false);

      expect(find.text('Run in this app'), findsOneWidget);
      expect(find.byType(SettingsReason), findsNothing);
    });
  });
}
