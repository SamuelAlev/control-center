import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/reaction_group.dart';

/// Issue comment.
class IssueComment {
  /// IssueComment.
  const IssueComment({
    required this.id,
    required this.body,
    required this.user,
    required this.createdAt,
    this.reactions = const [],
    this.bodyHtml,
    this.hiddenReason,
  });

  /// Identifier.
  final int id;

  /// Body.
  final String body;

  /// The forge's own HTML rendering of [body], kept only when it carries
  /// pre-signed attachment URLs: a private repository's `user-attachments`
  /// image is fetchable through no other form. Null otherwise.
  final String? bodyHtml;

  /// User who created the comment.
  final PrUser? user;

  /// Timestamp.
  final DateTime? createdAt;

  /// Reactions on the comment.
  final List<ReactionGroup> reactions;

  /// Why the comment is hidden on the forge, or null while it is shown. A
  /// hidden comment folds to one line the reader can open.
  final PrCommentHiddenReason? hiddenReason;

  /// Returns a copy with the enrichment-owned fields replaced.
  ///
  /// Enrichment rewrites these after the fact: a forge returns reaction counts
  /// and a second call resolves who reacted, and whether the comment is hidden
  /// comes from another call again. [hiddenReason] can only be set here, never
  /// cleared.
  IssueComment copyWith({
    List<ReactionGroup>? reactions,
    PrCommentHiddenReason? hiddenReason,
  }) => IssueComment(
    id: id,
    body: body,
    user: user,
    createdAt: createdAt,
    reactions: reactions ?? this.reactions,
    bodyHtml: bodyHtml,
    hiddenReason: hiddenReason ?? this.hiddenReason,
  );

  /// Equality comparison.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IssueComment &&
          runtimeType == other.runtimeType &&
          id == other.id;

  /// Hash code.
  @override
  int get hashCode => id.hashCode;
}
