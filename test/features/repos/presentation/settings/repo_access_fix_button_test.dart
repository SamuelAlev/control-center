import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_access.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/auth/providers/provider_sign_in_controller.dart'
    show externalUrlOpenerProvider;
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/repos/presentation/settings/repo_access_fix_button.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

RepoAccessIssue _issue(RepoAccessState state, {String? installUrl}) =>
    RepoAccessIssue(
      forge: ForgeHost.github,
      owner: 'acme',
      name: 'api',
      state: state,
      installUrl: installUrl,
    );

void main() {
  late List<String> opened;

  Future<void> pump(
    WidgetTester tester,
    RepoAccessIssue issue, {
    WorkspaceRole role = WorkspaceRole.admin,
  }) async {
    opened = [];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          myWorkspaceRoleProvider('ws').overrideWithValue(role),
          externalUrlOpenerProvider.overrideWithValue((url) {
            opened.add(url);
            return true;
          }),
        ],
        child: CcTheme(
          data: CcThemeData.light(),
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Row(
                children: [
                  RepoAccessFixButton(issue: issue, workspaceId: 'ws'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('an admin installs the App on the owner from the row', (
    tester,
  ) async {
    await pump(
      tester,
      _issue(
        RepoAccessState.appNotInstalled,
        installUrl: 'https://github.com/apps/cc/installations/new',
      ),
    );
    await tester.tap(find.text('Install GitHub App'));
    expect(opened, ['https://github.com/apps/cc/installations/new']);
  });

  testWidgets('a repository outside the installation opens its repository '
      'selection', (tester) async {
    await pump(
      tester,
      _issue(
        RepoAccessState.repoNotSelected,
        installUrl: 'https://github.com/settings/installations/42',
      ),
    );
    await tester.tap(find.text('Choose repositories'));
    expect(opened, ['https://github.com/settings/installations/42']);
  });

  testWidgets('a member, an issue with no page, and one the App cannot fix '
      'show no button', (tester) async {
    await pump(
      tester,
      _issue(RepoAccessState.appNotInstalled, installUrl: 'https://x.test'),
      role: WorkspaceRole.member,
    );
    expect(find.byType(CcButton), findsNothing);
    await pump(tester, _issue(RepoAccessState.appNotInstalled));
    expect(find.byType(CcButton), findsNothing);
    await pump(
      tester,
      _issue(RepoAccessState.ownerCannotSee, installUrl: 'https://x.test'),
    );
    expect(find.byType(CcButton), findsNothing);
  });
}
