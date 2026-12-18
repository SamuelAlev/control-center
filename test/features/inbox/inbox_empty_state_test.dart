import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/forge_connection.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_access.dart';
import 'package:cc_domain/features/service_status/domain/entities/github_service_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/inbox/presentation/widgets/inbox_empty_state.dart';
import 'package:control_center/features/pr_review/providers/pr_list_providers.dart';
import 'package:control_center/features/service_status/providers/service_status_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

GitHubServiceStatus _status(
  GitHubStatusIndicator indicator, {
  List<GitHubStatusIncident> incidents = const [],
}) => GitHubServiceStatus(
  indicator: indicator,
  description: 'Partial System Outage',
  components: const [],
  incidents: incidents,
  fetchedAt: DateTime(2026, 8, 17),
);

GitHubStatusIncident _incident(String name) => GitHubStatusIncident(
  id: 'i1',
  name: name,
  status: 'investigating',
  shortlink: 'https://stspg.io/abc',
  createdAt: DateTime(2026, 8, 17),
  updatedAt: DateTime(2026, 8, 17),
);

Widget _wrap({
  required GitHubStatusIndicator indicator,
  String login = 'samuelalev',
  List<GitHubStatusIncident> incidents = const [],
  List<RepoAccessIssue> inaccessible = const [],
  Future<List<ForgeConnection>>? connections,
}) => ProviderScope(
  overrides: [
    // Settled by default: an empty login then means "asked, none found".
    forgeConnectionsProvider.overrideWith(
      (ref) => connections ?? Future.value(const <ForgeConnection>[]),
    ),
    githubStatusProvider.overrideWithValue(
      AsyncValue.data(_status(indicator, incidents: incidents)),
    ),
    viewerLoginsProvider.overrideWith(
      (ref) => login.isEmpty ? const {} : {ForgeHost.github: login},
    ),
    prsByRepoProvider.overrideWith(
      () => _SeededPrsByRepoNotifier(inaccessible),
    ),
  ],
  child: testWrap(const InboxEmptyState()),
);

class _SeededPrsByRepoNotifier extends PrsByRepoNotifier {
  _SeededPrsByRepoNotifier(this.inaccessible);

  final List<RepoAccessIssue> inaccessible;

  @override
  Future<PrsByRepoState> build() async => PrsByRepoState(
    repos: const [],
    hasMore: const {},
    nextPage: const {},
    loadingMore: const {},
    repoAccess: inaccessible,
  );
}

void main() {
  group('resolveInboxEmptyCaveat', () {
    test('a healthy GitHub with a resolved login has no caveat', () {
      expect(
        resolveInboxEmptyCaveat(
          indicator: GitHubStatusIndicator.none,
          viewerLogins: const {ForgeHost.github: 'octocat'},
        ),
        isNull,
      );
    });

    test('every degraded indicator raises the GitHub caveat', () {
      for (final indicator in [
        GitHubStatusIndicator.minor,
        GitHubStatusIndicator.major,
        GitHubStatusIndicator.critical,
        GitHubStatusIndicator.maintenance,
      ]) {
        expect(
          resolveInboxEmptyCaveat(
            indicator: indicator,
            viewerLogins: const {ForgeHost.github: 'octocat'},
          ),
          InboxEmptyCaveat.githubDegraded,
          reason: '$indicator must be flagged',
        );
      }
    });

    test('an unresolved login raises the identity caveat', () {
      expect(
        resolveInboxEmptyCaveat(
          indicator: GitHubStatusIndicator.none,
          viewerLogins: const {},
        ),
        InboxEmptyCaveat.identityUnresolved,
      );
    });

    // The specific fact wins: "GitHub might be down" is true during an outage
    // but leaves the operator with no idea why their inbox is empty, while an
    // unresolved login says it is empty by construction.
    test('an unresolved login outranks a degraded GitHub', () {
      expect(
        resolveInboxEmptyCaveat(
          indicator: GitHubStatusIndicator.critical,
          viewerLogins: const {},
        ),
        InboxEmptyCaveat.identityUnresolved,
      );
    });

    test('a suspended installation outranks a degraded GitHub', () {
      expect(
        resolveInboxEmptyCaveat(
          indicator: GitHubStatusIndicator.critical,
          viewerLogins: const {ForgeHost.github: 'octocat'},
          installationSuspended: true,
        ),
        InboxEmptyCaveat.installationSuspended,
      );
    });

    test('an unresolved login still outranks a suspended installation', () {
      expect(
        resolveInboxEmptyCaveat(
          indicator: GitHubStatusIndicator.none,
          viewerLogins: const {},
          installationSuspended: true,
        ),
        InboxEmptyCaveat.identityUnresolved,
      );
    });

    test(
      'an unloaded or unreachable status page is not evidence by itself',
      () {
        expect(
          resolveInboxEmptyCaveat(
            indicator: null,
            viewerLogins: const {ForgeHost.github: 'octocat'},
          ),
          isNull,
        );
        expect(
          resolveInboxEmptyCaveat(
            indicator: GitHubStatusIndicator.unknown,
            viewerLogins: const {ForgeHost.github: 'octocat'},
          ),
          isNull,
        );
      },
    );
  });

  group('InboxEmptyState', () {
    testWidgets('claims "all caught up" only when GitHub is healthy', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(indicator: GitHubStatusIndicator.none));
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up"), findsOneWidget);
      expect(find.text('GitHub might be down'), findsNothing);
    });

    testWidgets('reports a possible outage instead of a clear queue', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          indicator: GitHubStatusIndicator.critical,
          incidents: [_incident('Incident with GitHub.com')],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up"), findsNothing);
      expect(find.text('GitHub might be down'), findsOneWidget);
      // The status word matches the service-status tag's vocabulary and the
      // incident GitHub named is quoted verbatim.
      expect(find.textContaining('Outage'), findsOneWidget);
      expect(find.textContaining('Incident with GitHub.com'), findsOneWidget);
      expect(find.text('Open githubstatus.com'), findsOneWidget);
    });

    testWidgets('explains an unresolved identity rather than an empty queue', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(indicator: GitHubStatusIndicator.none, login: ''),
      );
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up"), findsNothing);
      expect(find.text("Couldn't confirm your GitHub account"), findsOneWidget);
      expect(
        find.text('Open githubstatus.com'),
        findsNothing,
        reason: 'a healthy GitHub is not the culprit, so do not point there',
      );
    });

    // Right after connecting to a server the identity read is in flight: an
    // empty login is "not answered yet", not a failed confirmation.
    testWidgets('shows a spinner while the identity is still being read', (
      tester,
    ) async {
      final pending = Completer<List<ForgeConnection>>();
      await tester.pumpWidget(
        _wrap(
          indicator: GitHubStatusIndicator.none,
          login: '',
          connections: pending.future,
        ),
      );
      await tester.pump();

      expect(find.byType(CcSpinner), findsOneWidget);
      expect(find.text("Couldn't confirm your GitHub account"), findsNothing);
      expect(find.text("You're all caught up"), findsNothing);

      pending.complete(const []);
      await tester.pumpAndSettle();

      expect(find.byType(CcSpinner), findsNothing);
      expect(find.text("Couldn't confirm your GitHub account"), findsOneWidget);
    });

    // The state the operator actually hit: GitHub degraded AND the login
    // unresolved. The headline must be the specific fact, with the outage
    // named as the likely cause.
    testWidgets('during an outage it still names the identity as the blocker', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          indicator: GitHubStatusIndicator.major,
          login: '',
          incidents: [_incident('Incident with GitHub.com')],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text("Couldn't confirm your GitHub account"), findsOneWidget);
      expect(find.text('GitHub might be down'), findsNothing);
      expect(
        find.textContaining('GitHub status: Major issues.'),
        findsOneWidget,
      );
      expect(find.textContaining('Incident with GitHub.com'), findsOneWidget);
      expect(find.text('Open githubstatus.com'), findsOneWidget);
    });

    testWidgets('names a suspended install instead of claiming a clear queue', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          indicator: GitHubStatusIndicator.none,
          inaccessible: [
            RepoAccessIssue(
              forge: ForgeHost.github,
              owner: 'SuspendedOrg',
              name: 'suspended-repo',
              repoId: 'r1',
              state: RepoAccessState.installationSuspended,
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up"), findsNothing);
      expect(find.text('GitHub App installation suspended'), findsOneWidget);
      expect(
        find.text(
          'Automation for SuspendedOrg/suspended-repo is paused until an '
          'owner of the account resumes the installation on GitHub.',
        ),
        findsOneWidget,
      );
    });
  });
}
