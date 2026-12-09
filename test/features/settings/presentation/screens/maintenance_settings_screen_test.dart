import 'package:control_center/features/settings/presentation/screens/maintenance_settings_screen.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/about_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/backup_snapshots_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/workspace_data_section.dart';
import 'package:control_center/shared/widgets/demo_unavailable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// Server → Maintenance: diagnostics, backups and the build, one page with a
/// heading per subject.
void main() {
  Future<void> pump(WidgetTester tester, {String? openAt}) async {
    tester.view
      ..physicalSize = const Size(1200, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      KeyedSubtree(
        key: ValueKey(openAt),
        child: testWrap(
          MaintenanceSettingsScreen(openAt: openAt),
          isDemo: true,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('opens on diagnostics, with its device defaults in the '
      'heading', (tester) async {
    await pump(tester);
    expect(find.text('Maintenance'), findsOneWidget);
    final heading = tester.getRect(find.text('Diagnostics & privacy'));
    final restore = tester.getRect(find.text('Restore device defaults'));
    expect(restore.center.dy, closeTo(heading.center.dy, 40));
    expect(find.text('Backup & restore').hitTestable(), findsNothing);
  });

  testWidgets('a link to backups opens the page there; a demo says why it '
      'has none and builds no backup card', (tester) async {
    await pump(tester, openAt: 'backup');
    expect(find.text('Backup & restore').hitTestable(), findsOneWidget);
    expect(find.byType(DemoUnavailable), findsOneWidget);
    expect(find.byType(BackupSnapshotsSection), findsNothing);
    expect(find.byType(WorkspaceDataSection), findsNothing);
  });

  testWidgets('a link to the build opens the page at About', (tester) async {
    await pump(tester, openAt: 'about');
    expect(find.text('About').hitTestable(), findsOneWidget);
    expect(find.byType(AboutSection), findsOneWidget);
  });
}
