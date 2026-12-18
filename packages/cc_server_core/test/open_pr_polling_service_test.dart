import 'dart:async';
import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show NetworkException;
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/pr_events.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart'
    show ClosedPrOutcome;
import 'package:cc_domain/features/pr_review/domain/services/pr_change_signals.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/detect_pr_watch_events.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/forge/github_rate_budget.dart';
import 'package:cc_server_core/src/forge/repo_access_registry.dart';
import 'package:cc_server_core/src/pr_review/open_pr_polling_service.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

// Fakes

class FakeWorkspaceRepository implements WorkspaceRepository {
  FakeWorkspaceRepository({required this.workspaces, required this.reposByWs});

  final List<Workspace> workspaces;
  final Map<String, List<Repo>> reposByWs;

  @override
  Stream<List<Workspace>> watchAll() => Stream.value(workspaces);

  @override
  Future<List<Workspace>> getAll() async => workspaces;

  @override
  Future<Workspace?> getById(String id) async {
    for (final w in workspaces) {
      if (w.id == id) {
        return w;
      }
    }
    return null;
  }

  @override
  Stream<List<Repo>> watchReposForWorkspace(String workspaceId) =>
      Stream.value(reposByWs[workspaceId] ?? const []);

  @override
  Future<String> upsert(Workspace workspace) => throw UnimplementedError();

  @override
  Future<void> delete(String id) => throw UnimplementedError();

  @override
  Future<void> setReposForWorkspace(String workspaceId, List<String> repoIds) =>
      throw UnimplementedError();

  @override
  Future<bool> isRepoLinkedToWorkspace(String workspaceId, String repoId) =>
      throw UnimplementedError();

  @override
  Future<void> unlinkRepoFromWorkspace(String workspaceId, String repoId) =>
      throw UnimplementedError();

  @override
  Future<void> reorderWorkspaces(List<String> orderedIds) async {}
}

class FakeOpenPrFetchPort implements OpenPrFetchPort {
  /// Scripted probe results per repo id.
  final Map<String, ({bool changed, String? etag})> probeResults = {};

  /// Scripted probe errors per repo id, thrown instead of answering.
  final Map<String, Object> probeErrors = {};

  /// Decides a probe's error per call, before [probeErrors]: what a server
  /// that refuses from its own access record looks like to the poller.
  Future<Object?> Function(Repo repo)? probeErrorFor;

  /// Repo ids probed, in order (across sweeps).
  final List<String> probedRepoIds = [];

  /// The ETag each probe was sent, in order (across sweeps).
  final List<String?> probedEtags = [];

  /// The repo ids each `fetchGroups` call asked for, in call order.
  final List<List<String>> fetchedRepoIds = [];

  /// Scripted group results (whatever `fetchGroups` should return next).
  List<OpenPrGroup> groups = [];

  /// Repo ids GitHub is pretending NOT to have answered for — the partial
  /// failure the batch query tolerates. Every other requested repo resolves.
  Set<String> unresolvedRepoIds = {};

  /// Scripted checks results per repo id.
  Map<String, Map<int, PrStatusOverlay>> checks = {};

  /// PR numbers that resolve as merged.
  final Set<int> mergedNumbers = {};

  /// PR numbers whose terminal status cannot be confirmed yet.
  final Set<int> unknownNumbers = {};

  /// PR numbers the forge answers 404 for (deleted, or archived and hidden
  /// from the App's token).
  final Set<int> notFoundNumbers = {};

  final Map<String, List<PullRequest>> branchHistory = {};
  final Set<String> unavailableHistoryBranches = {};
  int branchHistoryCalls = 0;

  /// Scripted surgical PR results per repo id, keyed by PR number.
  final Map<String, Map<int, PullRequest>> surgicalPrs = {};
  final List<({String repoId, List<int> numbers})> fetchPullRequestsCalls = [];

  int probeCalls = 0;
  int fetchGroupsCalls = 0;
  int fetchChecksCalls = 0;
  final List<Map<String, List<String>>?> fetchChecksNodeIds = [];

  /// When set, `fetchGroups` parks on this gate — lets tests hold a sweep
  /// mid-flight.
  Completer<void>? fetchGroupsGate;

  @override
  Future<({bool changed, String? etag})> probeRepo(
    Repo repo,
    String? etag, {
    String? workspaceId,
  }) async {
    probeCalls++;
    probedRepoIds.add(repo.id);
    probedEtags.add(etag);
    final error = await probeErrorFor?.call(repo) ?? probeErrors[repo.id];
    if (error != null) {
      throw error;
    }
    return probeResults[repo.id] ?? (changed: false, etag: 'etag-1');
  }

  @override
  Future<OpenPrFetchResult> fetchGroups(
    List<Repo> repos, {
    String? workspaceId,
  }) async {
    fetchGroupsCalls++;
    fetchedRepoIds.add([for (final r in repos) r.id]);
    final gate = fetchGroupsGate;
    if (gate != null) {
      await gate.future;
    }
    return (
      groups: groups,
      resolvedRepoIds: {
        for (final r in repos)
          if (!unresolvedRepoIds.contains(r.id)) r.id,
      },
    );
  }

  @override
  Future<Map<String, Map<int, PrStatusOverlay>>> fetchChecks(
    List<Repo> repos, {
    String? workspaceId,
    Map<String, List<String>>? prNodeIdsByRepoId,
  }) async {
    fetchChecksCalls++;
    fetchChecksNodeIds.add(prNodeIdsByRepoId);
    return checks;
  }

  @override
  Future<Map<int, PullRequest>?> fetchPullRequests(
    Repo repo,
    List<int> prNumbers, {
    String? workspaceId,
  }) async {
    fetchPullRequestsCalls.add((repoId: repo.id, numbers: prNumbers));
    final byRepo = surgicalPrs[repo.id];
    if (byRepo == null) {
      return null;
    }
    return {
      for (final n in prNumbers) n: ?byRepo[n],
    };
  }

  @override
  Future<ClosedPrOutcome?> closedOutcome(
    Repo repo,
    int prNumber, {
    String? workspaceId,
  }) async {
    closedOutcomeCalls.add(prNumber);
    if (unknownNumbers.contains(prNumber)) {
      return null;
    }
    if (notFoundNumbers.contains(prNumber)) {
      return ClosedPrOutcome.notFound;
    }
    return mergedNumbers.contains(prNumber)
        ? ClosedPrOutcome.merged
        : ClosedPrOutcome.closed;
  }

  /// PR numbers asked about, in order (across sweeps).
  final List<int> closedOutcomeCalls = [];

  @override
  Future<List<PullRequest>?> fetchBranchHistory(
    Repo repo,
    String branch, {
    String? workspaceId,
  }) async {
    branchHistoryCalls++;
    if (unavailableHistoryBranches.contains(branch)) {
      return null;
    }
    return branchHistory[branch] ?? [];
  }

  /// Scripted forge verdict for the readiness confirmation, per PR number.
  /// Absent = `unknown`, i.e. "not confirmed", which suppresses the edge.
  final Map<int, PrMergeableState> mergeStates = {};

  /// Scripted approver for the attribution fallback, per PR number.
  final Map<int, String> approvers = {};

  /// Scripted failing check, per PR number.
  final Map<int, ({String name, String? url})> failingChecks = {};

  int mergeStateCalls = 0;
  int latestApproverCalls = 0;
  int firstFailingCheckCalls = 0;

  @override
  Future<PrMergeableState> mergeState(
    Repo repo,
    int prNumber, {
    String? workspaceId,
  }) async {
    mergeStateCalls++;
    return mergeStates[prNumber] ?? PrMergeableState.unknown;
  }

  @override
  Future<String?> latestApprover(
    Repo repo,
    int prNumber, {
    String? workspaceId,
  }) async {
    latestApproverCalls++;
    return approvers[prNumber];
  }

  @override
  Future<({String name, String? url})?> firstFailingCheck(
    Repo repo,
    int prNumber, {
    String? workspaceId,
  }) async {
    firstFailingCheckCalls++;
    return failingChecks[prNumber];
  }
}

// Helpers

Repo _repo(String id) => Repo(
  id: id,
  name: id,
  path: '/tmp/$id',
  remoteOwner: 'o',
  remoteName: id,
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
);

Workspace _workspace(String id) => Workspace(
  id: id,
  name: id,
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
);

PullRequest _pr(
  int number, {
  String title = 'PR',
  String checks = 'none',
  String? headSha,
  String? headRef,
  String author = 'u',
  bool isDraft = false,
  PrState state = PrState.open,
  PrReviewDecision reviewDecision = PrReviewDecision.none,
  PrMergeableState mergeableState = PrMergeableState.unrecognized,
  List<String> requestedReviewers = const [],
  List<String> requestedTeamSlugs = const [],
}) => PullRequest(
  id: number,
  number: number,
  title: '$title $number',
  body: '',
  state: state,
  isDraft: isDraft,
  author: PrUser(login: author, avatarUrl: ''),
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
  repoFullName: 'o/r1',
  htmlUrl: '',
  externalId: 'n$number',
  headSha: headSha ?? 's$number',
  baseRef: 'main',
  headRef: headRef ?? 'f$number',
  requestedReviewers: [
    for (final r in requestedReviewers) PrUser(login: r, avatarUrl: ''),
  ],
  requestedTeamSlugs: requestedTeamSlugs,
  reviewDecision: reviewDecision,
  mergeableState: mergeableState,
  checksStatus: PrChecksStatus.values.firstWhere(
    (c) => c.name == checks,
    orElse: () => PrChecksStatus.none,
  ),
);

/// A tiny wire mapper sufficient for snapshot diffing in tests (the real one
/// lives in the RPC catalog; the poller only relies on `number`, `title`,
/// `author`, `updated_at`, `head_sha`, `checks_status`, `review_decision` and
/// — for `openPrForHeadBranch` — `head_ref`).
Map<String, dynamic> _prToWire(PullRequest pr) => {
  'number': pr.number,
  'title': pr.title,
  'external_id': pr.externalId,
  'repo_full_name': pr.repoFullName,
  'author': {'login': pr.author?.login ?? ''},
  'updated_at': pr.updatedAt?.toIso8601String(),
  'head_sha': pr.headSha,
  'head_ref': pr.headRef,
  'checks_status': pr.checksStatus.name,
  'review_decision': pr.reviewDecision.name,
  // The fields the author-facing transition detector reads.
  'state': pr.state.name,
  'is_draft': pr.isDraft,
  'mergeable_state': pr.mergeableState.name,
  'requested_reviewers': [
    for (final r in pr.requestedReviewers) {'login': r.login},
  ],
  'requested_team_slugs': pr.requestedTeamSlugs,
};

// Tests

void main() {
  late CacheDatabase db;
  late FakeOpenPrFetchPort port;
  late FakeWorkspaceRepository workspaces;
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late PrChangeSignals signals;
  late DomainEventBus bus;
  late OpenPrPollingService poller;
  late RepoAccessRegistry access;
  late DateTime now;

  final repo1 = _repo('r1');

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, 'ws1');
    db = dbs.cacheOf('ws1');
    port = FakeOpenPrFetchPort();
    workspaces = FakeWorkspaceRepository(
      workspaces: [_workspace('ws1')],
      reposByWs: {
        'ws1': [repo1],
      },
    );
    signals = PrChangeSignals();
    bus = DomainEventBus();
    now = DateTime(2026, 1, 1, 12);
    access = RepoAccessRegistry(
      cacheFor: (workspaceId) => dbs.cacheOf(workspaceId).cacheDao,
      now: () => now,
    );
    poller = OpenPrPollingService(
      fetchPort: port,
      workspaceRepository: workspaces,
      workspaceDbs: dbs,
      repoAccess: access,
      forcedRefreshMinGap: Duration.zero,
      changeSignals: signals,
      prToWire: _prToWire,
      eventBus: bus,
      now: () => now,
    );
  });

  tearDown(() {
    poller.dispose();
    signals.dispose();
    bus.dispose();
  });

  Future<void> pump() async {
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  test('first sweep is a baseline: snapshot persisted, no events', () async {
    final events = <ExternalPrDetected>[];
    final sub = bus.on<ExternalPrDetected>().listen(events.add);
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];

    await poller.refreshNow('ws1');
    await pump();

    final raw = await db.cacheDao.read(
      'ws1',
      OpenPrPollingService.cacheKind,
      OpenPrPollingService.cacheKey,
    );
    expect(raw, isNotNull);
    final snapshot = jsonDecode(raw!) as Map<String, dynamic>;
    expect(snapshot['authenticated'], isTrue);
    expect(snapshot['repos'] as List, hasLength(1));
    expect(events, isEmpty, reason: 'baseline must not notify');

    await sub.cancel();
  });

  test(
    'a new PR after baseline publishes ExternalPrDetected + a signal',
    () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');

      final events = <ExternalPrDetected>[];
      final sub = bus.on<ExternalPrDetected>().listen(events.add);
      final received = <PrChangeSignal>[];
      final sigSub = signals
          .watch(workspaceId: 'ws1', repoFullName: 'o/r1')
          .listen(received.add);

      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');
      await pump();

      expect(events, hasLength(1));
      expect(events.single.prNumber, 2);
      expect(events.single.workspaceId, 'ws1');
      expect(received.map((s) => s.prNumber), contains(2));

      await sub.cancel();
      await sigSub.cancel();
    },
  );

  test('a vanished PR publishes PullRequestStatusChanged (merged)', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');

    final events = <PullRequestStatusChanged>[];
    final sub = bus.on<PullRequestStatusChanged>().listen(events.add);

    now = now.add(const Duration(minutes: 5));
    port.mergedNumbers.add(2);
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');
    await pump();

    expect(events, hasLength(1));
    expect(events.single.status, 'merged');
    expect(events.single.prNumber, 2);
    expect(events.single.workspaceId, 'ws1');

    await sub.cancel();
  });

  // Watch edges: for every polled pull request, whoever opened it, with no
  // member to tell (this poller knows no member logins).
  group('pull request watch edges', () {
    late List<PrWatchEvent> heard;
    late StreamSubscription<PrWatchEvent> sub;

    setUp(() {
      heard = [];
      sub = bus.on<PrWatchEvent>().listen(heard.add);
    });

    tearDown(() => sub.cancel());

    Future<void> sweep(List<PullRequest> prs) async {
      port.groups = [(repo: repo1, prs: prs, hasMore: false, totalCount: null)];
      await poller.refreshNow('ws1');
      await pump();
    }

    test('checks settle once, a failure names its check from the one '
        'lookup, and a re-run settles again', () async {
      port.failingChecks[1] = (name: 'build', url: 'https://ci/1');
      await sweep([_pr(1, checks: 'pending', author: 'builder-bot[bot]')]);
      expect(heard, isEmpty, reason: 'the baseline sweep is no edge');
      await sweep([_pr(1, checks: 'failing', author: 'builder-bot[bot]')]);
      final failed = heard.whereType<PrWatchChecksSettled>().single;
      expect(failed.passing, isFalse);
      expect(failed.failedChecks, ['build']);
      expect(failed.authorLogin, 'builder-bot[bot]');
      expect(port.firstFailingCheckCalls, 1);
      await sweep([_pr(1, checks: 'failing', author: 'builder-bot[bot]')]);
      expect(heard.whereType<PrWatchChecksSettled>(), hasLength(1));
      await sweep([_pr(1, checks: 'passing', author: 'builder-bot[bot]')]);
      expect(
        heard.whereType<PrWatchChecksSettled>().last.passing,
        isTrue,
      );
    });

    test('a review decision is review activity', () async {
      await sweep([_pr(1)]);
      await sweep([_pr(1, reviewDecision: PrReviewDecision.approved)]);
      final review = heard.whereType<PrWatchReviewActivity>().single;
      expect(review.decisionChanged, isTrue);
    });

    test('a merge is a closed edge that merged', () async {
      await sweep([_pr(1), _pr(2)]);
      now = now.add(const Duration(minutes: 5));
      port.mergedNumbers.add(2);
      await sweep([_pr(1)]);
      final closed = heard.whereType<PrWatchClosed>().single;
      expect(closed.prNumber, 2);
      expect(closed.merged, isTrue);
    });
  });

  test('a vanished PR the forge 404s for publishes closed', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');

    final events = <PullRequestStatusChanged>[];
    final sub = bus.on<PullRequestStatusChanged>().listen(events.add);

    now = now.add(const Duration(minutes: 5));
    port.notFoundNumbers.add(2);
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');
    await pump();

    expect(events.map((e) => (e.prNumber, e.status)), [(2, 'closed')]);

    await sub.cancel();
  });

  group('PrHeadChanged', () {
    // The sweep is the only place that holds BOTH the old and the new commit,
    // which is exactly what a stale-review check needs — the cache nudge that
    // already fired here carries no payload and no listeners outside the UI.

    Future<List<PrHeadChanged>> sweepWith(
      String firstSha,
      String secondSha, {
      String title = 'PR',
    }) async {
      port.groups = [
        (
          repo: repo1,
          prs: [_pr(1, title: title, headSha: firstSha)],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await poller.refreshNow('ws1');

      final events = <PrHeadChanged>[];
      final sub = bus.on<PrHeadChanged>().listen(events.add);

      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (
          repo: repo1,
          prs: [_pr(1, title: title, headSha: secondSha)],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await poller.refreshNow('ws1');
      await pump();
      await sub.cancel();
      return events;
    }

    test('a push carries both the old and the new commit', () async {
      final events = await sweepWith('aaa1111', 'bbb2222');

      expect(events, hasLength(1));
      final e = events.single;
      expect(e.workspaceId, 'ws1');
      expect(e.repoOwner, 'o');
      expect(e.repoName, 'r1');
      expect(e.prNumber, 1);
      expect(e.previousHeadSha, 'aaa1111');
      expect(e.headSha, 'bbb2222');
      expect(e.prTitle, contains('PR'));
    });

    test('a PR whose head did not move raises nothing', () async {
      // Titles, checks and review decisions all move without invalidating a
      // review. Only the commit does.
      final events = await sweepWith('aaa1111', 'aaa1111', title: 'Renamed');
      expect(events, isEmpty);
    });

    test('the baseline sweep raises nothing', () async {
      // A first sweep has no previous commit to compare against, so every
      // open PR would look like a fresh push.
      final events = <PrHeadChanged>[];
      final sub = bus.on<PrHeadChanged>().listen(events.add);
      port.groups = [
        (
          repo: repo1,
          prs: [_pr(1, headSha: 'aaa1111')],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await poller.refreshNow('ws1');
      await pump();
      expect(events, isEmpty);
      await sub.cancel();
    });

    test('a newly-detected PR raises nothing', () async {
      // It is announced as ExternalPrDetected. Claiming its head "changed"
      // would be true of every PR the moment it is first seen.
      port.groups = [
        (
          repo: repo1,
          prs: [_pr(1, headSha: 'aaa1111')],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await poller.refreshNow('ws1');

      final events = <PrHeadChanged>[];
      final sub = bus.on<PrHeadChanged>().listen(events.add);
      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (
          repo: repo1,
          prs: [
            _pr(1, headSha: 'aaa1111'),
            _pr(2, headSha: 'ccc3333'),
          ],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await poller.refreshNow('ws1');
      await pump();

      expect(events, isEmpty);
      await sub.cancel();
    });
  });

  test('an unchanged probe skips the full fetch', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');
    expect(port.fetchGroupsCalls, 1);

    // Non-forced pass with a 304 probe: no group fetch.
    now = now.add(const Duration(minutes: 5));
    port.probeResults[repo1.id] = (changed: false, etag: 'etag-2');
    await poller.pollSoon('ws1');
    expect(port.fetchGroupsCalls, 1);
  });

  test(
    'a low GitHub rate budget pauses the loop, not a forced refresh',
    () async {
      final budget = GitHubRateBudget(now: () => now.toUtc());
      final budgeted = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        rateBudget: budget,
        now: () => now,
      );
      addTearDown(budgeted.dispose);
      // 10% left: under the loop's 15% watermark, above the 5% floor.
      budget.record(
        'ws1',
        resource: 'core',
        remaining: 500,
        limit: 5000,
        resetAt: now.toUtc().add(const Duration(minutes: 30)),
      );

      await budgeted.pollSoon('ws1');
      expect(port.probeCalls, 0);

      // An explicit refresh is a person asking, not a poll.
      await budgeted.refreshNow('ws1');
      expect(port.fetchGroupsCalls, 1);

      // Past the reset the loop resumes.
      final probesBefore = port.probeCalls;
      now = now.add(const Duration(minutes: 31));
      await budgeted.pollSoon('ws1');
      expect(port.probeCalls, greaterThan(probesBefore));
    },
  );

  test('a low GitHub budget pauses only GitHub repositories', () async {
    final gitlab = _repo('gl1').copyWith(forge: ForgeHost.gitlab);
    workspaces.reposByWs['ws1'] = [repo1, gitlab];
    final budget = GitHubRateBudget(now: () => now.toUtc());
    final budgeted = OpenPrPollingService(
      fetchPort: port,
      workspaceRepository: workspaces,
      workspaceDbs: dbs,
      repoAccess: access,
      forcedRefreshMinGap: Duration.zero,
      changeSignals: signals,
      prToWire: _prToWire,
      eventBus: bus,
      rateBudget: budget,
      now: () => now,
    );
    addTearDown(budgeted.dispose);
    budget.record(
      'ws1',
      resource: 'core',
      remaining: 100,
      limit: 5000,
      resetAt: now.toUtc().add(const Duration(minutes: 30)),
    );

    await budgeted.pollSoon('ws1');

    expect(port.probedRepoIds, ['gl1'], reason: 'GitLab has its own limit');
  });

  test('a changed PR emits a targeted (non-checks) signal', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');

    final received = <PrChangeSignal>[];
    final sigSub = signals
        .watch(workspaceId: 'ws1', repoFullName: 'o/r1')
        .listen(received.add);

    now = now.add(const Duration(minutes: 5));
    port.groups = [
      (
        repo: repo1,
        prs: [_pr(1, title: 'Renamed')],
        hasMore: false,
        totalCount: null,
      ),
    ];
    await poller.refreshNow('ws1');
    await pump();

    expect(received, hasLength(1));
    expect(received.single.prNumber, 1);
    expect(received.single.checksOnly, isFalse);

    await sigSub.cancel();
  });

  test(
    'the checks pass updates the snapshot and emits checks-only signals',
    () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');

      // Register interest so pollSoon includes the checks pass.
      final watchSub = poller.watchOpenForWorkspace('ws1').listen((_) {});
      await pump();

      final received = <PrChangeSignal>[];
      final sigSub = signals
          .watch(workspaceId: 'ws1', repoFullName: 'o/r1')
          .listen(received.add);

      now = now.add(const Duration(minutes: 5));
      port.probeResults[repo1.id] = (changed: false, etag: 'etag-2');
      port.checks = {
        repo1.id: {1: (checksRollup: 'FAILURE', reviewDecision: null)},
      };
      await poller.pollSoon('ws1');
      await pump();

      expect(port.fetchChecksCalls, 1);
      expect(received, hasLength(1));
      expect(received.single.checksOnly, isTrue);
      expect(received.single.prNumber, 1);

      final raw = await db.cacheDao.read(
        'ws1',
        OpenPrPollingService.cacheKind,
        OpenPrPollingService.cacheKey,
      );
      final snapshot = jsonDecode(raw!) as Map<String, dynamic>;
      final prs = ((snapshot['repos'] as List).single as Map)['prs'] as List;
      expect((prs.single as Map)['checks_status'], 'failing');

      await sigSub.cancel();
      await watchSub.cancel();
    },
  );

  test(
    'the checks pass carries review-decision moves as full signals',
    () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');

      final watchSub = poller.watchOpenForWorkspace('ws1').listen((_) {});
      await pump();

      final received = <PrChangeSignal>[];
      final sigSub = signals
          .watch(workspaceId: 'ws1', repoFullName: 'o/r1')
          .listen(received.add);

      now = now.add(const Duration(minutes: 5));
      port.probeResults[repo1.id] = (changed: false, etag: 'etag-2');
      port.checks = {
        repo1.id: {1: (checksRollup: null, reviewDecision: 'APPROVED')},
      };
      await poller.pollSoon('ws1');
      await pump();

      expect(received, hasLength(1));
      expect(
        received.single.checksOnly,
        isFalse,
        reason: 'a review-decision move is more than a checks refresh',
      );

      final raw = await db.cacheDao.read(
        'ws1',
        OpenPrPollingService.cacheKind,
        OpenPrPollingService.cacheKey,
      );
      final snapshot = jsonDecode(raw!) as Map<String, dynamic>;
      final prs = ((snapshot['repos'] as List).single as Map)['prs'] as List;
      expect((prs.single as Map)['review_decision'], 'approved');

      await sigSub.cancel();
      await watchSub.cancel();
    },
  );

  test('watchOpenForWorkspace pushes every persisted snapshot', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');

    final frames = <Map<String, dynamic>>[];
    final sub = poller.watchOpenForWorkspace('ws1').listen(frames.add);
    await pump();
    expect(frames, hasLength(1), reason: 'initial snapshot on subscribe');
    expect(
      frames.single['sweep_in_flight'],
      isFalse,
      reason: 'no sweep is running right after the seeded refresh',
    );

    now = now.add(const Duration(minutes: 5));
    port.groups = [
      (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');
    await pump();

    expect(
      frames.length,
      greaterThanOrEqualTo(2),
      reason: 'sweep change pushes a new frame',
    );
    final prs = ((frames.last['repos'] as List).single as Map)['prs'] as List;
    expect(prs, hasLength(2));
    expect(
      frames.last['sweep_in_flight'],
      isFalse,
      reason: 'the flag settles once the sweep has landed',
    );

    await sub.cancel();
  });

  test('watch frames carry the live sweep-in-flight flag', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    await poller.refreshNow('ws1');

    final frames = <Map<String, dynamic>>[];
    final sub = poller.watchOpenForWorkspace('ws1').listen(frames.add);
    await pump();
    expect(
      frames.single['sweep_in_flight'],
      isFalse,
      reason: 'subscribe is throttled by the just-finished sweep — idle',
    );

    final gate = Completer<void>();
    port.fetchGroupsGate = gate;
    final refresh = poller.refreshNow('ws1');
    await pump();
    expect(
      frames.last['sweep_in_flight'],
      isTrue,
      reason:
          'the flag flips true while the sweep fetches — this is the signal '
          'the client refresh icon spins on',
    );

    port.fetchGroupsGate = null;
    gate.complete();
    await refresh;
    await pump();
    expect(frames.last['sweep_in_flight'], isFalse);

    await sub.cancel();
  });

  test('refreshNow during an in-flight sweep queues a full forced sweep '
      'and resolves only once it lands', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    final gate = Completer<void>();
    port.fetchGroupsGate = gate;
    final first = poller.refreshNow('ws1');
    await pump();
    expect(port.fetchGroupsCalls, 1, reason: 'first sweep is mid-fetch');

    var secondDone = false;
    final second = poller.refreshNow('ws1');
    unawaited(second.whenComplete(() => secondDone = true));
    await pump();
    expect(
      secondDone,
      isFalse,
      reason:
          'the refresh must not resolve while a sweep is still running — '
          'the client refresh spinner rides on this future',
    );

    port.fetchGroupsGate = null;
    gate.complete();
    await first;
    await second;
    expect(
      port.fetchGroupsCalls,
      2,
      reason: 'the queued forced refresh runs its own full sweep',
    );
    expect(secondDone, isTrue);
  });

  test('concurrent forced refreshes share one queued sweep', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    final gate = Completer<void>();
    port.fetchGroupsGate = gate;
    final first = poller.refreshNow('ws1');
    await pump();

    final second = poller.refreshNow('ws1');
    final third = poller.refreshNow('ws1');

    port.fetchGroupsGate = null;
    gate.complete();
    await Future.wait([first, second, third]);
    expect(
      port.fetchGroupsCalls,
      2,
      reason: 'one in-flight sweep + one shared queued forced sweep',
    );
  });

  test(
    'forced refreshes are throttled per workspace and join the last one',
    () async {
      final throttled = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
      );
      addTearDown(throttled.dispose);
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      final first = throttled.refreshNow('ws1');
      final second = throttled.refreshNow('ws1');
      expect(identical(first, second), isTrue);
      await first;
      final callsAfterFirst = port.fetchGroupsCalls;

      now = now.add(const Duration(seconds: 10));
      await throttled.refreshNow('ws1');
      expect(
        port.fetchGroupsCalls,
        callsAfterFirst,
        reason: 'inside 20 s a refresh answers with the last forced sweep',
      );

      final probesBefore = port.probeCalls;
      now = now.add(const Duration(seconds: 11));
      await throttled.refreshNow('ws1');
      expect(
        port.probeCalls,
        greaterThan(probesBefore),
        reason: 'past the gap a refresh sweeps again',
      );
    },
  );

  test(
    'a forced refresh under the 5% floor does not spend GitHub quota',
    () async {
      final budget = GitHubRateBudget(now: () => now.toUtc());
      final floored = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
        rateBudget: budget,
      );
      addTearDown(floored.dispose);
      budget.record(
        'ws1',
        resource: 'core',
        remaining: 100,
        limit: 5000,
        resetAt: now.toUtc().add(const Duration(minutes: 30)),
      );
      await floored.refreshNow('ws1');
      expect(
        port.probeCalls + port.fetchGroupsCalls,
        0,
        reason: '2% left: even an explicit refresh leaves GitHub alone',
      );
    },
  );

  test('a non-forced pass coalesces into the sweep in flight', () async {
    port.groups = [
      (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
    ];
    final gate = Completer<void>();
    port.fetchGroupsGate = gate;
    final first = poller.refreshNow('ws1');
    await pump();

    final soon = poller.pollSoon('ws1');

    port.fetchGroupsGate = null;
    gate.complete();
    await Future.wait([first, soon]);
    expect(port.fetchGroupsCalls, 1, reason: 'pollSoon never double-sweeps');
  });

  // A degraded GitHub answers the batch query with null repo aliases rather
  // than an error, which reads exactly like "every queue is empty". Persisting
  // that wiped the snapshot, emptied every client's inbox and published a
  // merged/closed event per PR — the outage bug these two tests pin.
  group('a GitHub that answers for nothing', () {
    test(
      'keeps the previous snapshot instead of persisting an empty one',
      () async {
        port.groups = [
          (
            repo: repo1,
            prs: [_pr(1), _pr(2)],
            hasMore: false,
            totalCount: null,
          ),
        ];
        await poller.refreshNow('ws1');

        final events = <PullRequestStatusChanged>[];
        final sub = bus.on<PullRequestStatusChanged>().listen(events.add);

        now = now.add(const Duration(minutes: 5));
        port.unresolvedRepoIds = {repo1.id};
        port.groups = [];
        await poller.refreshNow('ws1');
        await pump();

        final snapshot = await _readSnapshot(db);
        expect(
          snapshot['repos'] as List,
          hasLength(1),
          reason: 'the repo must survive a sweep GitHub never answered',
        );
        expect(_numbersOf(snapshot, 'o/r1'), [
          1,
          2,
        ], reason: 'both PRs are still open — nothing was observed to change');
        expect(
          events,
          isEmpty,
          reason: 'an unanswered repo must not read as merged/closed',
        );

        await sub.cancel();
      },
    );

    test('a partial answer keeps the repos it did not cover', () async {
      final repo2 = _repo('r2');
      final twoRepos = FakeWorkspaceRepository(
        workspaces: [_workspace('ws1')],
        reposByWs: {
          'ws1': [repo1, repo2],
        },
      );
      final partialPoller = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: twoRepos,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
      );
      addTearDown(partialPoller.dispose);

      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (repo: repo2, prs: [_pr(2)], hasMore: false, totalCount: null),
      ];
      await partialPoller.refreshNow('ws1');

      final events = <PullRequestStatusChanged>[];
      final sub = bus.on<PullRequestStatusChanged>().listen(events.add);

      // GitHub answers for r1 only; r2's alias errored.
      now = now.add(const Duration(minutes: 5));
      port.unresolvedRepoIds = {repo2.id};
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(3)], hasMore: false, totalCount: null),
      ];
      await partialPoller.refreshNow('ws1');
      await pump();

      final snapshot = await _readSnapshot(db);
      expect(_numbersOf(snapshot, 'o/r1'), [
        1,
        3,
      ], reason: 'the answered repo takes the fresh page');
      expect(_numbersOf(snapshot, 'o/r2'), [
        2,
      ], reason: 'the unanswered repo keeps its previous entry');
      expect(
        events,
        isEmpty,
        reason: 'r2 was never observed, so it publishes nothing',
      );

      await sub.cancel();
    });
  });

  // GitHub answers 404 (not 403) for a repo the credential cannot see —
  // typically a GitHub App not installed on the repo's org. The poller must
  // classify that as an access problem: park the repo (slow retries instead of
  // a failing request + log line per minute), surface it in the snapshot for
  // the UI notice, and never read it as merged/closed.
  group('an inaccessible repo', () {
    const notFound = NetworkException(
      'Resource not found',
      statusCode: 404,
      code: 'not_found',
    );

    final repo2 = _repo('r2');
    late FakeWorkspaceRepository twoRepos;
    late OpenPrPollingService accessPoller;

    setUp(() {
      twoRepos = FakeWorkspaceRepository(
        workspaces: [_workspace('ws1')],
        reposByWs: {
          'ws1': [repo1, repo2],
        },
      );
      accessPoller = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: twoRepos,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
      );
    });

    tearDown(() => accessPoller.dispose());

    /// Baseline both repos, then let r1's probes start failing with [error].
    Future<void> baselineThenFail(Object error) async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (repo: repo2, prs: [_pr(2)], hasMore: false, totalCount: null),
      ];
      await accessPoller.refreshNow('ws1');
      port.probeErrors[repo1.id] = error;
    }

    /// Runs [n] non-forced sweeps, advancing the clock past the pollSoon gap.
    Future<void> sweeps(int n) async {
      for (var i = 0; i < n; i++) {
        now = now.add(const Duration(minutes: 1));
        await accessPoller.pollSoon('ws1');
      }
    }

    Future<RepoAccessIssue?> issueOf(Repo repo, {RepoAccessRegistry? via}) =>
        (via ?? access).issueFor(
          'ws1',
          forge: repo.forge,
          owner: repo.remoteOwner,
          name: repo.remoteName,
        );

    test(
      'parks after the threshold in the registry and drops its PRs',
      () async {
        await baselineThenFail(notFound);

        final events = <PullRequestStatusChanged>[];
        final sub = bus.on<PullRequestStatusChanged>().listen(events.add);

        await sweeps(2);
        expect(
          await issueOf(repo1),
          isNull,
          reason: 'below the threshold nothing is parked yet',
        );
        expect(_numbersOf(await _readSnapshot(db), 'o/r1'), [1]);

        await sweeps(1);
        final issue = await issueOf(repo1);
        expect(issue, isNotNull);
        expect(issue!.state, RepoAccessState.ownerCannotSee);
        expect(issue.repoId, repo1.id);
        final snapshot = await _readSnapshot(db);
        expect(
          snapshot.containsKey('inaccessible_repos'),
          isFalse,
          reason: 'the registry is the one record; the snapshot carries none',
        );
        expect(
          _numbersOf(snapshot, 'o/r1'),
          isEmpty,
          reason: 'a parked repo shows no PRs nobody can confirm',
        );
        expect(_numbersOf(snapshot, 'o/r2'), [2]);
        expect(
          events,
          isEmpty,
          reason: 'an unreachable repo must never read as merged/closed',
        );

        await sub.cancel();
      },
    );

    test('the lane classifies the denial it parks', () async {
      final classified = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: twoRepos,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
        classifyAccess: (workspaceId, repo, error) async => (
          state: RepoAccessState.repoNotSelected,
          message: '${repo.fullName} is not selected',
          installUrl: 'https://github.com/settings/installations/1',
        ),
      );
      addTearDown(classified.dispose);
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (repo: repo2, prs: [_pr(2)], hasMore: false, totalCount: null),
      ];
      await classified.refreshNow('ws1');
      port.probeErrors[repo1.id] = notFound;
      for (var i = 0; i < 3; i++) {
        now = now.add(const Duration(minutes: 1));
        await classified.pollSoon('ws1');
      }

      final issue = await issueOf(repo1);
      expect(issue!.state, RepoAccessState.repoNotSelected);
      expect(issue.installUrl, 'https://github.com/settings/installations/1');
    });

    group('when the forge shows nothing wrong', () {
      late OpenPrPollingService gated;

      /// The server's own gate: no token is minted for a repository the
      /// registry records as blocked, and the probe reads as "not found".
      Future<Object?> refusedFromRecord(Repo repo) async =>
          (await issueOf(repo))?.state.blocksAutomation ?? false
          ? notFound
          : null;

      setUp(() async {
        gated = OpenPrPollingService(
          fetchPort: port,
          workspaceRepository: twoRepos,
          workspaceDbs: dbs,
          repoAccess: access,
          forcedRefreshMinGap: Duration.zero,
          changeSignals: signals,
          prToWire: _prToWire,
          eventBus: bus,
          now: () => now,
          classifyAccess: (workspaceId, repo, error) async => null,
        );
        addTearDown(gated.dispose);
        port.groups = [
          (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
          (repo: repo2, prs: [_pr(2)], hasMore: false, totalCount: null),
        ];
        await gated.refreshNow('ws1');
        // Linked before the App reached it.
        await access.record(
          'ws1',
          forge: repo1.forge,
          owner: repo1.remoteOwner,
          name: repo1.remoteName,
          state: RepoAccessState.repoNotSelected,
          message: 'o/r1 is not selected',
        );
      });

      test('a refusal from its own record clears it and reads the repo', () async {
        port.probeErrorFor = refusedFromRecord;
        port.probedRepoIds.clear();
        now = now.add(const Duration(minutes: 1));
        await gated.refreshNow('ws1');

        expect(
          await issueOf(repo1),
          isNull,
          reason: 'the App reaches it now: the stale record must not stand, '
              'and must not turn into "the owner cannot see it"',
        );
        expect(
          port.probedRepoIds.where((id) => id == repo1.id),
          hasLength(2),
          reason: 'refused from the record once, then probed for real',
        );
        expect(_numbersOf(await _readSnapshot(db), 'o/r1'), [1]);
      });

      test('a refusal that outlives its record is the forge\'s own', () async {
        port.probeErrors[repo1.id] = notFound;
        port.probedRepoIds.clear();
        now = now.add(const Duration(minutes: 1));
        await gated.refreshNow('ws1');

        final issue = await issueOf(repo1);
        expect(issue!.state, RepoAccessState.ownerCannotSee);
        expect(
          port.probedRepoIds.where((id) => id == repo1.id),
          hasLength(2),
          reason: 'one more probe, never a loop',
        );
        expect(_numbersOf(await _readSnapshot(db), 'o/r1'), isEmpty);
      });

      test('what the real mint records on the second probe stands', () async {
        // The second probe's mint reaches the forge, is refused and records
        // why itself before the poller hears of it.
        port.probeErrorFor = (repo) async {
          if (repo.id != repo1.id) {
            return null;
          }
          if (await issueOf(repo) == null) {
            await access.record(
              'ws1',
              forge: repo.forge,
              owner: repo.remoteOwner,
              name: repo.remoteName,
              state: RepoAccessState.installationSuspended,
              message: 'suspended',
            );
          }
          return notFound;
        };
        port.probedRepoIds.clear();
        now = now.add(const Duration(minutes: 1));
        await gated.refreshNow('ws1');

        expect(
          (await issueOf(repo1))!.state,
          RepoAccessState.installationSuspended,
          reason: 'the mint\'s own reading is not replaced by a guess',
        );
        expect(
          port.probedRepoIds.where((id) => id == repo1.id),
          hasLength(2),
          reason: 'a record written by the second probe starts no third',
        );
      });

      test('an unexplained denial still parks after the threshold', () async {
        await access.recordReachable(
          'ws1',
          forge: repo1.forge,
          owner: repo1.remoteOwner,
          name: repo1.remoteName,
        );
        port.probeErrors[repo1.id] = notFound;
        for (var i = 0; i < 3; i++) {
          now = now.add(const Duration(minutes: 1));
          await gated.pollSoon('ws1');
        }

        expect((await issueOf(repo1))!.state, RepoAccessState.ownerCannotSee);
      });
    });

    test('a parked repo is probed on the slow cadence only', () async {
      await baselineThenFail(notFound);
      await sweeps(3);

      port.probedRepoIds.clear();
      await sweeps(2);
      expect(port.probedRepoIds, [
        repo2.id,
        repo2.id,
      ], reason: 'inside the retry interval only the healthy repo is probed');

      port.probedRepoIds.clear();
      now = now.add(const Duration(minutes: 11));
      await accessPoller.pollSoon('ws1');
      expect(
        port.probedRepoIds,
        contains(repo1.id),
        reason: 'past the retry interval the parked repo gets one probe',
      );
    });

    test('a forced refresh re-probes and a success unparks', () async {
      await baselineThenFail(notFound);
      await sweeps(3);
      expect(await issueOf(repo1), isNotNull);

      port.probeErrors.remove(repo1.id);
      now = now.add(const Duration(minutes: 1));
      await accessPoller.refreshNow('ws1');

      expect(
        await issueOf(repo1),
        isNull,
        reason: 'a successful probe unparks immediately',
      );
      expect(_numbersOf(await _readSnapshot(db), 'o/r1'), [1]);
    });

    test('a repo that comes back is a new baseline, not a burst', () async {
      await baselineThenFail(notFound);
      await sweeps(3);

      final events = <PullRequestStatusChanged>[];
      final sub = bus.on<PullRequestStatusChanged>().listen(events.add);
      port.probeErrors.remove(repo1.id);
      now = now.add(const Duration(minutes: 1));
      await accessPoller.refreshNow('ws1');
      await pump();

      expect(events, isEmpty);
      await sub.cancel();
    });

    test('transient failures never park', () async {
      await baselineThenFail(
        const NetworkException('Timeout', code: 'timeout'),
      );
      await sweeps(5);

      final issue = await issueOf(repo1);
      expect(
        issue?.state,
        RepoAccessState.transient,
        reason: 'a timeout is the forge being slow, not an access verdict',
      );
      expect(issue!.state.blocksAutomation, isFalse);
      expect(_numbersOf(await _readSnapshot(db), 'o/r1'), [1]);
      port.probedRepoIds.clear();
      await sweeps(1);
      expect(
        port.probedRepoIds,
        contains(repo1.id),
        reason: 'the repo stays on the normal cadence',
      );
    });

    test('a suspended installation parks on the first denied probe', () async {
      await baselineThenFail(
        const NetworkException(
          'GitHub App installation is suspended',
          code: 'installation_suspended',
        ),
      );
      await sweeps(1);

      expect(
        (await issueOf(repo1))?.state,
        RepoAccessState.installationSuspended,
      );
    });

    test('a missing automation token parks on the first refusal', () async {
      await baselineThenFail(
        const NetworkException(
          'No automation token can read o/r1.',
          code: 'automation_token_missing',
          statusCode: 401,
        ),
      );
      await sweeps(1);

      final issue = await issueOf(repo1);
      expect(issue?.state, RepoAccessState.automationTokenMissing);
      expect(issue!.state.blocksAutomation, isTrue);
    });

    test('a restart keeps the repo parked (persisted registry)', () async {
      await baselineThenFail(notFound);
      await sweeps(3);
      accessPoller.dispose();

      // A fresh service AND registry over the same databases: in-memory
      // counters are gone, but the workspace's registry row is not.
      final reloaded = RepoAccessRegistry(
        cacheFor: (workspaceId) => dbs.cacheOf(workspaceId).cacheDao,
        now: () => now,
      );
      final restarted = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: twoRepos,
        workspaceDbs: dbs,
        repoAccess: reloaded,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
      );
      addTearDown(restarted.dispose);

      now = now.add(const Duration(minutes: 1));
      await restarted.pollSoon('ws1');
      expect(
        (await issueOf(repo1, via: reloaded))?.state.blocksAutomation,
        isTrue,
        reason: 'the parked state survives the restart',
      );
      expect(_numbersOf(await _readSnapshot(db), 'o/r1'), isEmpty);
    });

    test('watchRepoAccessForWorkspace streams the registry', () async {
      await baselineThenFail(notFound);
      await sweeps(3);

      final frames = <List<RepoAccessIssue>>[];
      final sub = accessPoller
          .watchRepoAccessForWorkspace('ws1')
          .listen(frames.add);
      await pump();
      expect(frames, isNotEmpty);
      expect(frames.last.map((e) => e.repoId), [repo1.id]);

      // Must complete promptly — a watch that only tears down on the next
      // write would leak a subscription per subscriber.
      await sub.cancel().timeout(const Duration(seconds: 5));
    });
  });

  // The branch→PR lookup behind "did this conversation already open a PR?".
  // It reads the snapshot this service already sweeps, so the answer costs a
  // cache read rather than a forge call — which is what makes it affordable
  // from a space surface that stays open while someone works.
  group('openPrForHeadBranch', () {
    Future<Map<String, dynamic>?> lookup(
      String branch, {
      String repoFullName = 'o/r1',
    }) => poller.openPrForHeadBranch(
      workspaceId: 'ws1',
      repoFullName: repoFullName,
      branch: branch,
    );

    Future<void> sweepTwoPrs() async {
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');
      await pump();
    }

    test('finds the open PR pushed from a branch', () async {
      await sweepTwoPrs();

      expect((await lookup('f2'))?['number'], 2);
      expect((await lookup('f1'))?['number'], 1);
    });

    test('a branch with no open PR reports null', () async {
      await sweepTwoPrs();

      expect(await lookup('space/a6fdc05e'), isNull);
    });

    test('the match is exact — git ref names are case-sensitive', () async {
      await sweepTwoPrs();

      expect(await lookup('F1'), isNull);
    });

    test('an empty branch reports null without reading the cache', () async {
      await sweepTwoPrs();

      expect(await lookup(''), isNull);
    });

    test('a repo outside the snapshot reports null', () async {
      await sweepTwoPrs();

      expect(await lookup('f1', repoFullName: 'o/other'), isNull);
    });

    // A workspace the poller has not reached yet must report "no PR", not
    // block on a sweep: the caller is painting a sidebar, and the answer
    // arrives on the next sweep.
    test('an unswept workspace reports null rather than fetching', () async {
      expect(await lookup('f1'), isNull);
      expect(port.probedRepoIds, isEmpty);
    });

    // `pr.watchForSpaceBranches` re-asks on every tick, so a PR opened on the
    // forge reaches an open space panel with the next sweep.
    test('watchSnapshotChanges ticks when a sweep lands a new PR', () async {
      await sweepTwoPrs();
      var ticks = 0;
      final sub = poller.watchSnapshotChanges('ws1').listen((_) => ticks++);
      await pump();
      expect(ticks, 1, reason: 'one tick on subscribe');
      expect(await lookup('f3'), isNull);

      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (
          repo: repo1,
          prs: [_pr(1), _pr(2), _pr(3)],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await poller.refreshNow('ws1');
      await pump();

      expect(ticks, greaterThanOrEqualTo(2));
      expect((await lookup('f3'))?['number'], 3);
      await sub.cancel();
    });
  });

  group('space branch history', () {
    Future<List<Map<String, dynamic>>> lookup(
      String branch, {
      String workspaceId = 'ws1',
      String repoId = 'r1',
      String repoFullName = 'o/r1',
    }) async => (await poller.prsForHeadBranch(
      workspaceId: workspaceId,
      repo: repo1.copyWith(
        id: repoId,
        remoteName: repoFullName.split('/').last,
      ),
      branch: branch,
    )).prs;

    test(
      'discovers pre-existing merged and closed PRs on first visit',
      () async {
        port.branchHistory['f1'] = [
          _pr(7, headRef: 'f1', state: PrState.merged),
          _pr(8, headRef: 'f1', state: PrState.closed),
        ];
        final result = await poller.prsForHeadBranch(
          workspaceId: 'ws1',
          repo: repo1,
          branch: 'f1',
        );
        expect(result.complete, true);
        expect(result.prs.map((pr) => pr['state']), ['merged', 'closed']);
        expect(port.branchHistoryCalls, 1);

        poller.dispose();
        poller = OpenPrPollingService(
          fetchPort: port,
          workspaceRepository: workspaces,
          workspaceDbs: dbs,
          repoAccess: access,
          forcedRefreshMinGap: Duration.zero,
          changeSignals: signals,
          prToWire: _prToWire,
          now: () => now,
        );
        expect((await lookup('f1')).map((pr) => pr['state']), [
          'merged',
          'closed',
        ]);
        expect(
          port.branchHistoryCalls,
          1,
          reason: 'fresh history is reused after restart',
        );
      },
    );

    test('failed history discovery never claims completeness', () async {
      port.unavailableHistoryBranches.add('f1');
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');
      port.mergedNumbers.add(1);
      port.groups = [(repo: repo1, prs: [], hasMore: false, totalCount: null)];
      await poller.refreshNow('ws1');
      final result = await poller.prsForHeadBranch(
        workspaceId: 'ws1',
        repo: repo1,
        branch: 'f1',
      );
      expect(result.prs.single['state'], 'merged');
      expect(
        result.complete,
        false,
        reason: 'other PRs on this branch are not yet enumerated',
      );
    });

    test('a failed lookup backs off instead of re-asking every feed wake-up, '
        'and a forced refresh retries at once', () async {
      port.unavailableHistoryBranches.add('f1');
      Future<bool> complete() async => (await poller.prsForHeadBranch(
        workspaceId: 'ws1',
        repo: repo1,
        branch: 'f1',
      )).complete;

      expect(await complete(), false);
      expect(port.branchHistoryCalls, 1);
      for (var i = 0; i < 20; i++) {
        expect(await complete(), false);
      }
      expect(
        port.branchHistoryCalls,
        1,
        reason: 'every space feed wake-up inside the window reuses the failure',
      );

      now = now.add(OpenPrPollingService.branchHistoryRetryBase);
      expect(await complete(), false);
      expect(port.branchHistoryCalls, 2, reason: 'the first wait elapsed');

      now = now.add(OpenPrPollingService.branchHistoryRetryBase);
      expect(await complete(), false);
      expect(port.branchHistoryCalls, 2, reason: 'the second wait doubled');
      now = now.add(OpenPrPollingService.branchHistoryRetryBase);
      expect(await complete(), false);
      expect(port.branchHistoryCalls, 3);

      for (var i = 0; i < 10; i++) {
        now = now.add(OpenPrPollingService.branchHistoryRefreshInterval);
        await complete();
      }
      final capped = port.branchHistoryCalls;
      now = now.add(OpenPrPollingService.branchHistoryRefreshInterval);
      await complete();
      expect(
        port.branchHistoryCalls,
        capped + 1,
        reason: 'the wait never grows past the refresh interval',
      );

      await poller.refreshNow('ws1');
      expect(await complete(), false);
      expect(port.branchHistoryCalls, capped + 2, reason: 'forced refresh');

      port.unavailableHistoryBranches.clear();
      await poller.refreshNow('ws1');
      expect(await complete(), true);
      final recovered = port.branchHistoryCalls;
      expect(await complete(), true);
      expect(
        port.branchHistoryCalls,
        recovered,
        reason: 'a success is cached for the refresh interval as before',
      );
    });

    test(
      'finds a PR opened and merged between unchanged open-list probes',
      () async {
        port.groups = [
          (repo: repo1, prs: [], hasMore: false, totalCount: null),
        ];
        await poller.refreshNow('ws1');
        final initial = await poller.prsForHeadBranch(
          workspaceId: 'ws1',
          repo: repo1,
          branch: 'f5',
        );
        expect(initial.complete, true);
        expect(initial.prs, isEmpty);
        expect(port.branchHistoryCalls, 1);
        var ticks = 0;
        final sub = poller.watchSnapshotChanges('ws1').listen((_) => ticks++);
        await pump();
        expect(ticks, 1);

        port.branchHistory['f5'] = [_pr(5, state: PrState.merged)];
        now = now.add(const Duration(minutes: 6));
        port.probeResults[repo1.id] = (changed: false, etag: 'unchanged');
        await poller.pollSoon('ws1');
        final updated = await poller.prsForHeadBranch(
          workspaceId: 'ws1',
          repo: repo1,
          branch: 'f5',
        );
        expect(updated.complete, true);
        expect(updated.prs.single['state'], 'merged');
        expect(
          port.fetchGroupsCalls,
          1,
          reason: 'the open-list ETag never reported this PR',
        );
        expect(port.branchHistoryCalls, 2);
        await pump();
        expect(
          ticks,
          greaterThanOrEqualTo(2),
          reason: 'an unchanged list still rechecks historical branches',
        );
        await sub.cancel();
      },
    );

    test(
      'merged and closed PRs survive a restart, even on a reused branch',
      () async {
        port.groups = [
          (
            repo: repo1,
            prs: [_pr(1), _pr(2)],
            hasMore: false,
            totalCount: null,
          ),
        ];
        await poller.refreshNow('ws1');
        now = now.add(const Duration(minutes: 5));
        port.mergedNumbers.add(1);
        port.groups = [
          (repo: repo1, prs: [], hasMore: false, totalCount: null),
        ];
        await poller.refreshNow('ws1');

        expect((await lookup('f1')).single['state'], 'merged');
        expect((await lookup('f2')).single['state'], 'closed');
        expect(
          await poller.openPrForHeadBranch(
            workspaceId: 'ws1',
            repoFullName: 'o/r1',
            branch: 'f1',
          ),
          isNull,
          reason: 'the open-only source-control lookup stays open-only',
        );

        port.groups = [
          (
            repo: repo1,
            prs: [_pr(3, headRef: 'f1')],
            hasMore: false,
            totalCount: null,
          ),
        ];
        await poller.refreshNow('ws1');
        expect((await lookup('f1')).map((pr) => pr['state']), [
          'merged',
          'open',
        ]);
        now = now.add(const Duration(minutes: 5));
        port.groups = [
          (repo: repo1, prs: [], hasMore: false, totalCount: null),
        ];
        await poller.refreshNow('ws1');
        expect((await lookup('f1')).map((pr) => pr['state']), [
          'merged',
          'closed',
        ]);

        poller.dispose();
        poller = OpenPrPollingService(
          fetchPort: port,
          workspaceRepository: workspaces,
          workspaceDbs: dbs,
          repoAccess: access,
          forcedRefreshMinGap: Duration.zero,
          changeSignals: signals,
          prToWire: _prToWire,
          now: () => now,
        );
        expect((await lookup('f1')).map((pr) => pr['state']), [
          'merged',
          'closed',
        ]);
        expect((await lookup('f2')).single['state'], 'closed');
        expect(
          port.fetchGroupsCalls,
          4,
          reason: 'restart reads persisted state',
        );
      },
    );

    test(
      'uncertain status cannot become merged, retries when forge recovers',
      () async {
        port.groups = [
          (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        ];
        await poller.refreshNow('ws1');
        now = now.add(const Duration(minutes: 5));
        port.groups = [
          (repo: repo1, prs: [], hasMore: false, totalCount: null),
        ];
        // A null verdict is different from a confirmed closed PR.
        port.unknownNumbers.add(1);
        await poller.refreshNow('ws1');
        final uncertain = await poller.prsForHeadBranch(
          workspaceId: 'ws1',
          repo: repo1,
          branch: 'f1',
        );
        expect(uncertain.complete, false);
        expect(
          uncertain.prs.single['state'],
          'open',
          reason: 'unknown status retains last observed state',
        );
        expect(uncertain.prs.single['status_unconfirmed'], true);

        port.unknownNumbers.clear();
        port.mergedNumbers.add(1);
        now = now.add(const Duration(minutes: 5));
        await poller.pollSoon('ws1');
        expect((await lookup('f1')).single['state'], 'merged');
        expect(
          (await lookup('f1')).single.containsKey('status_unconfirmed'),
          false,
        );
        expect(
          (await poller.prsForHeadBranch(
            workspaceId: 'ws1',
            repo: repo1,
            branch: 'f1',
          )).complete,
          true,
        );
      },
    );

    // GitHub answers 404 to an App token for an archived PR. Retrying that
    // forever logged a failed request per PR every sweep.
    test('an unconfirmed PR that 404s on a readable repo is closed', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');
      now = now.add(const Duration(minutes: 5));
      port.groups = [(repo: repo1, prs: [], hasMore: false, totalCount: null)];
      port.unknownNumbers.add(1);
      await poller.refreshNow('ws1');
      expect((await lookup('f1')).single['status_unconfirmed'], true);

      port.unknownNumbers.clear();
      port.notFoundNumbers.add(1);
      now = now.add(const Duration(minutes: 5));
      await poller.pollSoon('ws1');
      expect((await lookup('f1')).single['state'], 'closed');
      expect(
        (await lookup('f1')).single.containsKey('status_unconfirmed'),
        false,
      );

      port.closedOutcomeCalls.clear();
      now = now.add(const Duration(minutes: 5));
      await poller.pollSoon('ws1');
      expect(port.closedOutcomeCalls, isEmpty, reason: 'settled, not retried');
    });

    test(
      'a 404 while the repo itself is unreadable stays unconfirmed',
      () async {
        port.groups = [
          (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        ];
        await poller.refreshNow('ws1');
        now = now.add(const Duration(minutes: 5));
        port.groups = [
          (repo: repo1, prs: [], hasMore: false, totalCount: null),
        ];
        port.unknownNumbers.add(1);
        await poller.refreshNow('ws1');

        // The token lost the repository: its probe and the PR both 404.
        port.unknownNumbers.clear();
        port.notFoundNumbers.add(1);
        port.probeErrors[repo1.id] = const NetworkException(
          'Resource not found',
          statusCode: 404,
          code: 'not_found',
        );
        now = now.add(const Duration(minutes: 5));
        await poller.pollSoon('ws1');
        final uncertain = (await lookup('f1')).single;
        expect(uncertain['state'], 'open');
        expect(uncertain['status_unconfirmed'], true);

        port.probeErrors.clear();
        now = now.add(const Duration(minutes: 5));
        await poller.pollSoon('ws1');
        expect((await lookup('f1')).single['state'], 'closed');
      },
    );

    test('repo id and workspace isolate terminal history', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await poller.refreshNow('ws1');
      now = now.add(const Duration(minutes: 5));
      port.mergedNumbers.add(1);
      port.groups = [(repo: repo1, prs: [], hasMore: false, totalCount: null)];
      await poller.refreshNow('ws1');
      await seedTestWorkspace(global, dbs, 'ws2');

      expect(await lookup('f1', repoId: 'other'), isEmpty);
      expect(await lookup('f1', repoFullName: 'o/renamed'), isEmpty);
      expect(await lookup('f1', workspaceId: 'ws2'), isEmpty);
      expect(await lookup('F1'), isEmpty);
    });

    test(
      'same head in two linked repos keeps independent terminal states',
      () async {
        final repo2 = _repo('r2');
        final twoRepos = FakeWorkspaceRepository(
          workspaces: [_workspace('ws1')],
          reposByWs: {
            'ws1': [repo1, repo2],
          },
        );
        final multi = OpenPrPollingService(
          fetchPort: port,
          workspaceRepository: twoRepos,
          workspaceDbs: dbs,
          repoAccess: access,
          forcedRefreshMinGap: Duration.zero,
          changeSignals: signals,
          prToWire: _prToWire,
          now: () => now,
        );
        addTearDown(multi.dispose);
        port.groups = [
          (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
          (
            repo: repo2,
            prs: [_pr(2, headRef: 'f1')],
            hasMore: false,
            totalCount: null,
          ),
        ];
        await multi.refreshNow('ws1');
        now = now.add(const Duration(minutes: 5));
        port.mergedNumbers.add(1);
        port.groups = [
          (repo: repo1, prs: [], hasMore: false, totalCount: null),
          (repo: repo2, prs: [], hasMore: false, totalCount: null),
        ];
        await multi.refreshNow('ws1');
        final first = await multi.prsForHeadBranch(
          workspaceId: 'ws1',
          repo: repo1,
          branch: 'f1',
        );
        final second = await multi.prsForHeadBranch(
          workspaceId: 'ws1',
          repo: repo2,
          branch: 'f1',
        );
        expect(first.complete, true);
        expect(first.prs.map((pr) => pr['state']), ['merged']);
        expect(second.complete, true);
        expect(second.prs.map((pr) => pr['state']), ['closed']);
      },
    );
  });

  // Author-facing lanes: merge readiness, review decisions, checks.
  group('author-facing notifications', () {
    late OpenPrPollingService authored;
    late List<Object> events;
    late List<StreamSubscription<Object>> subs;

    /// A poller that knows who the operator is. The default one in `setUp`
    /// deliberately has no `memberLoginsFor`, which is what keeps every other
    /// test in this file free of these lanes.
    void buildPoller({String viewer = 'u'}) {
      authored = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        memberLoginsFor: (_, _) async => {'user-1': viewer},
        now: () => now,
      );
    }

    setUp(() {
      events = [];
      subs = [
        bus.on<PrMergeReadinessChanged>().listen(events.add),
        bus.on<PrReviewDecisionChanged>().listen(events.add),
        bus.on<PrChecksStatusChanged>().listen(events.add),
      ];
      buildPoller();
    });

    tearDown(() async {
      for (final s in subs) {
        await s.cancel();
      }
      authored.dispose();
    });

    /// Sweeps [prs], baselining on the first call.
    Future<void> sweep(List<PullRequest> prs) async {
      port.groups = [(repo: repo1, prs: prs, hasMore: false, totalCount: null)];
      await authored.refreshNow('ws1');
      await pump();
    }

    test('the baseline sweep announces nothing', () async {
      await sweep([_pr(1, checks: 'failing')]);
      expect(events, isEmpty);
    });

    test(
      'checks going red fires once, and not again on a no-op sweep',
      () async {
        await sweep([_pr(1, checks: 'passing')]);
        await sweep([_pr(1, checks: 'failing')]);
        expect(events.whereType<PrChecksStatusChanged>(), hasLength(1));
        expect(
          events.whereType<PrChecksStatusChanged>().single.failing,
          isTrue,
        );

        await sweep([_pr(1, checks: 'failing')]);
        expect(
          events.whereType<PrChecksStatusChanged>(),
          hasLength(1),
          reason: 'the snapshot IS the dedupe',
        );
      },
    );

    test('a failure names the check from one targeted lookup', () async {
      port.failingChecks[1] = (name: 'build', url: 'https://ci/1');
      await sweep([_pr(1, checks: 'passing')]);
      await sweep([_pr(1, checks: 'failing')]);

      final event = events.whereType<PrChecksStatusChanged>().single;
      expect(event.failingCheckName, 'build');
      expect(port.firstFailingCheckCalls, 1);
    });

    test('failing to pending announces nothing', () async {
      await sweep([_pr(1, checks: 'failing')]);
      await sweep([_pr(1, checks: 'pending')]);
      expect(events.whereType<PrChecksStatusChanged>(), isEmpty);
    });

    test('failing to passing announces recovery', () async {
      await sweep([_pr(1, checks: 'failing')]);
      await sweep([_pr(1, checks: 'passing')]);
      final event = events.whereType<PrChecksStatusChanged>().single;
      expect(event.failing, isFalse);
    });

    test('an approval carries the approver and the remaining count', () async {
      await sweep([
        _pr(
          1,
          checks: 'passing',
          reviewDecision: PrReviewDecision.reviewRequired,
          requestedReviewers: ['octocat', 'hubot'],
        ),
      ]);
      await sweep([
        _pr(
          1,
          checks: 'passing',
          reviewDecision: PrReviewDecision.approved,
          requestedReviewers: ['hubot'],
        ),
      ]);

      final event = events.whereType<PrReviewDecisionChanged>().single;
      expect(event.decision, 'approved');
      expect(event.approverLogin, 'octocat');
      expect(event.reviewersRemaining, 1);
      expect(
        port.latestApproverCalls,
        0,
        reason: 'the diff named them, so no fetch was needed',
      );
    });

    test(
      'an unattributable approval falls back to one targeted lookup',
      () async {
        port.approvers[1] = 'someone-else';
        await sweep([
          _pr(
            1,
            checks: 'passing',
            reviewDecision: PrReviewDecision.reviewRequired,
          ),
        ]);
        await sweep([
          _pr(1, checks: 'passing', reviewDecision: PrReviewDecision.approved),
        ]);

        final event = events.whereType<PrReviewDecisionChanged>().single;
        expect(event.approverLogin, 'someone-else');
        expect(port.latestApproverCalls, 1);
      },
    );

    test(
      'becoming ready is confirmed with the forge before announcing',
      () async {
        port.mergeStates[1] = PrMergeableState.clean;
        await sweep([
          _pr(
            1,
            checks: 'passing',
            reviewDecision: PrReviewDecision.reviewRequired,
          ),
        ]);
        await sweep([
          _pr(1, checks: 'passing', reviewDecision: PrReviewDecision.approved),
        ]);

        final ready = events.whereType<PrMergeReadinessChanged>().where(
          (e) => e.ready,
        );
        expect(ready, hasLength(1));
        expect(port.mergeStateCalls, 1);
      },
    );

    test('a forge that will not confirm suppresses the ready edge', () async {
      // `mergeStates` unset → the fake answers `unknown` → not confirmed.
      await sweep([
        _pr(
          1,
          checks: 'passing',
          reviewDecision: PrReviewDecision.reviewRequired,
        ),
      ]);
      await sweep([
        _pr(1, checks: 'passing', reviewDecision: PrReviewDecision.approved),
      ]);

      expect(
        events.whereType<PrMergeReadinessChanged>().where((e) => e.ready),
        isEmpty,
      );
      expect(port.mergeStateCalls, 1);
    });

    test('a rejected confirmation leaves the edge to re-attempt', () async {
      await sweep([
        _pr(
          1,
          checks: 'passing',
          reviewDecision: PrReviewDecision.reviewRequired,
        ),
      ]);
      await sweep([
        _pr(1, checks: 'passing', reviewDecision: PrReviewDecision.approved),
      ]);
      // Now the forge can answer.
      port.mergeStates[1] = PrMergeableState.clean;
      await sweep([
        _pr(1, checks: 'passing', reviewDecision: PrReviewDecision.approved),
      ]);

      expect(
        events.whereType<PrMergeReadinessChanged>().where((e) => e.ready),
        hasLength(1),
      );
    });

    test('a PR the operator did not author is never announced', () async {
      await sweep([_pr(1, author: 'someone-else', checks: 'passing')]);
      await sweep([_pr(1, author: 'someone-else', checks: 'failing')]);
      expect(events, isEmpty);
    });

    test('the author match is case-insensitive', () async {
      await sweep([_pr(1, author: 'U', checks: 'passing')]);
      await sweep([_pr(1, author: 'U', checks: 'failing')]);
      expect(events.whereType<PrChecksStatusChanged>(), hasLength(1));
    });

    test('no signed-in operator means silence, not guessing', () async {
      authored.dispose();
      buildPoller(viewer: '');
      await sweep([_pr(1, checks: 'passing')]);
      await sweep([_pr(1, checks: 'failing')]);
      expect(events, isEmpty);
    });

    test('every event carries for_user_id for client-side routing', () async {
      await sweep([_pr(1, checks: 'passing')]);
      await sweep([_pr(1, checks: 'failing')]);
      final event = events.whereType<PrChecksStatusChanged>().single;
      expect(event.forUserId, 'user-1');
    });

    group('an enrichment the sweep could not read', () {
      // `checks_status` and `review_decision` come from a second, much heavier
      // GraphQL pass that GitHub answers with 502/504 under load. An unread
      // answer decodes to the same `none` the forge sends when there is
      // genuinely nothing — which is exactly what a failed overlay produces
      // here.
      PullRequest unread(int number, {String? headSha}) =>
          _pr(number, headSha: headSha);

      test('does not re-announce an approval it already announced', () async {
        await sweep([
          _pr(
            1,
            checks: 'passing',
            reviewDecision: PrReviewDecision.reviewRequired,
          ),
        ]);
        await sweep([
          _pr(1, checks: 'failing', reviewDecision: PrReviewDecision.approved),
        ]);
        expect(events.whereType<PrReviewDecisionChanged>(), hasLength(1));
        expect(events.whereType<PrChecksStatusChanged>(), hasLength(1));

        // The overlay times out, then answers again — the flap that spammed
        // one approval every few minutes for as long as GitHub kept 504ing.
        await sweep([unread(1)]);
        await sweep([
          _pr(1, checks: 'failing', reviewDecision: PrReviewDecision.approved),
        ]);

        expect(
          events.whereType<PrReviewDecisionChanged>(),
          hasLength(1),
          reason: 'an unread decision is not a decision that changed',
        );
        expect(
          events.whereType<PrChecksStatusChanged>(),
          hasLength(1),
          reason: 'an unread rollup is not CI going red again',
        );
      });

      test('keeps the last known state in the snapshot', () async {
        await sweep([
          _pr(1, checks: 'failing', reviewDecision: PrReviewDecision.approved),
        ]);
        await sweep([unread(1)]);

        final pr =
            ((await _readSnapshot(db))['repos'] as List)
                    .cast<Map<String, dynamic>>()
                    .single['prs']
                as List;
        expect((pr.single as Map)['checks_status'], 'failing');
        expect((pr.single as Map)['review_decision'], 'approved');
      });

      test('still lets the next real transition through', () async {
        await sweep([
          _pr(1, checks: 'failing', reviewDecision: PrReviewDecision.approved),
        ]);
        await sweep([unread(1)]);
        await sweep([
          _pr(1, checks: 'passing', reviewDecision: PrReviewDecision.approved),
        ]);

        final recovery = events.whereType<PrChecksStatusChanged>().where(
          (e) => !e.failing,
        );
        expect(
          recovery,
          hasLength(1),
          reason: 'the flap used to swallow the green build that followed',
        );
      });

      test('does not flip merge readiness either', () async {
        // The readiness lane reads the same two fields, so the unread sweep
        // used to make a red, approved pull request evaluate as READY: an
        // empty requested-reviewer set with no decision satisfies reviews, and
        // `none` checks are not failing. Restoring the real values then fired
        // "no longer mergeable" off a state the forge never reported.
        // `mergeStates` is unset, so the fake answers `unknown` — the
        // unconfirmed path that leaves `mergeable_state` unrecognized and the
        // bogus `ready` standing as the next sweep's `before`.
        await sweep([
          _pr(
            1,
            checks: 'passing',
            reviewDecision: PrReviewDecision.reviewRequired,
          ),
        ]);
        await sweep([
          _pr(1, checks: 'failing', reviewDecision: PrReviewDecision.approved),
        ]);
        await sweep([unread(1)]);
        await sweep([
          _pr(1, checks: 'failing', reviewDecision: PrReviewDecision.approved),
        ]);

        expect(
          events.whereType<PrMergeReadinessChanged>(),
          isEmpty,
          reason: 'nothing about this PR moved: it was blocked throughout',
        );
      });

      test('a new head re-arms the checks lane', () async {
        await sweep([_pr(1, checks: 'failing', headSha: 'sha-1')]);
        expect(events.whereType<PrChecksStatusChanged>(), isEmpty);

        // The author pushes. A commit with no rollup yet is a real `none`, so
        // the failure that follows on the NEW commit is news again.
        await sweep([unread(1, headSha: 'sha-2')]);
        await sweep([_pr(1, checks: 'failing', headSha: 'sha-2')]);

        expect(
          events.whereType<PrChecksStatusChanged>().where((e) => e.failing),
          hasLength(1),
        );
      });

      test('a new head does not re-announce the approval', () async {
        await sweep([
          _pr(
            1,
            headSha: 'sha-1',
            reviewDecision: PrReviewDecision.reviewRequired,
          ),
        ]);
        await sweep([
          _pr(1, headSha: 'sha-1', reviewDecision: PrReviewDecision.approved),
        ]);
        await sweep([unread(1, headSha: 'sha-2')]);
        await sweep([
          _pr(1, headSha: 'sha-2', reviewDecision: PrReviewDecision.approved),
        ]);

        expect(
          events.whereType<PrReviewDecisionChanged>(),
          hasLength(1),
          reason:
              'the forge reports REVIEW_REQUIRED on a dismissal, never null, '
              'so a null decision is always a failed read',
        );
      });
    });

    test('a green draft never reports ready', () async {
      port.mergeStates[1] = PrMergeableState.clean;
      await sweep([
        _pr(
          1,
          isDraft: true,
          checks: 'passing',
          reviewDecision: PrReviewDecision.reviewRequired,
        ),
      ]);
      await sweep([
        _pr(
          1,
          isDraft: true,
          checks: 'passing',
          reviewDecision: PrReviewDecision.approved,
        ),
      ]);

      expect(
        events.whereType<PrMergeReadinessChanged>().where((e) => e.ready),
        isEmpty,
      );
    });

    test('an event goes to the member who authored the PR', () async {
      authored.dispose();
      authored = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        memberLoginsFor: (_, _) async => {'user-1': 'u', 'user-2': 'Bea'},
        now: () => now,
      );
      await sweep([
        _pr(1, checks: 'passing'),
        _pr(2, author: 'bea', checks: 'passing'),
      ]);
      await sweep([
        _pr(1, checks: 'failing'),
        _pr(2, author: 'bea', checks: 'failing'),
      ]);
      final byPr = {
        for (final e in events.whereType<PrChecksStatusChanged>())
          e.prNumber: e.forUserId,
      };
      expect(byPr, {1: 'user-1', 2: 'user-2'});
    });
  });

  group('per-repo sweep bookkeeping', () {
    final repo2 = _repo('r2');
    late OpenPrPollingService twoRepoPoller;

    setUp(() {
      workspaces.reposByWs['ws1'] = [repo1, repo2];
      twoRepoPoller = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        now: () => now,
      );
    });

    tearDown(() => twoRepoPoller.dispose());

    test('an ETag is stored only once the fetch has read the list', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      port.probeResults[repo1.id] = (changed: true, etag: 'e1');
      await twoRepoPoller.refreshNow('ws1');

      // The list moved, but the fetch did not answer for r1.
      now = now.add(const Duration(minutes: 5));
      port.probeResults[repo1.id] = (changed: true, etag: 'e2');
      port.unresolvedRepoIds = {repo1.id};
      await twoRepoPoller.pollSoon('ws1');

      // The next probe must still send e1, so it answers 200 and retries.
      now = now.add(const Duration(minutes: 5));
      port.probedEtags.clear();
      port.probedRepoIds.clear();
      port.unresolvedRepoIds = {};
      await twoRepoPoller.pollSoon('ws1');
      final sent = {
        for (var i = 0; i < port.probedRepoIds.length; i++)
          port.probedRepoIds[i]: port.probedEtags[i],
      };
      expect(sent[repo1.id], 'e1');
    });

    test('only the repos whose list moved are fetched', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (repo: repo2, prs: [_pr(2)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      expect(port.fetchedRepoIds.last, unorderedEquals([repo1.id, repo2.id]));

      now = now.add(const Duration(minutes: 5));
      port.probeResults[repo2.id] = (changed: true, etag: 'e2');
      await twoRepoPoller.pollSoon('ws1');
      expect(port.fetchedRepoIds.last, [repo2.id]);
      expect(_numbersOf(await _readSnapshot(db), 'o/r1'), [
        1,
      ], reason: 'the unfetched repo keeps its entry');
    });

    test(
      'unconfirmed terminals are retried even when a repo changed',
      () async {
        port.groups = [
          (
            repo: repo1,
            prs: [_pr(1), _pr(2)],
            hasMore: false,
            totalCount: null,
          ),
        ];
        await twoRepoPoller.refreshNow('ws1');
        now = now.add(const Duration(minutes: 5));
        port.unknownNumbers.add(2);
        port.groups = [
          (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        ];
        await twoRepoPoller.refreshNow('ws1');

        final events = <PullRequestStatusChanged>[];
        final sub = bus.on<PullRequestStatusChanged>().listen(events.add);
        // r2 changes every sweep (a forge without conditional requests).
        port.probeResults[repo2.id] = (changed: true, etag: null);
        port.unknownNumbers.clear();
        port.mergedNumbers.add(2);
        now = now.add(const Duration(minutes: 5));
        await twoRepoPoller.pollSoon('ws1');
        await pump();
        expect(events.map((e) => (e.prNumber, e.status)), [(2, 'merged')]);
        await sub.cancel();
      },
    );

    test('a PR missing from a partial page is not reported closed', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: true, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      final events = <PullRequestStatusChanged>[];
      final sub = bus.on<PullRequestStatusChanged>().listen(events.add);

      // #2 was pushed off page 1; the forge says it is still open (null).
      now = now.add(const Duration(minutes: 5));
      port.unknownNumbers.add(2);
      port.groups = [
        (repo: repo1, prs: [_pr(3), _pr(1)], hasMore: true, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      await pump();

      expect(events, isEmpty);
      final snapshot = await _readSnapshot(db);
      expect(snapshot['terminal_prs'] as List, isEmpty);
      await sub.cancel();
    });

    test('a repo linked later is baselined on its own first read', () async {
      workspaces.reposByWs['ws1'] = [repo1];
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');

      final events = <ExternalPrDetected>[];
      final sub = bus.on<ExternalPrDetected>().listen(events.add);
      workspaces.reposByWs['ws1'] = [repo1, repo2];
      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (repo: repo2, prs: [_pr(5), _pr(6)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      await pump();
      expect(events, isEmpty, reason: 'pre-existing PRs of a new link');

      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (
          repo: repo2,
          prs: [_pr(5), _pr(6), _pr(7)],
          hasMore: false,
          totalCount: null,
        ),
      ];
      await twoRepoPoller.refreshNow('ws1');
      await pump();
      expect(events.map((e) => e.prNumber), [7]);
      await sub.cancel();
    });

    test('an unlinked repo leaves the snapshot', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
        (repo: repo2, prs: [_pr(2)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      workspaces.reposByWs['ws1'] = [repo1];
      now = now.add(const Duration(minutes: 5));
      await twoRepoPoller.pollSoon('ws1');

      final snapshot = await _readSnapshot(db);
      expect(_numbersOf(snapshot, 'o/r2'), isEmpty);
      expect(_numbersOf(snapshot, 'o/r1'), [1]);
      expect(snapshot['baselined_repo_ids'], [repo1.id]);
    });

    test('merged/closed history ages out', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      port.mergedNumbers.add(2);
      now = now.add(const Duration(minutes: 5));
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      expect((await _readSnapshot(db))['terminal_prs'] as List, hasLength(1));

      now = now.add(
        OpenPrPollingService.terminalRetention + const Duration(days: 1),
      );
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(3)], hasMore: false, totalCount: null),
      ];
      await twoRepoPoller.refreshNow('ws1');
      expect((await _readSnapshot(db))['terminal_prs'] as List, isEmpty);
    });
  });

  test('every resolved repo reports its open PRs and whether the list was '
      'complete; an unresolved repo reports nothing', () async {
    final repo2 = _repo('r2');
    final repo3 = _repo('r3');
    final reported = <String, ({List<int> numbers, bool complete})>{};
    final reporting = OpenPrPollingService(
      fetchPort: port,
      workspaceRepository: FakeWorkspaceRepository(
        workspaces: [_workspace('ws1')],
        reposByWs: {
          'ws1': [repo1, repo2, repo3],
        },
      ),
      workspaceDbs: dbs,
      repoAccess: access,
      forcedRefreshMinGap: Duration.zero,
      changeSignals: signals,
      prToWire: _prToWire,
      eventBus: bus,
      now: () => now,
      onOpenPrsRead: (workspaceId, repo, prs, {required complete}) async {
        expect(workspaceId, 'ws1');
        if (repo.id == repo2.id) {
          throw StateError('a failing follow-up never fails the sweep');
        }
        reported[repo.id] = (
          numbers: [for (final pr in prs) pr.number],
          complete: complete,
        );
      },
    );
    addTearDown(reporting.dispose);
    port
      ..groups = [
        (
          repo: repo1,
          prs: [
            _pr(1, headRef: 'agent/a'),
            _pr(2),
          ],
          hasMore: true,
          totalCount: 120,
        ),
      ]
      ..unresolvedRepoIds = {repo3.id};

    await reporting.refreshNow('ws1');

    expect(reported, hasLength(1));
    expect(reported[repo1.id]?.numbers, [1, 2]);
    expect(reported[repo1.id]?.complete, isFalse);

    // A repo that resolved with no group has no open PRs: a complete list.
    reported.clear();
    port
      ..groups = []
      ..unresolvedRepoIds = {repo2.id, repo3.id};
    now = now.add(const Duration(minutes: 5));
    await reporting.refreshNow('ws1');
    expect(reported, hasLength(1));
    expect(reported[repo1.id]?.numbers, isEmpty);
    expect(reported[repo1.id]?.complete, isTrue);
  });

  group('persist-before-publish & surgical syncPullRequests', () {
    test('persists snapshot BEFORE publishing ExternalPrDetected, '
        'PrReviewDecisionChanged, and PrChecksStatusChanged', () async {
      final authPoller = OpenPrPollingService(
        fetchPort: port,
        workspaceRepository: workspaces,
        workspaceDbs: dbs,
        repoAccess: access,
        forcedRefreshMinGap: Duration.zero,
        checksEvery: 1,
        changeSignals: signals,
        prToWire: _prToWire,
        eventBus: bus,
        memberLoginsFor: (_, _) async => {'u1': 'alice'},
        now: () => now,
      );
      addTearDown(authPoller.dispose);

      port.groups = [
        (
          repo: repo1,
          prs: [
            _pr(1, author: 'alice', checks: 'passing'),
          ],
          hasMore: false,
          totalCount: 1,
        ),
      ];
      await authPoller.refreshNow('ws1');

      Future<String?>? snapOnExternalFuture;
      Future<String?>? snapOnDecisionFuture;
      Future<String?>? snapOnChecksFuture;

      final sub1 = bus.on<ExternalPrDetected>().listen((_) {
        snapOnExternalFuture = db.cacheDao.read(
          'ws1',
          OpenPrPollingService.cacheKind,
          OpenPrPollingService.cacheKey,
        );
      });
      final sub2 = bus.on<PrReviewDecisionChanged>().listen((_) {
        snapOnDecisionFuture = db.cacheDao.read(
          'ws1',
          OpenPrPollingService.cacheKind,
          OpenPrPollingService.cacheKey,
        );
      });
      final sub3 = bus.on<PrChecksStatusChanged>().listen((_) {
        snapOnChecksFuture = db.cacheDao.read(
          'ws1',
          OpenPrPollingService.cacheKind,
          OpenPrPollingService.cacheKey,
        );
      });
      addTearDown(() async {
        await sub1.cancel();
        await sub2.cancel();
        await sub3.cancel();
      });

      // Full sweep: PR #1 becomes changesRequested & PR #2 appears.
      port.groups = [
        (
          repo: repo1,
          prs: [
            _pr(
              1,
              author: 'alice',
              checks: 'passing',
              reviewDecision: PrReviewDecision.changesRequested,
            ),
            _pr(2, author: 'bob', checks: 'none'),
          ],
          hasMore: false,
          totalCount: 2,
        ),
      ];
      now = now.add(const Duration(minutes: 5));
      await authPoller.refreshNow('ws1');
      await Future<void>.delayed(Duration.zero);

      expect(snapOnExternalFuture, isNotNull);
      final snapshotOnExternalPr = await snapOnExternalFuture!;
      expect(
        _numbersOf(
          jsonDecode(snapshotOnExternalPr!) as Map<String, dynamic>,
          'o/r1',
        ),
        containsAll([1, 2]),
      );
      expect(snapOnDecisionFuture, isNotNull);
      final snapshotOnDecision = await snapOnDecisionFuture!;
      final decisionSnap =
          jsonDecode(snapshotOnDecision!) as Map<String, dynamic>;
      final decisionPrs =
          ((decisionSnap['repos'] as List).single as Map)['prs'] as List;
      final pr1Wire = decisionPrs[0] as Map;
      expect(pr1Wire['review_decision'], 'changesRequested');

      // Checks pass: PR #1 CI fails — snapshot must already hold failing
      // checks when PrChecksStatusChanged fires.
      port.checks = {
        repo1.id: {
          1: (checksRollup: 'FAILURE', reviewDecision: 'CHANGES_REQUESTED'),
        },
      };
      final watchSub = authPoller.watchOpenForWorkspace('ws1').listen((_) {});
      addTearDown(watchSub.cancel);
      await Future<void>.delayed(Duration.zero);
      port.probeResults[repo1.id] = (changed: false, etag: 'etag-1');
      now = now.add(const Duration(minutes: 5));
      await authPoller.pollSoon('ws1');
      await Future<void>.delayed(Duration.zero);

      expect(snapOnChecksFuture, isNotNull);
      final snapshotOnChecks = await snapOnChecksFuture!;
      final checksSnap = jsonDecode(snapshotOnChecks!) as Map<String, dynamic>;
      final checksPrs =
          ((checksSnap['repos'] as List).single as Map)['prs'] as List;
      final pr1ChecksWire = checksPrs[0] as Map;
      expect(pr1ChecksWire['checks_status'], 'failing');
      // Verify _checksPass passed known external_ids to fetchChecks.
      expect(port.fetchChecksNodeIds.last?[repo1.id], ['n1', 'n2']);
    });

    test('syncPullRequests upserts open PR into snapshot immediately without '
        'calling fetchGroups', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: 1),
      ];
      await poller.refreshNow('ws1');
      final groupsBefore = port.fetchGroupsCalls;

      final frames = <Map<String, dynamic>>[];
      final sub = poller.watchOpenForWorkspace('ws1').listen(frames.add);
      addTearDown(sub.cancel);
      await Future<void>.delayed(Duration.zero);

      port.surgicalPrs[repo1.id] = {
        42: _pr(42, requestedReviewers: ['me']),
      };
      await poller.syncPullRequests('ws1', [
        (repoFullName: 'o/r1', number: 42, merged: false),
      ]);
      await Future<void>.delayed(Duration.zero);

      expect(port.fetchGroupsCalls, groupsBefore);
      expect(_numbersOf(await _readSnapshot(db), 'o/r1'), containsAll([1, 42]));
      expect(_numbersOf(frames.last, 'o/r1'), containsAll([1, 42]));
    });

    test('syncPullRequests removes merged PR and records terminal_prs with 0 '
        'network calls', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1), _pr(2)], hasMore: false, totalCount: 2),
      ];
      await poller.refreshNow('ws1');
      final fetchCallsBefore = port.fetchPullRequestsCalls.length;

      await poller.syncPullRequests('ws1', [
        (repoFullName: 'o/r1', number: 2, merged: true),
      ]);

      expect(port.fetchPullRequestsCalls.length, fetchCallsBefore);
      final snap = await _readSnapshot(db);
      expect(_numbersOf(snap, 'o/r1'), [1]);
      final terminals = snap['terminal_prs'] as List;
      expect(terminals, hasLength(1));
      expect((terminals.single as Map)['number'], 2);
      expect(
        ((terminals.single as Map)['pull_request'] as Map)['state'],
        'merged',
      );
    });

    test('surgical update arriving while full sweep is in flight survives '
        'when full sweep lands', () async {
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: 1),
      ];
      await poller.refreshNow('ws1');

      // Hold the next full sweep inside fetchGroups.
      final gate = Completer<void>();
      port.fetchGroupsGate = gate;
      port.groups = [
        (repo: repo1, prs: [_pr(1)], hasMore: false, totalCount: 1),
      ];
      now = now.add(const Duration(minutes: 5));
      final fullSweep = poller.refreshNow('ws1');
      await Future<void>.delayed(Duration.zero);

      // While fullSweep is awaiting fetchGroups, a notification triggers a
      // surgical sync for PR #99.
      now = now.add(const Duration(seconds: 2));
      port.surgicalPrs[repo1.id] = {
        99: _pr(99, requestedReviewers: ['me']),
      };
      await poller.syncPullRequests('ws1', [
        (repoFullName: 'o/r1', number: 99, merged: false),
      ]);
      expect(_numbersOf(await _readSnapshot(db), 'o/r1'), contains(99));

      // Now let the older fullSweep finish (without PR #99 in its groups).
      gate.complete();
      await fullSweep;

      expect(
        _numbersOf(await _readSnapshot(db), 'o/r1'),
        containsAll([1, 99]),
      );
    });
  });
}

/// Reads the persisted snapshot for [db]'s workspace.
Future<Map<String, dynamic>> _readSnapshot(CacheDatabase db) async {
  final raw = await db.cacheDao.read(
    'ws1',
    OpenPrPollingService.cacheKind,
    OpenPrPollingService.cacheKey,
  );
  return jsonDecode(raw!) as Map<String, dynamic>;
}

/// The PR numbers the snapshot holds for [repoFullName], in wire order.
List<int> _numbersOf(Map<String, dynamic> snapshot, String repoFullName) {
  for (final raw in snapshot['repos'] as List) {
    if (raw is Map && raw['repo_full_name'] == repoFullName) {
      return [
        for (final pr in raw['prs'] as List) (pr as Map)['number'] as int,
      ];
    }
  }
  return const [];
}
