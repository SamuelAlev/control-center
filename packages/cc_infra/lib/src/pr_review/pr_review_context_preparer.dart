import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_fingerprint.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_guidelines.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_routing_policy.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_cohort.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/network/github_pr_client.dart';
import 'package:cc_infra/src/network/models/github_check_run.dart';
import 'package:cc_infra/src/network/models/github_commit.dart';
import 'package:cc_infra/src/network/models/github_pull_request_file.dart';
import 'package:cc_infra/src/pr_review/dispatch_reviewers_service.dart'
    show ReviewGuidelineLookup;
import 'package:cc_infra/src/pr_review/repo_review_instructions.dart';

/// Deterministic context preparation service behind `prReview.prepareContext`.
///
/// Gathers every high-signal input before LLM reviewers launch so agents do not
/// waste turns reconstructing changed cohorts, `REVIEW.md`, path guidelines,
/// commit history, CI check failures, suppressed patterns, or incremental SHAs.
class PrReviewContextPreparer {
  /// Creates a [PrReviewContextPreparer].
  PrReviewContextPreparer({
    required this.githubPrClientFor,
    required this.reviewSpaces,
    required this.runSnapshots,
    this.isolatedRepos,
    this.computeReviewStudio,
    this.guidelineLookup,
    this.cohortsRepo,
    this.axisResultsRepo,
    this.staticScanHook,
  });

  /// Resolves the scoped PR client for `(workspaceId, owner)`.
  final GitHubPrClient Function(
    String workspaceId,
    String owner, {
    String? actingUserId,
  })
  githubPrClientFor;

  /// PR-space associations (to resolve `prExternalId` when omitted).
  final ReviewSpaceRepository reviewSpaces;

  /// Prior finalized review snapshots (for incremental SHA scope & suppressions).
  final ReviewRunSnapshotRepository runSnapshots;

  /// Isolated worktree checkouts for locating `REVIEW.md` and `repo_id`.
  final IsolatedRepoRepository? isolatedRepos;

  /// Optional Review Studio computer (cohorts + deterministic axes).
  final Future<Map<String, dynamic>> Function({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    required String userId,
  })?
  computeReviewStudio;

  /// Workspace standing guidelines lookup (`REVIEW` rules in memory).
  final ReviewGuidelineLookup? guidelineLookup;

  /// Cohort repository read fallback after studio compute.
  final ReviewCohortRepository? cohortsRepo;

  /// Axis results read fallback after studio compute.
  final ReviewAxisResultRepository? axisResultsRepo;

  /// Optional deterministic static diff scanner hook; returns filed finding
  /// headlines so reviewers know what has already been flagged.
  final Future<List<String>> Function({
    required String workspaceId,
    required String spaceId,
    required String headSha,
    required List<GitHubPullRequestFile> files,
  })?
  staticScanHook;

  static const _guidelineResolver = ReviewGuidelineResolver();
  static const _maxRepoInstructionBytes = 6 * 1024;
  static const _maxPackChars = 7500;

  /// Computes cohorts/axes, resolves incremental diff scope, runs static checks,
  /// builds `review_context_pack`, and picks specialist routing levels.
  Future<Map<String, dynamic>> prepare({
    required String workspaceId,
    required String spaceId,
    required String repoFullName,
    required int prNumber,
    String? prExternalId,
    String? headSha,
    ReviewLevel level = ReviewLevel.balanced,
    bool forceFullReview = false,
    String? actingUserId,
  }) async {
    final slash = repoFullName.indexOf('/');
    final owner = slash > 0 ? repoFullName.substring(0, slash) : '';
    final repo = slash > 0 ? repoFullName.substring(slash + 1) : '';
    if (owner.isEmpty || repo.isEmpty) {
      return {
        ...computeReviewRouting(level: level, changedFiles: const []).toState(),
        'review_scope_brief': '',
        'review_context_pack': '',
      };
    }

    final assoc = await reviewSpaces.watchBySpace(workspaceId, spaceId).first;
    final effectivePrExtId = (prExternalId != null && prExternalId.isNotEmpty)
        ? prExternalId
        : (assoc?.prExternalId ?? '$owner/$repo#$prNumber');

    // Run deterministic studio computation (best-effort) first so cohorts and
    // axes are freshly persisted against the indexed PR worktree partition.
    final studio = computeReviewStudio;
    if (studio != null && actingUserId != null && actingUserId.isNotEmpty) {
      try {
        await studio(
          workspaceId: workspaceId,
          owner: owner,
          repo: repo,
          prNumber: prNumber,
          userId: actingUserId,
        );
      } on Object catch (e) {
        CcInfraLog.warning('prepareContext: computeReviewStudio failed: $e');
      }
    }

    final client = githubPrClientFor(
      workspaceId,
      owner,
      actingUserId: actingUserId,
    );

    // Null when the forge could not list them.
    final listedFiles = await _safe<List<GitHubPullRequestFile>?>(
      () => client.listPullRequestFiles(owner, repo, prNumber),
      null,
      'listPullRequestFiles',
    );
    final files = listedFiles ?? const <GitHubPullRequestFile>[];
    final commits = await _safe(
      () => client.listPullRequestCommits(owner, repo, prNumber),
      const <GitHubCommit>[],
      'listPullRequestCommits',
    );
    final effectiveHeadSha = (headSha != null && headSha.isNotEmpty)
        ? headSha
        : (commits.isNotEmpty ? commits.last.sha : '');
    final checkRuns = effectiveHeadSha.isNotEmpty
        ? await _safe(
            () => client.listCheckRuns(owner, repo, effectiveHeadSha),
            const <GitHubCheckRun>[],
            'listCheckRuns',
          )
        : const <GitHubCheckRun>[];

    final changedFiles = files.map((f) => f.filename).toList(growable: false);
    final routing = computeReviewRouting(
      level: level,
      changedFiles: changedFiles,
    );

    final priorSnapshot = forceFullReview
        ? null
        : await _safe<ReviewRunSnapshot?>(
            () => runSnapshots.latestForPr(workspaceId, effectivePrExtId),
            null,
            'latestForPr',
          );

    final priorHeadSha = priorSnapshot?.headSha;
    final isIncremental =
        !forceFullReview &&
        priorHeadSha != null &&
        priorHeadSha.isNotEmpty &&
        effectiveHeadSha.isNotEmpty &&
        priorHeadSha != effectiveHeadSha;

    final scopeBrief = isIncremental
        ? 'Incremental re-review: an earlier pass already reviewed commit '
              '`$priorHeadSha`. Review what changed since, with '
              '`git diff $priorHeadSha..HEAD`, and file only what those '
              'commits introduce. The findings that pass left open are '
              'listed below as already filed: do not file them again, '
              'reworded or not. A verifier checks afterwards which of them '
              'the new commits fixed.'
        : 'Full PR review scope against the base branch.';

    var staticHeadlines = const <String>[];
    final scanHook = staticScanHook;
    if (scanHook != null && files.isNotEmpty) {
      staticHeadlines = await _safe(
        () => scanHook(
          workspaceId: workspaceId,
          spaceId: spaceId,
          headSha: effectiveHeadSha,
          files: files,
        ),
        const <String>[],
        'staticScanHook',
      );
    }

    final repoPath = await _resolveWorktreePath(workspaceId, spaceId);
    final guidelinesMd = await _resolveGuidelines(
      workspaceId: workspaceId,
      repoFullName: repoFullName,
      repoPath: repoPath,
      // Unknown files can't rule out a changed REVIEW.md.
      changedFiles: listedFiles == null ? null : changedFiles,
    );
    final cohorts = cohortsRepo != null
        ? await _safe(
            () => cohortsRepo!.forPr(workspaceId, effectivePrExtId),
            const <ReviewCohort>[],
            'cohortsForPr',
          )
        : const <ReviewCohort>[];
    final axes = axisResultsRepo != null
        ? await _safe(
            () => axisResultsRepo!.forPr(workspaceId, effectivePrExtId),
            const <ReviewAxisResult>[],
            'axesForPr',
          )
        : const <ReviewAxisResult>[];
    final dismissed = await _safe(
      () => runSnapshots.dismissedFindingTitles(workspaceId, limit: 15),
      const <String>[],
      'dismissedFindingTitles',
    );

    final contextPack = _buildContextPack(
      alreadyOpen: [
        for (final f
            in priorSnapshot?.fingerprints ?? const <FindingFingerprint>[])
          if (f.isOpen) f,
      ],
      files: files,
      cohorts: cohorts,
      axes: axes,
      commits: commits,
      checkRuns: checkRuns,
      guidelinesMd: guidelinesMd,
      dismissedTitles: dismissed,
      staticHeadlines: staticHeadlines,
    );

    return {
      ...routing.toState(),
      if (isIncremental) 'incremental_base_sha': priorHeadSha,
      'review_scope_brief': scopeBrief,
      'review_context_pack': contextPack,
      'static_findings_count': staticHeadlines.length,
    };
  }

  Future<T> _safe<T>(
    Future<T> Function() fn,
    T fallback,
    String label,
  ) async {
    try {
      return await fn();
    } on Object catch (e) {
      CcInfraLog.warning('prepareContext: $label failed: $e');
      return fallback;
    }
  }

  Future<String?> _resolveWorktreePath(
    String workspaceId,
    String spaceId,
  ) async {
    final repo = isolatedRepos;
    if (repo == null) {
      return null;
    }
    try {
      final rows = await repo.forSpace(workspaceId, spaceId);
      for (final row in rows) {
        if (row.path.isNotEmpty) {
          return row.path;
        }
      }
    } on Object {
      return null;
    }
    return null;
  }

  Future<String> _resolveGuidelines({
    required String workspaceId,
    required String repoFullName,
    required String? repoPath,
    required List<String>? changedFiles,
  }) async {
    final repoInstructions = await repoReviewInstructions(
      repoPath: repoPath,
      forPullRequest: true,
      changedFiles: changedFiles,
      maxBytes: _maxRepoInstructionBytes,
    );

    var guidelines = <ReviewGuideline>[];
    final lookup = guidelineLookup;
    if (lookup != null) {
      try {
        guidelines = await lookup(
          workspaceId,
          repoFullName.isEmpty ? null : repoFullName,
        );
      } on Object {
        guidelines = const [];
      }
    }
    if (guidelines.isNotEmpty) {
      guidelines = _guidelineResolver.applicable(
        all: guidelines,
        changedFiles: changedFiles ?? const [],
      );
    }
    return _guidelineResolver.render(
      guidelines: guidelines,
      repoInstructions: repoInstructions,
    );
  }

  String _buildContextPack({
    required List<FindingFingerprint> alreadyOpen,
    required List<GitHubPullRequestFile> files,
    required List<ReviewCohort> cohorts,
    required List<ReviewAxisResult> axes,
    required List<GitHubCommit> commits,
    required List<GitHubCheckRun> checkRuns,
    required String guidelinesMd,
    required List<String> dismissedTitles,
    required List<String> staticHeadlines,
  }) {
    final buf = StringBuffer();

    if (cohorts.isNotEmpty) {
      buf.writeln('## Changed Areas (by impact)');
      for (final c in cohorts.take(10)) {
        buf.writeln(
          '- `${c.cohortKey}` — **${c.title}** (${c.filePaths.length} files, '
          'impact=${c.impactScore}): ${c.filePaths.take(6).join(', ')}',
        );
      }
      buf.writeln();
    } else if (files.isNotEmpty) {
      buf.writeln('## Changed Files (${files.length})');
      for (final f in files.take(25)) {
        buf.writeln('- `${f.filename}` (+${f.additions}/-${f.deletions})');
      }
      buf.writeln();
    }

    if (axes.isNotEmpty) {
      buf.writeln('## Deterministic Checks');
      for (final a in axes) {
        final note = a.note.trim().isEmpty ? '' : ': ${a.note.trim()}';
        buf.writeln(
          '- **${a.axis.name}**: ${a.verdict.name} '
          '(${a.findingsCount} signal(s))$note',
        );
      }
      buf.writeln();
    }

    if (checkRuns.isNotEmpty) {
      final passed = checkRuns
          .where((c) => c.conclusion == GitHubCheckConclusion.success)
          .length;
      final failed = checkRuns
          .where(
            (c) =>
                c.conclusion == GitHubCheckConclusion.failure ||
                c.conclusion == GitHubCheckConclusion.timedOut,
          )
          .toList(growable: false);
      final pending = checkRuns
          .where((c) => c.status != GitHubCheckStatus.completed)
          .length;
      buf.writeln(
        '## CI Check Runs (${checkRuns.length} total: $passed passed, '
        '${failed.length} failed, $pending pending)',
      );
      for (final f in failed.take(8)) {
        buf.writeln('- FAILED: ${f.name}');
      }
      buf.writeln();
    }

    if (commits.isNotEmpty) {
      buf.writeln('## PR Commits (${commits.length})');
      for (final c in commits.reversed.take(12)) {
        final shortSha = c.sha.length > 7 ? c.sha.substring(0, 7) : c.sha;
        final subject = c.message.split('\n').first.trim();
        buf.writeln('- `$shortSha` $subject');
      }
      buf.writeln();
    }

    if (alreadyOpen.isNotEmpty) {
      buf.writeln(
        '## Already filed and still open (${alreadyOpen.length} — do not '
        'file again)',
      );
      for (final f in alreadyOpen.take(25)) {
        final where = f.filePath == null ? '' : ' — `${f.filePath}`';
        buf.writeln('- ${f.title.isEmpty ? '(untitled)' : f.title}$where');
      }
      buf.writeln();
    }

    if (staticHeadlines.isNotEmpty) {
      buf.writeln(
        '## Already Filed by Static Rules (${staticHeadlines.length} — do not duplicate)',
      );
      for (final h in staticHeadlines.take(15)) {
        buf.writeln('- $h');
      }
      buf.writeln();
    }

    if (dismissedTitles.isNotEmpty) {
      buf.writeln(
        '## Workspace Suppressions (patterns the team dismissed before — do '
        'not re-flag; never applies to a critical or major finding)',
      );
      for (final t in dismissedTitles.take(12)) {
        buf.writeln('- $t');
      }
      buf.writeln();
    }

    if (guidelinesMd.trim().isNotEmpty) {
      buf.writeln(guidelinesMd.trim());
    }

    final result = buf.toString().trim();
    if (result.length > _maxPackChars) {
      return '${result.substring(0, _maxPackChars)}\n…(context pack truncated)';
    }
    return result;
  }
}
