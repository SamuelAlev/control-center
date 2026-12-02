import 'dart:math' as math;

import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/review_node_bubble.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Compact turn-footer chip summarizing the [ReviewNodePayload] findings filed
/// during an agent turn. Tapping opens an upward popover listing the full
/// interactive findings without stealing chat height.
class TurnFindingsChip extends StatefulWidget {
  /// Creates a [TurnFindingsChip].
  const TurnFindingsChip({
    super.key,
    required this.findings,
    this.legacyTraces = const {},
  });

  /// Review node messages produced in this turn.
  final List<Message> findings;

  /// Legacy system status traces keyed by finding message id.
  final Map<String, String> legacyTraces;

  @override
  State<TurnFindingsChip> createState() => _TurnFindingsChipState();
}

class _TurnFindingsChipState extends State<TurnFindingsChip> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onOverlayChanged);
  }

  void _onOverlayChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onOverlayChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final parsed = <ReviewNodePayload>[];
    for (final m in widget.findings) {
      final p = ReviewNodePayload.fromMetadata(m.metadata);
      if (p != null) {
        parsed.add(p);
      }
    }
    if (parsed.isEmpty) {
      return const SizedBox.shrink();
    }

    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final count = parsed.length;
    final allBugs = parsed.every((p) => p.kind == ReviewNodeKind.bug);
    final openFindings = parsed.where(
      (p) =>
          p.status == ReviewNodeStatus.open ||
          p.status == ReviewNodeStatus.consensusReady,
    );
    final openCount = openFindings.length;
    final hasUrgentOpen = openFindings.any(
      (p) =>
          p.priority == ReviewNodePriority.p0 ||
          p.priority == ReviewNodePriority.p1,
    );
    final allResolved =
        openCount == 0 &&
        parsed.every((p) => p.status == ReviewNodeStatus.resolved);
    final allDismissed =
        openCount == 0 &&
        parsed.every((p) => p.status == ReviewNodeStatus.dismissed);

    final summaryText = allBugs
        ? l10n.turnBugsSummary(count)
        : l10n.turnFindingsSummary(count);
    final statusText = openCount > 0
        ? l10n.turnFindingsOpenCount(openCount)
        : allDismissed
        ? reviewStatusLabel(context, ReviewNodeStatus.dismissed)
        : reviewStatusLabel(context, ReviewNodeStatus.resolved);

    final Color toneColor;
    final IconData icon;
    if (openCount == 0) {
      icon = AppIcons.circleCheck;
      toneColor = allResolved ? tokens.fgSuccessPrimary : tokens.textTertiary;
    } else {
      icon = AppIcons.bug;
      toneColor = hasUrgentOpen
          ? tokens.fgWarningPrimary
          : tokens.textSecondary;
    }

    final label = '$summaryText · $statusText';

    return CcPopover(
      controller: _controller,
      toggleOnTargetTap: false,
      followerAnchor: AlignmentDirectional.bottomStart,
      targetAnchor: AlignmentDirectional.topStart,
      offset: const Offset(0, -6),
      semanticLabel: label,
      overlayBuilder: (context, _) => _FindingsFlyout(
        findings: widget.findings,
        legacyTraces: widget.legacyTraces,
        summaryText: summaryText,
        controller: _controller,
      ),
      target: CcTappable(
        onPressed: _controller.toggle,
        semanticLabel: label,
        semanticExpanded: _controller.isOpen,
        builder: (context, states) {
          final lit =
              states.contains(WidgetState.hovered) || _controller.isOpen;
          return AnimatedContainer(
            duration: CcMotion.resolve(context, CcMotion.fast),
            curve: CcMotion.standard,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 8,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: lit
                  ? tokens.bgSecondaryHover
                  : tokens.bgSecondary.withValues(alpha: 0.55),
              border: Border.all(
                color: openCount > 0 && hasUrgentOpen
                    ? tokens.fgWarningPrimary.withValues(alpha: 0.4)
                    : tokens.borderSecondary,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 12, color: toneColor),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: CcTypography.caption.copyWith(
                    color: openCount == 0 && allDismissed
                        ? tokens.textTertiary
                        : tokens.textSecondary,
                    fontFeatures: CcTypography.numeralFeatures,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  _controller.isOpen
                      ? AppIcons.chevronDown
                      : AppIcons.chevronUp,
                  size: 12,
                  color: tokens.textTertiary,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FindingsFlyout extends StatelessWidget {
  const _FindingsFlyout({
    required this.findings,
    required this.legacyTraces,
    required this.summaryText,
    required this.controller,
  });

  final List<Message> findings;
  final Map<String, String> legacyTraces;
  final String summaryText;
  final CcOverlayController controller;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final width = math.min(680.0, MediaQuery.sizeOf(context).width - 32);
    return DefaultTextStyle(
      style: TextStyle(
        color: tokens.textPrimary,
        fontSize: 13,
        decoration: TextDecoration.none,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 440),
        child: SizedBox(
          width: width,
          child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.sm,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Icon(AppIcons.bug, size: 14, color: tokens.textTertiary),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      '${l10n.reviewFindings} · $summaryText',
                      style: CcTypography.body.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tokens.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  CcIconButton(
                    icon: AppIcons.x,
                    size: CcButtonSize.sm,
                    semanticLabel: l10n.close,
                    onPressed: controller.hide,
                  ),
                ],
              ),
            ),
            const CcDivider(),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.md,
                  0,
                  AppSpacing.md,
                  AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final finding in findings)
                      ReviewNodeBubble(
                        key: ValueKey('flyout-${finding.id}'),
                        message: finding,
                        initiallyExpanded: findings.length == 1,
                        legacyTrace: legacyTraces[finding.id],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
