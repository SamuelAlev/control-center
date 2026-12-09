import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/branch_template_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/policy_templates_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/meeting_templates_section.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/test_wrap.dart';

/// Workspace settings only an admin may change: a member sees every control,
/// disabled, under one line saying who can change them.

const _adminOnly = 'Only workspace admins can change these.';

class _FixedWorkspaceId extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';
}

Future<void> _pump(
  WidgetTester tester,
  Widget section, {
  WorkspaceRole? role,
  bool demo = false,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        activeWorkspaceIdProvider.overrideWith(_FixedWorkspaceId.new),
        myWorkspaceRoleProvider.overrideWith((ref, _) => role),
        workspaceSettingsProvider.overrideWith(
          (ref) => Stream.value(const <String, String>{}),
        ),
      ],
      // The demo flag goes through testWrap: its own scope overrides it.
      child: testWrap(
        Scaffold(body: SingleChildScrollView(child: section)),
        isDemo: demo,
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  group('meeting templates', () {
    testWidgets('a member sees Add disabled under the reason', (tester) async {
      await _pump(
        tester,
        const MeetingTemplatesSection(),
        role: WorkspaceRole.member,
      );

      expect(find.text(_adminOnly), findsOneWidget);
      final add = find.ancestor(
        of: find.text('Add template'),
        matching: find.byType(CcButton),
      );
      expect(add, findsOneWidget);
      expect(tester.widget<CcButton>(add).onPressed, isNull);
    });

    testWidgets('an admin gets Add with no reason', (tester) async {
      await _pump(
        tester,
        const MeetingTemplatesSection(),
        role: WorkspaceRole.admin,
      );

      expect(find.byType(SettingsReason), findsNothing);
      final add = find.ancestor(
        of: find.text('Add template'),
        matching: find.byType(CcButton),
      );
      expect(tester.widget<CcButton>(add).onPressed, isNotNull);
    });

    testWidgets('no reason while the role is still unknown', (tester) async {
      await _pump(tester, const MeetingTemplatesSection());

      expect(find.byType(SettingsReason), findsNothing);
    });
  });

  group('branch template', () {
    testWidgets('a member reads it disabled, with the reason', (tester) async {
      await _pump(
        tester,
        const BranchTemplateSection(),
        role: WorkspaceRole.member,
      );

      expect(find.text(_adminOnly), findsOneWidget);
      expect(
        tester.widget<CcTextField>(find.byType(CcTextField)).enabled,
        isFalse,
      );
    });

    testWidgets('an admin edits it with no reason', (tester) async {
      await _pump(
        tester,
        const BranchTemplateSection(),
        role: WorkspaceRole.admin,
      );

      expect(find.byType(SettingsReason), findsNothing);
      expect(
        tester.widget<CcTextField>(find.byType(CcTextField)).enabled,
        isTrue,
      );
    });
  });

  group('policy templates', () {
    CcButton apply(WidgetTester tester) => tester.widget<CcButton>(
      find.ancestor(of: find.text('Apply'), matching: find.byType(CcButton)),
    );

    testWidgets('a member sees the admin reason', (tester) async {
      await _pump(
        tester,
        const PolicyTemplatesSection(),
        role: WorkspaceRole.member,
      );

      expect(find.text(_adminOnly), findsOneWidget);
      expect(apply(tester).onPressed, isNull);
    });

    testWidgets('the demo says so, even to an admin', (tester) async {
      await _pump(
        tester,
        const PolicyTemplatesSection(),
        role: WorkspaceRole.admin,
        demo: true,
      );

      expect(find.text('Not available in the demo'), findsOneWidget);
      expect(find.text(_adminOnly), findsNothing);
      expect(apply(tester).onPressed, isNull);
    });

    testWidgets('an admin applies with no reason', (tester) async {
      await _pump(
        tester,
        const PolicyTemplatesSection(),
        role: WorkspaceRole.admin,
      );

      expect(find.byType(SettingsReason), findsNothing);
      expect(apply(tester).onPressed, isNotNull);
    });
  });
}
