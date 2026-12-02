import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_findings_rail_filters.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_finding_text.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:control_center/features/pr_review/providers/review_filter_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The review's findings as a navigation rail, grouped by severity.
///
/// Groups findings using [ReviewNodePayload.effectiveSeverity] so a reader
/// immediately sees critical blockers above minor suggestions, with low-signal
/// nitpicks collected in a collapsed tail group.
class ReviewFindingsRail extends ConsumerWidget {
  /// Creates a [ReviewFindingsRail].
  const ReviewFindingsRail({
    super.key,
    required this.spaceId,
    required this.findings,
    required this.selectedId,
    required this.onSelect,
  });

  /// The review space whose filters this rail edits.
  final String spaceId;

  /// Every finding of the review, already sorted.
  final List<ReviewFinding> findings;

  /// The message id of the open finding, or null when the report is showing.
  final String? selectedId;

  /// Invoked with a finding's message id; null clears back to the report.
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final kinds = ref.watch(reviewKindFilterProvider(spaceId));
    final statuses = ref.watch(reviewStatusFilterProvider(spaceId));
    final shown = applyReviewFilters(
      findings,
      kindOf: (f) => f.payload.kind,
      statusOf: (f) => f.payload.status,
      kinds: kinds,
      statuses: statuses,
      showDismissed: ref.watch(reviewShowDismissedProvider(spaceId)),
    );
    final nitpickIds =
        ref.watch(reviewArtifactProvider(spaceId))?.nitpickMessageIds ??
        const <String>{};
    final bySeverity = <ReviewFindingSeverity, List<ReviewFinding>>{
      for (final s in ReviewFindingSeverity.values) s: [],
    };
    final nitpicks = <ReviewFinding>[];
    for (final f in shown) {
      if (nitpickIds.contains(f.message.id)) {
        nitpicks.add(f);
      } else {
        bySeverity[f.payload.effectiveSeverity]!.add(f);
      }
    }

    return ColoredBox(
      color: tokens.bgSecondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ReportRow(
            selected: selectedId == null,
            label: l10n.reviewRailReport,
            onPressed: () => onSelect(null),
          ),
          const CcDivider(),
          ReviewFindingsRailFilters(
            spaceId: spaceId,
            kinds: kinds,
            statuses: statuses,
          ),
          const CcDivider(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final severity in ReviewFindingSeverity.values)
                    if (bySeverity[severity]!.isNotEmpty)
                      CollapsibleSidebarSection(
                        icon: reviewSeverityIcon(severity),
                        label: reviewSeverityLabel(context, severity),
                        count: '${bySeverity[severity]!.length}',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final f in bySeverity[severity]!)
                              _FindingRow(
                                finding: f,
                                selected: f.message.id == selectedId,
                                onPressed: () => onSelect(f.message.id),
                              ),
                          ],
                        ),
                      ),
                  if (nitpicks.isNotEmpty)
                    CollapsibleSidebarSection(
                      icon: AppIcons.dot,
                      label: l10n.reviewNitpicksGroup(nitpicks.length),
                      count: '${nitpicks.length}',
                      initiallyExpanded: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final f in nitpicks)
                            _FindingRow(
                              finding: f,
                              selected: f.message.id == selectedId,
                              onPressed: () => onSelect(f.message.id),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The rail's first row: back to the review report.
class _ReportRow extends StatelessWidget {
  const _ReportRow({
    required this.selected,
    required this.label,
    required this.onPressed,
  });

  final bool selected;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Semantics(
      selected: selected,
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: label,
        builder: (context, states) => ColoredBox(
          color: _rowFill(
            tokens,
            selected: selected,
            hovered: states.contains(WidgetState.hovered),
          ),
          child: SizedBox(
            height: kCcSidebarItemExtent,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  Icon(
                    AppIcons.fileText,
                    size: 14,
                    color: selected ? tokens.textPrimary : tokens.textTertiary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcTypography.caption.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Two-line navigation row: headline on line 1, `file:line` and confidence on
/// line 2.
class _FindingRow extends StatelessWidget {
  const _FindingRow({
    required this.finding,
    required this.selected,
    required this.onPressed,
  });

  final ReviewFinding finding;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final payload = finding.payload;
    final decor = reviewItemDecor(context, payload.kind, payload.priority);
    final path = payload.anchor.filePath;
    final line = payload.anchor.lineNumber;
    final location = path == null
        ? null
        : '${path.split('/').last}${line == null ? '' : ':$line'}';
    final headline = reviewFindingHeadline(finding.message.content);
    final primary = headline.isNotEmpty
        ? headline
        : (location ?? finding.message.content);
    final settled =
        payload.status == ReviewNodeStatus.dismissed ||
        payload.status == ReviewNodeStatus.resolved;

    return Semantics(
      selected: selected,
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: [
          decor.label,
          primary,
          ?location,
        ].join(' · '),
        builder: (context, states) => ColoredBox(
          color: _rowFill(
            tokens,
            selected: selected,
            hovered: states.contains(WidgetState.hovered),
          ),
          child: Opacity(
            opacity: settled ? 0.55 : 1,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(decor.icon, size: 13, color: decor.accent),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          primary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CcTypography.caption.copyWith(
                            color: tokens.textPrimary,
                            fontWeight: FontWeight.w500,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: location == null
                            ? const SizedBox.shrink()
                            // RTL carve-out: file path and line stay LTR.
                            : Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(
                                  location,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: CcFonts.code(
                                    textStyle: CcTypography.caption.copyWith(
                                      fontSize: 11,
                                      color: tokens.textTertiary,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '${(payload.confidence * 100).round()}%',
                        style: CcFonts.numeric(
                          textStyle: CcTypography.numeric.copyWith(
                            fontSize: 11,
                            color: tokens.textTertiary,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Color _rowFill(
  DesignSystemTokens tokens, {
  required bool selected,
  required bool hovered,
}) {
  if (selected) {
    return Color.alphaBlend(tokens.hoverStrong, tokens.bgSecondary);
  }
  if (hovered) {
    return Color.alphaBlend(tokens.hover, tokens.bgSecondary);
  }
  return tokens.hover.withValues(alpha: 0);
}
