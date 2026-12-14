// Where a finding points, checked against the code it is about.
//
// A reviewer names a file and lines from memory of what it read, and gets
// them wrong in a few recurring ways: a diff prefix (`a/lib/x.dart`), an
// absolute sandbox path, `path:line` in the path field, a line past the end
// of the file, or a file that is not there at all. A finding with a bad
// anchor cannot be posted inline and cannot be checked by the verifier, so
// the anchor is settled when the finding is filed, while the reviewer can
// still correct it.

/// What became of a finding's anchor when it was checked.
sealed class ReviewAnchorResolution {
  const ReviewAnchorResolution();
}

/// The anchor names a file in the checkout. [filePath] is relative to the
/// repository root and the lines are inside the file.
class ReviewAnchorResolved extends ReviewAnchorResolution {
  /// Creates a [ReviewAnchorResolved].
  const ReviewAnchorResolved({
    required this.filePath,
    this.lineNumber,
    this.lineEnd,
    this.adjusted = false,
  });

  /// The file, relative to the repository root.
  final String filePath;

  /// The first line, or null when the finding is about the whole file.
  final int? lineNumber;

  /// The last line of a range, or null for a single line.
  final int? lineEnd;

  /// Whether the path or the lines differ from what the reviewer passed.
  final bool adjusted;
}

/// No file in the checkout matches the anchor.
class ReviewAnchorFileNotFound extends ReviewAnchorResolution {
  /// Creates a [ReviewAnchorFileNotFound].
  const ReviewAnchorFileNotFound();
}

/// There is no checkout to check against (a space with no worktree). The
/// anchor is kept as the reviewer gave it.
class ReviewAnchorUnchecked extends ReviewAnchorResolution {
  /// Creates a [ReviewAnchorUnchecked].
  const ReviewAnchorUnchecked();
}

/// Checks a finding's anchor against the checkout of the space it is filed
/// in.
abstract interface class ReviewAnchorPort {
  /// Resolves [filePath] (and the lines) for a finding filed in [spaceId].
  Future<ReviewAnchorResolution> resolve({
    required String workspaceId,
    required String spaceId,
    required String filePath,
    required int? lineNumber,
    required int? lineEnd,
  });
}

/// The repository-relative paths [raw] may mean, most likely first, and the
/// line a `path:line` spelling carried.
///
/// [worktreeRoots] are the absolute roots of the space's checkouts; an
/// absolute path under one of them is made relative to it. A path with a
/// diff prefix (`a/`, `b/`), a `./`, or a `repos/<name>/` lead is offered
/// with and without it, since `a/` and `repos/` are also real directory
/// names. An absolute path under no known root is offered by its tails,
/// longest first, because a sandbox mounts the checkout at a path the
/// server does not know.
({List<String> candidates, int? line}) reviewAnchorCandidates(
  String raw, {
  required List<String> worktreeRoots,
}) {
  var path = raw.trim().replaceAll('\\', '/');
  path = path.replaceAll(RegExp(r'''^[`'"]+|[`'"]+$'''), '');
  int? line;
  final withLine = RegExp(r'^(.+?):(\d+)(?:[-:]\d+)?$').firstMatch(path);
  if (withLine != null) {
    path = withLine.group(1)!;
    line = int.tryParse(withLine.group(2)!);
  }
  final candidates = <String>[];
  void add(String candidate) {
    final clean = _clean(candidate);
    if (clean != null && !candidates.contains(clean)) {
      candidates.add(clean);
    }
  }

  if (path.startsWith('/') || RegExp(r'^[A-Za-z]:/').hasMatch(path)) {
    for (final root in worktreeRoots) {
      final r = root.replaceAll('\\', '/');
      final prefix = r.endsWith('/') ? r : '$r/';
      if (path.startsWith(prefix)) {
        add(path.substring(prefix.length));
      }
    }
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    for (var i = 1; i < segments.length && i <= 12; i++) {
      add(segments.sublist(i).join('/'));
    }
    return (candidates: candidates, line: line);
  }

  while (path.startsWith('./')) {
    path = path.substring(2);
  }
  add(path);
  if (path.startsWith('a/') || path.startsWith('b/')) {
    add(path.substring(2));
  }
  final repos = RegExp(r'^repos/[^/]+/(.+)$').firstMatch(path);
  if (repos != null) {
    add(repos.group(1)!);
  }
  return (candidates: candidates, line: line);
}

/// [path] as a contained relative path, or null when it is empty or walks
/// out of the root.
String? _clean(String path) {
  final segments = <String>[];
  for (final s in path.split('/')) {
    if (s.isEmpty || s == '.') {
      continue;
    }
    if (s == '..') {
      return null;
    }
    segments.add(s);
  }
  return segments.isEmpty ? null : segments.join('/');
}

/// [lineNumber] and [lineEnd] held inside a file of [lineCount] lines.
///
/// A line before the first becomes the first, one past the end becomes the
/// last, and a range that ends before it starts becomes its start alone. A
/// wrong line is better corrected than refused: the reviewer read the right
/// file, and the finding's text says what it means.
({int? lineNumber, int? lineEnd}) clampReviewAnchorLines({
  required int? lineNumber,
  required int? lineEnd,
  required int lineCount,
}) {
  if (lineNumber == null) {
    return (lineNumber: null, lineEnd: null);
  }
  final last = lineCount < 1 ? 1 : lineCount;
  final start = lineNumber.clamp(1, last);
  if (lineEnd == null) {
    return (lineNumber: start, lineEnd: null);
  }
  final end = lineEnd.clamp(1, last);
  return (lineNumber: start, lineEnd: end > start ? end : null);
}
