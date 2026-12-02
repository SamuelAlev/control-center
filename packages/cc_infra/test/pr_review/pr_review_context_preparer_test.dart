import 'dart:io';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_guidelines.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_infra/src/network/github_pr_client.dart';
import 'package:cc_infra/src/network/models/github_check_run.dart';
import 'package:cc_infra/src/network/models/github_commit.dart';
import 'package:cc_infra/src/network/models/github_pull_request_file.dart';
import 'package:cc_infra/src/pr_review/pr_review_context_preparer.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

void main() {
  test('prepares incremental scope, REVIEW.md + guidelines, CI failures, and specialist routing', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_prep_');
    addTearDown(() => tmp.deleteSync(recursive: true));
    File('${tmp.path}/REVIEW.md').writeAsStringSync('Always validate auth.');

    final client = _FakePrClient(
      files: const [
        GitHubPullRequestFile(
          filename: 'packages/cc_server_core/lib/src/auth/token_guard.dart',
          status: 'modified',
          additions: 12,
          deletions: 3,
          changes: 15,
          patch: '@@ -1,2 +1,4 @@\n+verifyToken();',
        ),
      ],
      commits: const [
        GitHubCommit(
          sha: 'sha-new-123456',
          message: 'Enforce strict token expiry check',
          authorName: 'Sam',
          authorEmail: 'sam@example.com',
        ),
      ],
      checkRuns: const [
        GitHubCheckRun(
          id: 1,
          name: 'dart-analyze',
          status: GitHubCheckStatus.completed,
          conclusion: GitHubCheckConclusion.failure,
          appName: 'GitHub Actions',
          htmlUrl: 'https://example.com',
        ),
      ],
    );

    final preparer = PrReviewContextPreparer(
      githubPrClientFor: (_, _, {actingUserId}) => client,
      reviewSpaces: _FakeReviewSpaces(
        ReviewSpaceAssociation(
          id: 'assoc-1',
          spaceId: 'sp-1',
          workspaceId: 'ws-1',
          prExternalId: 'PR_42',
          prNumber: 42,
          repoFullName: 'acme/app',
          status: ReviewSpaceStatus.inProgress,
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
        ),
      ),
      runSnapshots: _FakeSnapshots(
        latest: ReviewRunSnapshot(
          id: 'snap-0',
          workspaceId: 'ws-1',
          prExternalId: 'PR_42',
          spaceId: 'sp-1',
          finalizedAt: DateTime.utc(2026),
          headSha: 'sha-old-000',
        ),
        dismissed: const ['Ignore generated localization files'],
      ),
      isolatedRepos: _FakeIsolatedRepos([
        IsolatedRepo(
          id: 'iso-1',
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          repoId: 'r1',
          path: tmp.path,
          branch: 'feat/auth',
          backend: RepoIsolationBackend.gitWorktree,
          sourcePath: tmp.path,
          createdAt: DateTime.utc(2026),
        ),
      ]),
      guidelineLookup: (_, [repo]) async => const [
        ReviewGuideline(
          instruction: 'Require replay protection',
          pathGlob: 'packages/cc_server_core/**',
        ),
      ],
    );

    final state = await preparer.prepare(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      repoFullName: 'acme/app',
      prNumber: 42,
      headSha: 'sha-new-123456',
      level: ReviewLevel.balanced,
    );

    expect(state['incremental_base_sha'], 'sha-old-000');
    expect(state['security_review_level'], 'thorough');
    expect(state['review_scope_brief'], contains('sha-old-000'));
    final pack = state['review_context_pack'] as String;
    expect(pack, contains('Always validate auth.'));
    expect(pack, contains('Require replay protection'));
    expect(pack, contains('FAILED: dart-analyze'));
    expect(pack, contains('Ignore generated localization files'));
    expect(pack, contains('sha-new'));
  });
}

class _FakePrClient implements GitHubPrClient {
  _FakePrClient({
    required this.files,
    required this.commits,
    required this.checkRuns,
  });

  final List<GitHubPullRequestFile> files;
  final List<GitHubCommit> commits;
  final List<GitHubCheckRun> checkRuns;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');

  @override
  Future<List<GitHubPullRequestFile>> listPullRequestFiles(
    String owner,
    String repo,
    int prNumber, {
    int page = 1,
    int perPage = 100,
    CancelToken? cancelToken,
  }) async => files;

  @override
  Future<List<GitHubCommit>> listPullRequestCommits(
    String owner,
    String repo,
    int prNumber, {
    int page = 1,
    int perPage = 100,
    CancelToken? cancelToken,
  }) async => commits;

  @override
  Future<List<GitHubCheckRun>> listCheckRuns(
    String owner,
    String repo,
    String ref, {
    CancelToken? cancelToken,
  }) async => checkRuns;
}

class _FakeReviewSpaces implements ReviewSpaceRepository {
  _FakeReviewSpaces(this.assoc);
  final ReviewSpaceAssociation assoc;

  @override
  Stream<ReviewSpaceAssociation?> watchBySpace(String workspaceId, String spaceId) =>
      Stream.value(assoc);

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _FakeSnapshots implements ReviewRunSnapshotRepository {
  _FakeSnapshots({this.latest, this.dismissed = const []});
  final ReviewRunSnapshot? latest;
  final List<String> dismissed;

  @override
  Future<ReviewRunSnapshot?> latestForPr(String workspaceId, String prExternalId) async =>
      latest;

  @override
  Future<List<String>> dismissedFindingTitles(String workspaceId, {int limit = 200}) async =>
      dismissed;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _FakeIsolatedRepos implements IsolatedRepoRepository {
  _FakeIsolatedRepos(this.rows);
  final List<IsolatedRepo> rows;

  @override
  Future<List<IsolatedRepo>> forSpace(String workspaceId, String spaceId) async => rows;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}
