import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_checks_rail_parts.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/pr_review/providers/send_comment_to_agent.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The prompt asking an agent to fix [failing] checks on the pull request.
///
/// English, like the review-findings fix prompt it sits beside: it is the
/// person's message to the agent, written into their composer for them to read
/// and change before they send it.
String failingChecksFixPrompt(List<CheckRun> failing) {
  final lines = [
    for (final c in failing)
      [
        '- ${checkFullName(c)}',
        if (c.conclusion == CheckRunConclusion.timedOut) ' (timed out)',
        if (c.conclusion == CheckRunConclusion.actionRequired)
          ' (action required)',
        if (c.htmlUrl.isNotEmpty) ': ${c.htmlUrl}',
      ].join(),
  ].join('\n');
  // Pushing is spelled out for the same reason as in the findings prompt: the
  // worktree IS the pull request head, and a fix left uncommitted in it never
  // reaches the checks that failed.
  return 'Fix the failing checks on this pull request.\n\n'
      'Failing checks:\n'
      '$lines\n\n'
      'Read each check\'s logs, find the cause and fix it in the checked-out '
      'worktree. When the fixes are done and the project builds:\n'
      '1. Commit them with a message naming the checks they fix.\n'
      '2. Push to the pull request branch this worktree is on (it is already '
      'the PR head — do NOT create a new branch or open a second PR).\n'
      '3. Reply with what failed, what you changed and what you pushed.\n\n'
      'If a failure is not caused by this pull request (a flaky test, an '
      'outage, a problem on the base branch), do not change code for it — say '
      'so in your reply.';
}

/// Writes a prompt to fix [failing] into the composer of the pull request's
/// chat and focuses that conversation. Nothing is sent: the person reads the
/// prompt, may change it, and starts the run themselves.
Future<void> draftFailingChecksFix(
  WidgetRef ref, {
  required PullRequest pr,
  required PrRef prRef,
  required List<CheckRun> failing,
}) async {
  if (failing.isEmpty) {
    return;
  }
  final spaceId = await ref.read(prSpaceProvider(PrSpaceKey.of(pr)).future);
  final conversationId = await draftPromptForAgent(
    ref,
    workspaceId: prRef.workspaceId,
    spaceId: spaceId,
    prompt: failingChecksFixPrompt(failing),
  );
  final focus = ref.read(prChatFocusProvider(prRef));
  ref.read(prChatFocusProvider(prRef).notifier).state = PrChatFocus(
    conversationId: conversationId,
    nonce: (focus?.nonce ?? 0) + 1,
  );
}
