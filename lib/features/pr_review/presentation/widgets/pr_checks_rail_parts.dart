import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_checks_ui_notifier.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_status_palette.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Job-level counts of a pull request's checks.
///
/// Counted per job, never per workflow: a workflow rolls a failed job up as
/// "running" while a sibling is still going, which would hide a failure the
/// rail already lists underneath.
@immutable
class PrChecksTally {
  /// Counts [checks].
  factory PrChecksTally.of(List<CheckRun> checks) {
    var failed = 0, running = 0, skipped = 0, cancelled = 0;
    var neutral = 0, passed = 0;
    for (final c in checks) {
      if (!c.isComplete) {
        running++;
      } else if (c.isFailing) {
        failed++;
      } else if (c.isSuccess) {
        passed++;
      } else if (c.conclusion == CheckRunConclusion.skipped) {
        skipped++;
      } else if (c.conclusion == CheckRunConclusion.cancelled) {
        cancelled++;
      } else {
        neutral++;
      }
    }
    return PrChecksTally._(
      failed: failed,
      running: running,
      skipped: skipped,
      cancelled: cancelled,
      neutral: neutral,
      passed: passed,
    );
  }

  const PrChecksTally._({
    required this.failed,
    required this.running,
    required this.skipped,
    required this.cancelled,
    required this.neutral,
    required this.passed,
  });

  /// Completed with a failing conclusion (failure, timed out, action required).
  final int failed;

  /// Queued or in progress.
  final int running;

  /// Skipped.
  final int skipped;

  /// Cancelled.
  final int cancelled;

  /// Neutral, stale or no conclusion.
  final int neutral;

  /// Passed.
  final int passed;

  /// Everything that neither failed nor passed: the bar's grey segment.
  int get other => running + skipped + cancelled + neutral;

  /// Whether there are no checks at all.
  bool get isEmpty => failed + other + passed == 0;

  /// The rolled-up verdict: any failure, else anything running, else any pass.
  WorkflowStatus get status {
    if (failed > 0) {
      return WorkflowStatus.failure;
    }
    if (running > 0) {
      return WorkflowStatus.running;
    }
    if (passed > 0) {
      return WorkflowStatus.success;
    }
    return WorkflowStatus.neutral;
  }

  /// The counts in words, e.g. "1 failed, 2 skipped, 12 passed".
  String describe(AppLocalizations l10n) => [
    if (failed > 0) l10n.prChecksCountFailed(failed),
    if (running > 0) l10n.prChecksCountRunning(running),
    if (skipped > 0) l10n.prChecksCountSkipped(skipped),
    if (cancelled > 0) l10n.prChecksCountCancelled(cancelled),
    if (neutral > 0) l10n.prChecksCountNeutral(neutral),
    if (passed > 0) l10n.prChecksCountPassed(passed),
  ].join(', ');
}

/// The checks group's round status badge: a tinted disc carrying the verdict's
/// glyph, a spinner while anything runs, an empty ring when there is nothing
/// to report (no checks, or not known yet).
class PrChecksStatusBadge extends StatelessWidget {
  /// Creates a [PrChecksStatusBadge]; a null [status] draws the empty ring.
  const PrChecksStatusBadge({super.key, required this.status});

  /// The rolled-up verdict.
  final WorkflowStatus? status;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final s = status;
    if (s == null) {
      return Container(
        width: PrRailTree.leadingExtent,
        height: PrRailTree.leadingExtent,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: PrRailTree.connectorColor(t)),
        ),
      );
    }
    final color = switch (s) {
      WorkflowStatus.failure => ReviewStatusColors.failure,
      WorkflowStatus.running => ReviewStatusColors.running,
      WorkflowStatus.success => ReviewStatusColors.success,
      WorkflowStatus.neutral => ReviewStatusColors.neutral,
    };
    final glyph = switch (s) {
      // Running reads as running: the one badge that moves. Reduced motion
      // stills the spinner into its static mark.
      WorkflowStatus.running => CcSpinner(size: 10, color: color),
      WorkflowStatus.failure => Icon(AppIcons.x, size: 10, color: color),
      WorkflowStatus.success => Icon(AppIcons.check, size: 10, color: color),
      WorkflowStatus.neutral => Icon(AppIcons.minus, size: 10, color: color),
    };
    return Container(
      width: PrRailTree.leadingExtent,
      height: PrRailTree.leadingExtent,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.18),
      ),
      child: glyph,
    );
  }
}

/// A thin segmented track of the checks' proportions: failed, then everything
/// that neither failed nor passed, then passed. Widths follow the counts, and
/// every non-empty segment keeps a visible minimum so one failure among a
/// hundred still shows. The order runs from the inline start, so it mirrors
/// under RTL with the rest of the row.
///
/// Color alone carries nothing for a screen reader or in grayscale: the counts
/// are in its tooltip and in the group row's label.
class PrChecksProportionBar extends StatelessWidget {
  /// Creates a [PrChecksProportionBar].
  const PrChecksProportionBar({
    super.key,
    required this.tally,
    this.width = 64,
  });

  /// The counts to draw.
  final PrChecksTally tally;

  /// The track's full width.
  final double width;

  static const double _height = 4;
  static const double _gap = 2;
  static const double _minSegment = 4;

  @override
  Widget build(BuildContext context) {
    final segments = [
      if (tally.failed > 0) (tally.failed, ReviewStatusColors.failure),
      if (tally.other > 0) (tally.other, ReviewStatusColors.neutral),
      if (tally.passed > 0) (tally.passed, ReviewStatusColors.success),
    ];
    final total = segments.fold<int>(0, (sum, s) => sum + s.$1);
    final available = width - _gap * (segments.length - 1);
    final flexible = available - _minSegment * segments.length;
    return SizedBox(
      width: width,
      height: _height,
      child: Row(
        children: [
          for (var i = 0; i < segments.length; i++) ...[
            if (i > 0) const SizedBox(width: _gap),
            Container(
              width: _minSegment + flexible * segments[i].$1 / total,
              decoration: BoxDecoration(
                color: segments[i].$2,
                // A progress track: the one place DESIGN.md allows a pill.
                borderRadius: BorderRadius.circular(_height / 2),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The `workflow / job` name a person reads for [check]: the job alone when it
/// is its own workflow (an external check with no workflow behind it).
String checkFullName(CheckRun check) {
  final workflow = workflowNameFor(check);
  final job = jobNameFor(check);
  return workflow == job ? job : '$workflow / $job';
}
