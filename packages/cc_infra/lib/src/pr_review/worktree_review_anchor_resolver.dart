import 'dart:io';

import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_anchor_port.dart';
import 'package:path/path.dart' as p;

/// Checks a finding's anchor against the worktrees of the space it is filed
/// in: for a pull request's review space, the repository at the PR head.
///
/// The file has to be a regular file inside the worktree. A symlink is not
/// followed (the worktree is the pull request's, and a link out of it would
/// let a finding's anchor probe the host's files), and a path that walks out
/// of the root is never offered (see [reviewAnchorCandidates]).
class WorktreeReviewAnchorResolver implements ReviewAnchorPort {
  /// Creates a [WorktreeReviewAnchorResolver].
  const WorktreeReviewAnchorResolver({required this._isolatedRepos});

  final IsolatedRepoRepository _isolatedRepos;

  /// Files past this size keep their lines as given: counting them is not
  /// worth reading a generated megabyte per finding.
  static const int _maxCountedBytes = 4 * 1024 * 1024;

  @override
  Future<ReviewAnchorResolution> resolve({
    required String workspaceId,
    required String spaceId,
    required String filePath,
    required int? lineNumber,
    required int? lineEnd,
  }) async {
    final List<String> roots;
    try {
      roots = [
        for (final row in await _isolatedRepos.forSpace(workspaceId, spaceId))
          if (row.path.isNotEmpty && Directory(row.path).existsSync()) row.path,
      ];
    } on Object {
      return const ReviewAnchorUnchecked();
    }
    if (roots.isEmpty) {
      return const ReviewAnchorUnchecked();
    }
    final parsed = reviewAnchorCandidates(filePath, worktreeRoots: roots);
    final startLine = lineNumber ?? parsed.line;
    for (final root in roots) {
      for (final candidate in parsed.candidates) {
        final full = p.join(root, candidate);
        if (!_isContainedFile(root, full)) {
          continue;
        }
        final lines = _lineCount(full);
        final clamped = lines == null
            ? (lineNumber: startLine, lineEnd: lineEnd)
            : clampReviewAnchorLines(
                lineNumber: startLine,
                lineEnd: lineEnd,
                lineCount: lines,
              );
        return ReviewAnchorResolved(
          filePath: candidate,
          lineNumber: clamped.lineNumber,
          lineEnd: clamped.lineEnd,
          adjusted:
              candidate != filePath ||
              clamped.lineNumber != lineNumber ||
              clamped.lineEnd != lineEnd,
        );
      }
    }
    return const ReviewAnchorFileNotFound();
  }

  /// Whether [full] is a regular file reached from [root] through real
  /// directories only.
  bool _isContainedFile(String root, String full) {
    if (FileSystemEntity.typeSync(full, followLinks: false) !=
        FileSystemEntityType.file) {
      return false;
    }
    var dir = p.dirname(full);
    while (p.isWithin(root, dir)) {
      if (FileSystemEntity.typeSync(dir, followLinks: false) !=
          FileSystemEntityType.directory) {
        return false;
      }
      dir = p.dirname(dir);
    }
    return true;
  }

  int? _lineCount(String full) {
    try {
      final file = File(full);
      if (file.lengthSync() > _maxCountedBytes) {
        return null;
      }
      final bytes = file.readAsBytesSync();
      if (bytes.isEmpty) {
        return 1;
      }
      var count = 0;
      for (final b in bytes) {
        if (b == 0x0A) {
          count++;
        }
      }
      return bytes.last == 0x0A ? count : count + 1;
    } on Object {
      return null;
    }
  }
}
