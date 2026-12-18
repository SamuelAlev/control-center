import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/artifacts/presentation/widgets/artifact_detail_view.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_canvas.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_status_badge.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_artifact_actions.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_findings_filters.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_report_header.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_stale_banner.dart';
import 'package:control_center/features/pr_review/presentation/widgets/ask_ai_review_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_accordion_list.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_run_providers.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The PR review tab: the review pipeline's live progress while it works, then
/// the artifact it published, with the actions on it.
///
/// One tab with two states rather than two surfaces, because they are the same
/// thing at two times: you press "Ask AI", you watch it work, you read what it
/// produced. The output is an ORDINARY conversation artifact — the consolidating
/// agent publishes it with `publish_artifact` into the review space — so this
/// renders it through the same [ArtifactDetailView] a chat bubble opens. There
/// is no review-shaped copy of the artifact system.
class PrReviewArtifactTab extends ConsumerWidget {
  /// Creates a [PrReviewArtifactTab].
  const PrReviewArtifactTab({
    super.key,
    required this.pr,
    required this.prRef,
    required this.onFixConversation,
  });

  /// The pull request under review.
  final PullRequest pr;

  /// The pull request's address, as the page that hosts this tab resolved
  /// it.
  final PrRef prRef;

  /// Shows the conversation a "fix findings" run was started in.
  final ValueChanged<String> onFixConversation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keyed on repo + number, never on the PR's forge id: that field is empty
    // on everything the REST path returns, so an id-keyed lookup reported "no
    // review yet" for a pull request that had a finished one.
    final key = (repoFullName: pr.repoFullName, prNumber: pr.number);
    final assoc = ref.watch(prReviewAssociationProvider(key));
    final run = ref.watch(prReviewRunProvider(key));
    final artifact = ref.watch(prReviewArtifactProvider(assoc?.spaceId));
    // A start that has been asked for but has not produced a run yet. Pressing
    // "Ask AI" opens this tab immediately and the server does not answer until
    // the PR's worktree is provisioned, so this window is real and can be long.
    final starting = ref.watch(prReviewStarterProvider).contains(key);

    // The artifact is the point, so it wins as soon as one exists — including
    // while a LATER run is under way, where blanking the last review to show a
    // progress list would take away the thing being re-checked.
    if (artifact != null) {
      return _PublishedReview(
        pr: pr,
        prRef: prRef,
        workProductId: artifact.id,
        spaceId: assoc?.spaceId,
        onFixConversation: onFixConversation,
        // A re-review counts as under way from the press, not from the run
        // row — otherwise the actions bar keeps offering "Ask AI" through the
        // provisioning wait and a second press starts a second review.
        rerunning:
            starting ||
            (run != null && run.status == PipelineRunStatus.running),
      );
    }
    // Whether a report exists is not known until the server has answered.
    // Falling through here showed the canvas (or the never-reviewed CTA) over
    // a pull request that already had a report.
    if (!ref.watch(prReviewArtifactAnsweredProvider(key))) {
      return const Center(child: CcSpinner(size: 24));
    }
    if (run == null) {
      // Showing the never-reviewed CTA through the starting window would read
      // as "nothing happened" and invite that same second start.
      return starting ? const _Starting() : _NotStarted(pr: pr);
    }
    return _RunProgress(pr: pr, run: run);
  }
}

/// A review has been asked for and the run has not appeared yet: the server is
/// still preparing this pull request's worktree.
class _Starting extends StatelessWidget {
  const _Starting();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CcSpinner(size: 24),
            const SizedBox(height: 16),
            Text(
              l10n.prReviewStarting,
              style: CcTypography.title.copyWith(color: ds.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.prReviewStartingBody,
              textAlign: TextAlign.center,
              style: CcTypography.caption.copyWith(color: ds.textTertiary),
            ),
          ],
        ),
      ),
    );
  }
}

/// No review has run for this pull request yet.
class _NotStarted extends StatelessWidget {
  const _NotStarted({required this.pr});

  final PullRequest pr;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem!;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.sparkles, size: 48, color: ds.textTertiary),
            const SizedBox(height: 16),
            Text(
              l10n.aiReview,
              style: CcTypography.title.copyWith(color: ds.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.reviewHubIntroBody,
              textAlign: TextAlign.center,
              style: CcTypography.caption.copyWith(color: ds.textTertiary),
            ),
            const SizedBox(height: 24),
            AskAiReviewButton(pr: pr),
          ],
        ),
      ),
    );
  }
}

/// The review while it runs: the pipeline's own canvas, live.
///
/// The same surface the pipeline run screen shows, because it IS the same run —
/// clickable nodes carrying each step's status and duration, and the step
/// detail beside them. What was here before was a status badge over a list of
/// raw step ids ("trigger", "setup"), which told a waiting reader neither where
/// the review had got to nor what any of it meant.
class _RunProgress extends ConsumerWidget {
  const _RunProgress({required this.pr, required this.run});

  final PullRequest pr;
  final PipelineRun run;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final pipelines = ref
        .watch(pipelinesProvider(run.workspaceId))
        .value;
    final definition = pipelines
        ?.where((t) => t.pipelineId == run.pipelineId)
        .firstOrNull;
    // Ticks the live durations on the nodes.
    ref.watch(pipelineClockProvider);
    // Land on whatever is running, so opening the tab mid-review shows the
    // step being waited on rather than an unselected graph.
    final steps =
        ref.watch(pipelineStepRunsForRunProvider(run.id)).value ??
        const <PipelineStepRun>[];
    // Nothing is running in a run that has ended; a step that says so is a
    // snapshot from before it did.
    final active = run.status.isTerminal
        ? null
        : steps
              .where((s) => s.status == PipelineStepStatus.running)
              .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              PipelineStatusBadge.forRun(status: run.status),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  run.status == PipelineRunStatus.failed
                      ? (run.errorMessage ?? l10n.prReviewFailed)
                      : l10n.prReviewRunning,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: CcTypography.bodySm.copyWith(
                    color: run.status == PipelineRunStatus.failed
                        ? ds.fgErrorPrimary
                        : ds.textSecondary,
                  ),
                ),
              ),
              if (run.status != PipelineRunStatus.running)
                AskAiReviewButton(pr: pr),
            ],
          ),
        ),
        const CcDivider(),
        Expanded(
          child: definition == null
              ? const Center(child: CcSpinner())
              : PipelineCanvas(
                  definition: definition,
                  runId: run.id,
                  runStatus: run.status,
                  initialSelectedStepId: active?.stepId,
                ),
        ),
      ],
    );
  }
}

/// The finished review: its artifact, its findings, and what you can do with
/// them.
///
/// The artifact is the report; the findings are the anchored, actionable half —
/// each with its code, its thread and its own fix / comment / dismiss actions.
/// With room they sit side by side, report at the start edge and findings (under
/// their filters) at the end, each scrolling on its own so a finding can be
/// acted on with the paragraph about it still in view. Without room they stack
/// into one scroll: report, filters, findings.
class _PublishedReview extends ConsumerStatefulWidget {
  const _PublishedReview({
    required this.pr,
    required this.prRef,
    required this.workProductId,
    required this.spaceId,
    required this.onFixConversation,
    required this.rerunning,
  });

  final PullRequest pr;
  final PrRef prRef;
  final String workProductId;
  final String? spaceId;
  final ValueChanged<String> onFixConversation;

  /// A newer review is in flight over this artifact.
  final bool rerunning;

  @override
  ConsumerState<_PublishedReview> createState() => _PublishedReviewState();
}

class _PublishedReviewState extends ConsumerState<_PublishedReview> {
  final _accordion = ReviewAccordionController();

  /// The report and the findings move between parents when the tab crosses
  /// the column breakpoint. Global keys carry their state across, so resizing
  /// a window neither reloads the artifact nor drops a half-written reply.
  final _reportKey = GlobalKey();
  final _findingsKey = GlobalKey();

  /// Below this the two columns stop earning their split and stack.
  static const double _columnsBreakpoint = 960;

  /// The report's reading measure: its cap when stacked, and the most its
  /// column starts out at.
  static const double _reportMaxWidth = 740;
  static const double _reportMinWidth = 380;
  static const double _findingsMinWidth = 440;

  @override
  void dispose() {
    _accordion.dispose();
    super.dispose();
  }

  /// Starts a fresh review at the workspace's default level.
  ///
  /// Deliberately not the level picker: someone acting on a staleness warning
  /// wants the review they already had, against the code as it stands now.
  Future<void> _rerunReview() async {
    final l10n = AppLocalizations.of(context);
    final toaster = CcToastScope.of(context);
    try {
      await ref.read(prReviewStarterProvider.notifier).start(pr: widget.pr);
      if (mounted) {
        toaster.show(l10n.reviewHubStarted, variant: CcToastVariant.success);
      }
    } on Object catch (e) {
      if (mounted) {
        toaster.show(
          l10n.failedToStartAiReview('$e'),
          variant: CcToastVariant.danger,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final spaceId = widget.spaceId;
    final findings = ref.watch(reviewArtifactFindingsProvider(spaceId));
    final reviewArtifact = ref.watch(reviewArtifactProvider(spaceId));
    final repo = ref.read(prReviewRepositoryProvider);
    // Anchored findings render their own code from the PR head. With no head
    // sha there is nothing to read them from, so the fetcher is simply absent.
    final fetcher = widget.pr.headSha.isEmpty
        ? null
        : (String path) => repo
              .watchFileContent(path, widget.pr.headSha)
              .first
              .timeout(const Duration(seconds: 15));

    // Whichever scroll hosts the report owns its viewport, so the detail view
    // shrink-wraps rather than expanding one of its own into unbounded height.
    // In its own column the report takes whatever width the reader drags it
    // to; stacked, it keeps its reading measure.
    Widget buildReport({double maxWidth = _reportMaxWidth}) => Align(
      key: _reportKey,
      alignment: AlignmentDirectional.topStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ReviewReportHeader(artifact: reviewArtifact, findings: findings),
            ArtifactDetailView(
              workProductId: widget.workProductId,
              ownsScroll: false,
            ),
          ],
        ),
      ),
    );

    if (spaceId == null) {
      return SingleChildScrollView(child: buildReport());
    }

    Widget findingsList({List<Widget> leadingSlivers = const []}) =>
        ReviewAccordionList(
          key: _findingsKey,
          spaceId: spaceId,
          pr: widget.pr,
          prRef: widget.prRef,
          onFixConversation: widget.onFixConversation,
          fetchFileContent: fetcher,
          controller: _accordion,
          leadingSlivers: leadingSlivers,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Above the actions, because it changes what every one of them means:
        // publishing findings about code the author has already replaced is
        // worse than not publishing at all.
        ReviewStaleBanner(
          pr: widget.pr,
          spaceId: spaceId,
          rerunning: widget.rerunning,
          onRerun: _rerunReview,
        ),
        ReviewArtifactActions(
          pr: widget.pr,
          spaceId: spaceId,
          accordion: _accordion,
          rerunning: widget.rerunning,
        ),
        const CcDivider(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              if (width < _columnsBreakpoint) {
                // ONE scroll for the whole review: the report, the filters,
                // then every finding behind it, in reading order.
                return findingsList(
                  leadingSlivers: [
                    SliverToBoxAdapter(child: buildReport()),
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const CcDivider(),
                          ReviewFindingsFilters(spaceId: spaceId),
                          const CcDivider(),
                        ],
                      ),
                    ),
                  ],
                );
              }
              final reportWidth = (width * 0.46).clamp(
                _reportMinWidth,
                _reportMaxWidth,
              );
              return CcResizable(
                axis: Axis.horizontal,
                regions: [
                  CcResizableRegion(
                    initialExtent: reportWidth,
                    minExtent: _reportMinWidth,
                    // Its own position, never the route's primary one: two
                    // columns sharing a controller is an attach assertion.
                    builder: (context) => SingleChildScrollView(
                      primary: false,
                      child: buildReport(maxWidth: double.infinity),
                    ),
                  ),
                  CcResizableRegion(
                    initialExtent: width - reportWidth,
                    minExtent: _findingsMinWidth,
                    builder: (context) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ReviewFindingsFilters(spaceId: spaceId),
                        const CcDivider(),
                        Expanded(child: findingsList()),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
