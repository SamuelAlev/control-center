import 'dart:async';

import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_stack_popover.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:control_center/shared/utils/relative_time.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A compact metadata strip rendered above the PR description: the author
/// (avatar + display name + `@login`) on one side and the `base ← head` branch
/// refs on the other, each branch click-to-copy.
class PrMetaStrip extends ConsumerWidget {
  /// Creates a [PrMetaStrip].
  const PrMetaStrip({super.key, required this.pr, required this.prRef});

  /// The pull request whose author and branches are shown.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number).
  final PrRef prRef;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final codeFont = ref.watch(codeFontFamilyProvider);

    final children = <Widget>[];

    final author = pr.author;
    if (author != null && author.login.isNotEmpty) {
      // The author takes a run of its own. Its width is the one thing in this
      // strip that changes AFTER first paint — a display name resolves from a
      // separate request and roughly doubles the badge — and in a shared run
      // that pushed the branch chips onto a second line, moving the entire PR
      // description down the page a beat after it rendered. On its own run the
      // name can only grow into empty space beside itself.
      children.add(
        SizedBox(
          width: double.infinity,
          child: _AuthorBadge(author: author, tokens: tokens),
        ),
      );
    }

    // The GitHub reference (owner/repo#number), just before the date.
    if (pr.repoFullName.isNotEmpty) {
      children.add(
        _RepoRef(
          repoFullName: pr.repoFullName,
          number: pr.number,
          tokens: tokens,
          codeFont: codeFont,
        ),
      );
    }

    if (pr.createdAt != null || pr.updatedAt != null) {
      children.add(
        _Timestamps(
          createdAt: pr.createdAt,
          updatedAt: pr.updatedAt,
          tokens: tokens,
        ),
      );
    }

    if (pr.headRef.isNotEmpty || pr.baseRef.isNotEmpty) {
      children.add(
        _BranchPair(
          headRef: pr.headRef,
          baseRef: pr.baseRef,
          tokens: tokens,
          codeFont: codeFont,
        ),
      );
    }

    // The stack badge renders nothing on its own when the PR isn't stacked.
    children.add(PrStackBadge(pr: pr, prRef: prRef));

    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Wrap(
        spacing: AppSpacing.xl,
        runSpacing: AppSpacing.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: children,
      ),
    );
  }
}

/// Avatar + display name + `@login` for the PR author. The display name is
/// resolved lazily from the user's profile; until it loads (or when GitHub
/// has none) only the `@login` shows.
class _AuthorBadge extends ConsumerWidget {
  const _AuthorBadge({required this.author, required this.tokens});

  final PrUser author;
  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Three sources, cheapest first, so the name is on screen from frame one
    // wherever it can be. The forge sometimes ships it with the PR itself
    // (GitLab and the GraphQL lanes do; GitHub's REST pull payload does not),
    // and anything this session already resolved is readable synchronously —
    // both of which skip the round trip that used to resize this row.
    final displayName =
        _nonEmpty(author.name) ??
        _nonEmpty(cachedGitHubUserProfile(author.login)?.name) ??
        ref
            .watch(githubUserProfileProvider(author.login))
            .maybeWhen(data: (p) => _nonEmpty(p?.name), orElse: () => null);

    final children = <Widget>[
      GitHubUserAvatar(
        login: author.login,
        avatarUrl: author.avatarUrl,
        size: 22,
      ),
      const SizedBox(width: AppSpacing.sm),
    ];

    // A bot/app author: its App's name (its slug until known) and a "Bot"
    // badge. Its login is not a handle anyone types, so no `@login` follows.
    if (isGitHubBotLogin(author.login)) {
      final name = displayName ?? githubBotDisplayName(author.login);
      final bot = AppLocalizations.of(context).githubBotAccount;
      children.add(
        Flexible(
          child: CcBadgedText(
            name,
            badge: bot,
            style: CcTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: tokens.textPrimary,
            ),
          ),
        ),
      );
      return Semantics(
        container: true,
        label: CcBadgedText.semanticsLabel(name, bot),
        child: ExcludeSemantics(
          child: Row(mainAxisSize: MainAxisSize.min, children: children),
        ),
      );
    }

    if (displayName != null) {
      children.addAll([
        Flexible(
          child: Text(
            displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CcTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: tokens.textPrimary,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            '@${author.login}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CcTypography.caption.copyWith(
              color: tokens.textTertiary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ]);
    } else {
      children.add(
        Flexible(
          child: Text(
            '@${author.login}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CcTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: tokens.textPrimary,
            ),
          ),
        ),
      );
    }

    // One announcement — the name and the login — rather than the avatar's
    // initial letter followed by each text run.
    return Semantics(
      container: true,
      label: displayName == null
          ? '@${author.login}'
          : '$displayName, @${author.login}',
      child: ExcludeSemantics(
        child: Row(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
  }
}

/// [value] with surrounding whitespace removed, or null when it is blank —
/// a display name the forge returned as `""` is the same as no name.
String? _nonEmpty(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

/// The GitHub reference for the PR (`owner/repo#number`) in the code font,
/// muted — the compact identity shown between the author and the dates.
class _RepoRef extends StatelessWidget {
  const _RepoRef({
    required this.repoFullName,
    required this.number,
    required this.tokens,
    required this.codeFont,
  });

  final String repoFullName;
  final int number;
  final DesignSystemTokens tokens;
  final String codeFont;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$repoFullName#$number',
      style: TextStyle(
        fontFamily: codeFont,
        fontSize: 12,
        height: 1.2,
        color: tokens.textTertiary,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

/// A single relative timestamp: "Updated {rel}" when the PR has changed since
/// it was opened, otherwise "Opened {rel}". The [AppTimestamp] hover card
/// reveals the absolute, timezone-aware instant and the raw ISO value.
class _Timestamps extends StatelessWidget {
  const _Timestamps({
    required this.createdAt,
    required this.updatedAt,
    required this.tokens,
  });

  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final hasUpdate = updatedAt != null && updatedAt != createdAt;
    if (hasUpdate) {
      return _TimestampSegment(
        dateTime: updatedAt!,
        label: l10n.updatedAgo(formatRelativeTime(context, updatedAt)),
        tokens: tokens,
      );
    }

    if (createdAt != null) {
      return _TimestampSegment(
        dateTime: createdAt!,
        label: l10n.openedAgo(formatRelativeTime(context, createdAt)),
        tokens: tokens,
      );
    }

    return const SizedBox.shrink();
  }
}

/// A single relative-time label whose hover card reveals the absolute instant.
class _TimestampSegment extends StatelessWidget {
  const _TimestampSegment({
    required this.dateTime,
    required this.label,
    required this.tokens,
  });

  final DateTime dateTime;
  final String label;
  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    return AppTimestamp(
      dateTime: dateTime,
      child: Text(
        label,
        style: CcTypography.caption.copyWith(
          color: tokens.textTertiary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// The base and head branch refs with a direction arrow (`base ← head`: head
/// merges into base). Either ref may be absent when the PR wasn't fully
/// enriched.
class _BranchPair extends StatelessWidget {
  const _BranchPair({
    required this.headRef,
    required this.baseRef,
    required this.tokens,
    required this.codeFont,
  });

  final String headRef;
  final String baseRef;
  final DesignSystemTokens tokens;
  final String codeFont;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasBoth = headRef.isNotEmpty && baseRef.isNotEmpty;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (baseRef.isNotEmpty)
          _CopyableBranchChip(
            branch: baseRef,
            tokens: tokens,
            codeFont: codeFont,
            tooltip: l10n.copyBaseBranchTooltip,
          ),
        if (hasBoth) ...[
          const SizedBox(width: AppSpacing.xs),
          // Decorative: each chip names its role ("base" / "head").
          ExcludeSemantics(
            child: Icon(
              AppIcons.arrowLeft,
              size: 14,
              color: tokens.fgQuaternary,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
        if (headRef.isNotEmpty)
          _CopyableBranchChip(
            branch: headRef,
            tokens: tokens,
            codeFont: codeFont,
            tooltip: l10n.copyHeadBranchTooltip,
          ),
      ],
    );
  }
}

/// A pill showing a branch ref in the code font. Clicking it copies the ref to
/// the clipboard and flashes a checkmark + "copied" tooltip for ~1.4s.
class _CopyableBranchChip extends StatefulWidget {
  const _CopyableBranchChip({
    required this.branch,
    required this.tokens,
    required this.codeFont,
    required this.tooltip,
  });

  final String branch;
  final DesignSystemTokens tokens;
  final String codeFont;
  final String tooltip;

  @override
  State<_CopyableBranchChip> createState() => _CopyableBranchChipState();
}

class _CopyableBranchChipState extends State<_CopyableBranchChip> {
  bool _copied = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.branch));
    if (!mounted) {
      return;
    }
    setState(() => _copied = true);
    // The checkmark and tooltip swap are visual only; say it out loud too.
    unawaited(
      SemanticsService.sendAnnouncement(
        View.of(context),
        AppLocalizations.of(context).copied,
        Directionality.of(context),
      ),
    );
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) {
        setState(() => _copied = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = widget.tokens;
    final l10n = AppLocalizations.of(context);

    return CcTooltip(
      message: _copied ? l10n.copied : widget.tooltip,
      // A real button: Tab-reachable and Enter/Space activated, announced as
      // "Copy head branch name, feature/x".
      child: CcTappable(
        onPressed: _copy,
        semanticLabel: '${widget.tooltip}, ${widget.branch}',
        borderRadius: AppRadii.brSm,
        builder: (context, states) {
          final hovered = states.contains(WidgetState.hovered);
          return ExcludeSemantics(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: hovered ? tokens.bgTertiary : tokens.bgSecondary,
                border: Border.all(color: tokens.borderSecondary),
                borderRadius: AppRadii.brSm,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _copied ? AppIcons.check : AppIcons.gitBranch,
                    size: 12,
                    color: _copied
                        ? tokens.fgSuccessSecondary
                        : tokens.fgQuaternary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 220),
                    child: Text(
                      widget.branch,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: widget.codeFont,
                        fontSize: 12,
                        height: 1.2,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
