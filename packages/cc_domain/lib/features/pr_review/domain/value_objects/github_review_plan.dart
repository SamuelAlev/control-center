/// Value objects describing a GitHub pull-request review ready to be submitted:
/// the overall event, a summary body and the line-anchored inline comments.
///
/// Produced by `BuildGitHubReviewUseCase` from the workspace's structured
/// review nodes and posted by the data-layer review publisher. Kept free of
/// any network/infrastructure dependency so the mapping is unit-testable.
library;

/// A single line-anchored review comment, mirroring the GitHub reviews
/// `comments[]` shape.
class GitHubInlineComment {
  /// Creates a [GitHubInlineComment].
  const GitHubInlineComment({
    required this.path,
    required this.line,
    required this.body,
    this.side = 'RIGHT',
    this.startLine,
    this.startSide,
  });

  /// Repository-relative file path the comment anchors to.
  final String path;

  /// The (end) line the comment anchors to, in the file's post-change state
  /// when [side] is `RIGHT`.
  final int line;

  /// Markdown body of the comment.
  final String body;

  /// `RIGHT` (post-change) or `LEFT` (pre-change). Defaults to `RIGHT`.
  final String side;

  /// Start line for a multi-line anchor. Null for a single-line comment.
  final int? startLine;

  /// Start side for a multi-line anchor. Defaults to [side] when omitted.
  final String? startSide;

  /// Whether this is a multi-line anchor.
  bool get isMultiLine => startLine != null && startLine != line;

  /// This comment on its last line only. A committable suggestion written
  /// for the whole span would replace just that line, so it becomes a plain
  /// code block.
  GitHubInlineComment singleLine() => isMultiLine
      ? GitHubInlineComment(
          path: path,
          line: line,
          body: _withoutCommittableSuggestion(body),
          side: side,
        )
      : this;

  /// Serializes to the GitHub reviews `comments[]` entry shape.
  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'path': path,
      'line': line,
      'side': side,
      'body': body,
    };
    if (isMultiLine) {
      json['start_line'] = startLine;
      json['start_side'] = startSide ?? side;
    }
    return json;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GitHubInlineComment &&
          runtimeType == other.runtimeType &&
          path == other.path &&
          line == other.line &&
          body == other.body &&
          side == other.side &&
          startLine == other.startLine &&
          startSide == other.startSide;

  @override
  int get hashCode => Object.hash(path, line, body, side, startLine, startSide);
}

/// A fully-resolved review ready to submit to GitHub: the event, the summary
/// body and the inline comments.
class GitHubReviewPlan {
  /// Creates a [GitHubReviewPlan].
  const GitHubReviewPlan({
    required this.event,
    required this.body,
    required this.inlineComments,
    required this.bodyFindingCount,
  });

  /// The review event: `APPROVE`, `REQUEST_CHANGES` or `COMMENT`
  /// (`BuildGitHubReviewUseCase.eventFor`).
  final String event;

  /// Summary body, including the verdict banner and any findings that could
  /// not be anchored to a diff line.
  final String body;

  /// Line-anchored inline comments.
  final List<GitHubInlineComment> inlineComments;

  /// How many findings the [body] itself carries (no line in the diff, set
  /// aside as nitpicks, or on code that moved), not counting ones an earlier
  /// review already posted.
  final int bodyFindingCount;

  /// Whether this plan carries a verdict the forge acts on (an approval or a
  /// request for changes) rather than only commenting.
  bool get carriesVerdict => event != 'COMMENT';

  /// The same plan as a review that only comments: what is sent when the
  /// verdict may not be (a stale head, an agent's own pull request, a forge
  /// that refuses it).
  GitHubReviewPlan asComment() => withEvent('COMMENT');

  /// The same plan submitted as [event].
  GitHubReviewPlan withEvent(String event) => event == this.event
      ? this
      : GitHubReviewPlan(
          event: event,
          body: body,
          inlineComments: inlineComments,
          bodyFindingCount: bodyFindingCount,
        );

  /// Whether this plan says anything an earlier review has not.
  bool get carriesNewFindings =>
      inlineComments.isNotEmpty || bodyFindingCount > 0;

  /// The same plan with every multi-line comment anchored to its last line
  /// only. The first retry when the forge refuses the review: a span whose
  /// two ends it will not pair is the usual reason, and one line still puts
  /// the comment on the code.
  GitHubReviewPlan withSingleLineAnchors() => GitHubReviewPlan(
    event: event,
    body: body,
    inlineComments: [for (final c in inlineComments) c.singleLine()],
    bodyFindingCount: bodyFindingCount,
  );

  /// A flattened plan that folds every inline comment into the body. The last
  /// resort when the forge still refuses the line anchors (422), so the
  /// findings are never silently dropped.
  GitHubReviewPlan flattenedToBody() {
    if (inlineComments.isEmpty) {
      return this;
    }
    final buf = StringBuffer(body.trimRight())
      ..writeln()
      ..writeln()
      ..writeln('### Findings')
      ..writeln()
      ..writeln(
        '_These could not be attached to their lines, so they are listed '
        'here._',
      )
      ..writeln();
    for (final c in inlineComments) {
      final anchor = c.isMultiLine
          ? '`${c.path}:${c.startLine}-${c.line}`'
          : '`${c.path}:${c.line}`';
      buf
        ..writeln('#### $anchor')
        ..writeln()
        ..writeln(_withoutCommittableSuggestion(c.body).trim())
        ..writeln();
    }
    return GitHubReviewPlan(
      event: event,
      body: buf.toString().trimRight(),
      inlineComments: const [],
      bodyFindingCount: bodyFindingCount + inlineComments.length,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GitHubReviewPlan &&
          runtimeType == other.runtimeType &&
          event == other.event &&
          body == other.body &&
          bodyFindingCount == other.bodyFindingCount &&
          _listEquals(inlineComments, other.inlineComments);

  @override
  int get hashCode => Object.hash(
    event,
    body,
    bodyFindingCount,
    Object.hashAll(inlineComments),
  );

  static bool _listEquals(
    List<GitHubInlineComment> a,
    List<GitHubInlineComment> b,
  ) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }
}

/// [body] with its GitHub suggestion fences turned into plain code fences.
/// A suggestion only means something on an inline comment sitting on exactly
/// the lines it replaces; anywhere else it renders as a button that would
/// commit the wrong change, or as nothing at all.
String _withoutCommittableSuggestion(String body) =>
    body.replaceAllMapped(
      RegExp(r'^(`{3,})suggestion[ \t]*$', multiLine: true),
      (m) => m[1]!,
    );
