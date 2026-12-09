import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/workspace_policy_section.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../helpers/active_workspace.dart';
import '../../../../../../helpers/test_wrap.dart';

/// The review level is the everyday row; the secret path exclusions and the
/// review fan-out sit under Advanced, badged when either is not the default.
void main() {
  Workspace workspace({
    List<String> globs = const [],
    int reviewConcurrency = 3,
  }) => Workspace(
    id: kTestWorkspaceId,
    name: 'Acme',
    secretExcludeGlobs: globs,
    reviewConcurrency: reviewConcurrency,
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );

  Future<void> pump(WidgetTester tester, Workspace ws) async {
    tester.view
      ..physicalSize = const Size(900, 1200)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // testWrap pins the active workspace to none, so the row goes in a scope
    // inside it.
    await tester.pumpWidget(
      testWrap(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride(),
            activeWorkspaceProvider.overrideWithValue(ws),
            myWorkspaceRoleProvider.overrideWith(
              (ref, _) => WorkspaceRole.admin,
            ),
            workspaceReviewLevelProvider.overrideWithValue(
              ReviewLevel.balanced,
            ),
          ],
          child: const SingleChildScrollView(
            child: WorkspacePolicySection(workspaceId: kTestWorkspaceId),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('keeps the review level out and the rare fields closed', (
    tester,
  ) async {
    await pump(tester, workspace());

    expect(find.text('Review level').hitTestable(), findsOneWidget);
    expect(find.text('Advanced'), findsOneWidget);
    expect(find.text('Changed'), findsNothing);
    expect(find.text('Secret path exclusions').hitTestable(), findsNothing);
    expect(find.text('Review fan-out').hitTestable(), findsNothing);

    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    expect(find.text('Secret path exclusions').hitTestable(), findsOneWidget);
    expect(find.text('Review fan-out').hitTestable(), findsOneWidget);
    // Save commits only these two fields, so it opens with them.
    expect(find.text('Save changes').hitTestable(), findsOneWidget);
  });

  testWidgets('badges exclusions and a fan-out that are not the default', (
    tester,
  ) async {
    await pump(
      tester,
      workspace(globs: ['**/secrets/**'], reviewConcurrency: 5),
    );
    expect(find.text('2 changed'), findsOneWidget);
    expect(find.text('Secret path exclusions').hitTestable(), findsNothing);
  });

  testWidgets('counts one changed value as Changed', (tester) async {
    await pump(tester, workspace(reviewConcurrency: 4));
    expect(find.text('Changed'), findsOneWidget);
  });
}
