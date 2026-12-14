import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';

// What the pull request menu's Copy rows put on the clipboard. Pure, so each
// payload is pinned by a test rather than by reading a widget.

/// The longest description the prompt quotes; the rest is on the forge.
const int prPromptBodyLimit = 4000;

/// A prompt asking an agent to review [pr]: where it is, the branches, then
/// its description quoted so it reads as the author's words, not the task.
String prReviewPrompt(PullRequest pr) {
  final buf = StringBuffer()
    ..writeln(
      'Review pull request #${pr.number} in ${pr.repoFullName}: '
      '${pr.title.trim()}',
    );
  if (pr.htmlUrl.isNotEmpty) {
    buf.writeln(pr.htmlUrl);
  }
  if (pr.headRef.isNotEmpty && pr.baseRef.isNotEmpty) {
    buf
      ..writeln()
      ..writeln('It merges ${pr.headRef} into ${pr.baseRef}.');
  }
  var body = pr.body.trim();
  if (body.isNotEmpty) {
    if (body.length > prPromptBodyLimit) {
      body = '${body.substring(0, prPromptBodyLimit).trimRight()}…';
    }
    buf
      ..writeln()
      ..writeln('Description:');
    for (final line in body.split('\n')) {
      buf.writeln(line.isEmpty ? '>' : '> $line');
    }
  }
  return buf.toString().trimRight();
}

/// `#7`.
String prNumberText(PullRequest pr) => '#${pr.number}';

/// `[title](url)`, with the Markdown link syntax in the title escaped so it
/// cannot close the link early.
String prTitleMarkdownLink(PullRequest pr) {
  final title = pr.title.trim().replaceAllMapped(
    RegExp(r'([\\\[\]])'),
    (m) => '\\${m[1]}',
  );
  return '[$title](${pr.htmlUrl})';
}

/// A git command that checks [pr] out in a clone of its base repository, or
/// null when the forge offers no way to reach its head from there.
///
/// Where the forge publishes a head ref for the pull request
/// ([ForgeCapability.serverSidePrHeadRef]), the command fetches that, which
/// works for a fork too. Elsewhere it fetches the branch by name, which only
/// reaches a branch in the base repository: a fork's branch gets no command.
/// A fork's checkout is named `pr-<number>`, since its branch name (often
/// `main`) may clash with a local one.
String? prCheckoutCommand(PullRequest pr, ForgeHost forge) {
  final head = pr.headRef.trim();
  if (head.isEmpty) {
    return null;
  }
  final ownRepo = pr.isFromBaseRepository;
  final local = ownRepo ? head : 'pr-${pr.number}';
  final headRefPath = switch (forge) {
    ForgeHost.gitlab => 'merge-requests/${pr.number}/head',
    _ => 'pull/${pr.number}/head',
  };
  final hasHeadRef = kForgeCapabilities[forge]?.serverSidePrHeadRef ?? false;
  if (hasHeadRef) {
    final branch = _shellWord(local);
    return 'git fetch origin $headRefPath:$branch && git switch $branch';
  }
  if (!ownRepo) {
    return null;
  }
  final branch = _shellWord(head);
  return 'git fetch origin $branch && git switch $branch';
}

/// [word] as one shell word: bare when it holds only characters no shell
/// treats specially, single-quoted otherwise. Git allows `$`, `;` or a quote
/// in a branch name, so a pasted command must not run them.
String _shellWord(String word) {
  if (RegExp(r'^[A-Za-z0-9._/@+-]+$').hasMatch(word)) {
    return word;
  }
  return "'${word.replaceAll("'", r"'\''")}'";
}
