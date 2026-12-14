import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_run_attempts.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_label.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:collection/collection.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_canvas.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_meta_strip.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_work_notices.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/inline_load_error.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// One pipeline run, full width: a meta strip (start, active duration, step
/// progress, retry / delete) over the run's graph.
///
/// Deliberately not a split with the runs list — the list is its own page
/// ([pipelinesRoute]), reached back through the breadcrumb. The run's name and
/// status live in that breadcrumb rather than in a page title, so the graph
/// starts at the top of the viewport instead of below a header that repeats what
/// the title bar already says.
class PipelineRunDetailScreen extends ConsumerStatefulWidget {
  /// Creates a [PipelineRunDetailScreen].
  const PipelineRunDetailScreen({super.key, required this.runId, this.attempt});

  /// The run to show.
  final String runId;

  /// Which attempt of the run to show (`?attempt=`), 1-based. Null, the
  /// attempt the run is on, or one nothing recorded: the run as it is now.
  final int? attempt;

  @override
  ConsumerState<PipelineRunDetailScreen> createState() =>
      _PipelineRunDetailScreenState();
}

class _PipelineRunDetailScreenState
    extends ConsumerState<PipelineRunDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final runAsync = ref.watch(pipelineRunProvider(widget.runId));
    if (runAsync.hasError) {
      return InlineLoadError(runAsync.error!);
    }
    final run = runAsync.value;
    final stepsAsync = ref.watch(pipelineStepRunsForRunProvider(widget.runId));
    if (stepsAsync.hasError) {
      return InlineLoadError(stepsAsync.error!);
    }
    final liveStepRuns = stepsAsync.value ?? const <PipelineStepRun>[];
    ref.watch(pipelineClockProvider); // tick for live duration display
    if (run == null && runAsync.isLoading) {
      return _RunDetailSkeleton(tokens: tokens);
    }
    // A run draws the graph it was pinned to when it started.
    final definition = run?.templateSnapshot;
    if (run == null || definition == null) {
      return Center(
        child: Text(
          l10n.pipelinesNoSteps,
          style: TextStyle(color: tokens.textTertiary),
        ),
      );
    }
    // An earlier attempt is the same page, read as that attempt left it.
    final viewed = pipelineRunAttemptEntries(
      run,
      DateTime.now(),
    ).firstWhereOrNull((e) => e.number == widget.attempt && !e.isCurrent);
    final stepRuns = viewed == null
        ? liveStepRuns
        : pipelineStepRunsAsOfAttempt(run, viewed.number, liveStepRuns);
    final ordered = _orderedSteps(stepRuns, definition);
    final failed = ordered.firstWhereOrNull(
      (s) => s.status == PipelineStepStatus.failed,
    );
    // Land on the failed step (or the last one) so "what happened and why"
    // needs zero clicks; the operator can then pick any node on the canvas.
    final initialSelected =
        failed?.stepId ?? (ordered.isNotEmpty ? ordered.last.stepId : null);

    return Column(
      // Stretch so every section's edge-to-edge rule (meta strip bottom,
      // canvas seam) spans the same full width.
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PipelineRunMetaStrip(
          run: run,
          definition: definition,
          stepRuns: stepRuns,
          tokens: tokens,
          l10n: l10n,
          failedStepLabel: failed == null
              ? null
              : renderStepLabel(
                  definition.step(failed.stepId)?.config.label,
                  state: run.state,
                  trigger: run.triggerPayload,
                  fallback: failed.stepId,
                ),
          failedReason:
              failed?.errorMessage ??
              (viewed == null ? run.errorMessage : viewed.errorMessage),
          viewedAttempt: viewed,
          onRetry: ref.watch(isDemoServerProvider)
              ? null
              : () => ref
                    .read(pipelineEngineProvider)
                    .retry(run.workspaceId, widget.runId),
          onDelete: () => _deleteRun(run),
        ),
        if (viewed == null) PipelineRunWorkNotices(run: run),
        Expanded(
          child: PipelineCanvas(
            definition: definition,
            runId: widget.runId,
            attempt: viewed?.number,
            initialSelectedStepId: initialSelected,
          ),
        ),
      ],
    );
  }

  /// Latest run per step, dropping the terminal sentinel, ordered by start.
  List<PipelineStepRun> _orderedSteps(
    List<PipelineStepRun> runs,
    PipelineDefinition def,
  ) {
    final latest = <String, PipelineStepRun>{};
    for (final sr in runs) {
      final prev = latest[sr.stepId];
      if (prev == null || sr.startedAt.isAfter(prev.startedAt)) {
        latest[sr.stepId] = sr;
      }
    }
    return latest.values
        .where((sr) => def.step(sr.stepId)?.kind != StepKind.terminal)
        .toList()
      ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
  }

  Future<void> _deleteRun(PipelineRun run) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCcDialog<bool>(
      context: context,
      builder: (ctx) => CcDialog(
        title: l10n.deletePipelineRun,
        content: Text(l10n.deletePipelineRunConfirm(run.templateId)),
        actions: [
          CcButton(
            onPressed: () => Navigator.pop(ctx, false),
            variant: CcButtonVariant.secondary,
            child: Text(l10n.cancel),
          ),
          CcButton(
            onPressed: () => Navigator.pop(ctx, true),
            variant: CcButtonVariant.destructive,
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    try {
      await ref
          .read(pipelineRunRepositoryProvider)
          .deleteRun(run.workspaceId, run.id);
      if (!mounted) {
        return;
      }
      // The run this page is about is gone — fall back to the queue rather than
      // sitting on a dead id.
      context.go(pipelinesRoute(run.workspaceId));
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      CcToastScope.of(context).show(
        l10n.errorDeletingPipelineRun('$e'),
        variant: CcToastVariant.danger,
      );
    }
  }
}

/// Loading placeholder for the run page.
class _RunDetailSkeleton extends StatelessWidget {
  const _RunDetailSkeleton({required this.tokens});

  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonBar(tokens: tokens, height: 12, width: 320),
          const SizedBox(height: AppSpacing.xl),
          for (var i = 0; i < 3; i++) ...[
            _SkeletonBar(tokens: tokens, height: 40),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}

/// A single rounded skeleton placeholder block.
class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({
    required this.tokens,
    required this.height,
    this.width = double.infinity,
  });

  final DesignSystemTokens tokens;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: AppRadii.brSm,
      ),
    );
  }
}
