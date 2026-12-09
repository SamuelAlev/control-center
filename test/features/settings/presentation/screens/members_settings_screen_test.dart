import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/screens/members_settings_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

/// The invite button stays on the members page for everyone; only an admin
/// can press it, and everyone else is told who can.

const _reason = 'Only a workspace admin can invite members.';

Future<void> _pump(WidgetTester tester, {required WorkspaceRole? role}) async {
  tester.view.physicalSize = const Size(1200, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = historyTestRouter(
    initialLocation: '/workspaces/ws-1/settings/workspace/members',
    routes: [
      GoRoute(
        path: '/workspaces/:workspaceId/settings/workspace/members',
        builder: (context, state) => const MembersSettingsScreen(),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        myWorkspaceRoleProvider.overrideWith((ref, _) => role),
        workspaceMembersProvider.overrideWith((ref, _) => const Stream.empty()),
        workspaceInvitesProvider.overrideWith((ref, _) => const Stream.empty()),
        usersByIdProvider.overrideWith((ref) => const Stream.empty()),
      ],
      child: testRouterWrap(router),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Finder _invite() => find.ancestor(
  of: find.text('Invite member'),
  matching: find.byType(CcButton),
);

String? _tooltip(WidgetTester tester) => tester
    .widget<CcTooltip>(
      find.ancestor(of: _invite(), matching: find.byType(CcTooltip)).first,
    )
    .message;

void main() {
  testWidgets('a member sees invite disabled, with who can invite', (
    tester,
  ) async {
    await _pump(tester, role: WorkspaceRole.member);

    expect(_invite(), findsOneWidget);
    expect(tester.widget<CcButton>(_invite()).onPressed, isNull);
    expect(_tooltip(tester), _reason);
  });

  testWidgets('an admin can invite, with no reason', (tester) async {
    await _pump(tester, role: WorkspaceRole.admin);

    expect(tester.widget<CcButton>(_invite()).onPressed, isNotNull);
    expect(_tooltip(tester), isEmpty);
  });

  testWidgets('no reason while the role is still unknown', (tester) async {
    await _pump(tester, role: null);

    expect(tester.widget<CcButton>(_invite()).onPressed, isNull);
    expect(_tooltip(tester), isEmpty);
  });
}
