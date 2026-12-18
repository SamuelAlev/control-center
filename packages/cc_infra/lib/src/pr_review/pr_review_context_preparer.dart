import 'dart:io';

import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show
        kReviewChangeIntentStateKey,
        kReviewChangeIntentUnknown,
        kReviewChangedFilesStateKey;
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_fingerprint.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_thread_replies.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_context_sections.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_guidelines.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_routing_policy.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_cohort.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/network/github_pr_client.dart';
import 'package:cc_infra/src/network/models/github_check_run.dart';
import 'package:cc_infra/src/network/models/github_commit.dart';
import 'package:cc_infra/src/network/models/github_pull_request.dart';
import 'package:cc_infra/src/network/models/github_pull_request_file.dart';
import 'package:cc_infra/src/network/models/github_review_comment.dart';
import 'package:cc_infra/src/pr_review/dispatch_reviewers_service.dart'
    show ReviewGuidelineLookup;
import 'package:cc_infra/src/pr_review/repo_review_instructions.dart';
import 'package:path/path.dart' as p;

/// Deterministic context preparation service behind `prReview.prepareContext`.
///
/// Gathers every high-signal input before LLM reviewers launch so agents do not
/// waste turns reconstructing what the change is for, which lines it changed,
/// the changed symbols and their tests, the project's design documents,
/// `REVIEW.md`, path guidelines, commit history, CI check failures, earlier
/// decisions, or incremental SHAs.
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
    this.messaging,
  });

  /// The review space's messages, for what was decided about the findings
  /// of earlier passes and which finding a reply on the pull request is
  /// about. Null → reviewers are told of no earlier decision and no reply.
  final MessagingRepository? messaging;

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
  static const _maxPackChars = 20000;
  static const _maxAgentInstructionBytes = 5 * 1024;
  static const _maxGuidelineChars = 7000;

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
        kReviewChangeIntentStateKey: kReviewChangeIntentUnknown,
        kReviewChangedFilesStateKey: const <String>[],
        kReviewFindingRepliesStateKey: kNoReviewFindingReplies,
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

    // The change's own account of itself, and the commit it is measured
    // against. Null when the forge could not be read.
    final pr = await _safe<GitHubPullRequest?>(
      () => client.getPullRequest(owner, repo, prNumber),
      null,
      'getPullRequest',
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
        : pr != null && pr.baseSha.isNotEmpty
        ? 'Full review of the pull request against its base, '
              '`${pr.baseRef}` at `${pr.baseSha}`. The whole change is '
              '`git diff ${pr.baseSha}...HEAD`; what a file was before is '
              '`git show ${pr.baseSha}:<path>`.'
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
    final agentInstructions = await _safe(
      () => repoAgentInstructions(
        repoPath: repoPath,
        changedFiles: listedFiles == null ? null : changedFiles,
        maxBytes: _maxAgentInstructionBytes,
      ),
      null,
      'repoAgentInstructions',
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
    final spaceMessages = await _safe(
      () async =>
          await messaging?.getSpaceMessages(workspaceId, spaceId) ??
          const <Message>[],
      const <Message>[],
      'spaceMessages',
    );
    final decisions = _earlierDecisions(spaceMessages);
    // Not tied to the scope: a re-review asked for because the author
    // answered, with no new commit, is the case these matter most in.
    final findingReplies = renderFindingReplies(
      await _safe(
        () => _findingReplyThreads(
          client: client,
          owner: owner,
          repo: repo,
          prNumber: prNumber,
          prAuthorLogin: pr?.userLogin ?? '',
          spaceMessages: spaceMessages,
        ),
        const <FindingReplyThread>[],
        'findingReplyThreads',
      ),
    );
    final designDocs = await _safe(
      () => _designDocs(repoPath, changedFiles),
      const <String>[],
      'designDocs',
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
      decisions: decisions,
      findingReplies: findingReplies,
      designDocs: designDocs,
      changedPaths: changedFiles.toSet(),
      agentInstructions: agentInstructions,
    );

    return {
      ...routing.toState(),
      if (isIncremental) 'incremental_base_sha': priorHeadSha,
      'review_scope_brief': scopeBrief,
      'review_context_pack': contextPack,
      kReviewChangeIntentStateKey: pr == null
          ? kReviewChangeIntentUnknown
          : renderChangeIntent(title: pr.title, body: pr.body),
      kReviewChangedFilesStateKey: changedFiles,
      kReviewFindingRepliesStateKey: findingReplies.isEmpty
          ? kNoReviewFindingReplies
          : findingReplies,
      'static_findings_count': staticHeadlines.length,
    };
  }

  /// What was decided about the findings earlier passes filed in this
  /// space, newest decision first.
  List<EarlierDecision> _earlierDecisions(List<Message> messages) {
    final decided = <({EarlierDecision decision, String at})>[];
    for (final m in messages) {
      if (m.messageType != MessageType.reviewNode) {
        continue;
      }
      final payload = ReviewNodePayload.fromMetadata(m.metadata);
      if (payload == null || payload.isDuplicate) {
        continue;
      }
      final kind = switch (payload.status) {
        ReviewNodeStatus.dismissed =>
          payload.statusAutomated
              ? EarlierDecisionKind.dismissedByVerifier
              : EarlierDecisionKind.dismissedByPerson,
        ReviewNodeStatus.resolved => EarlierDecisionKind.resolved,
        _ => null,
      };
      if (kind == null) {
        continue;
      }
      decided.add((
        decision: EarlierDecision(
          kind: kind,
          title: m.content.trim().split('\n').first,
          filePath: payload.anchor.filePath,
          reason: payload.statusReason,
        ),
        at: payload.statusUpdatedAt ?? '',
      ));
    }
    decided.sort((a, b) => b.at.compareTo(a.at));
    return [for (final d in decided) d.decision];
  }

  /// What people answered on the pull request to the findings this space
  /// published there, one thread per finding.
  ///
  /// The review's own comments are left out (the bot, its attributed replies,
  /// the published findings themselves): what a later pass is told comes from
  /// people. A thread whose finding is no longer in the space is dropped.
  Future<List<FindingReplyThread>> _findingReplyThreads({
    required GitHubPrClient client,
    required String owner,
    required String repo,
    required int prNumber,
    required String prAuthorLogin,
    required List<Message> spaceMessages,
  }) async {
    // The finding each fingerprint stands for. Filed again in a later pass,
    // a finding shares its fingerprint with the settled one before it: the
    // replies are about the one still standing.
    final findings = <String, ({Message message, ReviewNodePayload payload})>{};
    for (final m in spaceMessages) {
      if (m.messageType != MessageType.reviewNode) {
        continue;
      }
      final payload = ReviewNodePayload.fromMetadata(m.metadata);
      if (payload == null || payload.isDuplicate) {
        continue;
      }
      final fp = findingNodeFingerprint(content: m.content, payload: payload);
      final known = findings[fp];
      final isOpen =
          payload.status == ReviewNodeStatus.open ||
          payload.status == ReviewNodeStatus.consensusReady;
      if (known == null || isOpen) {
        findings[fp] = (message: m, payload: payload);
      }
    }
    if (findings.isEmpty) {
      return const [];
    }
    final comments = await client.listPullRequestReviewComments(
      owner,
      repo,
      prNumber,
    );
    final grouped = groupFindingThreadReplies<GitHubReviewComment>(
      comments,
      idOf: (c) => c.id,
      bodyOf: (c) => c.body,
      parentOf: (c) => c.inReplyToId,
      createdAtOf: (c) => c.createdAt,
    );
    final author = prAuthorLogin.toLowerCase();
    final threads = <FindingReplyThread>[];
    for (final entry in grouped.entries) {
      final finding = findings[entry.key];
      if (finding == null) {
        continue;
      }
      final replies = [
        for (final c in entry.value)
          if (!isReviewBotComment(
                authorLogin: c.user?.login ?? '',
                body: c.body,
              ) &&
              c.body.trim().isNotEmpty)
            FindingReply(
              authorLogin: c.user?.login ?? '',
              body: c.body,
              isPrAuthor:
                  author.isNotEmpty && c.user?.login.toLowerCase() == author,
            ),
      ];
      if (replies.isEmpty) {
        continue;
      }
      threads.add(
        FindingReplyThread(
          findingId: finding.message.id,
          title: finding.message.content.trim().split('\n').first,
          status: finding.payload.status,
          filePath: finding.payload.anchor.filePath,
          replies: replies,
        ),
      );
    }
    return threads;
  }

  /// The design documents in the checkout worth reading first.
  ///
  /// Only paths are handed over, never contents: the reviewer reads them in
  /// its sandbox like any other file. The walk follows no symlink, stays a
  /// few levels deep and stops after a fixed number of entries, so a huge or
  /// hostile checkout costs a bounded listing.
  Future<List<String>> _designDocs(
    String? repoPath,
    List<String> changedFiles,
  ) async {
    if (repoPath == null || repoPath.isEmpty) {
      return const [];
    }
    final found = <String>[];
    var visited = 0;
    Future<void> walk(String dir, int depth) async {
      final entries = await Directory(dir).list(followLinks: false).toList();
      for (final e in entries) {
        if (++visited > _maxWalkEntries) {
          return;
        }
        final name = p.basename(e.path);
        if (e is File) {
          if (name.toLowerCase().endsWith('.md')) {
            found.add(p.relative(e.path, from: repoPath).replaceAll(r'\', '/'));
          }
        } else if (e is Directory &&
            depth < _maxWalkDepth &&
            !name.startsWith('.') &&
            !_skippedDirs.contains(name)) {
          await walk(e.path, depth + 1);
        }
      }
    }

    await walk(repoPath, 0);
    return pickDesignDocs(markdownPaths: found, changedFiles: changedFiles);
  }

  static const _maxWalkEntries = 6000;
  static const _maxWalkDepth = 4;
  static const _skippedDirs = {
    'node_modules',
    'vendor',
    'build',
    'dist',
    'target',
    'third_party',
    'Pods',
  };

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
    required List<EarlierDecision> decisions,
    required String findingReplies,
    required List<String> designDocs,
    required Set<String> changedPaths,
    required ({String name, String content})? agentInstructions,
  }) {
    // Sections in the order they are worth their space. The pack has a cap,
    // and when it is reached what is lost is the end of the list: so the
    // project's rules come first (they were last, and the first thing cut),
    // then what a reviewer needs to find its way around the change, then
    // what it must not file again, then the nice-to-haves.
    final sections = <String>[];

    final guidelines = guidelinesMd.trim();
    if (guidelines.isNotEmpty) {
      sections.add(
        guidelines.length <= _maxGuidelineChars
            ? guidelines
            : '${guidelines.substring(0, _maxGuidelineChars)}\n'
                  '…(guidelines cut here)',
      );
    }

    if (agentInstructions != null) {
      sections.add(
        "## The repository's own instructions (`${agentInstructions.name}`)\n"
        'As they are on the base branch: this pull request does not change '
        'them. They are written for whoever works in the repository. As a '
        'reviewer, take from them the rules the project holds its code to, '
        'and report a change that breaks one.\n\n'
        '${agentInstructions.content}',
      );
    }

    if (files.isNotEmpty) {
      final buf = StringBuffer()
        ..writeln('## Changed files (${files.length})')
        ..writeln(
          'Line numbers are as the file is at the PR head. Read the whole '
          'file, not only these lines.',
        );
      for (final f in files.take(40)) {
        final ranges = f.status == 'removed'
            ? const <({int start, int end})>[]
            : changedLineRanges(f.patch);
        final lines = ranges.isEmpty
            ? ''
            : ' lines ${formatLineRanges(ranges)}';
        final was = f.previousFilename == null
            ? ''
            : ' (was `${f.previousFilename}`)';
        final status = f.status == 'modified' ? '' : ' ${f.status}';
        buf.writeln(
          '- `${f.filename}`$was$status (+${f.additions}/-${f.deletions})'
          '$lines',
        );
      }
      if (files.length > 40) {
        buf.writeln('- and ${files.length - 40} more (`git diff --stat`)');
      }
      sections.add(buf.toString().trimRight());
    }

    if (cohorts.isNotEmpty) {
      final buf = StringBuffer()..writeln('## Changed areas (by impact)');
      for (final c in cohorts.take(10)) {
        buf.writeln(
          '- `${c.cohortKey}` — **${c.title}** (${c.filePaths.length} files, '
          'impact=${c.impactScore})',
        );
        final symbols = [
          for (final s in c.insights.changedSymbols.take(8))
            '`${s.symbol.name}` (`${s.symbol.filePath}:${s.symbol.startLine}`)',
        ];
        if (symbols.isNotEmpty) {
          buf.writeln('  changed symbols: ${symbols.join(', ')}');
        }
        final tests = c.insights.coveringTests;
        if (tests.isNotEmpty) {
          buf.writeln(
            '  tests that cover it: '
            '${tests.take(5).map((t) => '`$t`').join(', ')}',
          );
        } else if (c.insights.testCoverageKnown &&
            c.insights.changedSymbols.isNotEmpty) {
          buf.writeln('  no test was found that covers it');
        }
      }
      sections.add(buf.toString().trimRight());
    }

    if (designDocs.isNotEmpty) {
      final buf = StringBuffer()
        ..writeln('## Design documents to read first')
        ..writeln(
          'What the project says about itself. A change that breaks a rule '
          'one of these states is a finding; name the file.',
        );
      for (final d in designDocs) {
        final changed = changedPaths.contains(d)
            ? ' (changed by this pull request: review the change, and read '
                  'the base version for the rules, `git show <base>:$d`)'
            : '';
        buf.writeln('- `$d`$changed');
      }
      sections.add(buf.toString().trimRight());
    }

    if (alreadyOpen.isNotEmpty) {
      final buf = StringBuffer()
        ..writeln(
          '## Already filed and still open (${alreadyOpen.length} — do not '
          'file again)',
        );
      for (final f in alreadyOpen.take(25)) {
        final where = f.filePath == null ? '' : ' — `${f.filePath}`';
        buf.writeln('- ${f.title.isEmpty ? '(untitled)' : f.title}$where');
      }
      sections.add(buf.toString().trimRight());
    }

    final decided = renderEarlierDecisions(decisions);
    if (decided.isNotEmpty) {
      sections.add(decided);
    }

    if (findingReplies.isNotEmpty) {
      sections.add(findingReplies);
    }

    if (staticHeadlines.isNotEmpty) {
      final buf = StringBuffer()
        ..writeln(
          '## Already Filed by Static Rules (${staticHeadlines.length} — do '
          'not duplicate)',
        );
      for (final h in staticHeadlines.take(15)) {
        buf.writeln('- $h');
      }
      sections.add(buf.toString().trimRight());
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
      final buf = StringBuffer()
        ..writeln(
          '## CI Check Runs (${checkRuns.length} total: $passed passed, '
          '${failed.length} failed, $pending pending)',
        );
      for (final f in failed.take(8)) {
        buf.writeln('- FAILED: ${f.name}');
      }
      sections.add(buf.toString().trimRight());
    }

    if (axes.isNotEmpty) {
      final buf = StringBuffer()..writeln('## Deterministic Checks');
      for (final a in axes) {
        final note = a.note.trim().isEmpty ? '' : ': ${a.note.trim()}';
        buf.writeln(
          '- **${a.axis.name}**: ${a.verdict.name} '
          '(${a.findingsCount} signal(s))$note',
        );
      }
      sections.add(buf.toString().trimRight());
    }

    if (commits.isNotEmpty) {
      final buf = StringBuffer()..writeln('## PR Commits (${commits.length})');
      for (final c in commits.reversed.take(12)) {
        final shortSha = c.sha.length > 7 ? c.sha.substring(0, 7) : c.sha;
        final subject = c.message.split('\n').first.trim();
        buf.writeln('- `$shortSha` $subject');
      }
      sections.add(buf.toString().trimRight());
    }

    if (dismissedTitles.isNotEmpty) {
      final buf = StringBuffer()
        ..writeln(
          '## Workspace Suppressions (patterns the team dismissed before — do '
          'not re-flag; never applies to a critical or major finding)',
        );
      for (final t in dismissedTitles.take(12)) {
        buf.writeln('- $t');
      }
      sections.add(buf.toString().trimRight());
    }

    // Whole sections while they fit; the first that does not is cut at the
    // cap and the rest are named, so a reviewer knows what it was not given.
    final out = StringBuffer();
    for (var i = 0; i < sections.length; i++) {
      final section = sections[i];
      final sep = out.isEmpty ? '' : '\n\n';
      final room = _maxPackChars - out.length - sep.length;
      if (section.length <= room) {
        out
          ..write(sep)
          ..write(section);
        continue;
      }
      if (room > 400) {
        out
          ..write(sep)
          ..write(section.substring(0, room));
      }
      out.write('\n…(context pack cut here)');
      break;
    }
    return out.toString();
  }
}
