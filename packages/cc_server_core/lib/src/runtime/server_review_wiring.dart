part of '../cc_server_runtime.dart';

/// The `fetchPrPreview` / `fetchCommitPreview` closures behind PR and commit
/// link previews.
///
/// Read only with the caller's own GitHub sign-in: a preview is a person
/// reading a link, and a repository they cannot see must not render a title
/// fetched with somebody else's access. Not signed in, or no caller, is no
/// preview. A failed read is no preview, never an error.
({PrPreviewFetcher pr, CommitPreviewFetcher commit}) _linkPreviewFetchers({
  required GitHubApiClient Function(String userId, {String? workspaceId})
  forActor,
}) {
  GitHubApiClient? clientFor(String actingUserId, String? workspaceId) =>
      actingUserId.isEmpty
      ? null
      : forActor(actingUserId, workspaceId: workspaceId);

  return (
    pr: (owner, repo, number, {required actingUserId, workspaceId}) async {
      final client = clientFor(actingUserId, workspaceId);
      if (client == null) {
        return null;
      }
      try {
        final pr = await client.pr.getPullRequest(owner, repo, number);
        if (pr == null) {
          return null;
        }
        return {
          'title': pr.title,
          'state': pr.state,
          'is_draft': pr.isDraft,
          'is_merged': pr.mergedAt != null,
          'html_url': pr.htmlUrl,
        };
      } catch (_) {
        return null;
      }
    },
    commit: (owner, repo, sha, {required actingUserId, workspaceId}) async {
      final client = clientFor(actingUserId, workspaceId);
      if (client == null) {
        return null;
      }
      try {
        final commit = await client.pr.getCommit(owner, repo, sha);
        if (commit == null) {
          return null;
        }
        return {'title': commit.title, 'short_sha': commit.shortSha};
      } catch (_) {
        return null;
      }
    },
  );
}

/// The `reviewHubStats` closure: a workspace's aggregated review-effectiveness
/// counters (findings made vs. actually addressed).
Future<Map<String, dynamic>> Function({required String workspaceId})
_reviewHubStats(DaoReviewRunSnapshotRepository snapshots) =>
    ({required String workspaceId}) async {
      final stats = await snapshots.statsForWorkspace(workspaceId);
      return {
        'findings_total': stats.findingsTotal,
        'resolved': stats.resolved,
        'dismissed': stats.dismissed,
        'still_open': stats.stillOpen,
        'addressed': stats.addressed,
        // The two that actually say whether the review is worth running.
        // `action_rate` counts only findings a human FIXED — a dismissal is a
        // rejection, and folding it into "addressed" is how a reviewer
        // congratulates itself for being ignored. `dismissal_rate` is the
        // noise signal to tune against.
        'action_rate': stats.actionRate,
        'dismissal_rate': stats.dismissalRate,
      };
    };

/// The `publishReview` closure behind the client's "Publish to GitHub" button.
///
/// The review is the AI's, so it goes out as the bot, bounded by the person
/// who pressed the button and attributed to them; it never approves.
Future<Map<String, dynamic>> Function({
  required String workspaceId,
  required String spaceId,
  required String selection,
  required String userId,
})
_publishReviewAsCaller(ReviewPublisherService publisher) =>
    ({
      required String workspaceId,
      required String spaceId,
      required String selection,
      required String userId,
    }) async {
      final result = await publisher.publish(
        workspaceId: workspaceId,
        spaceId: spaceId,
        selection: selection == 'all_open'
            ? ReviewPublishSelection.allOpen
            : ReviewPublishSelection.consensus,
        actingUserId: userId,
      );
      return {
        'review_id': result.reviewId,
        'event': result.event,
        'finding_count': result.findingCount,
        'inline_count': result.inlineCount,
        'used_body_fallback': result.usedFallback,
        'status': 'published',
      };
    };

/// What a [GitHubScopeRefused] from a Connect review proxy is to the caller
/// of an op: a sign-in to renew, or a network failure whose `code` the
/// clients localize.
Exception _githubRefusalFailure(GitHubScopeRefused e) => switch (e.code) {
  GitHubRefusal.needsSignIn || GitHubRefusal.ssoRequired =>
    NeedsSignInException(ForgeHost.github.wire, e.message),
  GitHubRefusal.repoReplaced => NetworkException(
    e.message,
    statusCode: 409,
    responseBody: jsonEncode({
      ForgeCredentialUnavailable.repoReplacedKey: ForgeHost.github.wire,
    }),
    code: kRepoReplacedCode,
  ),
  GitHubRefusal.suspended => NetworkException(
    e.message,
    statusCode: 403,
    code: kGitHubInstallationSuspendedCode,
  ),
  GitHubRefusal.rateLimited => NetworkException(
    e.message,
    statusCode: 429,
    code: 'rate_limited',
  ),
  GitHubRefusal.providerUnavailable => NetworkException(
    e.message,
    statusCode: 503,
    code: 'provider_unavailable',
  ),
  _ => NetworkException(e.message, statusCode: 403, code: 'auth_error'),
};

/// The [ReviewLaneSubmitter] of a workspace on Control Center Connect: the
/// review goes to Connect's `/v1/github/review`, which posts it as the
/// shared App's bot. Null (the caller submits on its own bot client) on every
/// other lane.
///
/// What Connect would refuse is not sent: comment bodies and the summary are
/// cut to Connect's limits, and a review with more inline comments or more
/// bytes than one request carries, or with an anchor Connect would not read,
/// answers `unprocessable`, so the publisher folds the findings into the
/// summary instead.
ReviewLaneSubmitter _connectReviewSubmitter(GitHubClients github) =>
    ({
      required String workspaceId,
      required String owner,
      required String repo,
      required int prNumber,
      required ForgeReviewVerdict verdict,
      required String body,
      required List<PendingReviewComment> comments,
      String? actingUserId,
    }) async {
      if (await github.laneFor(workspaceId) != GitHubLane.connect) {
        return null;
      }
      final event = switch (verdict) {
        ForgeReviewVerdict.comment => GitHubReviewEvent.comment,
        ForgeReviewVerdict.requestChanges => GitHubReviewEvent.requestChanges,
        ForgeReviewVerdict.approve => throw const ValidationException(
          'Only a person can approve a pull request; Control Center '
          'automation never does.',
        ),
      };
      final inputs = [
        for (final c in comments)
          GitHubReviewCommentInput(
            path: c.path,
            line: c.line,
            side: c.side,
            startLine: c.isMultiLine && c.startLine! < c.line
                ? c.startLine
                : null,
            startSide: c.isMultiLine && c.startLine! < c.line
                ? c.startSide ?? c.side
                : null,
            body: _cutTo(c.body, connectMaxReviewCommentBodyLength),
          ),
      ];
      final summary = _cutTo(body, connectMaxReviewBodyLength);
      // Half the cap: JSON escaping and the envelope take their share.
      final bytes = inputs.fold<int>(
        utf8.encode(summary).length,
        (sum, c) => sum + utf8.encode(c.body).length + c.path.length + 96,
      );
      if (inputs.length > connectMaxReviewCommentsPerReview ||
          bytes > connectMaxReviewRequestBytes ~/ 2 ||
          !inputs.every(_isSendable)) {
        return (reviewId: null, unprocessable: true);
      }
      try {
        final response = await github.submitReviewViaConnect(
          workspaceId: workspaceId,
          owner: owner,
          repo: repo,
          prNumber: prNumber,
          event: event,
          body: summary,
          comments: inputs,
          actingUserId: actingUserId,
        );
        return response == null
            ? null
            : (
                reviewId: response.reviewId,
                unprocessable:
                    response.status == GitHubReviewStatus.unprocessable,
              );
      } on GitHubScopeRefused catch (e) {
        throw _githubRefusalFailure(e);
      }
    };

/// Whether Connect would read [comment]: an anchor it would refuse (a path
/// that is not repository-relative, an empty body) must not cost the review.
bool _isSendable(GitHubReviewCommentInput comment) {
  try {
    GitHubReviewCommentInput.fromJson(comment.toJson());
    return true;
  } on FormatException {
    return false;
  }
}

/// [text], or its first [max] characters ending in an ellipsis.
String _cutTo(String text, int max) =>
    text.length <= max ? text : '${text.substring(0, max - 1)}…';
