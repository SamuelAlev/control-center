import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/core/providers/server_build_provider.dart';
import 'package:control_center/shared/widgets/server_stale_alert.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

/// The remedy for a stale server depends on who runs it.
void main() {
  Future<void> pump(WidgetTester tester, {required bool hosted}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appHostsServerProvider.overrideWithValue(hosted)],
        child: testWrap(
          const ServerStaleAlert(server: ServerBuild(version: '0.0.1')),
        ),
      ),
    );
  }

  testWidgets('a server the app hosts is fixed by restarting the app', (
    tester,
  ) async {
    await pump(tester, hosted: true);
    expect(
      find.text('The bundled server is older than this app'),
      findsOneWidget,
    );
    expect(find.textContaining('Restart the app'), findsOneWidget);
  });

  testWidgets('a server running elsewhere is fixed on that server', (
    tester,
  ) async {
    await pump(tester, hosted: false);
    expect(
      find.text('The connected server is older than this app'),
      findsOneWidget,
    );
    expect(
      find.textContaining('restart its cc_server process'),
      findsOneWidget,
    );
    expect(find.textContaining('Restart the app'), findsNothing);
  });
}
