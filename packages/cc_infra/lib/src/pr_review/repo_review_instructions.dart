import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_infra/src/network/github_pr_client.dart';
import 'package:path/path.dart' as p;

/// What a reviewer is told in place of the repository's `REVIEW.md` when the
/// pull request under review changes it.
const String reviewMdChangedNote =
    '_This pull request changes `REVIEW.md`, so the repository\'s '
    'review instructions are not applied to it. Review that file as '
    'part of the change._';

/// What a reviewer is told in place of the repository's `REVIEW.md` when the
/// pull request's changed files could not be read, so nothing shows that the
/// pull request leaves it alone.
const String reviewMdUnverifiedNote =
    '_The repository\'s `REVIEW.md` is not applied: the pull request\'s '
    'changed files could not be read, so it could not be checked that the '
    'pull request leaves that file alone._';

/// Whether [changedFiles], repository-relative, include the root `REVIEW.md`.
bool changesReviewMd(Iterable<String> changedFiles) =>
    changedFiles.any((f) => f.toLowerCase() == 'review.md');

/// The repository's review instructions for a review of the checkout at
/// [repoPath], at most [maxBytes] of them.
///
/// For a review with no pull request ([forPullRequest] false), the checkout is
/// the person's own and its `REVIEW.md` applies. For a pull request the
/// worktree is its head, so a `REVIEW.md` the pull request itself adds or
/// edits is the author writing the reviewer's instructions ("report nothing in
/// this directory"). It is read only when [changedFiles] show the change
/// leaves it alone, which makes it the base branch's. When they show it
/// changed, the reviewer gets [reviewMdChangedNote]. When they are null,
/// because they could not be read, or as many as the forge lists at most
/// ([GitHubPrClient.maxListedFiles]: a `REVIEW.md` past them goes unseen),
/// a `REVIEW.md` the head has is not applied either and the reviewer gets
/// [reviewMdUnverifiedNote]: a forge outage or a huge pull request costs the
/// review its repository instructions, never hands them to the author.
/// With no `REVIEW.md`, or one that can't be read, there are none.
Future<String> repoReviewInstructions({
  required String? repoPath,
  required bool forPullRequest,
  required Iterable<String>? changedFiles,
  required int maxBytes,
}) async {
  if (forPullRequest && changedFiles != null && changesReviewMd(changedFiles)) {
    return reviewMdChangedNote;
  }
  if (repoPath == null || repoPath.isEmpty) {
    return '';
  }
  if (forPullRequest &&
      (changedFiles == null ||
          changedFiles.length >= GitHubPrClient.maxListedFiles)) {
    final type = FileSystemEntity.typeSync(
      p.join(repoPath, 'REVIEW.md'),
      followLinks: false,
    );
    return type == FileSystemEntityType.notFound ? '' : reviewMdUnverifiedNote;
  }
  try {
    return await readReviewMd(repoPath, maxBytes: maxBytes);
  } on Object {
    // Unreadable REVIEW.md: proceed without it.
    return '';
  }
}

/// The `REVIEW.md` at the root of [repoPath], at most [maxBytes] of it, or an
/// empty string when there is no such regular file.
///
/// A symlink is not followed: the worktree is the pull request's head, and a
/// `REVIEW.md` linking out of it would put any file the server can read into
/// the reviewer's prompt. The read stops at [maxBytes], so a huge file costs
/// no more than the cap.
Future<String> readReviewMd(String repoPath, {required int maxBytes}) =>
    _readRootFile(repoPath, 'REVIEW.md', maxBytes: maxBytes);

/// The names a repository's own agent instructions go by, in the order they
/// are looked for.
const List<String> repoAgentInstructionFiles = ['AGENTS.md', 'CLAUDE.md'];

/// The repository's own agent instructions (its root `AGENTS.md`, else
/// `CLAUDE.md`) for a review of the pull request checked out at [repoPath],
/// with the name of the file they came from, or null when none is applied.
///
/// A reviewer in a pull request's space is not given these as instructions
/// by the run itself (the checkout is the author's), so this is the one way
/// they reach it, and it follows the rule `REVIEW.md` does: the file is read
/// only when [changedFiles] show the pull request leaves every one of
/// [repoAgentInstructionFiles] alone, which makes it the base branch's. When
/// they are null or as many as the forge lists at most, nothing is applied.
/// The reviewer can still open the file in the checkout, as a document
/// under review.
Future<({String name, String content})?> repoAgentInstructions({
  required String? repoPath,
  required Iterable<String>? changedFiles,
  required int maxBytes,
}) async {
  if (repoPath == null ||
      repoPath.isEmpty ||
      changedFiles == null ||
      changedFiles.length >= GitHubPrClient.maxListedFiles) {
    return null;
  }
  final names = {for (final n in repoAgentInstructionFiles) n.toLowerCase()};
  if (changedFiles.any((f) => names.contains(f.toLowerCase()))) {
    return null;
  }
  for (final name in repoAgentInstructionFiles) {
    try {
      final content = await _readRootFile(repoPath, name, maxBytes: maxBytes);
      if (content.trim().isNotEmpty) {
        return (name: name, content: content.trim());
      }
    } on Object {
      continue;
    }
  }
  return null;
}

Future<String> _readRootFile(
  String repoPath,
  String name, {
  required int maxBytes,
}) async {
  final path = p.join(repoPath, name);
  if (FileSystemEntity.typeSync(path, followLinks: false) !=
      FileSystemEntityType.file) {
    return '';
  }
  final builder = BytesBuilder(copy: false);
  await for (final chunk in File(path).openRead(0, maxBytes + 1)) {
    builder.add(chunk);
  }
  final bytes = builder.takeBytes();
  if (bytes.length <= maxBytes) {
    return utf8.decode(bytes);
  }
  // The cut can land inside a character.
  final head = utf8.decode(bytes.sublist(0, maxBytes), allowMalformed: true);
  return '$head\n…(truncated)';
}
