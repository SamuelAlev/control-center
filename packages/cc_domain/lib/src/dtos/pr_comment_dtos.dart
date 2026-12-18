part of 'dtos.dart';

// ---- Pull request reviews and comments ----

/// PrReviewSubmission wire DTO — a submitted review verdict (`state` as `.name`)
/// with its author and body.
class PrReviewSubmissionDto {
  PrReviewSubmissionDto({
    required this.state,
    this.author,
    this.body = '',
    this.id = 0,
    this.submittedAt,
    this.reactions = const [],
    this.bodyHtml,
    this.hiddenReason,
  });

  factory PrReviewSubmissionDto.fromJson(Map<String, dynamic> json) =>
      PrReviewSubmissionDto(
        state: json['state'] as String? ?? 'commented',
        author: json['author'] is Map
            ? PrUserDto.fromJson(
                (json['author'] as Map).cast<String, dynamic>(),
              )
            : null,
        body: json['body'] as String? ?? '',
        bodyHtml: json['body_html'] as String?,
        hiddenReason: json['hidden_reason'] as String?,
        id: (json['id'] as num?)?.toInt() ?? 0,
        submittedAt: json['submitted_at'] as String?,
        reactions: ((json['reactions'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map((r) => ReactionGroupDto.fromJson(r.cast<String, dynamic>()))
            .toList(),
      );

  final int id;
  final String state;
  final PrUserDto? author;
  final String body;
  final String? bodyHtml;

  /// Why the forge hides it (a `PrCommentHiddenReason` name), null while shown.
  final String? hiddenReason;
  final String? submittedAt;
  final List<ReactionGroupDto> reactions;

  Map<String, dynamic> toJson() => {
    'id': id,
    'state': state,
    'author': ?author?.toJson(),
    'body': body,
    'body_html': ?bodyHtml,
    'hidden_reason': ?hiddenReason,
    'submitted_at': ?submittedAt,
    'reactions': reactions.map((r) => r.toJson()).toList(),
  };
}

/// PrCodeReviewComment wire DTO — an inline review comment anchored to a diff
/// line. Carries the reply chain, anchor lines, diff hunk and reactions.
class PrCodeReviewCommentDto {
  PrCodeReviewCommentDto({
    required this.id,
    required this.body,
    required this.path,
    this.user,
    this.position,
    this.createdAt,
    this.side = 'RIGHT',
    this.inReplyToId,
    this.reviewId,
    this.startLine,
    this.diffHunk = '',
    this.line,
    this.originalLine,
    this.reactions = const [],
    this.threadId,
    this.isResolved = false,
    this.isFileLevel = false,
    this.isOutdated = false,
    this.bodyHtml,
    this.hiddenReason,
  });

  factory PrCodeReviewCommentDto.fromJson(Map<String, dynamic> json) =>
      PrCodeReviewCommentDto(
        id: (json['id'] as num?)?.toInt() ?? 0,
        body: json['body'] as String? ?? '',
        bodyHtml: json['body_html'] as String?,
        hiddenReason: json['hidden_reason'] as String?,
        path: json['path'] as String? ?? '',
        user: json['user'] is Map
            ? PrUserDto.fromJson((json['user'] as Map).cast<String, dynamic>())
            : null,
        position: (json['position'] as num?)?.toInt(),
        createdAt: json['created_at'] as String?,
        side: json['side'] as String? ?? 'RIGHT',
        inReplyToId: (json['in_reply_to_id'] as num?)?.toInt(),
        reviewId: (json['review_id'] as num?)?.toInt(),
        startLine: (json['start_line'] as num?)?.toInt(),
        diffHunk: json['diff_hunk'] as String? ?? '',
        line: (json['line'] as num?)?.toInt(),
        originalLine: (json['original_line'] as num?)?.toInt(),
        threadId: json['thread_id'] as String?,
        isResolved: json['is_resolved'] as bool? ?? false,
        isFileLevel: json['file_level'] as bool? ?? false,
        isOutdated: json['is_outdated'] as bool? ?? false,
        reactions: ((json['reactions'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map((r) => ReactionGroupDto.fromJson(r.cast<String, dynamic>()))
            .toList(),
      );

  final int id;
  final String body;
  final String? bodyHtml;

  /// Why the forge hides it (a `PrCommentHiddenReason` name), null while shown.
  final String? hiddenReason;
  final String path;
  final PrUserDto? user;
  final int? position;
  final String? createdAt;
  final String side;
  final int? inReplyToId;
  final int? reviewId;
  final int? startLine;
  final String diffHunk;
  final int? line;
  final int? originalLine;

  /// Forge thread id (GitHub's GraphQL `PullRequestReviewThread` id), null when
  /// the forge has no thread object or the state could not be resolved.
  final String? threadId;

  /// Whether the thread this comment belongs to is resolved on the forge.
  final bool isResolved;

  /// Whether the comment is on the whole file rather than a diff line.
  final bool isFileLevel;

  /// Whether the diff line this comment anchored to no longer exists.
  final bool isOutdated;
  final List<ReactionGroupDto> reactions;

  Map<String, dynamic> toJson() => {
    'id': id,
    'body': body,
    'body_html': ?bodyHtml,
    'hidden_reason': ?hiddenReason,
    'path': path,
    'user': ?user?.toJson(),
    'position': ?position,
    'created_at': ?createdAt,
    'side': side,
    'in_reply_to_id': ?inReplyToId,
    'review_id': ?reviewId,
    'start_line': ?startLine,
    'diff_hunk': diffHunk,
    'line': ?line,
    'original_line': ?originalLine,
    'thread_id': ?threadId,
    if (isResolved) 'is_resolved': true,
    if (isFileLevel) 'file_level': true,
    if (isOutdated) 'is_outdated': true,
    'reactions': reactions.map((r) => r.toJson()).toList(),
  };
}

/// IssueComment wire DTO — a top-level (timeline) PR comment with reactions.
class IssueCommentDto {
  IssueCommentDto({
    required this.id,
    required this.body,
    this.user,
    this.createdAt,
    this.reactions = const [],
    this.bodyHtml,
    this.hiddenReason,
  });

  factory IssueCommentDto.fromJson(Map<String, dynamic> json) =>
      IssueCommentDto(
        id: (json['id'] as num?)?.toInt() ?? 0,
        body: json['body'] as String? ?? '',
        bodyHtml: json['body_html'] as String?,
        hiddenReason: json['hidden_reason'] as String?,
        user: json['user'] is Map
            ? PrUserDto.fromJson((json['user'] as Map).cast<String, dynamic>())
            : null,
        createdAt: json['created_at'] as String?,
        reactions: ((json['reactions'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map((r) => ReactionGroupDto.fromJson(r.cast<String, dynamic>()))
            .toList(),
      );

  final int id;
  final String body;
  final String? bodyHtml;

  /// Why the forge hides it (a `PrCommentHiddenReason` name), null while shown.
  final String? hiddenReason;
  final PrUserDto? user;
  final String? createdAt;
  final List<ReactionGroupDto> reactions;

  Map<String, dynamic> toJson() => {
    'id': id,
    'body': body,
    'body_html': ?bodyHtml,
    'hidden_reason': ?hiddenReason,
    'user': ?user?.toJson(),
    'created_at': ?createdAt,
    'reactions': reactions.map((r) => r.toJson()).toList(),
  };
}
