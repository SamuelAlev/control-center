import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_thread_replies.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What people (and the review bot) answered on the pull request to each
/// finding the review published there, keyed by the finding's fingerprint
/// (`findingNodeFingerprint`), oldest reply first.
///
/// Read from the hunk-less comment index the pull request page already keeps
/// fresh, so a reply shows on its finding as soon as the page has it. Empty
/// while the comments load, and for a review that was never published.
final reviewFindingRepliesProvider = Provider.autoDispose
    .family<Map<String, List<PrCodeReviewComment>>, PrRef>((ref, pr) {
      final comments =
          ref.watch(prReviewCommentIndexProvider(pr)).value ??
          const <PrCodeReviewComment>[];
      if (comments.isEmpty) {
        return const {};
      }
      return groupFindingThreadReplies<PrCodeReviewComment>(
        comments,
        idOf: (c) => c.id,
        bodyOf: (c) => c.body,
        parentOf: (c) => c.inReplyToId,
        createdAtOf: (c) => c.createdAt,
      );
    });
