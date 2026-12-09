import 'package:cc_data/cc_data.dart' show IdentityMe;
import 'package:cc_domain/cc_domain.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/profile_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../helpers/active_workspace.dart';
import '../../../../../../helpers/test_wrap.dart';

/// The workspace profile: name and email in the open, the git author pair
/// under Advanced (empty inherits the name and email above).
void main() {
  Future<void> pump(WidgetTester tester, UserDto user) async {
    tester.view
      ..physicalSize = const Size(900, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdOverride(),
          currentIdentityProvider.overrideWith(
            (ref) async => IdentityMe(
              user: user,
              deviceId: 'd-1',
              isServerOwner: false,
              memberships: const [],
              ssoIssuer: '',
            ),
          ),
        ],
        child: testWrap(const SingleChildScrollView(child: ProfileSection())),
      ),
    );
    await tester.pumpAndSettle();
  }

  UserDto user({String? gitAuthorName, String? gitAuthorEmail}) => UserDto(
    id: 'u-1',
    handle: 'sam',
    displayName: 'Sam Smith',
    email: 'sam@example.com',
    gitAuthorName: gitAuthorName,
    gitAuthorEmail: gitAuthorEmail,
  );

  testWidgets('keeps the git author pair closed until asked for', (
    tester,
  ) async {
    await pump(tester, user());

    expect(find.text('Display name').hitTestable(), findsOneWidget);
    expect(find.text('Advanced'), findsOneWidget);
    expect(find.text('Changed'), findsNothing);
    expect(find.text('Git author name').hitTestable(), findsNothing);

    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    expect(find.text('Git author name').hitTestable(), findsOneWidget);
    expect(find.text('Git author email').hitTestable(), findsOneWidget);
  });

  testWidgets('badges a git author override', (tester) async {
    await pump(
      tester,
      user(gitAuthorName: 'Sam S', gitAuthorEmail: 'sam@work.example'),
    );
    expect(find.text('2 changed'), findsOneWidget);
    expect(find.text('Git author name').hitTestable(), findsNothing);
  });

  testWidgets('typing an override badges the row', (tester) async {
    await pump(tester, user());
    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    // The last field is the git author email.
    await tester.enterText(find.byType(EditableText).last, 'sam@work.example');
    await tester.pump();
    expect(find.text('Changed'), findsOneWidget);
  });
}
