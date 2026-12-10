import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_infra/cc_infra.dart'
    show GitHubApiClient, GitHubReviewState, ReviewVerdictPolicy;
import 'package:cc_server_core/src/pr_review/agent_pr_requesters.dart';

/// The server's [ReviewVerdictPolicy]: when the review bot may approve, and
/// how the approval or request for changes it still holds is withdrawn once
/// a review only comments.
///
/// Only the bot's own reviews are ever dismissed (matched by its login); a person's
/// review, or another App's, is never touched.
final class BotReviewVerdicts implements ReviewVerdictPolicy {
  /// Creates the policy.
  BotReviewVerdicts({
    required this._requesters,
    required this._repoFor,
    required this._botLogin,
    required this._laneWithdraws,
    required this._apiFor,
  });

  final AgentPrRequesters _requesters;

  /// The linked GitHub repository `owner/name` of a workspace, or null.
  final Future<Repo?> Function(String workspaceId, String owner, String name)
  _repoFor;

  /// The login the workspace's bot reviews as (`slug[bot]`); empty when it
  /// has none.
  final Future<String> Function(String workspaceId) _botLogin;

  /// Whether the workspace's lane keeps the bot's token to itself and
  /// withdraws a standing verdict as it posts a comment review (Connect).
  final Future<bool> Function(String workspaceId) _laneWithdraws;

  /// The bot's one-repository client, bounded by `actingUserId`.
  final GitHubApiClient Function(
    String workspaceId,
    String owner,
    String repo, {
    String? actingUserId,
  })
  _apiFor;

  /// What GitHub shows beside a withdrawn verdict.
  static const String withdrawnMessage =
      'Superseded by a newer Control Center review.';

  @override
  Future<bool> mayApprove({
    required String workspaceId,
    required ForgePrClient client,
    required int prNumber,
  }) async {
    final repo = await _repoFor(workspaceId, client.owner, client.repo);
    return repo != null &&
        await _requesters.botMayApprove(repo, prNumber, client: client);
  }

  @override
  Future<bool> withdrawStanding({
    required String workspaceId,
    required ForgePrClient client,
    required int prNumber,
    String? actingUserId,
  }) async {
    final botLogin = (await _botLogin(workspaceId)).toLowerCase();
    if (botLogin.isEmpty) {
      return true;
    }
    final api = _apiFor(
      workspaceId,
      client.owner,
      client.repo,
      actingUserId: actingUserId,
    );
    final reviews = await api.pr.listPullRequestReviews(
      client.owner,
      client.repo,
      prNumber,
    );
    final standing = [
      for (final r in reviews)
        if (r.user?.login.toLowerCase() == botLogin &&
            (r.state == GitHubReviewState.approved ||
                r.state == GitHubReviewState.changesRequested))
          r.id,
    ];
    if (standing.isEmpty) {
      return true;
    }
    // The lane holds the token: it dismisses them as it posts the review.
    if (await _laneWithdraws(workspaceId)) {
      return false;
    }
    for (final id in standing) {
      await api.pr.dismissPullRequestReview(
        client.owner,
        client.repo,
        prNumber: prNumber,
        reviewId: id,
        message: withdrawnMessage,
      );
    }
    return true;
  }
}
