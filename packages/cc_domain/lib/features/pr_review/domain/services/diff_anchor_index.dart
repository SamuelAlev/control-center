// Which lines of a pull request a review comment can actually be anchored to.
//
// Two problems share one answer. A finding must be *tied to the changed code*
// to be worth posting at all — a reviewer that wanders into untouched code is
// reviewing the repository, not the pull request. And GitHub only accepts an
// inline comment on a line that appears in the diff, so a finding anchored
// anywhere else is rejected at submit time and silently folded into the body.
//
// Building the set of commentable lines once answers both: it is the admission
// test AND the re-verification against the current head, because the index is
// built from the diff as it stands right now.

import 'package:cc_domain/features/pr_review/domain/services/diff_parser.dart';

/// One hunk's new-side lines, both ends inclusive. A hunk's added and context
/// lines are numbered contiguously, so a range is the whole hunk.
typedef DiffHunkRange = ({int start, int end});

/// Where a finding lands in the diff: the line GitHub anchors the comment to
/// and, for a multi-line comment, the line it starts on.
class DiffAnchorPlacement {
  /// Creates a [DiffAnchorPlacement].
  const DiffAnchorPlacement({required this.line, this.startLine});

  /// The (end) line of the comment.
  final int line;

  /// The first line of a multi-line comment, or null for a single line.
  final int? startLine;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiffAnchorPlacement &&
          line == other.line &&
          startLine == other.startLine;

  @override
  int get hashCode => Object.hash(line, startLine);

  @override
  String toString() =>
      startLine == null ? 'line $line' : 'lines $startLine-$line';
}

/// The lines of each changed file that a comment may anchor to.
class DiffAnchorIndex {
  const DiffAnchorIndex._(this._byPath);

  /// Builds an index from each changed file's unified-diff patch.
  ///
  /// A file with no patch (a binary, or one GitHub truncated) contributes no
  /// hunks rather than being absent, so [isKnownFile] can tell "this file did
  /// not change" from "this file changed but we cannot place a line in it" —
  /// the first is a reviewer mistake, the second is not.
  factory DiffAnchorIndex.fromPatches(Map<String, String?> patchesByPath) {
    final byPath = <String, List<DiffHunkRange>>{};
    for (final entry in patchesByPath.entries) {
      final hunks = <DiffHunkRange>[];
      final patch = entry.value;
      if (patch != null && patch.isNotEmpty) {
        int? start;
        int? end;
        void close() {
          if (start != null && end != null) {
            hunks.add((start: start!, end: end!));
          }
          start = null;
          end = null;
        }

        for (final line in parseUnifiedDiff(patch)) {
          if (line.kind == DiffLineKind.hunkHeader) {
            close();
            continue;
          }
          // ONLY added and context lines are commentable. Removed lines have
          // no new-side number, and the parser's gap marker carries the first
          // line GitHub did NOT ship: counting it admits exactly the anchor
          // GitHub then refuses.
          if (line.kind != DiffLineKind.addition &&
              line.kind != DiffLineKind.context) {
            continue;
          }
          final n = line.newLine;
          if (n == null) {
            continue;
          }
          start ??= n;
          end = n;
        }
        close();
      }
      byPath[entry.key] = hunks;
    }
    return DiffAnchorIndex._(byPath);
  }

  /// An index that admits everything.
  ///
  /// The honest fallback for when the diff could not be fetched: an empty
  /// index would silently demote every finding in the review, turning a
  /// transient API failure into a review that found nothing.
  static const DiffAnchorIndex permissive = DiffAnchorIndex._({});

  final Map<String, List<DiffHunkRange>> _byPath;

  /// Whether this index knows anything at all. False for [permissive].
  bool get isEmpty => _byPath.isEmpty;

  /// Whether [path] is among the pull request's changed files.
  bool isKnownFile(String path) => _byPath.containsKey(path);

  /// Whether a comment anchored at [path]:[line] falls on changed code.
  ///
  /// Spans admit on ANY overlapping line: a finding about a five-line block
  /// where only the middle line changed is still a finding about the change.
  bool admits(String path, int? line, {int? lineEnd}) {
    if (isEmpty) {
      return true;
    }
    final hunks = _byPath[path];
    if (hunks == null) {
      return false;
    }
    if (line == null) {
      // A file-level finding on a file that genuinely changed. Nothing to
      // place, but nothing wrong with it either.
      return true;
    }
    return place(path, line, lineEnd: lineEnd) != null;
  }

  /// Where a finding about [path]:[line]..[lineEnd] can be anchored, or null
  /// when none of it is in the diff.
  ///
  /// GitHub takes a comment only when its start AND its end are lines of the
  /// same hunk, and refuses the whole review otherwise. A reviewer's span is
  /// about the code, not about hunk boundaries, so it is cut to the hunk it
  /// overlaps most (the earlier one on a tie): the comment still sits on the
  /// change it is about, and one loose range no longer costs every other
  /// comment its place.
  DiffAnchorPlacement? place(String path, int line, {int? lineEnd}) {
    final end = lineEnd == null || lineEnd < line ? line : lineEnd;
    if (isEmpty) {
      return DiffAnchorPlacement(
        line: end,
        startLine: end > line ? line : null,
      );
    }
    final hunks = _byPath[path];
    if (hunks == null) {
      return null;
    }
    DiffHunkRange? best;
    var bestOverlap = 0;
    for (final hunk in hunks) {
      final from = line > hunk.start ? line : hunk.start;
      final to = end < hunk.end ? end : hunk.end;
      final overlap = to - from + 1;
      if (overlap > bestOverlap) {
        bestOverlap = overlap;
        best = (start: from, end: to);
      }
    }
    if (best == null) {
      return null;
    }
    return DiffAnchorPlacement(
      line: best.end,
      startLine: best.end > best.start ? best.start : null,
    );
  }

  /// The changed files this index covers.
  Iterable<String> get paths => _byPath.keys;
}
