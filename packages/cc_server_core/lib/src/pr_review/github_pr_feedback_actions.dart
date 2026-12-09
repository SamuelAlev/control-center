import 'package:cc_domain/core/domain/entities/memory_fact.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_role.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/usecases/resolve_or_create_domain_use_case.dart';
import 'package:cc_domain/features/memory/domain/value_objects/memory_domain_scope.dart';
import 'package:cc_domain/features/memory/domain/value_objects/system_memory_domains.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_fingerprint.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_server_core/src/pr_review/github_pr_conversation_bridge.dart';
import 'package:uuid/uuid.dart';

/// Closed-loop handlers behind GitHub bot commands (`remember`, `ignore`,
/// `resolve`, `summary`) and negative (`👎`) reaction learning.
class GitHubPrFeedbackActions {
  /// Creates a [GitHubPrFeedbackActions].
  GitHubPrFeedbackActions({
    required this.reviewSpaces,
    required this.messaging,
    required this.runSnapshots,
    required this.findingStatus,
    required this.memoryFacts,
    required this.resolveDomain,
    required this.publisher,
    required this.githubPrClientFor,
    required this.isWritingMember,
  });

  /// PR-space associations.
  final ReviewSpaceRepository reviewSpaces;

  /// Space message store (used to locate open `review_node` rows).
  final MessagingRepository messaging;

  /// Prior finalized review passes (for comment-id -> fingerprint resolution).
  final ReviewRunSnapshotRepository runSnapshots;

  /// Canonical status transition service (dismiss / resolve + suppressions).
  final ReviewFindingStatusPort findingStatus;

  /// Memory facts persistence (`review-guidelines` rules).
  final MemoryFactRepository memoryFacts;

  /// Domain resolver/creator for system domains.
  final ResolveOrCreateDomainUseCase resolveDomain;

  /// Publisher used to refresh the living PR summary comment.
  final ReviewPublisherService publisher;

  /// Scoped GitHub PR REST client factory for thread/comment inspection.
  final GitHubPrClient Function(
    String workspaceId,
    String owner, {
    String? actingUserId,
  })
  githubPrClientFor;

  /// Whether the GitHub account [accountId] is signed in as a member of
  /// [workspaceId] who may write. A reaction is the one piece of feedback
  /// anyone who can see the pull request can leave, so it only counts from
  /// someone whose dismissal in the app would count.
  final Future<bool> Function(String workspaceId, int accountId)
  isWritingMember;

  static const _fingerprinter = FindingFingerprinter();

  /// Persists a repo-scoped standing review rule (`@usectrl remember <rule>`).
  Future<String> rememberRule({
    required String workspaceId,
    required String owner,
    required String repo,
    required String rule,
    required String userId,
  }) async {
    final trimmed = rule.trim();
    String? pathGlob;
    var instruction = trimmed;
    final globMatch = RegExp(r'^`?([A-Za-z0-9_.*{}/,-]+)`?\s*[:\-]\s*(.+)$')
        .firstMatch(trimmed);
    if (globMatch != null && globMatch.group(1)!.contains('/')) {
      pathGlob = globMatch.group(1)!.trim();
      instruction = globMatch.group(2)!.trim();
    }

    final domainScope = MemoryDomainScope(
      name: SystemMemoryDomains.reviewGuidelines,
      repoSlug: slugifyRepoScope('$owner/$repo'),
    );
    final domain = await resolveDomain.execute(
      workspaceId: workspaceId,
      domainInput: domainScope.slug,
      domainLabel: 'Review guidelines ($owner/$repo)',
      domainDescription:
          'Standing review rules remembered from GitHub PR feedback.',
      authorRole: AgentRole.reviewer,
    );
    final now = DateTime.now().toUtc();
    await memoryFacts.upsert(
      MemoryFact(
        id: const Uuid().v4(),
        workspaceId: workspaceId,
        domain: domain.name,
        topic: pathGlob ?? '',
        content: instruction,
        confidence: 0.95,
        authoredByAgentId: userId,
        authoredByRole: AgentRole.reviewer,
        createdAt: now,
        updatedAt: now,
      ),
    );
    final scopeLabel = pathGlob == null ? '$owner/$repo' : '$owner/$repo ($pathGlob)';
    return 'Saved review rule for `$scopeLabel`: "$instruction".';
  }

  /// Dismisses/suppresses the finding anchored by [comment].
  Future<String> ignoreFinding({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    required InboundGitHubPrComment comment,
    required String reason,
    required String userId,
  }) async {
    final assoc = await _associationForPr(workspaceId, '$owner/$repo', prNumber);
    if (assoc == null) {
      return 'No Control Center review is linked to this PR yet.';
    }
    final node = await _matchNodeForComment(
      workspaceId: workspaceId,
      assoc: assoc,
      owner: owner,
      repo: repo,
      prNumber: prNumber,
      commentId: comment.id,
      commentBody: comment.body,
      userId: userId,
    );
    if (node == null) {
      return 'Could not match a review finding on this thread; tag `@usectrl remember ...` at the PR top level to add a standing rule.';
    }
    await findingStatus.setStatus(
      workspaceId: workspaceId,
      spaceId: assoc.spaceId,
      nodeMessageId: node.id,
      status: ReviewNodeStatus.dismissed,
      actorLabel: userId,
      automated: false,
      reason: reason,
    );
    return 'Dismissed finding and recorded suppression for future reviews.';
  }

  /// Marks the finding resolved and updates its review node.
  Future<String> resolveThread({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    required InboundGitHubPrComment comment,
    required String userId,
  }) async {
    final assoc = await _associationForPr(workspaceId, '$owner/$repo', prNumber);
    if (assoc == null) {
      return 'No Control Center review is linked to this PR yet.';
    }
    final node = await _matchNodeForComment(
      workspaceId: workspaceId,
      assoc: assoc,
      owner: owner,
      repo: repo,
      prNumber: prNumber,
      commentId: comment.id,
      commentBody: comment.body,
      userId: userId,
    );
    if (node == null) {
      return 'Marked noted — no open matching finding remained in the review space.';
    }
    await findingStatus.setStatus(
      workspaceId: workspaceId,
      spaceId: assoc.spaceId,
      nodeMessageId: node.id,
      status: ReviewNodeStatus.resolved,
      actorLabel: userId,
      automated: false,
      reason: 'Resolved via GitHub mention',
    );
    return 'Marked finding resolved in Control Center.';
  }

  /// Refreshes the living GitHub summary comment for the PR.
  Future<String> refreshSummary({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    required String userId,
  }) async {
    final assoc = await _associationForPr(workspaceId, '$owner/$repo', prNumber);
    if (assoc == null) {
      return 'No Control Center review is linked to this PR yet.';
    }
    await publisher.refreshSummary(
      workspaceId: workspaceId,
      spaceId: assoc.spaceId,
      actingUserId: userId,
    );
    return 'Updated the review summary comment for this pull request.';
  }

  /// Handles a `👎` (`-1`) reaction left on a bot review comment.
  Future<void> handleThumbsDown({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    required int commentId,
    required String commentBody,
    required String reactorLogin,
    required int reactorId,
  }) async {
    // Dismissing a finding teaches every later review of the workspace to
    // stay quiet about its like. On a public repository anyone can react.
    if (!await isWritingMember(workspaceId, reactorId)) {
      return;
    }
    final assoc = await _associationForPr(workspaceId, '$owner/$repo', prNumber);
    if (assoc == null) {
      return;
    }
    final node = await _matchNodeByFingerprintOrCommentId(
      workspaceId: workspaceId,
      assoc: assoc,
      commentId: commentId,
      commentBody: commentBody,
    );
    if (node == null) {
      return;
    }
    final payload = ReviewNodePayload.fromMetadata(node.metadata);
    if (payload?.status == ReviewNodeStatus.dismissed) {
      return;
    }
    final who = reactorLogin.isNotEmpty ? '@$reactorLogin' : 'github:$reactorId';
    await findingStatus.setStatus(
      workspaceId: workspaceId,
      spaceId: assoc.spaceId,
      nodeMessageId: node.id,
      status: ReviewNodeStatus.dismissed,
      actorLabel: who,
      automated: false,
      reason: 'Dismissed via GitHub 👎 reaction by $who',
    );
  }

  Future<ReviewSpaceAssociation?> _associationForPr(
    String workspaceId,
    String repoFullName,
    int prNumber,
  ) async {
    final targetRepo = repoFullName.toLowerCase();
    final all = await reviewSpaces.watchByWorkspace(workspaceId).first;
    for (final a in all) {
      if (a.prNumber == prNumber && a.repoFullName.toLowerCase() == targetRepo) {
        return a;
      }
    }
    return null;
  }

  Future<Message?> _matchNodeForComment({
    required String workspaceId,
    required ReviewSpaceAssociation assoc,
    required String owner,
    required String repo,
    required int prNumber,
    required int commentId,
    required String commentBody,
    required String userId,
  }) async {
    final direct = await _matchNodeByFingerprintOrCommentId(
      workspaceId: workspaceId,
      assoc: assoc,
      commentId: commentId,
      commentBody: commentBody,
    );
    if (direct != null) {
      return direct;
    }
    // Reply inside a thread: walk PR review comments to find the root comment
    // carrying `<!-- cc-review: ... fingerprint=... -->`.
    try {
      final prComments = await githubPrClientFor(
        workspaceId,
        owner,
        actingUserId: userId,
      ).listPullRequestReviewComments(owner, repo, prNumber);
      final byId = {for (final c in prComments) c.id: c};
      var cur = byId[commentId];
      final visited = <int>{};
      while (cur != null && visited.add(cur.id)) {
        final found = await _matchNodeByFingerprintOrCommentId(
          workspaceId: workspaceId,
          assoc: assoc,
          commentId: cur.id,
          commentBody: cur.body,
        );
        if (found != null) {
          return found;
        }
        cur = cur.inReplyToId == null ? null : byId[cur.inReplyToId!];
      }
    } on Object {
      // Best-effort lookup only.
    }
    return null;
  }

  Future<Message?> _matchNodeByFingerprintOrCommentId({
    required String workspaceId,
    required ReviewSpaceAssociation assoc,
    required int commentId,
    required String commentBody,
  }) async {
    var targetFp = parseReviewCommentFingerprint(commentBody);
    final latest = await runSnapshots.latestForPr(workspaceId, assoc.prExternalId);
    if (targetFp == null && latest != null) {
      for (final pc in latest.publishedComments) {
        if (pc.commentId == commentId) {
          targetFp = pc.fingerprint;
          break;
        }
      }
    }
    if (targetFp == null) {
      return null;
    }
    final messages = await messaging.getSpaceMessages(workspaceId, assoc.spaceId);
    // A finding filed again in a later pass shares its fingerprint with the
    // settled one before it. The comment is about the one still standing.
    Message? settled;
    for (final m in messages) {
      if (m.messageType != MessageType.reviewNode) {
        continue;
      }
      final payload = ReviewNodePayload.fromMetadata(m.metadata);
      if (payload == null || payload.isDuplicate) {
        continue;
      }
      final headline = m.content.trim().split('\n').first;
      final fp = _fingerprinter.fingerprintOf(
        filePath: payload.anchor.filePath,
        kind: payload.kind,
        title: headline,
        ruleId: payload.ruleId ?? '',
      );
      if (fp != targetFp) {
        continue;
      }
      if (payload.status == ReviewNodeStatus.open ||
          payload.status == ReviewNodeStatus.consensusReady) {
        return m;
      }
      settled ??= m;
    }
    return settled;
  }
}
