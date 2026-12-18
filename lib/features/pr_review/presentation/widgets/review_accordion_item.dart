import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/text_draft_provider.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_finding_text.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/features/pr_review/presentation/widgets/anchored_code_block.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_attachment.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_confirmers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_controls.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_github_replies.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_header.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_status_action.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/github_markdown_body.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// An expandable accordion item displaying a single review finding.
class ReviewAccordionItem extends ConsumerStatefulWidget {
  /// Creates a [ReviewAccordionItem].
  const ReviewAccordionItem({
    super.key,
    required this.message,
    required this.payload,
    required this.spaceId,
    required this.isSelected,
    required this.onToggleSelect,
    required this.fetchFileContent,
    required this.onFix,
    required this.onComment,
    required this.githubReplies,
    this.prNumber,
    this.alwaysExpanded = false,
    this.sliver = false,
  });

  /// The message containing the review finding.
  final Message message;

  /// What was answered on the pull request to this finding's published
  /// comment, oldest first. Empty for a finding that was never published.
  final List<PrCodeReviewComment> githubReplies;

  /// Parsed payload describing the finding's kind, priority and anchor.
  final ReviewNodePayload payload;

  /// Space ID this message belongs to.
  final String spaceId;

  /// Whether this finding's checkbox is ticked. Checkboxes are always on —
  /// the bulk verbs act on the ticked subset, or on every open P0–P2 finding
  /// when nothing is ticked.
  final bool isSelected;

  /// Called when the selection checkbox is toggled.
  final ValueChanged<bool> onToggleSelect;

  /// Fetches file content for the anchored code block.
  final Future<String> Function(String path)? fetchFileContent;

  /// Called when the user taps "Fix".
  final VoidCallback onFix;

  /// Called when the user taps "Comment".
  final VoidCallback onComment;

  /// PR number for inline comment posting.
  final int? prNumber;

  /// Renders the finding open with no collapse affordance at all.
  ///
  /// Distinct from the default, which is open AND collapsible: a review is read
  /// by working down the findings, so making the reader click fifty times to
  /// see fifty bodies is the wrong default. The chevron stays so anything
  /// already dealt with can be folded away.
  final bool alwaysExpanded;

  /// Builds as a SLIVER instead of a box: the finding's row becomes a pinned
  /// header over its own body, the way the diff pins a file header over its
  /// hunks.
  ///
  /// A finding can run to a screenful — a code block, a thread, a composer —
  /// and in a flat list the row telling you WHICH finding you are reading
  /// scrolls off the top before its body ends. The row is a fixed 44px, so it
  /// can declare its extent honestly; the filter bar could not, which is why
  /// that one is not pinned.
  ///
  /// Must be placed in a [CustomScrollView]. The box form is what a test pumps
  /// and what any non-sliver host uses; both share one state and one body.
  final bool sliver;

  @override
  ConsumerState<ReviewAccordionItem> createState() =>
      _ReviewAccordionItemState();
}

class _ReviewAccordionItemState extends ConsumerState<ReviewAccordionItem> {
  bool _expanded = true;
  bool _showReply = false;
  late TextEditingController _replyController;
  late TextDraftKey _activeReplyKey;

  bool get _open => widget.alwaysExpanded || _expanded;
  bool _sending = false;

  /// The status move in flight, so the pressed button is the one that spins.
  ReviewNodeStatus? _pendingStatus;

  TextDraftKey get _replyKey => (
    workspaceId: ref.requireWorkspaceId(),
    surface: 'pr-review-finding-reply',
    destination: (widget.spaceId, widget.message.id),
  );

  @override
  void initState() {
    super.initState();
    _activeReplyKey = _replyKey;
    _replyController = ref.read(textDraftControllerProvider(_activeReplyKey));
    _showReply = _replyController.text.isNotEmpty;
  }

  @override
  void didUpdateWidget(ReviewAccordionItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_activeReplyKey != _replyKey) {
      _activeReplyKey = _replyKey;
      _replyController = ref.read(textDraftControllerProvider(_activeReplyKey));
      _sending = false;
      _showReply = _replyController.text.isNotEmpty;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem!;
    final payload = widget.payload;
    final msg = widget.message;
    final opacity = reviewSettledOpacity(payload.status);

    final row = _CollapsedRow(
      payload: payload,
      msg: msg,
      expanded: _expanded,
      isSelected: widget.isSelected,
      onToggleExpand: _toggleExpand,
      onToggleSelect: widget.onToggleSelect,
    );

    if (widget.sliver) {
      return SliverOpacity(
        opacity: opacity,
        sliver: SliverMainAxisGroup(
          slivers: [
            if (!widget.alwaysExpanded)
              SliverPersistentHeader(
                pinned: true,
                delegate: _FindingRowHeader(child: row),
              ),
            SliverToBoxAdapter(
              child: CcCollapsible(
                expanded: _open,
                child: _buildExpandedBody(tokens),
              ),
            ),
          ],
        ),
      );
    }

    return Opacity(
      opacity: opacity,
      child: Column(
        children: [
          if (!widget.alwaysExpanded) row,
          CcCollapsible(expanded: _open, child: _buildExpandedBody(tokens)),
        ],
      ),
    );
  }

  void _toggleExpand() {
    setState(() => _expanded = !_expanded);
  }

  Widget _buildExpandedBody(DesignSystemTokens tokens) {
    final msg = widget.message;
    final payload = widget.payload;

    final asyncMessages = ref.watch(spaceWideMessagesProvider(widget.spaceId));
    // Discussion messages link to this review node via `metadata['reviewNodeId']`
    // (message threading was removed — findings and their discussion live in the
    // space's standing conversation, joined by this metadata key).
    final discussion = asyncMessages.maybeWhen(
      data: (msgs) =>
          // A system note here only restates what the finding already
          // shows (who confirmed it, who closed it), so it is not discussion.
          msgs
              .where(
                (m) => m.metadata?['reviewNodeId'] == msg.id && !m.isSystem,
              )
              .toList(),
      orElse: () => const <Message>[],
    );

    final canComment =
        payload.anchor.filePath != null && payload.anchor.lineNumber != null;

    final headline = reviewFindingHeadline(msg.content);
    final bodyMarkdown = reviewFindingBodyWithoutHeadline(
      msg.content,
      headline,
    );

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: tokens.bgPrimary,
        border: Border(bottom: BorderSide(color: tokens.borderSecondary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReviewFindingMetaRow(msg: msg, payload: payload),
          const SizedBox(height: AppSpacing.md),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: GitHubMarkdownBody(
              data: bodyMarkdown,
              compact: true,
              codeFontFamily: ref.watch(codeFontFamilyProvider),
              onSwitchToRepo: (workspaceId, repoId) async {
                await ref
                    .read(activeWorkspaceIdProvider.notifier)
                    .setActive(workspaceId);
                await ref.read(activeRepoIdProvider.notifier).setActive(repoId);
              },
            ),
          ),
          if (payload.anchor.hasAnchor &&
              widget.fetchFileContent != null &&
              payload.anchor.filePath != null)
            AnchoredCodeBlock(
              filePath: payload.anchor.filePath!,
              lineNumber: payload.anchor.lineNumber ?? 1,
              lineEnd: payload.anchor.lineEnd,
              fetchFileContent: widget.fetchFileContent!,
              prNumber: widget.prNumber,
            ),
          if (payload.fixDiff != null) ...[
            const SizedBox(height: AppSpacing.sm),
            ReviewFindingAttachment(
              title: AppLocalizations.of(context).reviewProposedFix,
              body: payload.fixDiff!,
              mono: true,
              // A proposed fix is a unified patch, so it reads as one whatever
              // language the file is in: the +/- lines carry the meaning.
              languageId: 'diff',
            ),
          ],
          if (payload.fixSuggestion != null &&
              payload.fixSuggestion!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            ReviewFindingAttachment(
              title: AppLocalizations.of(context).reviewSuggestedChange,
              body: payload.fixSuggestion!,
              mono: true,
              copyLabel: AppLocalizations.of(context).copy,
            ),
          ],
          if (payload.aiPrompt != null) ...[
            const SizedBox(height: AppSpacing.sm),
            ReviewFindingAttachment(
              title: AppLocalizations.of(context).reviewAiAgentPrompt,
              // The guard rides with the prompt rather than being displayed
              // beside it: what gets copied is what gets pasted, and a warning
              // left behind on screen protects nobody.
              body:
                  '$kAiAgentPromptGuardPreamble\n\n'
                  '${payload.aiPrompt}',
              mono: false,
              copyLabel: AppLocalizations.of(context).reviewCopyAiPrompt,
            ),
          ],
          if (payload.confirmedBy.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _SectionLabel(text: AppLocalizations.of(context).confirmedBy),
            const SizedBox(height: AppSpacing.xs),
            ReviewFindingConfirmers(agentIds: payload.confirmedBy),
          ],
          if (discussion.isNotEmpty || widget.githubReplies.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _SectionLabel(text: AppLocalizations.of(context).discussion),
            const SizedBox(height: AppSpacing.xs),
            // The pull request's thread first: it is what the published
            // comment was answered with, and the in-app notes are about it.
            if (widget.githubReplies.isNotEmpty)
              ReviewFindingGitHubReplies(replies: widget.githubReplies),
            for (final reply in discussion) _ThreadReply(message: reply),
          ],
          const SizedBox(height: AppSpacing.md),
          const CcDivider(),
          const SizedBox(height: AppSpacing.sm),
          ReviewFindingActionBar(
            status: payload.status,
            onSetStatus: _pendingStatus != null ? null : _setStatus,
            pending: _pendingStatus,
            canComment: canComment,
            onFix: widget.onFix,
            onComment: widget.onComment,
            showReply: _showReply,
            onToggleReply: () => setState(() => _showReply = !_showReply),
          ),
          CcCollapsible(
            expanded: _showReply,
            child: Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: ReviewReplyComposer(
                controller: _replyController,
                sending: _sending,
                onSend: _sendReply,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Moves the finding. The mechanism (and its undo bookkeeping) lives in
  /// `review_finding_status_action.dart`; this only owns the pending flag.
  Future<void> _setStatus(ReviewNodeStatus status) async {
    setState(() => _pendingStatus = status);
    try {
      await applyReviewFindingStatus(
        ref,
        context,
        spaceId: widget.spaceId,
        nodeMessageId: widget.message.id,
        status: status,
      );
    } finally {
      if (mounted) {
        setState(() => _pendingStatus = null);
      }
    }
  }

  Future<void> _sendReply() async {
    final controller = _replyController;
    final originalText = controller.text;
    final text = originalText.trim();
    if (text.isEmpty) {
      return;
    }
    final workspaceId = ref.requireWorkspaceId();
    final spaceId = widget.spaceId;
    final nodeId = widget.message.id;
    final repository = ref.read(messagingRepositoryProvider);
    setState(() => _sending = true);
    try {
      await repository.sendMessage(
        workspaceId: workspaceId,
        spaceId: spaceId,
        content: text,
        senderId: 'user',
        senderType: 'user',
        metadata: {'reviewNodeId': nodeId},
      );
      if (controller.text == originalText) {
        controller.clear();
      }
    } finally {
      if (mounted && identical(_replyController, controller)) {
        setState(() => _sending = false);
      }
    }
  }
}

/// The review tab's variant of the shared finding header: the same row, plus
/// the selection checkbox the bulk verbs read and the author's avatar.
class _CollapsedRow extends ConsumerWidget {
  const _CollapsedRow({
    required this.payload,
    required this.msg,
    required this.expanded,
    required this.isSelected,
    required this.onToggleExpand,
    required this.onToggleSelect,
  });

  final ReviewNodePayload payload;
  final Message msg;
  final bool expanded;
  final bool isSelected;
  final VoidCallback onToggleExpand;
  final ValueChanged<bool> onToggleSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agentName = reviewerDisplayName(
      context,
      ref.watch(agentDetailProvider(msg.senderId)),
    );

    return ReviewFindingHeader(
      payload: payload,
      summary: reviewFindingSummary(msg.content),
      expanded: expanded,
      onToggle: onToggleExpand,
      leading: CcCheckbox(
        value: isSelected,
        onChanged: (_) => onToggleSelect(!isSelected),
      ),
      trailing: GitHubUserAvatar(
        login: agentName,
        size: 18,
        showHoverCard: false,
      ),
    );
  }
}

/// The quiet heading of a block inside the finding's body — a group label, not
/// a second card.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem!;
    return Text(
      text,
      style: CcTypography.label.copyWith(color: tokens.textTertiary),
    );
  }
}

class _ThreadReply extends ConsumerWidget {
  const _ThreadReply({required this.message});

  final Message message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.designSystem!;
    final agentName = reviewerDisplayName(
      context,
      ref.watch(agentDetailProvider(message.senderId)),
    );
    // A left rule and an indent, not a filled rounded slab: a reply is a nested
    // block of the same document, and boxing each one turned a short thread
    // into a stack of grey pills.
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
                GitHubUserAvatar(
                  login: agentName,
                  size: 14,
                  showHoverCard: false,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  agentName,
                  style: CcTypography.caption.copyWith(
                    color: tokens.textTertiary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              message.content,
              style: CcTypography.bodySm.copyWith(color: tokens.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class _FindingRowHeader extends SliverPersistentHeaderDelegate {
  const _FindingRowHeader({required this.child});

  final Widget child;

  @override
  double get minExtent => kReviewFindingHeaderExtent;

  @override
  double get maxExtent => kReviewFindingHeaderExtent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => SizedBox(height: kReviewFindingHeaderExtent, child: child);

  @override
  bool shouldRebuild(_FindingRowHeader old) => old.child != child;
}
