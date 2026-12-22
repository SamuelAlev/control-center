import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_thread_state.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_publisher_port.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/diff_anchor_index.dart';
import 'package:cc_domain/features/pr_review/domain/services/mention_matcher.dart'
    show neutralizeMentions;
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/compute_review_verdict_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/github_review_plan.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_walkthrough_summary.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/pr_review/review_finalizer.dart'
    show reviewNodeAuthor;
import 'package:pool/pool.dart';

/// Resolves the bot/automation forge client a review on [repoFullName] is
/// published on, from the workspace's own repo row: ITS forge picks the
/// adapter, and [actingUserId] is the person who asked, who bounds what the
/// bot may do (null → the workspace's accountable human). Never a person's
/// own sign-in. Null when the workspace links no forge repo by that name.
typedef ReviewForgeClientResolver =
    Future<ForgePrClient?> Function(
      String? actingUserId, {
      required String workspaceId,
      required String repoFullName,
    });

/// Submits a GitHub review through the workspace's GitHub lane itself, for
/// the lane that keeps the bot's token to itself (Control Center Connect
/// posts the review as the shared App's bot and hands no token out). The
/// lane makes mentions inert, so [body] and the
/// [comments] arrive as written.
///
/// Answers null when the lane hands the server a bot token: the review is
/// then submitted on the forge client. `unprocessable` is GitHub refusing
/// the whole review (422, typically an inline anchor outside the diff) with
/// nothing posted.
typedef ReviewLaneSubmitter =
    Future<({int? reviewId, bool unprocessable})?> Function({
      required String workspaceId,
      required String owner,
      required String repo,
      required int prNumber,
      required ForgeReviewVerdict verdict,
      required String body,
      required List<PendingReviewComment> comments,
      String? actingUserId,
    });

/// What the publisher asks the server before a published review acts on the
/// pull request (an approval or a request for changes) rather than only
/// commenting. Without one, every review is a comment.
abstract interface class ReviewVerdictPolicy {
  /// Whether the bot may approve pull request [prNumber]: never one an agent
  /// opened (the bot would be approving Control Center's own work), and never
  /// one whose facts cannot be confirmed.
  Future<bool> mayApprove({
    required String workspaceId,
    required ForgePrClient client,
    required int prNumber,
  });

  /// Withdraws the approval or request for changes the bot still holds on
  /// [prNumber], because the review now only comments. Answers false when a
  /// verdict stands that only the lane can withdraw, which it does as it
  /// posts the comment review: that review must then be sent.
  Future<bool> withdrawStanding({
    required String workspaceId,
    required ForgePrClient client,
    required int prNumber,
    String? actingUserId,
  });
}

/// Publishes a workspace's structured review findings to the repo's forge as
/// one pull-request review: inline line-anchored comments plus a verdict
/// summary, through [ForgePrClient.submitReview].
///
/// This is the user-gated publish step that `finalize_review` deliberately
/// defers. It reuses the same consensus rule and verdict computation, then
/// maps the findings into a [GitHubReviewPlan] via [BuildGitHubReviewUseCase]
/// (GitHub's vocabulary, which the port's verdicts mirror) and submits it.
/// On GitHub the review carries the verdict: a ship approves, a block on a
/// finding requests changes, anything else comments and withdraws the
/// verdict the bot still held ([ReviewVerdictPolicy]). A verdict is sent
/// only for the commit the review read, an approval never on an agent's own
/// pull request, and whatever cannot be sent goes out as a comment. Other
/// forges always get a comment. Each finding
/// is anchored to the part of its span the diff carries; one with no line in
/// the diff goes in the body. If the forge still rejects an anchor (422), the
/// spans are retried on one line each, and only then folded into the body.
class ReviewPublisherService implements ReviewPublisherPort {
  /// Creates a [ReviewPublisherService].
  ///
  /// [forgeClientFor] resolves the bot client to submit on, given who asked,
  /// the workspace and the review's repo. Resolved per publish rather than
  /// held: the bot is bounded by the person who pressed "publish" (or, for
  /// an agent's auto-publish, by the workspace's accountable human), and the
  /// repo decides which forge it is.
  ReviewPublisherService({
    required ReviewForgeClientResolver forgeClientFor,
    required this._messaging,
    required this._reviewSpaces,
    this._laneSubmit,
    this._verdicts,
    this._runSnapshots,
    this._axisResults,
    BuildGitHubReviewUseCase? buildReview,
    ComputeReviewVerdictUseCase? computeVerdict,
  }) : _clientFor = forgeClientFor,
       _buildReview = buildReview ?? const BuildGitHubReviewUseCase(),
       _computeVerdict = computeVerdict ?? const ComputeReviewVerdictUseCase();

  final ReviewForgeClientResolver _clientFor;
  final ReviewLaneSubmitter? _laneSubmit;
  final ReviewVerdictPolicy? _verdicts;
  final MessagingRepository _messaging;
  final ReviewSpaceRepository _reviewSpaces;
  final ReviewRunSnapshotRepository? _runSnapshots;
  final ReviewAxisResultRepository? _axisResults;
  final BuildGitHubReviewUseCase _buildReview;
  final ComputeReviewVerdictUseCase _computeVerdict;

  /// Publishes the review for [spaceId]. [workspaceId] is required and
  /// enforced: a space owned by another workspace is rejected loudly with a
  /// [WorkspaceMismatchException] rather than leaking across the boundary.
  ///
  /// The review is the AI's, so it goes out as the bot whoever asked:
  /// [actingUserId] bounds the bot. The class doc says when it approves or
  /// requests changes.
  ///
  /// Marks the association `completed` on a successful submit.
  @override
  Future<PublishReviewResult> publish({
    required String workspaceId,
    required String spaceId,
    required ReviewPublishSelection selection,
    String? actingUserId,
  }) async {
    final review = await _load(
      workspaceId: workspaceId,
      spaceId: spaceId,
      selection: selection,
      actingUserId: actingUserId,
    );
    final association = review.association;
    final client = review.client;
    final drafts = review.drafts;

    final latestSnapshot = _runSnapshots == null
        ? null
        : await _safe(
            () => _runSnapshots.latestForPr(
              workspaceId,
              association.prExternalId,
            ),
            null,
          );
    final priorComments = latestSnapshot?.publishedComments ?? const [];
    final existingComments = await _safe(
      () => client.listReviewComments(association.prNumber),
      const <PrCodeReviewComment>[],
    );
    final existingThreads = await _safe(
      () => client.listReviewThreadStates(association.prNumber),
      const <PrReviewThreadState>[],
    );
    final alreadyPublishedFingerprints = _publishedFingerprints(
      priorComments: priorComments,
      existingComments: existingComments,
    );

    final reviewedSha = review.reviewedSha;
    final built = _buildReview.execute(
      findings: drafts,
      verdict: review.verdict,
      walkthrough: review.walkthrough,
      nitpickMessageIds: _ids(review.summary?.metadata, 'nitpickMessageIds'),
      suppressedMessageIds: _ids(
        review.summary?.metadata,
        'suppressedMessageIds',
      ),
      alreadyPublishedFingerprints: alreadyPublishedFingerprints,
      anchors: await _anchorIndex(client, association.prNumber),
      movedFiles: await _filesMovedSince(
        client,
        association.prNumber,
        reviewedSha,
      ),
      reviewedSha: reviewedSha,
    );

    var plan = await _settleEvent(built, review, workspaceId: workspaceId);
    // A review that only comments leaves the bot's earlier approval or
    // request for changes standing, so that is withdrawn first.
    Future<bool> withdrawStanding() async {
      final policy = _verdicts;
      if (policy == null || client.forge != ForgeHost.github) {
        return true;
      }
      return _safe(
        () => policy.withdrawStanding(
          workspaceId: workspaceId,
          client: client,
          prNumber: association.prNumber,
          actingUserId: actingUserId,
        ),
        true,
      );
    }

    final laneWithdraws = !plan.carriesVerdict && !await withdrawStanding();

    // Nothing to add to what the pull request already carries: every finding
    // is on it from an earlier publish, so a second review would be the same
    // one again. The summary comment below still takes the new verdict. A
    // review that carries a verdict, or that the lane needs in order to
    // withdraw one, is sent all the same.
    final hasEarlierPublish =
        alreadyPublishedFingerprints.isNotEmpty ||
        association.summaryCommentId != null;
    final skipRedundantSubmit =
        !plan.carriesNewFindings &&
        hasEarlierPublish &&
        !plan.carriesVerdict &&
        !laneWithdraws;

    Future<({int? reviewId, bool usedFallback})> submit(
      GitHubReviewPlan sending,
    ) => _submit(
      sending,
      (p) => _send(
        p,
        client: client,
        prNumber: association.prNumber,
        workspaceId: workspaceId,
        actingUserId: actingUserId,
      ),
    );

    ({int? reviewId, bool usedFallback}) submitted;
    if (skipRedundantSubmit) {
      submitted = (reviewId: null, usedFallback: false);
    } else {
      try {
        submitted = await submit(plan);
      } on Exception catch (e) {
        // A verdict the forge or the lane will not take (the bot's own pull
        // request, a guard, a lane that cannot approve) is not a failed
        // publish: the findings go out as a comment.
        final refusedVerdict =
            plan.carriesVerdict &&
            (e is ValidationException ||
                (e is NetworkException && e.statusCode == 422));
        if (!refusedVerdict) {
          rethrow;
        }
        CcInfraLog.warning(
          'review publish: ${plan.event} was refused, sending a comment: $e',
        );
        plan = plan.asComment();
        await withdrawStanding();
        submitted = await submit(plan);
      }
    }

    // Only now, with the review on the pull request: resolving threads and
    // rewriting the summary before a submit that then fails would leave the
    // page saying things no review backs.
    final autoResolvedCount = await _autoResolveFixedThreads(
      client: client,
      prNumber: association.prNumber,
      // Every finding still open, whatever this publish selected: a thread is
      // closed because its finding is settled, never because this publish
      // happened to leave it out.
      currentFingerprints: {
        for (final d in review.openDrafts) _buildReview.fingerprintOf(d),
      },
      priorComments: priorComments,
      existingComments: existingComments,
      existingThreads: existingThreads,
    );
    await _upsertLivingSummary(
      client: client,
      association: association,
      workspaceId: workspaceId,
      verdict: review.verdict,
      walkthrough: review.walkthrough,
      editorialNote: review.summary?.content,
      autoResolvedCount: autoResolvedCount,
      findingCount: drafts.length,
    );

    if (!skipRedundantSubmit &&
        _runSnapshots != null &&
        latestSnapshot != null) {
      await _recordPublishedComments(
        client: client,
        workspaceId: workspaceId,
        prNumber: association.prNumber,
        snapshot: latestSnapshot,
        drafts: drafts,
        priorComments: priorComments,
      );
    }

    if (association.status != ReviewSpaceStatus.completed) {
      await _reviewSpaces.updateStatus(
        workspaceId,
        association.id,
        ReviewSpaceStatus.completed,
      );
    }

    return PublishReviewResult(
      reviewId: submitted.reviewId,
      event: plan.event,
      findingCount: drafts.length,
      inlineCount: submitted.usedFallback ? 0 : plan.inlineComments.length,
      usedFallback: submitted.usedFallback,
    );
  }

  /// Rewrites the pull request's one summary comment from the review as it
  /// stands now (verdict, counts, walkthrough) and posts nothing else: no
  /// review, no inline comment, no thread change.
  Future<void> refreshSummary({
    required String workspaceId,
    required String spaceId,
    String? actingUserId,
  }) async {
    final review = await _load(
      workspaceId: workspaceId,
      spaceId: spaceId,
      selection: ReviewPublishSelection.allOpen,
      actingUserId: actingUserId,
    );
    await _upsertLivingSummary(
      client: review.client,
      association: review.association,
      workspaceId: workspaceId,
      verdict: review.verdict,
      walkthrough: review.walkthrough,
      editorialNote: review.summary?.content,
      autoResolvedCount: 0,
      findingCount: review.drafts.length,
    );
  }

  /// The review of [spaceId] as it stands: the findings [selection] picks,
  /// every finding still open, and the verdict those picked findings earn.
  ///
  /// The verdict is computed here, from the findings being published, and
  /// only the checks come from the finalized summary. A verdict copied from
  /// finalize time would still count a finding dismissed since, and would
  /// count findings a narrower selection leaves out: a body saying "Block"
  /// over two minor comments.
  Future<_ReviewToPublish> _load({
    required String workspaceId,
    required String spaceId,
    required ReviewPublishSelection selection,
    required String? actingUserId,
  }) async {
    final association = await _reviewSpaces
        .watchBySpace(workspaceId, spaceId)
        .first;
    if (association == null) {
      throw ArgumentError('Channel $spaceId is not linked to a PR review.');
    }
    if (association.workspaceId != workspaceId) {
      throw WorkspaceMismatchException(
        'Review channel $spaceId belongs to a different workspace.',
      );
    }
    final client = await _clientFor(
      actingUserId,
      workspaceId: workspaceId,
      repoFullName: association.repoFullName,
    );
    if (client == null) {
      throw StateError(
        'No forge repo ${association.repoFullName} is linked to this '
        'workspace.',
      );
    }

    // Space-wide: findings are filed in each reviewer's own stream, so
    // publishing must gather from every conversation in the room or it posts a
    // subset of the review to the forge.
    final messages = await _messaging.getSpaceMessages(workspaceId, spaceId);
    final drafts = _selectFindings(messages, selection);
    final openDrafts = selection == ReviewPublishSelection.allOpen
        ? drafts
        : _selectFindings(messages, ReviewPublishSelection.allOpen);
    final summary = _latestSummary(messages);
    final checks =
        ReviewVerdict.fromMetadata(summary?.metadata)?.axisResults ??
        const <ReviewAxisResult>[];
    final fromFindings = _computeVerdict.execute(
      drafts.map((d) => d.payload).toList(),
    );
    final headSha = summary?.metadata?['summaryHeadSha'];
    final fromOpenFindings = selection == ReviewPublishSelection.allOpen
        ? fromFindings
        : _computeVerdict.execute(openDrafts.map((d) => d.payload).toList());
    return _ReviewToPublish(
      association: association,
      client: client,
      drafts: drafts,
      openDrafts: openDrafts,
      summary: summary,
      verdict: checks.isEmpty
          ? fromFindings
          : fromFindings.withAxisResults(checks),
      openVerdict: checks.isEmpty
          ? fromOpenFindings
          : fromOpenFindings.withAxisResults(checks),
      walkthrough: summary == null
          ? null
          : ReviewWalkthroughSummary.fromMetadata(summary.metadata),
      reviewedSha: headSha is String && headSha.isNotEmpty ? headSha : null,
    );
  }

  /// How many commits' file lists [_filesMovedSince] reads at once.
  static const int _commitFileReads = 4;

  /// The files whose content changed after [reviewedSha], the commit the
  /// review read. A finding in one of them names lines that may no longer
  /// hold the code it is about.
  ///
  /// Empty when the pull request is still at that commit, or when the review
  /// recorded none. When the commit is no longer on the pull request (a
  /// rebase, a force-push) or the forge cannot be asked, every changed file
  /// counts as moved: listing a finding without a line is a smaller mistake
  /// than pinning it, with a committable suggestion, to the wrong code.
  Future<Set<String>> _filesMovedSince(
    ForgePrClient client,
    int prNumber,
    String? reviewedSha,
  ) async {
    if (reviewedSha == null) {
      return const {};
    }
    try {
      final commits = await client.listCommits(prNumber);
      if (commits.isEmpty || commits.last.sha == reviewedSha) {
        return const {};
      }
      final at = commits.indexWhere((c) => c.sha == reviewedSha);
      if (at < 0) {
        return {
          for (final f in (await client.listFiles(prNumber)).files) f.filename,
        };
      }
      // One request per commit, a few at a time rather than one after
      // another: a force-pushed review round can be dozens of commits.
      final pool = Pool(_commitFileReads);
      final perCommit = await Future.wait([
        for (final commit in commits.skip(at + 1))
          pool.withResource(() => client.listCommitFiles(commit.sha)),
      ]);
      final moved = <String>{};
      for (final files in perCommit) {
        for (final f in files) {
          moved.add(f.filename);
          final previous = f.previousFilename;
          if (previous != null && previous.isNotEmpty) {
            moved.add(previous);
          }
        }
      }
      return moved;
    } on Object catch (e) {
      CcInfraLog.warning(
        'review publish: could not tell what changed since $reviewedSha '
        '(${client.owner}/${client.repo}#$prNumber): $e — listing findings '
        'without lines',
      );
      try {
        return {
          for (final f in (await client.listFiles(prNumber)).files) f.filename,
        };
      } on Object {
        return const {};
      }
    }
  }

  /// The space's most recent `review_summary` message, or null.
  Message? _latestSummary(List<Message> messages) {
    final summaries =
        messages
            .where((m) => m.messageType == MessageType.reviewSummary)
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return summaries.isEmpty ? null : summaries.first;
  }

  List<ReviewFindingDraft> _selectFindings(
    List<Message> messages,
    ReviewPublishSelection selection,
  ) {
    final drafts = <ReviewFindingDraft>[];
    for (final m in messages) {
      if (m.messageType != MessageType.reviewNode) {
        continue;
      }
      final payload = ReviewNodePayload.fromMetadata(m.metadata);
      if (payload == null || payload.isDuplicate) {
        continue;
      }
      if (payload.status == ReviewNodeStatus.dismissed ||
          payload.status == ReviewNodeStatus.resolved) {
        continue;
      }
      if (selection == ReviewPublishSelection.consensus) {
        // Author cannot self-confirm — mirror finalize_review's rule.
        final author = reviewNodeAuthor(m);
        final peers = payload.confirmedBy.where((id) => id != author).toList();
        if (peers.isEmpty) {
          continue;
        }
      }
      drafts.add(
        ReviewFindingDraft(
          payload: payload,
          content: m.content,
          messageId: m.id,
        ),
      );
    }
    return drafts;
  }

  /// The lines the PR's current diff touches, per changed file.
  ///
  /// Falls back to [DiffAnchorIndex.permissive] on any failure, deliberately:
  /// an empty index would treat every finding as out-of-diff and silently
  /// publish a review with no inline comments, turning one failed API call
  /// into a review that looks like it found nothing.
  Future<DiffAnchorIndex> _anchorIndex(
    ForgePrClient client,
    int prNumber,
  ) async {
    try {
      final files = (await client.listFiles(prNumber)).files;
      if (files.isEmpty) {
        return DiffAnchorIndex.permissive;
      }
      return DiffAnchorIndex.fromPatches({
        for (final f in files) f.filename: f.patch,
      });
    } on Object catch (e) {
      CcInfraLog.warning(
        'review publish: could not read the PR diff to verify anchors '
        '(${client.owner}/${client.repo}#$prNumber): $e — publishing every '
        'finding inline',
      );
      return DiffAnchorIndex.permissive;
    }
  }

  /// The finding ids the latest `review_summary` metadata lists under [key]:
  /// `nitpickMessageIds` (demoted by the review level) or
  /// `suppressedMessageIds` (matching an earlier dismissal). Empty when the
  /// summary records none.
  Set<String> _ids(Map<String, dynamic>? metadata, String key) {
    final raw = metadata?[key];
    return raw is List ? raw.whereType<String>().toSet() : const {};
  }

  static String _asWritten(String body) => body;

  /// [built] with the event this publish may send. A ship is read from
  /// every open finding, not only the ones this publish selected: a ship
  /// over a subset is not a ship. A verdict is sent only on GitHub, only when the
  /// pull request's head is still the commit the review read, and an
  /// approval only when the policy allows it; anything unsure is a comment.
  Future<GitHubReviewPlan> _settleEvent(
    GitHubReviewPlan built,
    _ReviewToPublish review, {
    required String workspaceId,
  }) async {
    final policy = _verdicts;
    final client = review.client;
    final prNumber = review.association.prNumber;
    // An approval needs every open finding to agree; a request for changes
    // needs the blocking finding to be among the ones this publish posts.
    final wanted = switch ((
      BuildGitHubReviewUseCase.eventFor(review.openVerdict),
      BuildGitHubReviewUseCase.eventFor(review.verdict),
    )) {
      ('APPROVE', _) => 'APPROVE',
      (_, 'REQUEST_CHANGES') => 'REQUEST_CHANGES',
      _ => 'COMMENT',
    };
    if (policy == null ||
        client.forge != ForgeHost.github ||
        wanted == 'COMMENT') {
      return built.asComment();
    }
    final reviewedSha = review.reviewedSha;
    final pr = await _safe(() => client.getPullRequest(prNumber), null);
    if (pr == null || reviewedSha == null || pr.headSha != reviewedSha) {
      return built.asComment();
    }
    if (wanted == 'APPROVE' &&
        !await _safe(
          () => policy.mayApprove(
            workspaceId: workspaceId,
            client: client,
            prNumber: prNumber,
          ),
          false,
        )) {
      return built.asComment();
    }
    return built.withEvent(wanted);
  }

  /// Sends [plan] as the bot and answers the forge's review id. On GitHub
  /// the workspace's lane is asked first ([ReviewLaneSubmitter]); when it
  /// does not submit reviews itself, the review goes out on [client], with
  /// its mentions made inert (the bot's words never page anyone).
  /// A review GitHub refuses as unprocessable throws a 422
  /// [NetworkException] either way.
  Future<int?> _send(
    GitHubReviewPlan plan, {
    required ForgePrClient client,
    required int prNumber,
    required String workspaceId,
    required String? actingUserId,
  }) async {
    final github = client.forge == ForgeHost.github;
    // Only GitHub is sent a verdict; see the class doc.
    final verdict = switch (plan.event) {
      'APPROVE' when github => ForgeReviewVerdict.approve,
      'REQUEST_CHANGES' when github => ForgeReviewVerdict.requestChanges,
      _ => ForgeReviewVerdict.comment,
    };
    List<PendingReviewComment> comments(String Function(String) body) => [
      for (final c in plan.inlineComments)
        PendingReviewComment(
          path: c.path,
          line: c.line,
          body: body(c.body),
          side: c.side,
          startLine: c.startLine,
          startSide: c.startSide,
        ),
    ];
    final viaLane = github
        ? await _laneSubmit?.call(
            workspaceId: workspaceId,
            owner: client.owner,
            repo: client.repo,
            prNumber: prNumber,
            verdict: verdict,
            body: plan.body,
            comments: comments(_asWritten),
            actingUserId: actingUserId,
          )
        : null;
    if (viaLane != null) {
      if (viaLane.unprocessable) {
        throw const NetworkException(
          'GitHub could not process this review.',
          statusCode: 422,
        );
      }
      return viaLane.reviewId;
    }
    return client.submitReview(
      prNumber: prNumber,
      verdict: verdict,
      body: neutralizeMentions(plan.body),
      comments: comments(neutralizeMentions),
    );
  }

  Future<({int? reviewId, bool usedFallback})> _submit(
    GitHubReviewPlan plan,
    Future<int?> Function(GitHubReviewPlan review) send,
  ) async {
    if (plan.inlineComments.isEmpty) {
      return (reviewId: await send(plan), usedFallback: false);
    }
    // A 422 is the forge refusing the whole review because of one anchor.
    // Give way a step at a time rather than throwing every comment's place
    // away at once: first each span on its last line, and only if that is
    // refused too, the findings folded into the body so none is dropped.
    // Anything else (auth, network, 5xx) is not ours to absorb.
    try {
      return (reviewId: await send(plan), usedFallback: false);
    } on NetworkException catch (e) {
      if (e.statusCode != 422) {
        rethrow;
      }
    }
    if (plan.inlineComments.any((c) => c.isMultiLine)) {
      try {
        return (
          reviewId: await send(plan.withSingleLineAnchors()),
          usedFallback: false,
        );
      } on NetworkException catch (e) {
        if (e.statusCode != 422) {
          rethrow;
        }
      }
    }
    return (reviewId: await send(plan.flattenedToBody()), usedFallback: true);
  }

  Future<T> _safe<T>(Future<T> Function() fn, T fallback) async {
    try {
      return await fn();
    } on Object {
      return fallback;
    }
  }

  /// Every finding fingerprint an earlier publish put on the pull request,
  /// whether its thread is still open or not. A thread a person resolved is
  /// a finding they have answered; posting it again on the same line is the
  /// bot arguing.
  Set<String> _publishedFingerprints({
    required List<PublishedReviewComment> priorComments,
    required List<PrCodeReviewComment> existingComments,
  }) => {
    for (final c in existingComments) ?parseReviewCommentFingerprint(c.body),
    for (final pc in priorComments) pc.fingerprint,
  };

  Future<int> _autoResolveFixedThreads({
    required ForgePrClient client,
    required int prNumber,
    required Set<String> currentFingerprints,
    required List<PublishedReviewComment> priorComments,
    required List<PrCodeReviewComment> existingComments,
    required List<PrReviewThreadState> existingThreads,
  }) async {
    if (!client.capabilities.commentThreadResolution) {
      return 0;
    }
    final threadByCommentId = <int, PrReviewThreadState>{
      for (final t in existingThreads)
        for (final cid in t.commentIds) cid: t,
    };
    final candidateThreads = <String>{};
    for (final c in existingComments) {
      final fp = parseReviewCommentFingerprint(c.body);
      if (fp == null || currentFingerprints.contains(fp)) {
        continue;
      }
      final thread = threadByCommentId[c.id];
      final tid = c.threadId ?? thread?.id;
      final resolved = c.isResolved || (thread?.isResolved ?? false);
      if (tid != null && tid.isNotEmpty && !resolved) {
        candidateThreads.add(tid);
      }
    }
    for (final pc in priorComments) {
      if (currentFingerprints.contains(pc.fingerprint)) {
        continue;
      }
      final cid = pc.commentId;
      final thread = cid == null ? null : threadByCommentId[cid];
      final tid = pc.threadId ?? thread?.id;
      if (tid != null && tid.isNotEmpty && !(thread?.isResolved ?? false)) {
        candidateThreads.add(tid);
      }
    }
    var resolvedCount = 0;
    for (final tid in candidateThreads) {
      try {
        await client.setReviewThreadResolved(
          prNumber: prNumber,
          threadId: tid,
          resolved: true,
        );
        resolvedCount++;
      } on Object catch (e) {
        CcInfraLog.warning('review publish: failed to resolve thread $tid: $e');
      }
    }
    return resolvedCount;
  }

  Future<void> _upsertLivingSummary({
    required ForgePrClient client,
    required ReviewSpaceAssociation association,
    required String workspaceId,
    required ReviewVerdict verdict,
    required ReviewWalkthroughSummary? walkthrough,
    required String? editorialNote,
    required int autoResolvedCount,
    required int findingCount,
  }) async {
    try {
      final axes = _axisResults == null
          ? const <ReviewAxisResult>[]
          : await _safe(
              () => _axisResults.forPr(workspaceId, association.prExternalId),
              const <ReviewAxisResult>[],
            );
      // The walkthrough is a model's prose: an `@name` in it must page nobody.
      final body = neutralizeMentions(
        _buildReview.buildLivingSummaryBody(
          verdict: verdict,
          walkthrough: walkthrough,
          editorialNote: editorialNote,
          axes: axes,
          resolvedSinceLastCount: autoResolvedCount,
          findingCount: findingCount,
        ),
      );
      var existingId = association.summaryCommentId;
      if (existingId == null) {
        final comments = await _safe(
          () => client.listIssueComments(association.prNumber),
          const <IssueComment>[],
        );
        for (final c in comments) {
          if (c.body.contains(kReviewSummaryCommentMarker)) {
            existingId = c.id;
            break;
          }
        }
      }
      if (existingId != null) {
        await client.updateIssueComment(
          prNumber: association.prNumber,
          commentId: '$existingId',
          body: body,
        );
        if (association.summaryCommentId != existingId) {
          await _reviewSpaces.updateSummaryCommentId(
            workspaceId,
            association.id,
            existingId,
          );
        }
        return;
      }
      await client.postIssueComment(prNumber: association.prNumber, body: body);
      final after = await _safe(
        () => client.listIssueComments(association.prNumber),
        const <IssueComment>[],
      );
      for (final c in after.reversed) {
        if (c.body.contains(kReviewSummaryCommentMarker)) {
          await _reviewSpaces.updateSummaryCommentId(
            workspaceId,
            association.id,
            c.id,
          );
          break;
        }
      }
    } on Object catch (e) {
      CcInfraLog.warning('review publish: living summary skipped ($e)');
    }
  }

  Future<void> _recordPublishedComments({
    required ForgePrClient client,
    required String workspaceId,
    required int prNumber,
    required ReviewRunSnapshot snapshot,
    required List<ReviewFindingDraft> drafts,
    required List<PublishedReviewComment> priorComments,
  }) async {
    try {
      final existingComments = await _safe(
        () => client.listReviewComments(prNumber),
        const <PrCodeReviewComment>[],
      );
      final existingThreads = await _safe(
        () => client.listReviewThreadStates(prNumber),
        const <PrReviewThreadState>[],
      );
      final threadByCommentId = <int, PrReviewThreadState>{
        for (final t in existingThreads)
          for (final cid in t.commentIds) cid: t,
      };
      final byFp = <String, PublishedReviewComment>{
        for (final pc in priorComments) pc.fingerprint: pc,
      };
      final draftByFp = {
        for (final d in drafts) _buildReview.fingerprintOf(d): d,
      };
      for (final c in existingComments) {
        final fp = parseReviewCommentFingerprint(c.body);
        if (fp == null) {
          continue;
        }
        final draft = draftByFp[fp];
        byFp[fp] = PublishedReviewComment(
          fingerprint: fp,
          commentId: c.id,
          threadId: c.threadId ?? threadByCommentId[c.id]?.id,
          filePath: c.path,
          lineNumber: c.line ?? c.originalLine,
          messageId: draft?.messageId ?? byFp[fp]?.messageId,
        );
      }
      for (final entry in draftByFp.entries) {
        byFp.putIfAbsent(
          entry.key,
          () => PublishedReviewComment(
            fingerprint: entry.key,
            filePath: entry.value.payload.anchor.filePath,
            lineNumber: entry.value.payload.anchor.lineNumber,
            messageId: entry.value.messageId,
          ),
        );
      }
      await _runSnapshots!.updatePublishedComments(
        workspaceId,
        snapshot.id,
        byFp.values.toList(growable: false),
      );
    } on Object catch (e) {
      CcInfraLog.warning(
        'review publish: recording published comments failed: $e',
      );
    }
  }
}

/// What one publish works from. See [ReviewPublisherService._load].
class _ReviewToPublish {
  const _ReviewToPublish({
    required this.association,
    required this.client,
    required this.drafts,
    required this.openDrafts,
    required this.summary,
    required this.verdict,
    required this.openVerdict,
    required this.walkthrough,
    required this.reviewedSha,
  });

  final ReviewSpaceAssociation association;
  final ForgePrClient client;

  /// The findings this publish posts.
  final List<ReviewFindingDraft> drafts;

  /// Every finding still open, selected or not.
  final List<ReviewFindingDraft> openDrafts;

  /// The latest finalized summary, when the review has one.
  final Message? summary;
  final ReviewVerdict verdict;

  /// The verdict over every open finding: what decides the review event.
  final ReviewVerdict openVerdict;
  final ReviewWalkthroughSummary? walkthrough;

  /// The commit the review read, when it recorded one.
  final String? reviewedSha;
}
