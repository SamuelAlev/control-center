import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart' show UserDto;
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/value_objects/forge_connection.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:control_center/core/providers/session_scope_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/auth/presentation/screens/api_keys_screen.dart';
import 'package:control_center/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:control_center/features/auth/providers/onboarding_providers.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/inbox/presentation/inbox_screen.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail_screen.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_list_screen.dart';
import 'package:control_center/features/settings/presentation/screens/adapters_settings_screen.dart';
import 'package:control_center/features/shell/presentation/layout/control_center_layout.dart';
import 'package:control_center/features/workspaces/presentation/screens/workspace_list_screen.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/router/guards.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

RouteBase _dummyRoute() =>
    GoRoute(path: '/', builder: (_, _) => const SizedBox());

GoRouterState _stateWithLocation(String matchedLocation) {
  final routingNotifier = ValueNotifier(RoutingConfig(routes: [_dummyRoute()]));
  final config = RouteConfiguration(
    routingNotifier,
    navigatorKey: GlobalKey<NavigatorState>(),
  );
  return GoRouterState(
    config,
    uri: Uri.parse(matchedLocation),
    matchedLocation: matchedLocation,
    fullPath: matchedLocation,
    pathParameters: const {},
    pageKey: ValueKey(matchedLocation),
  );
}

Workspace _workspaceRow({String id = 'ws-1', String name = 'Test'}) {
  return Workspace(
    id: id,
    name: name,
    createdAt: DateTime(2025),
    updatedAt: DateTime(2025),
  );
}

/// Reads [onboardingFinishedProvider] once `identity.me` has resolved.
///
/// The subscription is what makes this work: providers auto-dispose in Riverpod
/// 3, so a bare `read` tears the future down before it completes and the flag
/// never leaves "unknown".
Future<bool?> _settledFlag(ProviderContainer container) async {
  final sub = container.listen(onboardingFinishedProvider, (_, _) {});
  addTearDown(sub.close);
  await container.read(currentIdentityProvider.future);
  return container.read(onboardingFinishedProvider);
}

/// An `identity.me` payload whose user has (or has not) finished setup.
IdentityMe _me({DateTime? onboardingFinishedAt}) => IdentityMe(
  user: UserDto(
    id: 'u-1',
    handle: 'sam',
    displayName: 'Sam',
    onboardingFinishedAt: onboardingFinishedAt,
  ),
  deviceId: 'dev-1',
  isServerOwner: true,
  memberships: const [],
);

const _connectedGitHub = ForgeConnection(
  forge: ForgeHost.github,
  status: ForgeConnectionStatus.connected,
  username: 'testuser',
  source: ForgeCredentialSource.oauth,
);

const _disconnectedGitHub = ForgeConnection(
  forge: ForgeHost.github,
  status: ForgeConnectionStatus.notConnected,
  username: '',
  source: ForgeCredentialSource.none,
);

/// A container for the gate with all three of its inputs settled: the
/// workspaces, the forge connections and whether this user has ever finished
/// setup.
///
/// The finished flag is overridden as a VALUE rather than through the
/// `identity.me` read it normally derives from: these tests are about which
/// gate the three inputs produce. How the flag itself is read has its own group
/// below.
ProviderContainer _gateContainer({
  required List<Workspace> workspaces,
  required List<ForgeConnection>? connections,
  required bool? onboardingFinished,
  AppPreferences? prefs,
  Future<void> Function()? push,
  bool canCreate = true,
}) => ProviderContainer(
  overrides: [
    canCreateWorkspacesProvider.overrideWithValue(canCreate),
    appPreferencesProvider.overrideWithValue(
      prefs ?? AppPreferences.inMemory(),
    ),
    workspacesProvider.overrideWithValue(AsyncValue.data(workspaces)),
    forgeConnectionsProvider.overrideWith(
      (ref) => connections == null
          ? Completer<List<ForgeConnection>>().future
          : Future.value(connections),
    ),
    onboardingFinishedProvider.overrideWithValue(onboardingFinished),
    onboardingFinishedPushProvider.overrideWithValue(push ?? () async {}),
  ],
);

GoRouter _buildRouter({OnboardingGate gate = OnboardingGate.complete}) {
  final gateNotifier = ValueNotifier<OnboardingGate>(gate);
  return GoRouter(
    navigatorKey: GlobalKey<NavigatorState>(),
    initialLocation: splashRoute,
    refreshListenable: gateNotifier,
    redirect: (context, state) =>
        onboardingGuard(context, state, gateNotifier, () => 'ws-1'),
    routes: [
      GoRoute(
        path: splashRoute,
        pageBuilder: (context, state) => NoTransitionPage(
          key: state.pageKey,
          child: const SizedBox.shrink(),
        ),
      ),
      GoRoute(
        path: onboardingRoute,
        pageBuilder: (context, state) => NoTransitionPage(
          key: state.pageKey,
          child: const OnboardingScreen(),
        ),
      ),
      // The picker is full-screen, outside the workspace shell.
      GoRoute(
        path: workspaceListRoute,
        pageBuilder: (context, state) => NoTransitionPage(
          key: state.pageKey,
          child: const WorkspaceListScreen(),
        ),
      ),
      // A bare `/workspaces/:workspaceId` enters the workspace inbox.
      GoRoute(
        path: workspaceRoot(workspaceIdParam),
        redirect: (context, state) =>
            inboxRoute(state.pathParameters['workspaceId']!),
      ),
      ShellRoute(
        builder: (context, state, child) => ControlCenterLayout(child: child),
        routes: [
          GoRoute(
            path: inboxRoute(workspaceIdParam),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const InboxScreen(),
            ),
          ),
          GoRoute(
            path: pullRequestsRoute(workspaceIdParam),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PullRequestListScreen(),
            ),
            routes: [
              GoRoute(
                path: ':owner/:repo/:prNumber',
                pageBuilder: (context, state) {
                  final prNumber =
                      int.tryParse(state.pathParameters['prNumber'] ?? '') ?? 0;
                  return NoTransitionPage(
                    key: state.pageKey,
                    child: PullRequestDetailScreen(
                      workspaceId: state.pathParameters['workspaceId']!,
                      owner: state.pathParameters['owner']!,
                      repo: state.pathParameters['repo']!,
                      prNumber: prNumber,
                    ),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: apiKeysRoute(workspaceIdParam),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ApiKeysScreen(),
            ),
          ),
          GoRoute(
            path: settingsRoute(workspaceIdParam),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AdaptersSettingsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
}

void main() {
  // ---------------------------------------------------------------------------
  // Route path constants & helpers
  // ---------------------------------------------------------------------------
  group('Route path constants', () {
    test(
      'apiKeysRoute',
      () => expect(apiKeysRoute('w1'), '/workspaces/w1/api-keys'),
    );
    test('onboardingRoute', () => expect(onboardingRoute, '/onboarding'));
    test('inboxRoute', () => expect(inboxRoute('w1'), '/workspaces/w1/inbox'));
    test(
      'pullRequestsRoute',
      () => expect(pullRequestsRoute('w1'), '/workspaces/w1/pull-requests'),
    );
    test(
      'pullRequestsRoute with repo query',
      () => expect(
        pullRequestsRoute('w1', repo: 'acme/web'),
        '/workspaces/w1/pull-requests?repo=acme%2Fweb',
      ),
    );
    test('workspaceListRoute', () => expect(workspaceListRoute, '/workspaces'));
    test(
      'settingsRoute',
      () => expect(settingsRoute('w1'), '/workspaces/w1/settings'),
    );
  });

  group('pullRequestDetailRoute', () {
    test('positive number', () {
      expect(
        pullRequestDetailRoute('w1', 'acme/web', 42),
        '/workspaces/w1/pull-requests/acme/web/42',
      );
    });
    test('zero', () {
      expect(
        pullRequestDetailRoute('w1', 'acme/web', 0),
        '/workspaces/w1/pull-requests/acme/web/0',
      );
    });
    test('large number', () {
      expect(
        pullRequestDetailRoute('w1', 'acme/web', 99999),
        '/workspaces/w1/pull-requests/acme/web/99999',
      );
    });
    test('negative number', () {
      expect(
        pullRequestDetailRoute('w1', 'acme/web', -1),
        '/workspaces/w1/pull-requests/acme/web/-1',
      );
    });

    test('scopes the diff with a commits param and sorts the shas', () {
      expect(
        pullRequestDetailRoute('w1', 'acme/web', 42, commits: {'bbb', 'aaa'}),
        '/workspaces/w1/pull-requests/acme/web/42?commits=aaa,bbb',
      );
    });

    test('an empty commit set adds no search params', () {
      expect(
        pullRequestDetailRoute('w1', 'acme/web', 42, commits: const {}),
        '/workspaces/w1/pull-requests/acme/web/42',
      );
    });
  });

  group('pr commit query', () {
    test('reads a comma-separated commits param', () {
      expect(prCommitsFromQuery({'commits': 'bbb, aaa'}), {'aaa', 'bbb'});
    });

    test('an absent or blank param is the whole pull request', () {
      expect(prCommitsFromQuery(const {}), isEmpty);
      expect(prCommitsFromQuery({'commits': '  '}), isEmpty);
      expect(prCommitsFromQuery({'tab': 'diff'}), isEmpty);
    });

    test('sets commits and keeps the other params', () {
      expect(
        locationWithPrCommits(
          Uri.parse('/workspaces/w1/pull-requests/acme/web/42?tab=diff'),
          {'def', 'abc'},
        ),
        '/workspaces/w1/pull-requests/acme/web/42?tab=diff&commits=abc,def',
      );
    });

    test('removing the last commit drops the search params', () {
      expect(
        locationWithPrCommits(
          Uri.parse('/workspaces/w1/pull-requests/acme/web/42?commits=abc'),
          const {},
        ),
        '/workspaces/w1/pull-requests/acme/web/42',
      );
    });

    test('removing commits keeps an unrelated param', () {
      expect(
        locationWithPrCommits(
          Uri.parse(
            '/workspaces/w1/pull-requests/acme/web/42?tab=diff&commits=abc',
          ),
          const {},
        ),
        '/workspaces/w1/pull-requests/acme/web/42?tab=diff',
      );
    });
  });

  group('workspace root routes', () {
    test('workspaceRoot simple id', () {
      expect(workspaceRoot('abc123'), '/workspaces/abc123');
    });
    test('workspaceRoot uuid', () {
      expect(
        workspaceRoot('550e8400-e29b-41d4-a716-446655440000'),
        '/workspaces/550e8400-e29b-41d4-a716-446655440000',
      );
    });
  });

  // ---------------------------------------------------------------------------
  // onboardingGuard
  // ---------------------------------------------------------------------------
  group('onboardingGuard', () {
    testWidgets(
      'redirects to onboarding when incomplete and not on onboarding',
      (tester) async {
        await tester.pumpWidget(const SizedBox());
        final context = tester.element(find.byType(SizedBox));
        final notifier = ValueNotifier<OnboardingGate>(
          OnboardingGate.incomplete,
        );

        final result = onboardingGuard(
          context,
          _stateWithLocation('/inbox'),
          notifier,
          () => 'ws-1',
        );

        expect(result, onboardingRoute);
        notifier.dispose();
      },
    );

    testWidgets('stays on onboarding when gate flips to complete mid-flow', (
      tester,
    ) async {
      // The workspace step satisfies the gate before step 3 (voice model) is
      // shown — the guard must not eject the user mid-flow. The screen
      // navigates to the inbox itself once the final step is completed.
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.complete);

      final result = onboardingGuard(
        context,
        _stateWithLocation('/onboarding'),
        notifier,
        () => 'ws-1',
      );

      expect(result, isNull);
      notifier.dispose();
    });

    testWidgets('returns null when complete and on inbox', (tester) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.complete);

      final result = onboardingGuard(
        context,
        _stateWithLocation('/dashboard'),
        notifier,
        () => 'ws-1',
      );

      expect(result, isNull);
      notifier.dispose();
    });

    testWidgets('returns null when incomplete but already on onboarding', (
      tester,
    ) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.incomplete);

      final result = onboardingGuard(
        context,
        _stateWithLocation('/onboarding'),
        notifier,
        () => 'ws-1',
      );

      expect(result, isNull);
      notifier.dispose();
    });

    testWidgets('returns null for any valid route when complete', (
      tester,
    ) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.complete);
      final routes = <String>[
        '/pull-requests',
        '/pull-requests/acme/web/1',
        '/agents',
        '/workspaces',
        '/workspaces/abc',
        '/inbox',
        '/settings',
        '/api-keys',
      ];

      for (final route in routes) {
        final result = onboardingGuard(
          context,
          _stateWithLocation(route),
          notifier,
          () => 'ws-1',
        );
        expect(result, isNull, reason: 'Expected null for route $route');
      }

      notifier.dispose();
    });

    testWidgets(
      'redirects to onboarding for any non-onboarding route when incomplete',
      (tester) async {
        await tester.pumpWidget(const SizedBox());
        final context = tester.element(find.byType(SizedBox));
        final notifier = ValueNotifier<OnboardingGate>(
          OnboardingGate.incomplete,
        );
        final routes = <String>[
          '/pull-requests',
          '/pull-requests/acme/web/1',
          '/agents',
          '/workspaces',
          '/workspaces/abc',
          '/inbox',
          '/settings',
          '/api-keys',
        ];

        for (final route in routes) {
          final result = onboardingGuard(
            context,
            _stateWithLocation(route),
            notifier,
            () => 'ws-1',
          );
          expect(
            result,
            onboardingRoute,
            reason: 'Expected onboarding redirect for route $route',
          );
        }

        notifier.dispose();
      },
    );

    testWidgets('handles ValueNotifier updates between calls', (tester) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.incomplete);

      expect(
        onboardingGuard(
          context,
          _stateWithLocation('/inbox'),
          notifier,
          () => 'ws-1',
        ),
        onboardingRoute,
      );

      notifier.value = OnboardingGate.complete;

      expect(
        onboardingGuard(
          context,
          _stateWithLocation('/inbox'),
          notifier,
          () => 'ws-1',
        ),
        isNull,
      );

      expect(
        onboardingGuard(
          context,
          _stateWithLocation('/onboarding'),
          notifier,
          () => 'ws-1',
        ),
        isNull,
      );

      notifier.dispose();
    });

    testWidgets('matchedLocation with trailing slash still matches', (
      tester,
    ) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.incomplete);

      final result = onboardingGuard(
        context,
        _stateWithLocation('/onboarding/'),
        notifier,
        () => 'ws-1',
      );

      expect(result, isNull);
      notifier.dispose();
    });

    testWidgets('keeps the user on splash while loading', (tester) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.loading);

      expect(
        onboardingGuard(
          context,
          _stateWithLocation(splashRoute),
          notifier,
          () => 'ws-1',
        ),
        isNull,
      );
      expect(
        onboardingGuard(
          context,
          _stateWithLocation('/inbox'),
          notifier,
          () => 'ws-1',
        ),
        splashRoute,
      );
      expect(
        onboardingGuard(
          context,
          _stateWithLocation('/onboarding'),
          notifier,
          () => 'ws-1',
        ),
        splashRoute,
      );

      notifier.dispose();
    });

    testWidgets('leaves splash for inbox once gate resolves complete', (
      tester,
    ) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.complete);

      expect(
        onboardingGuard(
          context,
          _stateWithLocation(splashRoute),
          notifier,
          () => 'ws-1',
        ),
        inboxRoute('ws-1'),
      );

      notifier.dispose();
    });

    testWidgets('leaves splash for onboarding once gate resolves incomplete', (
      tester,
    ) async {
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final notifier = ValueNotifier<OnboardingGate>(OnboardingGate.incomplete);

      expect(
        onboardingGuard(
          context,
          _stateWithLocation(splashRoute),
          notifier,
          () => 'ws-1',
        ),
        onboardingRoute,
      );

      notifier.dispose();
    });
  });

  // ---------------------------------------------------------------------------
  // onboardingGateProvider
  // ---------------------------------------------------------------------------
  //
  // The gate provider stitches together credentials, gh-CLI status and
  // workspaces. The key invariant we care about (and that fixes the
  // onboarding flash) is that the gate is `loading` until every input
  // resolves, then transitions to complete/incomplete. The router-level
  // guard tests above cover the user-visible behavior of that transition.
  group('onboardingGateProvider', () {
    test('a demo server is complete, whatever the forge says', () {
      // The demo regression: a visitor redeems into a furnished workspace, but
      // `oauth.*` and `credentials.*` are absent from a demo server's op
      // registry, so no forge can ever be connected. Running the normal gate
      // resolved to `incomplete` and offered a setup flow for a credential that
      // cannot exist, in front of a workspace that was already set up.
      final container = ProviderContainer(
        overrides: [
          isDemoServerProvider.overrideWithValue(true),
          // Deliberately the WORST case for the normal gate: no forge, no
          // workspaces, no finished flag. A demo is complete regardless.
          workspacesProvider.overrideWithValue(
            const AsyncValue<List<Workspace>>.data([]),
          ),
          forgeConnectionsProvider.overrideWith(
            (ref) async => const <ForgeConnection>[],
          ),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
    });

    test('a demo server holds the splash until the workspaces answer', () {
      // The splash redirect picks its landing workspace when the gate opens. A
      // visitor has no remembered workspace, so a gate that opened before the
      // list arrived sent them to the picker instead of their workspace.
      final container = ProviderContainer(
        overrides: [
          isDemoServerProvider.overrideWithValue(true),
          workspacesProvider.overrideWithValue(
            const AsyncValue<List<Workspace>>.loading(),
          ),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.loading);
    });

    test('a real server still runs the full gate', () {
      // The other half of the guard: the bypass must be keyed on the demo flag
      // and nothing else, or it would hide a genuinely incomplete setup.
      final container = ProviderContainer(
        overrides: [
          isDemoServerProvider.overrideWithValue(false),
          onboardingFinishedProvider.overrideWithValue(false),
          workspacesProvider.overrideWithValue(
            const AsyncValue<List<Workspace>>.loading(),
          ),
          forgeConnectionsProvider.overrideWith(
            (ref) async => const <ForgeConnection>[],
          ),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.loading);
    });

    test('an incomplete verdict waits for the forge connections', () async {
      // The flow plans its steps from them once, at its start.
      final container = _gateContainer(
        workspaces: const [],
        connections: null,
        onboardingFinished: false,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.loading);
    });

    test('is loading until the workspaces stream emits', () {
      final container = ProviderContainer(
        overrides: [
          onboardingFinishedProvider.overrideWithValue(true),
          workspacesProvider.overrideWithValue(
            const AsyncValue<List<Workspace>>.loading(),
          ),
          forgeConnectionsProvider.overrideWith(
            (ref) async => const [_connectedGitHub],
          ),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.loading);
    });

    test('resolves to complete when authed with a workspace', () async {
      final container = _gateContainer(
        workspaces: [_workspaceRow()],
        connections: const [_connectedGitHub],
        onboardingFinished: true,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
    });

    test('a FINISHED setup that lost its forge stays in the app', () async {
      // The credential is the only missing piece: the shell warns in place and
      // offers the sign-in. It must not resolve to `incomplete` — that would
      // re-ask for a workspace they already have and read as if the install
      // was reset.
      final container = _gateContainer(
        workspaces: [_workspaceRow()],
        connections: const [_disconnectedGitHub],
        onboardingFinished: true,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
    });

    test('a FINISHED setup with no forge and no workspace onboards', () async {
      final container = _gateContainer(
        workspaces: const [],
        connections: const [_disconnectedGitHub],
        onboardingFinished: true,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.incomplete);
    });

    test('a FINISHED person who may not create a workspace is not sent back '
        'to create one', () async {
      // The flow has nothing left for them: the gate opens and the landing
      // falls back to the picker, which says an admin has to invite them.
      final container = _gateContainer(
        workspaces: const [],
        connections: null,
        onboardingFinished: true,
        canCreate: false,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
    });

    test('someone who may not create still walks the flow once', () async {
      final container = _gateContainer(
        workspaces: const [],
        connections: const [_disconnectedGitHub],
        onboardingFinished: false,
        canCreate: false,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.incomplete);
    });

    test('an INVITED member with no forge onboards, not re-auths', () async {
      // An invited member has a workspace they never created and has never
      // onboarded: the workspace proves nothing about them.
      final container = _gateContainer(
        workspaces: [_workspaceRow()],
        connections: const [_disconnectedGitHub],
        onboardingFinished: false,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.incomplete);
    });

    test(
      'every account passes the flow once, even in a ready workspace',
      () async {
        // A forge and a workspace are not a finished onboarding: the flow then
        // shows only "You", but it shows.
        final container = _gateContainer(
          workspaces: [_workspaceRow()],
          connections: const [_connectedGitHub],
          onboardingFinished: false,
        );
        addTearDown(container.dispose);

        container.read(onboardingGateProvider);
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(onboardingGateProvider),
          OnboardingGate.incomplete,
        );
      },
    );

    test('a finished account with a workspace does not wait for the forge', () {
      // A forge credential gates nothing for someone already set up, so an
      // unanswered `forge.listConnections` cannot hold the splash.
      final container = _gateContainer(
        workspaces: [_workspaceRow()],
        connections: null,
        onboardingFinished: true,
      );
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
    });

    test('holds the splash while the finished flag is unknown', () async {
      // Guessing costs a screen the guard will not let us take back: the guard
      // never redirects away from onboarding, so a wrong guess here strands a
      // returning operator in the flow.
      final container = _gateContainer(
        workspaces: [_workspaceRow()],
        connections: const [_disconnectedGitHub],
        onboardingFinished: null,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.loading);
    });

    test('the effects never record the finished flag', () async {
      // Only the flow's last step does: a setup that looks complete is not a
      // finished onboarding, and there is no carry-over for an account whose
      // flag was never set.
      var pushes = 0;
      final container = _gateContainer(
        workspaces: [_workspaceRow()],
        connections: const [_connectedGitHub],
        onboardingFinished: false,
        push: () async => pushes++,
      );
      addTearDown(container.dispose);

      container.listen(onboardingGateEffectsProvider, (_, _) {});
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.incomplete);
      expect(pushes, 0);
    });

    test('resolves to incomplete when authed without a workspace', () async {
      final container = _gateContainer(
        workspaces: const [],
        connections: const [_connectedGitHub],
        onboardingFinished: false,
      );
      addTearDown(container.dispose);

      container.read(onboardingGateProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.incomplete);
    });

    ProviderContainer cachedContainer(
      Map<String, Object> prefs, {
      SessionScope? scope,
    }) => ProviderContainer(
      overrides: [
        appPreferencesProvider.overrideWithValue(
          AppPreferences.inMemory(prefs),
        ),
        sessionScopeProvider.overrideWithValue(scope),
        onboardingFinishedProvider.overrideWithValue(null),
        workspacesProvider.overrideWithValue(
          const AsyncValue<List<Workspace>>.loading(),
        ),
        forgeConnectionsProvider.overrideWith(
          (ref) async => const <ForgeConnection>[],
        ),
      ],
    );
    final scopeA = SessionScope(serverId: 'srv-a', userId: 'usr-1');

    test('a cached INCOMPLETE verdict is not trusted before the live '
        'checks settle', () {
      // The guard never redirects away from /onboarding once the gate flips to
      // complete (so a half-finished flow is not cut short). A stale cached
      // `false` therefore strands a fully set-up operator inside onboarding on
      // every launch, and walking the flow again creates another workspace. So
      // only a cached COMPLETE short-circuits the splash.
      final container = cachedContainer({
        scopeA.key('onboarding_complete'): false,
      }, scope: scopeA);
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.loading);
    });

    test('a cached COMPLETE verdict for this server and user routes without '
        'the splash', () {
      final container = cachedContainer({
        scopeA.key('onboarding_complete'): true,
      }, scope: scopeA);
      addTearDown(container.dispose);

      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
    });

    test('another server, another user or an unscoped legacy verdict holds '
        'the splash', () {
      // H2: the verdict was device-global, so server B opened on server A's
      // "complete" and landed in A's workspace.
      final prefs = {
        scopeA.key('onboarding_complete'): true,
        'onboarding_complete': true,
      };
      for (final scope in [
        SessionScope(serverId: 'srv-b', userId: 'usr-1'),
        SessionScope(serverId: 'srv-a', userId: 'usr-2'),
        null,
      ]) {
        final container = cachedContainer(prefs, scope: scope);
        addTearDown(container.dispose);
        expect(
          container.read(onboardingGateProvider),
          OnboardingGate.loading,
          reason: '$scope',
        );
      }
    });

    test('the gate itself writes nothing; its effects cache the settled '
        'verdict under the session scope', () async {
      final prefs = AppPreferences.inMemory();
      final container = ProviderContainer(
        overrides: [
          appPreferencesProvider.overrideWithValue(prefs),
          sessionScopeProvider.overrideWithValue(scopeA),
          workspacesProvider.overrideWithValue(
            AsyncValue.data([_workspaceRow()]),
          ),
          forgeConnectionsProvider.overrideWith(
            (ref) async => const [_connectedGitHub],
          ),
          onboardingFinishedProvider.overrideWithValue(true),
        ],
      );
      addTearDown(container.dispose);

      container.listen(onboardingGateProvider, (_, _) {});
      await Future<void>.delayed(Duration.zero);
      expect(container.read(onboardingGateProvider), OnboardingGate.complete);
      expect(prefs.getBool(scopeA.key('onboarding_complete')), isNull);

      container.listen(onboardingGateEffectsProvider, (_, _) {});
      await Future<void>.delayed(Duration.zero);
      expect(prefs.getBool(scopeA.key('onboarding_complete')), isTrue);
      expect(prefs.getBool('onboarding_complete'), isNull);
    });
  });

  // ---------------------------------------------------------------------------
  // onboardingFinishedProvider — the "has this PERSON been set up" flag
  // ---------------------------------------------------------------------------
  group('onboardingFinishedProvider', () {
    ProviderContainer containerWith({
      Future<IdentityMe> Function()? identity,
      Future<void> Function()? push,
      AppPreferences? prefs,
    }) => ProviderContainer(
      overrides: [
        appPreferencesProvider.overrideWithValue(
          prefs ?? AppPreferences.inMemory(),
        ),
        currentIdentityProvider.overrideWith(
          (ref) =>
              identity == null ? Completer<IdentityMe>().future : identity(),
        ),
        onboardingFinishedPushProvider.overrideWithValue(push ?? () async {}),
      ],
    );

    test('is null while identity has not resolved', () {
      // Null is NOT "no". The gate parks on the splash rather than guessing,
      // because the guard will not redirect back out of onboarding.
      final container = containerWith();
      addTearDown(container.dispose);

      expect(container.read(onboardingFinishedProvider), isNull);
    });

    test('reads the timestamp off the caller own user', () async {
      // The flag follows the ACCOUNT: someone who set up on their desktop and
      // then signs in on the phone has onboarded, and the phone learns it from
      // `identity.me` rather than from anything stored on the phone.
      final container = containerWith(
        identity: () async => _me(onboardingFinishedAt: DateTime(2025)),
      );
      addTearDown(container.dispose);

      expect(await _settledFlag(container), isTrue);
    });

    test('is false once identity answers with no timestamp', () async {
      final container = containerWith(identity: () async => _me());
      addTearDown(container.dispose);

      expect(await _settledFlag(container), isFalse);
    });

    test('no device-local value can make it true', () async {
      // The regression this whole lane exists for. `onboarding_finished` used
      // to be a synced preference read local-copy-first, and the preference
      // sync's promotion pass pushes a device's local values onto whichever
      // account first signs in there. A machine that had onboarded once marked
      // a brand-new user as already set up, and the gate offered them the
      // re-auth screen instead of the setup they had never done.
      final container = containerWith(
        identity: () async => _me(),
        prefs: AppPreferences.inMemory(const {'onboarding_finished': true}),
      );
      addTearDown(container.dispose);

      expect(await _settledFlag(container), isFalse);
    });

    test('a failed first identity read is unknown, not "no"', () async {
      // "No" would send a set-up person into onboarding, where the guard
      // keeps them.
      final container = containerWith(
        identity: () async => throw StateError('offline'),
      );
      addTearDown(container.dispose);
      final sub = container.listen(onboardingFinishedProvider, (_, _) {});
      addTearDown(sub.close);
      await expectLater(
        container.read(currentIdentityProvider.future),
        throwsStateError,
      );

      expect(container.read(onboardingFinishedProvider), isNull);
    });

    /// Hands the flow's [WidgetRef] to [body], inside [container].
    Future<void> withWidgetRef(
      WidgetTester tester,
      ProviderContainer container,
      Future<void> Function(WidgetRef ref) body,
    ) async {
      late WidgetRef captured;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Consumer(
            builder: (context, ref, _) {
              captured = ref;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.runAsync(() => body(captured));
    }

    testWidgets('the flow writes the flag once and coalesces a double tap', (
      tester,
    ) async {
      var pushes = 0;
      final gate = Completer<void>();
      final container = containerWith(
        identity: () async => _me(),
        push: () async {
          pushes++;
          await gate.future;
        },
      );
      addTearDown(container.dispose);

      await withWidgetRef(tester, container, (ref) async {
        final first = markOnboardingFinishedFromWidget(ref);
        final second = markOnboardingFinishedFromWidget(ref);
        gate.complete();
        await Future.wait([first, second]);
      });

      expect(pushes, 1);
    });

    testWidgets('a failed write is swallowed and does not latch the writer', (
      tester,
    ) async {
      // The flow awaits this before navigating, so a server that is down must
      // not throw into it, but the writer must be able to try again.
      var pushes = 0;
      final container = containerWith(
        identity: () async => _me(),
        push: () async {
          pushes++;
          throw StateError('offline');
        },
      );
      addTearDown(container.dispose);

      await withWidgetRef(tester, container, (ref) async {
        await markOnboardingFinishedFromWidget(ref);
        await markOnboardingFinishedFromWidget(ref);
      });
      expect(pushes, 2);
    });
  });

  // ---------------------------------------------------------------------------
  // router structure (built inline to avoid ref.onDispose interaction)
  // ---------------------------------------------------------------------------
  group('router structure', () {
    test('has expected top-level routes', () {
      final router = _buildRouter();
      addTearDown(router.dispose);
      final routes = router.configuration.routes;

      final routePaths = routes.whereType<GoRoute>().map((r) => r.path).toSet();
      expect(routePaths, contains(onboardingRoute));
      // The picker is now a top-level route (outside the workspace shell).
      expect(routePaths, contains(workspaceListRoute));
      // A bare `/workspaces/:workspaceId` is the workspace-root redirect.
      expect(routePaths, contains(workspaceRoot(workspaceIdParam)));

      final shellRoutes = routes.whereType<ShellRoute>().expand(
        (s) => s.routes,
      );
      final shellPaths = shellRoutes
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toSet();

      // Shell children use absolute, workspace-prefixed patterns.
      expect(shellPaths, contains(inboxRoute(workspaceIdParam)));
      expect(shellPaths, contains(pullRequestsRoute(workspaceIdParam)));
      expect(shellPaths, contains(apiKeysRoute(workspaceIdParam)));
      expect(shellPaths, contains(settingsRoute(workspaceIdParam)));
    });

    test('pull-requests route has nested :owner/:repo/:prNumber route', () {
      final router = _buildRouter();
      addTearDown(router.dispose);
      final shellRoutes = router.configuration.routes
          .whereType<ShellRoute>()
          .expand((s) => s.routes);
      final prRoute = shellRoutes.whereType<GoRoute>().firstWhere(
        (r) => r.path == pullRequestsRoute(workspaceIdParam),
      );

      final subPaths = prRoute.routes
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toSet();
      expect(subPaths, contains(':owner/:repo/:prNumber'));
    });

    test('workspace picker is a top-level route, not in the shell', () {
      final router = _buildRouter();
      addTearDown(router.dispose);

      final topLevelPaths = router.configuration.routes
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toSet();
      expect(topLevelPaths, contains(workspaceListRoute));

      final shellPaths = router.configuration.routes
          .whereType<ShellRoute>()
          .expand((s) => s.routes)
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toSet();
      // The list route no longer lives inside the shell and there is no
      // `:workspaceId` child under it (the prefix moved onto shell children).
      expect(shellPaths, isNot(contains(workspaceListRoute)));
    });

    test('redirect is configured', () {
      final router = _buildRouter();
      addTearDown(router.dispose);

      expect(router.configuration.topRedirect, isNotNull);
    });

    test('exposes a non-empty route list', () {
      final router = _buildRouter();
      addTearDown(router.dispose);

      expect(router.configuration.routes, isNotEmpty);
    });

    test('declares the splash route at the top level', () {
      final router = _buildRouter();
      addTearDown(router.dispose);

      final routePaths = router.configuration.routes
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toSet();
      expect(routePaths, contains(splashRoute));
    });
  });

  group('app_router route paths', () {
    test('splashRoute is /splash', () {
      expect(splashRoute, '/splash');
    });

    test('settingsGeneralRoute is scoped to you', () {
      expect(settingsGeneralRoute('w1'), '/workspaces/w1/settings/you/general');
    });

    test('settingsLabsRoute is scoped to you', () {
      expect(settingsLabsRoute('w1'), '/workspaces/w1/settings/you/labs');
    });

    test('settingsMaintenanceRoute is scoped to the server', () {
      expect(
        settingsMaintenanceRoute('w1'),
        '/workspaces/w1/settings/server/maintenance',
      );
    });

    test('a subject of a merged page is a part of that page, not a path', () {
      final subjects = {
        settingsNewsfeedRoute('w1'): (settingsGeneralRoute('w1'), 'newsfeed'),
        settingsLinksRoute('w1'): (settingsGeneralRoute('w1'), 'links'),
        settingsDiagnosticsRoute('w1'): (
          settingsMaintenanceRoute('w1'),
          'diagnostics',
        ),
        settingsBackupRoute('w1'): (settingsMaintenanceRoute('w1'), 'backup'),
        settingsAboutRoute('w1'): (settingsMaintenanceRoute('w1'), 'about'),
      };
      for (final MapEntry(key: link, value: (page, section))
          in subjects.entries) {
        final uri = Uri.parse(link);
        expect(uri.path, page, reason: link);
        expect(settingsSectionOf(uri), section, reason: link);
      }
    });

    // Settings paths are namespaced by SCOPE, so the URL states who a change
    // affects rather than only the sidebar grouping doing so.
    test('settingsProfileRoute is scoped to the workspace', () {
      expect(
        settingsProfileRoute('w1'),
        '/workspaces/w1/settings/workspace/profile',
      );
    });

    test('settingsAppearanceRoute is scoped to you', () {
      expect(
        settingsAppearanceRoute('w1'),
        '/workspaces/w1/settings/you/appearance',
      );
    });

    test('settings opens on the profile', () {
      expect(settingsLandingRoute('w1'), '/workspaces/w1/settings/you/profile');
    });

    test('connected accounts are a part of the profile page, not a path', () {
      final accounts = Uri.parse(settingsAccountsRoute('w1'));
      expect(accounts.path, settingsAccountProfileRoute('w1'));
      expect(settingsSectionOf(accounts), 'accounts');
      expect(
        settingsSectionOf(Uri.parse(settingsAccountProfileRoute('w1'))),
        isNull,
      );
    });

    test('settingsAdaptersRoute is scoped to the server', () {
      expect(
        settingsAdaptersRoute('w1'),
        '/workspaces/w1/settings/server/providers',
      );
    });

    test('settingsAgentsRoute is scoped to the workspace', () {
      expect(
        settingsAgentsRoute('w1'),
        '/workspaces/w1/settings/workspace/agents',
      );
    });

    test('settingsReposRoute is scoped to the workspace', () {
      expect(
        settingsReposRoute('w1'),
        '/workspaces/w1/settings/workspace/repositories',
      );
    });

    test('settingsMeetingsRoute is scoped to the workspace', () {
      expect(
        settingsMeetingsRoute('w1'),
        '/workspaces/w1/settings/workspace/meetings',
      );
    });

    test('settingsSkillsRoute is scoped to the workspace', () {
      expect(
        settingsSkillsRoute('w1'),
        '/workspaces/w1/settings/workspace/skills',
      );
    });

    test('spacesRoute is /workspaces/w1/spaces', () {
      expect(spacesRoute('w1'), '/workspaces/w1/spaces');
    });

    test('spaceRoute is /workspaces/w1/spaces/c1', () {
      expect(spaceRoute('w1', 'c1'), '/workspaces/w1/spaces/c1');
    });

    test('newsfeedArticleRoute generates correct path', () {
      expect(
        newsfeedArticleRoute('w1', 'abc123'),
        '/workspaces/w1/newsfeed/article/abc123',
      );
    });

    test('newsfeedArticleRoute with UUID', () {
      expect(
        newsfeedArticleRoute('w1', '550e8400-e29b-41d4-a716-446655440000'),
        '/workspaces/w1/newsfeed/article/550e8400-e29b-41d4-a716-446655440000',
      );
    });

    test('settings route is declared in the shell', () {
      final router = _buildRouter();
      addTearDown(router.dispose);
      final shellRoutes = router.configuration.routes
          .whereType<ShellRoute>()
          .expand((s) => s.routes);
      final settingsRouteDef = shellRoutes.whereType<GoRoute>().firstWhere(
        (r) => r.path == settingsRoute(workspaceIdParam),
      );
      expect(settingsRouteDef.path, settingsRoute(workspaceIdParam));
    });
  });
}
