import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:control_center/shared/widgets/github_markdown_body.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The replies a published finding got on the pull request, in the order
/// they were written: who answered, when, and what they said.
///
/// The same nested block the finding's in-app discussion uses (a start rule
/// and an indent), so the two read as one thread under one heading.
class ReviewFindingGitHubReplies extends StatelessWidget {
  /// Creates a [ReviewFindingGitHubReplies].
  const ReviewFindingGitHubReplies({super.key, required this.replies});

  /// The thread's replies, oldest first.
  final List<PrCodeReviewComment> replies;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [for (final reply in replies) _GitHubReply(reply: reply)],
  );
}

class _GitHubReply extends ConsumerWidget {
  const _GitHubReply({required this.reply});

  final PrCodeReviewComment reply;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.designSystem!;
    final login = reply.user?.login ?? '';
    final createdAt = reply.createdAt;
    final meta = CcTypography.caption.copyWith(color: tokens.textTertiary);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Container(
        padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
        decoration: BoxDecoration(
          border: BorderDirectional(
            start: BorderSide(color: tokens.borderSecondary),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (login.isNotEmpty) ...[
                  GitHubUserAvatar(
                    login: login,
                    avatarUrl: reply.user?.avatarUrl,
                    size: 14,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(login, style: meta),
                ],
                if (createdAt != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  AppTimestamp.relative(createdAt, style: meta),
                ],
              ],
            ),
            const SizedBox(height: AppSpacing.xxs),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 740),
              child: GitHubMarkdownBody(
                data: reply.body,
                bodyHtml: reply.bodyHtml,
                compact: true,
                codeFontFamily: ref.watch(codeFontFamilyProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
