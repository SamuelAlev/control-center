/// Why a comment was hidden on the forge (GitHub's "Hide comment", whose
/// GraphQL name is `minimizedReason`).
///
/// A hidden comment is still there: the forge folds it to one line that says
/// why and lets a reader open it. A comment's `hiddenReason` is null while it
/// is shown.
enum PrCommentHiddenReason {
  /// Abusive content.
  abuse,

  /// Not about the pull request.
  offTopic,

  /// Superseded by later work.
  outdated,

  /// What it raised has been settled.
  resolved,

  /// Repeats another comment.
  duplicate,

  /// Spam.
  spam,

  /// Not worth a reader's time.
  lowQuality,

  /// Hidden with no reason given, or one this app has no name for.
  other;

  /// Reads the forge's reason for a hidden comment. GitHub sends lower-case
  /// words (`outdated`, `off-topic`, `low-quality`); a reason it adds later reads as [other]
  /// so the comment still folds.
  static PrCommentHiddenReason fromForge(String? raw) =>
      switch (raw?.toLowerCase().replaceAll(RegExp('[^a-z]'), '')) {
        'abuse' => abuse,
        'offtopic' => offTopic,
        'outdated' => outdated,
        'resolved' => resolved,
        'duplicate' => duplicate,
        'spam' => spam,
        'lowquality' => lowQuality,
        _ => other,
      };

  /// Reads a [name] this app wrote (cache, wire). Null for null or a name this
  /// build does not know.
  static PrCommentHiddenReason? fromName(Object? name) {
    for (final reason in values) {
      if (reason.name == name) {
        return reason;
      }
    }
    return null;
  }
}
