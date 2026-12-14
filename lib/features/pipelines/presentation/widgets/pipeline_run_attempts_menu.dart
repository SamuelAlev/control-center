import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_run_attempts.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_status_visuals.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Switches between the attempts of ONE run, newest first.
///
/// A retry (and a crash-resume that re-fires steps) re-opens the run's own
/// row instead of minting a second run, so "what happened the first time" is
/// a question about this page, not about another one. Each entry names an
/// attempt with how it ended, when it started and how long it was active;
/// picking one shows the page as that attempt left it (`?attempt=`), and the
/// newest goes back to the run as it is. Other runs of the same pipeline are
/// the queue's job, not this menu's.
///
/// A run on its first attempt has nothing to switch to, so it draws nothing.
class PipelineRunAttemptsMenu extends StatelessWidget {
  /// Creates a [PipelineRunAttemptsMenu] for [run].
  const PipelineRunAttemptsMenu({
    super.key,
    required this.run,
    this.viewedNumber,
  });

  /// The run whose attempts are listed.
  final PipelineRun run;

  /// The superseded attempt the page is showing, or null when it shows the
  /// one the run is on.
  final int? viewedNumber;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final now = DateTime.now();
    final attempts = pipelineRunAttemptEntries(run, now).reversed.toList();
    if (attempts.length < 2) {
      return const SizedBox.shrink();
    }
    final shown = viewedNumber ?? run.attemptCount;

    return CcMenu(
      semanticLabel: l10n.pipelineRunAttempts,
      minWidth: 240,
      maxWidth: 380,
      targetAnchor: AlignmentDirectional.bottomEnd,
      followerAnchor: AlignmentDirectional.topEnd,
      items: [
        for (final attempt in attempts)
          CcMenuItem(
            label: _entryLabel(attempt, now, l10n),
            icon: attempt.wasInterrupted
                ? AppIcons.circleAlert
                : pipelineRunStatusIcon(attempt.status),
            selected: attempt.number == shown,
            onSelected: () => GoRouter.of(context).go(
              pipelineRunRoute(
                run.workspaceId,
                run.id,
                attempt: attempt.isCurrent ? null : attempt.number,
              ),
            ),
          ),
      ],
      target: CcTooltip(
        message: l10n.pipelineRunAttempts,
        // Inert by construction: CcMenu supplies the tap, and a target that
        // handles its own would swallow the toggle.
        child: Container(
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            border: Border.all(color: t.borderSecondary),
            borderRadius: AppRadii.brSm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(AppIcons.clock, size: 14, color: t.fgSecondary),
              const SizedBox(width: 4),
              Icon(AppIcons.chevronDown, size: 14, color: t.fgQuaternary),
            ],
          ),
        ),
      ),
    );
  }

  /// One row: which attempt, how it ended, when it started, how long it was
  /// active.
  String _entryLabel(
    PipelineRunAttemptEntry attempt,
    DateTime now,
    AppLocalizations l10n,
  ) {
    final status = attempt.wasInterrupted
        ? l10n.pipelineStepAttemptInterrupted
        : pipelineRunStatusLabel(attempt.status, l10n);
    return [
      l10n.pipelineRunAttempt(attempt.number),
      status,
      formatPipelineRelative(attempt.startedAt, now, l10n),
      if (attempt.status != PipelineRunStatus.queued)
        formatPipelineDurationCoarse(attempt.activeDuration),
    ].join(' · ');
  }
}
