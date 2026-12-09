part of 'agent_turn.dart';

/// The agent's display name for [message]. Only the name is watched: watching
/// the whole agent future rebuilt the transcript whenever any other field on
/// the agent settled.
String agentTurnName(WidgetRef ref, Message message) =>
    ref.watch(
      agentDetailProvider(
        message.senderId,
      ).select((async) => async.asData?.value?.name),
    ) ??
    message.metadata?['agentName'] as String? ??
    message.senderId.substring(0, 4);

/// The top of an agent turn: the small name-only header (unless
/// [collapseHeader]) and the in-reply-to caption.
///
/// Shared by [AgentTurn] and the feed's row-per-part layout of a long turn.
class AgentTurnHeader extends ConsumerWidget {
  /// Creates the header of [message].
  const AgentTurnHeader({
    super.key,
    required this.message,
    required this.collapseHeader,
    this.wakeMessage,
  });

  /// The agent turn.
  final Message message;

  /// Whether a consecutive same-sender turn hides the name.
  final bool collapseHeader;

  /// Delivered wake row paired to this turn, rendered as an inline provenance
  /// chip beside the agent's name.
  final Message? wakeMessage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = resolveTokens(context);
    // The in-reply-to caption attributes a wake/consult/delegation turn to the
    // agent that triggered it, so multi-agent rooms read as a conversation.
    final inReplyTo = message.metadata?['inReplyToAgentName'] as String?;
    final caption = inReplyTo == null
        ? null
        : Padding(
            padding: const EdgeInsetsDirectional.only(top: 1),
            child: Text(
              '↳ ${AppLocalizations.of(context).replyingTo(inReplyTo)}',
              style: CcTypography.caption.copyWith(
                color: tokens.textQuaternary,
              ),
            ),
          );
    final wakeChip = wakeMessage == null
        ? null
        : _WakeOriginChip(wakeMessage: wakeMessage!);
    if (collapseHeader && wakeChip == null) {
      return caption ?? const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              agentTurnName(ref, message),
              style: CcTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: agentNameColor(message.senderId, tokens),
              ),
            ),
            ?wakeChip,
          ],
        ),
        ?caption,
      ],
    );
  }
}

class _WakeOriginChip extends ConsumerWidget {
  const _WakeOriginChip({required this.wakeMessage});

  final Message wakeMessage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = resolveTokens(context);
    final l10n = AppLocalizations.of(context);
    final meta = wakeMessage.metadata ?? const <String, dynamic>{};
    final reason = WakeReasonWire.tryParse(meta['wakeReason'] as String?);
    if (reason == null) {
      return const SizedBox.shrink();
    }
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final sourceAgentId = meta['wakeSourceAgentId'];
    final sourceName = workspaceId != null && sourceAgentId is String
        ? ref.watch(
            workAgentNameProvider((
              workspaceId: workspaceId,
              agentId: sourceAgentId,
            )),
          )
        : null;
    final origin = wakeOriginLabel(l10n, reason, agentName: sourceName);
    final ids = meta['wakeIds'];
    final extraCount = ids is List && ids.length > 1 ? ids.length - 1 : 0;
    final label = extraCount > 0
        ? '${l10n.wokeByLabel(origin)} (+$extraCount)'
        : l10n.wokeByLabel(origin);
    final headlineRaw = meta['wakeHeadline'];
    final headline = headlineRaw is String
        ? inertText(headlineRaw, singleLine: true).trim()
        : '';

    final chip = Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 6,
        vertical: 1,
      ),
      decoration: BoxDecoration(
        color: tokens.bgSecondary.withValues(alpha: 0.65),
        border: Border.all(color: tokens.borderSecondary),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(wakeOriginIcon(reason), size: 11, color: tokens.textTertiary),
          const SizedBox(width: 4),
          Text(
            label,
            style: CcTypography.caption.copyWith(
              color: tokens.textTertiary,
              fontFeatures: CcTypography.numeralFeatures,
            ),
          ),
        ],
      ),
    );
    if (headline.isEmpty) {
      return chip;
    }
    return CcTooltip(message: headline, child: chip);
  }
}

/// The bottom of an agent turn: one line carrying the quiet trailer, the
/// feedback thumbs and the message's action rail (a [BubbleRailSlot]), then
/// the turn-limit / failed / retried badge.
///
/// Shared by [AgentTurn] and the feed's row-per-part layout of a long turn.
class AgentTurnFooter extends StatelessWidget {
  /// Creates the footer of a turn.
  const AgentTurnFooter({
    super.key,
    required this.listed,
    required this.shown,
    required this.canRetry,
    this.reviewFindings = const [],
    this.legacyFindingTraces = const {},
  });

  /// The live list row of the turn.
  final Message listed;

  /// The row as rendered: the detail read when one replaced the list row.
  final Message shown;

  /// Whether a failed turn offers Retry.
  final bool canRetry;

  /// Review findings (`reviewNode`) produced in this turn.
  final List<Message> reviewFindings;

  /// Legacy finding status traces keyed by finding message id.
  final Map<String, String> legacyFindingTraces;

  @override
  Widget build(BuildContext context) {
    final tokens = resolveTokens(context);
    final failure = _TurnFailure(listed, shown);
    // The turn ended cleanly but unfinished: the loop hit its turn ceiling.
    // Not an error (no retry affordance), but not a completion either — the
    // feedback bar makes no sense on a cut-short turn, so it is hidden too.
    final limited = shown.turnOutcome == TurnOutcome.maxTurns;
    final showFeedback =
        !failure.failed && !limited && shown.turnOutcome != null;
    final showFindings = reviewFindings.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // One line: when and what it cost, then the controls. The controls
        // stay together and drop under the totals when the column is too
        // narrow for both.
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xxs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _AgentTrailer(message: shown, tokens: tokens),
              if (showFindings)
                TurnFindingsChip(
                  findings: reviewFindings,
                  legacyTraces: legacyFindingTraces,
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showFeedback) ...[
                    AgentFeedbackBar(message: shown),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  const BubbleRailSlot(),
                ],
              ),
            ],
          ),
        ),
        if (limited) ...[
          const SizedBox(height: AppSpacing.sm),
          const _TurnLimitBadge(),
        ],
        if (failure.failed) ...[
          const SizedBox(height: AppSpacing.sm),
          _FailedBadge(
            turn: listed,
            errorFamily: failure.errorFamily,
            canRetry: canRetry,
          ),
        ] else if (failure.retried) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            AppLocalizations.of(context).retried,
            style: CcTypography.caption.copyWith(
              color: tokens.textQuaternary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }
}
