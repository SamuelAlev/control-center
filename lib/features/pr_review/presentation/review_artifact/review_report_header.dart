import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_artifact_delta.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Compact summary header shown at the top of a finalized review report.
///
/// Surfaces the verdict, verdict confidence, actionable severity tallies,
/// optional rationale, and delta since the previous pass above the markdown
/// walkthrough.
class ReviewReportHeader extends StatelessWidget {
  /// Creates a [ReviewReportHeader].
  const ReviewReportHeader({
    super.key,
    required this.artifact,
    required this.findings,
  });

  /// The finalized summary artifact, or null when not yet available.
  final ReviewArtifact? artifact;

  /// Parsed findings belonging to this review space.
  final List<ReviewFinding> findings;

  @override
  Widget build(BuildContext context) {
    final summary = artifact;
    if (summary == null) {
      return const SizedBox.shrink();
    }
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final verdict = summary.verdict;
    final severityCounts = _openSeverityCounts(findings);

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tokens.borderSecondary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              CcBadge(
                label: _verdictLabel(l10n, verdict.overall),
                variant: _verdictVariant(verdict.overall),
                icon: _verdictIcon(verdict.overall),
              ),
              Text(
                '${(verdict.confidence * 100).round()}%',
                style: CcFonts.numeric(
                  textStyle: CcTypography.caption.copyWith(
                    color: tokens.textTertiary,
                  ),
                ),
              ),
              for (final entry in severityCounts.entries)
                if (entry.value > 0)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        reviewSeverityIcon(entry.key),
                        size: 12,
                        color: reviewSeverityColor(entry.key, context),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Text(
                        '${entry.value} ${reviewSeverityLabel(context, entry.key)}',
                        style: CcFonts.numeric(
                          textStyle: CcTypography.caption.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
            ],
          ),
          if (verdict.explanation.trim().isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              verdict.explanation.trim(),
              style: CcTypography.bodySm.copyWith(
                color: tokens.textSecondary,
                height: 1.5,
              ),
            ),
          ],
          if (summary.delta != null) ...[
            const SizedBox(height: AppSpacing.sm),
            ReviewArtifactDelta(delta: summary.delta!),
          ],
        ],
      ),
    );
  }

  Map<ReviewFindingSeverity, int> _openSeverityCounts(
    List<ReviewFinding> findings,
  ) {
    final counts = <ReviewFindingSeverity, int>{
      for (final s in ReviewFindingSeverity.values) s: 0,
    };
    for (final f in findings) {
      if (f.payload.status != ReviewNodeStatus.open &&
          f.payload.status != ReviewNodeStatus.consensusReady) {
        continue;
      }
      final sev = f.payload.effectiveSeverity;
      counts[sev] = (counts[sev] ?? 0) + 1;
    }
    return counts;
  }

  String _verdictLabel(
    AppLocalizations l10n,
    ReviewVerdictOverall overall,
  ) => switch (overall) {
    ReviewVerdictOverall.ship => l10n.reviewVerdictShip,
    ReviewVerdictOverall.hold => l10n.reviewVerdictHold,
    ReviewVerdictOverall.block => l10n.reviewVerdictBlock,
  };

  CcBadgeVariant _verdictVariant(ReviewVerdictOverall overall) =>
      switch (overall) {
        ReviewVerdictOverall.ship => CcBadgeVariant.success,
        ReviewVerdictOverall.hold => CcBadgeVariant.warning,
        ReviewVerdictOverall.block => CcBadgeVariant.danger,
      };

  IconData _verdictIcon(ReviewVerdictOverall overall) => switch (overall) {
    ReviewVerdictOverall.ship => AppIcons.shieldCheck,
    ReviewVerdictOverall.hold => AppIcons.triangleAlert,
    ReviewVerdictOverall.block => AppIcons.octagonAlert,
  };
}
