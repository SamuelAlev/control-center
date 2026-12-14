import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_trace_sink.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

/// Writes review traces as JSON files under the server's data directory:
/// `<root>/<workspace>/<pull request>/<time>-<head>.json`.
///
/// Outside every space directory, so no agent's sandbox mounts it: a trace
/// holds the findings a verifier dismissed, which a later reviewer must not
/// be able to read back. Bounded: the newest [maxPerPullRequest] traces of a
/// pull request and the newest [maxPullRequests] pull requests of a
/// workspace are kept.
class FileReviewTraceSink implements ReviewTraceSink {
  /// Creates a [FileReviewTraceSink] writing under [root].
  const FileReviewTraceSink({
    required this.root,
    this.maxPerPullRequest = 5,
    this.maxPullRequests = 300,
  });

  /// The directory traces are written under.
  final String root;

  /// The most traces kept for one pull request.
  final int maxPerPullRequest;

  /// The most pull requests kept for one workspace.
  final int maxPullRequests;

  @override
  Future<void> record({
    required String workspaceId,
    required String prExternalId,
    required ReviewTrace trace,
  }) async {
    // Both ids become directory names. A hash keeps whatever a forge puts in
    // an id (`owner/name#12`, a node id) from being a path.
    final workspaceDir = Directory(p.join(root, _name(workspaceId)));
    final prDir = Directory(p.join(workspaceDir.path, _name(prExternalId)));
    await prDir.create(recursive: true);
    final stamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final head = RegExp(r'^[0-9a-f]{7,40}$').hasMatch(trace.headSha ?? '')
        ? trace.headSha!.substring(0, 7)
        : 'nohead';
    final file = File(p.join(prDir.path, '$stamp-$head.json'));
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(
      const JsonEncoder.withIndent('  ').convert(trace.toJson()),
    );
    await tmp.rename(file.path);
    await _prune(prDir, maxPerPullRequest, (e) => e is File);
    await _prune(workspaceDir, maxPullRequests, (e) => e is Directory);
  }

  static String _name(String id) =>
      sha256.convert(utf8.encode(id)).toString().substring(0, 24);

  /// Deletes all but the [keep] most recently modified entries of [dir]
  /// that [isKind].
  static Future<void> _prune(
    Directory dir,
    int keep,
    bool Function(FileSystemEntity) isKind,
  ) async {
    final entries = <({FileSystemEntity entity, DateTime modified})>[];
    await for (final e in dir.list(followLinks: false)) {
      if (isKind(e)) {
        entries.add((entity: e, modified: e.statSync().modified));
      }
    }
    if (entries.length <= keep) {
      return;
    }
    entries.sort((a, b) => b.modified.compareTo(a.modified));
    for (final old in entries.skip(keep)) {
      try {
        await old.entity.delete(recursive: true);
      } on FileSystemException {
        // Another finalization pruned it first.
      }
    }
  }
}
