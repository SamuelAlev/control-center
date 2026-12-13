import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_filter_rail.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_runs_pane.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/pipelines/providers/pipeline_run_history_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The pipeline runs queue: the inbox's shape — a left rail of status filters
/// (all / running / failed, each with its live count) beside a table of runs.
///
/// The list is a list, paged. Its head is the workspace's live runs, so a new
/// run lands on top; below them it loads the older history a page at a time
/// as the reader scrolls. The rail counts the whole history, not what is
/// loaded.
/// Opening a run navigates to its own page ([pipelineRunRoute]) rather than
/// docking a detail pane here, so the run's graph gets the full width instead
/// of sharing it with a rail it never needed.
class PipelinesScreen extends ConsumerStatefulWidget {
  /// Creates a [PipelinesScreen].
  const PipelinesScreen({super.key});

  @override
  ConsumerState<PipelinesScreen> createState() => _PipelinesScreenState();
}

class _PipelinesScreenState extends ConsumerState<PipelinesScreen> {
  /// Width of the filter rail — the inbox / PR-queue rail width.
  static const double _railWidth = 224;

  PipelineRunFilter _filter = PipelineRunFilter.all;

  /// The row under the keyboard cursor. Never a selection: Enter opens the run
  /// and leaves the page.
  String? _focusedRunId;

  /// Moves the keyboard cursor [delta] rows within [visible].
  void _moveFocus(List<PipelineRun> visible, int delta) {
    if (visible.isEmpty) {
      return;
    }
    final current = visible.indexWhere((r) => r.id == _focusedRunId);
    final next = (current < 0 ? 0 : current + delta).clamp(
      0,
      visible.length - 1,
    );
    setState(() => _focusedRunId = visible[next].id);
  }

  void _openRun(PipelineRun run) =>
      context.go(pipelineRunRoute(run.workspaceId, run.id));

  /// How many runs [filter] holds: the server's count over the whole
  /// history ([totals]), never less than what the live list shows.
  static int _count(
    PipelineRunFilter filter,
    Map<PipelineRunStatus, int>? totals,
    List<PipelineRun> live,
  ) {
    final loaded = live.where(filter.matches).length;
    if (totals == null) {
      return loaded;
    }
    final status = filter.status;
    final total = status == null
        ? totals.values.fold(0, (sum, n) => sum + n)
        : totals[status] ?? 0;
    return total > loaded ? total : loaded;
  }

  void _openFocused(List<PipelineRun> visible) {
    if (visible.isEmpty) {
      return;
    }
    final run = visible.firstWhere(
      (r) => r.id == _focusedRunId,
      orElse: () => visible.first,
    );
    _openRun(run);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return PageWrapper(
        title: l10n.pipelinesScreenTitle,
        subtitle: l10n.pipelinesScreenSubtitle,
        child: Center(child: Text(l10n.pipelinesNoActiveWorkspace)),
      );
    }
    final runsAsync = ref.watch(workspacePipelineRunsProvider(workspaceId));
    final isDemo = ref.watch(isDemoServerProvider);
    // Friendly names for the run rows: templateId → human-readable name.
    final templatesAsync = ref.watch(pipelineTemplatesProvider(workspaceId));
    final templateNames = {
      if (!templatesAsync.hasError)
        for (final t in templatesAsync.value ?? const <PipelineDefinition>[])
          t.templateId: t.name,
    };
    ref.watch(pipelineClockProvider); // tick for live duration display

    return PageWrapper(
      title: l10n.pipelinesScreenTitle,
      subtitle: l10n.pipelinesScreenSubtitle,
      actions: [
        if (!isDemo)
          CcButton(
            onPressed: () => context.go(runPipelineRoute(workspaceId)),
            icon: AppIcons.play,
            size: CcButtonSize.sm,
            child: Text(l10n.pipelinesRunPipeline),
          ),
      ],
      child:
          (!runsAsync.hasError && runsAsync.hasValue
                  ? AsyncValue<List<PipelineRun>>.data(runsAsync.requireValue)
                  : runsAsync)
              .when(
                loading: () => _RunsLoadingSkeleton(tokens: tokens),
                error: (e, _) =>
                    Center(child: Text(l10n.pipelinesLoadError(e.toString()))),
                data: (runs) {
                  if (runs.isEmpty) {
                    return _EmptyState(l10n: l10n, tokens: tokens);
                  }
                  final status = _filter.status;
                  final visible =
                      ref.watch(
                        pipelineRunListProvider((
                          workspaceId: workspaceId,
                          status: status,
                        )),
                      ) ??
                      runs.where(_filter.matches).toList();
                  // The server's count of the whole history; until it
                  // arrives (or on a server without it), what is loaded.
                  final totals = ref
                      .watch(pipelineRunStatusCountsProvider(workspaceId))
                      .value;
                  final counts = {
                    for (final f in PipelineRunFilter.values)
                      f: _count(f, totals, runs),
                  };
                  final history = ref.watch(
                    pipelineRunHistoryProvider(workspaceId),
                  );
                  final hasMore =
                      history.hasMore(status) &&
                      (totals == null || counts[_filter]! > visible.length);
                  // Numbered over every run, not `visible`: filtering to "running"
                  // hides part of a queue, and renumbering what is left would promise
                  // a "next" that is third in line.
                  final queuePositions = pipelineQueuePositions(runs);
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: _railWidth,
                          child: SingleChildScrollView(
                            child: PipelineRunFilterRail(
                              counts: counts,
                              selected: _filter,
                              onSelect: (f) => setState(() => _filter = f),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xl),
                        Expanded(
                          child: visible.isEmpty && !hasMore
                              ? _EmptyFilterState(l10n: l10n, tokens: tokens)
                              : PipelineRunsPane(
                                  filter: _filter,
                                  visible: visible,
                                  hasMore: hasMore,
                                  onLoadMore: () => ref
                                      .read(
                                        pipelineRunHistoryProvider(
                                          workspaceId,
                                        ).notifier,
                                      )
                                      .loadOlder(status),
                                  queuePositions: queuePositions,
                                  focusedRunId: _focusedRunId,
                                  templateNames: templateNames,
                                  onMoveFocus: (delta) =>
                                      _moveFocus(visible, delta),
                                  onOpenFocused: () => _openFocused(visible),
                                  onOpen: _openRun,
                                ),
                        ),
                      ],
                    ),
                  );
                },
              ),
    );
  }
}

/// Empty state when no pipeline runs exist.
class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.l10n, required this.tokens});

  final AppLocalizations l10n;
  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppIcons.gitBranch, size: 40, color: tokens.fgQuaternary),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.pipelinesEmpty,
            style: TextStyle(
              color: tokens.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.pipelinesEmptyHint,
            style: TextStyle(color: tokens.textTertiary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

/// Shown in the content pane when the active filter matches no runs.
class _EmptyFilterState extends StatelessWidget {
  const _EmptyFilterState({required this.l10n, required this.tokens});

  final AppLocalizations l10n;
  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.panel,
        borderRadius: AppRadii.brMd,
        border: Border.all(color: tokens.borderSecondary),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Center(
          child: Text(
            l10n.pipelineRunFilterEmpty,
            textAlign: TextAlign.center,
            style: TextStyle(color: tokens.textTertiary, fontSize: 13),
          ),
        ),
      ),
    );
  }
}

/// Loading placeholder: the rail's entries beside a few table rows.
class _RunsLoadingSkeleton extends StatelessWidget {
  const _RunsLoadingSkeleton({required this.tokens});

  final DesignSystemTokens tokens;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 224,
            child: Column(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  _SkeletonBar(tokens: tokens, height: 14),
                  const SizedBox(height: AppSpacing.md),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xl),
          Expanded(
            child: Column(
              children: [
                for (var i = 0; i < 6; i++) ...[
                  _SkeletonBar(tokens: tokens, height: 36),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A single rounded skeleton placeholder block.
class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.tokens, required this.height});

  final DesignSystemTokens tokens;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: AppRadii.brSm,
      ),
    );
  }
}
