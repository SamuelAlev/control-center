import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_flyout_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_draft_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_overlay.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The pull request's next actions, at the top of the PR rail above Status:
/// merge (which turns into "Bypass and merge" or "Resolve conflicts" as the
/// branch's state asks) and review (whose label is the viewer's verdict). On a
/// draft the viewer can publish, "Mark ready for review" takes the review
/// slot: publishing is the next step there, not reviewing.
///
/// Each action is the existing flyout trigger: merge, the conflict fix and
/// the review composer keep their own state and submission paths. Below the
/// Overview's two-pane breakpoint the rail stacks under the conversation, so
/// the Overview mounts this block under the title instead (never both).
///
/// Renders nothing, padding included, when no action applies: a merged or
/// closed pull request, or the viewer's own without write access.
class PrSidebarActions extends ConsumerWidget {
  /// Creates a [PrSidebarActions].
  const PrSidebarActions({
    super.key,
    required this.pr,
    required this.prRef,
    this.padding = railPadding,
  });

  /// The inset inside the rail: the sections' 12px content edge, and a
  /// section's gap below it.
  static const EdgeInsetsGeometry railPadding = EdgeInsetsDirectional.fromSTEB(
    12,
    4,
    12,
    PrRailTree.sectionGap,
  );

  /// Content width up to which the actions stack full-width: any rail width,
  /// but not the page-wide slot under the title.
  static const double _stackBelow = 480;

  /// The pull request.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  /// Space around the actions, applied only when there are any.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(prRepoRowProvider(prRef));
    final owner = repo?.remoteOwner ?? '';
    final repoName = repo?.remoteName ?? '';

    final currentLogin = ref.watch(currentUserLoginForPrProvider(prRef));
    final isAuthor =
        currentLogin.isNotEmpty &&
        pr.author?.login.toLowerCase() == currentLogin;
    // `.value`, not `whenOrNull(data:)`: a refetch must not read as "no
    // access" and blink the merge action out.
    final permission = repo == null
        ? null
        : ref.watch(repoPermissionProvider((owner: owner, repo: repoName)));
    final hasWriteAccess = permission?.value?.canWrite ?? false;
    // The permission is a round trip behind the seeded page. Until it
    // answers, the merge slot is held: a merge action arriving late pushed
    // the whole rail down a row.
    final mergePending =
        pr.canMerge &&
        permission != null &&
        !permission.hasValue &&
        !permission.hasError;
    final canToggleDraftState = canToggleDraft(ref, pr, prRef);

    List<Widget> actions({required bool fill}) => <Widget>[
      if (hasWriteAccess && pr.canMerge)
        _MergeAction(
          pr: pr,
          prRef: prRef,
          owner: owner,
          repo: repoName,
          fullWidth: fill,
        )
      else if (mergePending)
        ExcludeSemantics(
          child: PrSkeletonBar(
            width: fill ? double.infinity : 120,
            height: 32,
            radius: AppRadii.sm,
          ),
        ),
      if (pr.isDraft && canToggleDraftState)
        MarkReadyForReviewButton(
          pr: pr,
          prRef: prRef,
          size: CcButtonSize.sm,
          fullWidth: fill,
        )
      // The author cannot review their own pull request; a viewer who is not
      // signed in still gets the composer, whose submit offers the sign-in.
      else if (pr.isOpen && !isAuthor)
        ReviewOverlayButton(
          pr: pr,
          prRef: prRef,
          owner: owner,
          repo: repoName,
          quiet: true,
          size: CcButtonSize.sm,
          fullWidth: fill,
        ),
    ];
    if (actions(fill: false).isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: padding,
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        label: AppLocalizations.of(context).prRailActionsLabel,
        // In the rail the actions stack as full-width rows on the sections'
        // content edges, so they read as part of the rail's list rather than
        // as two ragged buttons floating above it. Under the title (the rail
        // stacked away) there is room for a row, which wraps if it must.
        child: LayoutBuilder(
          builder: (context, constraints) => constraints.maxWidth <= _stackBelow
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.xs,
                  children: actions(fill: true),
                )
              : Wrap(spacing: 8, runSpacing: 8, children: actions(fill: false)),
        ),
      ),
    );
  }
}

/// The merge trigger with the check runs and reviews its readiness reads.
/// Its own widget so only a viewer who can merge subscribes to them.
class _MergeAction extends ConsumerWidget {
  const _MergeAction({
    required this.pr,
    required this.prRef,
    required this.owner,
    required this.repo,
    required this.fullWidth,
  });

  final bool fullWidth;
  final PullRequest pr;
  final PrRef prRef;
  final String owner;
  final String repo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MergeFlyoutButton(
      size: CcButtonSize.sm,
      fullWidth: fullWidth,
      pr: pr,
      prRef: prRef,
      owner: owner,
      repo: repo,
      checks: ref.watch(prCheckRunsProvider(prRef)).value ?? const <CheckRun>[],
      reviews:
          ref.watch(prReviewsProvider(prRef)).value ??
          const <PrReviewSubmission>[],
    );
  }
}
