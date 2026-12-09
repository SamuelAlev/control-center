import 'package:control_center/features/settings/settings_nav.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins the settings information architecture against drift.
///
/// The settings nav model used to be copied into five files — the shell
/// layout's sub-sidebar, the J/K shortcut list, the router, the breadcrumb
/// registry and the route-title registry — each maintained by hand. They
/// diverged: Memory was in the sidebar but missing from the J/K list, so the
/// shortcut silently skipped it and a doc comment described groups
/// ("Resources", "Automation") that no longer existed.
///
/// Everything now derives from `kSettingsNav`. These tests assert the
/// properties that made the old duplication dangerous.
void main() {
  const workspaceId = 'ws-1';

  test('every item has a unique id', () {
    final ids = kSettingsNavItems.map((e) => e.id).toList();
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('every item has a unique route', () {
    final routes = [
      for (final entry in kSettingsNavItems) entry.route(workspaceId),
    ];
    expect(routes.toSet(), hasLength(routes.length));
  });

  test('the flattened item list matches the grouped order', () {
    expect(
      kSettingsNavItems.map((e) => e.id).toList(),
      [for (final g in kSettingsNav) ...g.items.map((e) => e.id)],
      reason:
          'The J/K cycle walks the flattened list; if it can diverge from the '
          'rendered order the shortcut skips or reorders pages.',
    );
  });

  test('groups cover the three scopes, in order', () {
    expect(kSettingsNav.map((g) => g.scope).toList(), [
      SettingScope.user,
      SettingScope.workspace,
      SettingScope.server,
    ]);
  });

  test('the account profile is the first personal page; the workspace '
      'overlay leads the workspace group', () {
    final you = kSettingsNav.firstWhere((g) => g.scope == SettingScope.user);
    expect(you.items.first.id, 'you.profile');
    expect(
      you.items.first.route(workspaceId),
      '/workspaces/ws-1/settings/you/profile',
    );
    expect(
      kSettingsNav
          .firstWhere((g) => g.scope == SettingScope.workspace)
          .items
          .first
          .id,
      'workspace.profile',
    );
  });

  test('settings opens on the first page of the sidebar', () {
    final first = kAvailableSettingsNavItems.first;
    expect(settingsLandingRoute(workspaceId), first.route(workspaceId));
    // Everyone has a profile, on every client.
    expect(first.ownerOnly, isFalse);
    expect(first.desktopOnly, isFalse);
  });

  test('connected accounts are part of the profile, not a page of their '
      'own', () {
    expect(kSettingsNavItems.map((e) => e.id), isNot(contains('you.accounts')));
    final profile = kSettingsNavItems.firstWhere((e) => e.id == 'you.profile');
    expect(
      Uri.parse(settingsAccountsRoute(workspaceId)).path,
      profile.route(workspaceId),
    );
  });

  test('a small subject shares a page and is still found by its own '
      'link', () {
    final ids = kSettingsNavItems.map((e) => e.id);
    for (final gone in const [
      'you.newsfeed',
      'you.links',
      'server.diagnostics',
      'server.backup',
      'server.about',
    ]) {
      expect(ids, isNot(contains(gone)));
    }
    final links = {
      'you.general': {
        'newsfeed': settingsNewsfeedRoute(workspaceId),
        'links': settingsLinksRoute(workspaceId),
      },
      'server.maintenance': {
        'diagnostics': settingsDiagnosticsRoute(workspaceId),
        'backup': settingsBackupRoute(workspaceId),
        'about': settingsAboutRoute(workspaceId),
      },
      'you.profile': {'accounts': settingsAccountsRoute(workspaceId)},
    };
    for (final MapEntry(key: id, value: sections) in links.entries) {
      final page = kSettingsNavItems.firstWhere((e) => e.id == id);
      expect(page.sections.map((s) => s.id), sections.keys, reason: id);
      for (final MapEntry(key: section, value: link) in sections.entries) {
        expect(
          link,
          settingsSectionRoute(page.route(workspaceId), section),
          reason: '$id → $section',
        );
      }
    }
    // Only the pages above hold more than one subject.
    expect(
      kSettingsNavItems.where((e) => e.sections.isNotEmpty).map((e) => e.id),
      unorderedEquals(links.keys),
    );
  });

  test('the J/K cycle walks only the pages the sidebar lists', () {
    final member = settingsNavItemsShownTo(
      isServerOwner: false,
      isWorkspaceAdmin: false,
    );
    expect(member.where((e) => e.ownerOnly), isEmpty);
    expect(member.map((e) => e.id), isNot(contains('server.sso')));
    expect(member.map((e) => e.id), contains('server.maintenance'));

    final admin = settingsNavItemsShownTo(
      isServerOwner: false,
      isWorkspaceAdmin: true,
    );
    expect(
      admin.where((e) => e.ownerOnly).every((e) => e.workspaceAdminsToo),
      isTrue,
    );

    expect(
      settingsNavItemsShownTo(isServerOwner: true, isWorkspaceAdmin: false),
      kAvailableSettingsNavItems,
    );
  });

  test('labs is the last personal page', () {
    final you = kSettingsNav.firstWhere((g) => g.scope == SettingScope.user);
    expect(you.items.last.id, 'you.labs');
    expect(you.items.last.route(workspaceId), settingsLabsRoute(workspaceId));
  });

  test('commits is a personal page', () {
    final commits = kSettingsNav
        .firstWhere((g) => g.scope == SettingScope.user)
        .items
        .firstWhere((e) => e.id == 'you.commits');
    expect(commits.route(workspaceId), '/workspaces/ws-1/settings/you/commits');
  });

  test('integrations sits right after workspace general', () {
    final ids = kSettingsNav
        .firstWhere((g) => g.scope == SettingScope.workspace)
        .items
        .map((e) => e.id)
        .toList();
    expect(
      ids.indexOf('workspace.integrations'),
      ids.indexOf('workspace.general') + 1,
    );
  });

  test('the desktop app page is desktop-only and listed off the web', () {
    final desktop = kSettingsNavItems.firstWhere((e) => e.id == 'you.desktop');
    expect(desktop.desktopOnly, isTrue);
    // Tests run off the web, so every page is available here.
    expect(kAvailableSettingsNavItems, contains(desktop));
    expect(kSettingsNavItems.where((e) => e.desktopOnly).map((e) => e.id), [
      'you.desktop',
    ]);
  });

  test('a page that opens records stays selected on them', () {
    for (final entry in kSettingsNavItems) {
      if (entry.detailRoutes.isNotEmpty) {
        expect(entry.matchesSubroutes, isTrue, reason: entry.id);
      }
    }
  });

  group('scope namespacing', () {
    /// Strips the `/workspaces/<id>` prefix, leaving the logical settings path.
    String logical(String route) =>
        route.replaceFirst('/workspaces/$workspaceId', '');

    test('each item sits under its group\'s scope segment', () {
      const expected = {
        SettingScope.user: '/settings/you/',
        SettingScope.workspace: '/settings/workspace/',
        SettingScope.server: '/settings/server/',
      };
      for (final group in kSettingsNav) {
        for (final entry in group.items) {
          final path = logical(entry.route(workspaceId));
          // Memory and pipelines are foreign features that live under
          // `/settings` with their own historic paths; they are grouped by
          // scope in the sidebar but keep their routes.
          if (const {
            'workspace.memory',
            'workspace.pipelines',
          }.contains(entry.id)) {
            continue;
          }
          expect(
            path,
            startsWith(expected[group.scope]!),
            reason: '${entry.id} is in the ${group.scope.name} group',
          );
        }
      }
    });
  });
}
