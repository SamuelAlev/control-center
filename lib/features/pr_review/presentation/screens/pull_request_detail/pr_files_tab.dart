import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/sources/pr_diff_source.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_diff_scope_notifier.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/utils/scoped_diff_files.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_clone_progress_card.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_files_truncated_notice.dart';
import 'package:control_center/features/pr_review/providers/pr_inline_comments_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_viewed_files_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Files tab.
class FilesTab extends ConsumerWidget {
  /// Creates a [FilesTab].
  const FilesTab({
    super.key,
    required this.pr,
    required this.prRef,
    required this.allFiles,
    required this.commits,
    required this.comments,
    required this.isLoading,
    required this.error,
    required this.diffKey,
    this.splitView = false,
    this.onRequestSidebarSearch,
    this.onShowFileTree,
    this.onOpenFileInEditor,
  });

  /// The pull request.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  /// All files changed in the PR.
  final List<PrFile> allFiles;

  /// All commits in the PR.
  final List<PrCommit> commits;

  /// All review comments.
  final List<PrCodeReviewComment> comments;

  /// Whether data is still loading.
  final bool isLoading;

  /// Load error, if any.
  final Object? error;

  /// Key for the diff view widget.
  final GlobalKey<PrDiffViewState> diffKey;

  /// Whether split (side-by-side) view is active.
  final bool splitView;

  /// ⌘F → open the sidebar's "search in files" mode (returns true when handled;
  /// false falls back to the floating in-diff search).
  final bool Function()? onRequestSidebarSearch;

  /// `t` → switch the sidebar back to the file tree.
  final VoidCallback? onShowFileTree;

  /// Opens a file (repo-relative path) in an editable tab (the file header's
  /// "open in editor" action).
  final void Function(String path, {int? line})? onOpenFileInEditor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = ref.watch(prDiffScopeProvider);
    final scoped = scope.isScoped;

    // Clone progress is only meaningful while we have no file list at
    // all. Watching [prFilesLoadProvider] here starts the full-patch
    // subscription — keep that off the first Diff frame when Overview
    // already supplied the metadata index via [allFiles].
    final filesLoad = allFiles.isEmpty
        ? ref.watch(prFilesLoadProvider(prRef))
        : const AsyncValue<PrFilesLoad>.data(
            PrFilesLoad(files: [], isComplete: true),
          );
    final clonePhase = filesLoad.value?.clonePhase;
    final cloneMessage = filesLoad.value?.cloneMessage ?? '';

    final scopedResult = watchScopedDiffFiles(
      ref,
      pr: prRef,
      scope: scope,
      commits: commits,
      allFiles: allFiles,
      isLoading: isLoading,
      error: error,
    );

    final files = sortFilesByTreeOrder(scopedResult.files);
    final effectiveLoading = scopedResult.isLoading;
    final effectiveError = scopedResult.error;

    // Show clone-progress card while the local-git pipeline is running
    // and we don't have files yet.
    if (!scoped &&
        clonePhase != null &&
        clonePhase != ClonePhase.ready &&
        clonePhase != ClonePhase.error &&
        files.isEmpty) {
      return SliverToBoxAdapter(
        child: PrCloneProgressCard(
          phase: clonePhase,
          message: cloneMessage,
          fileCount: pr.changedFiles,
        ),
      );
    }

    if (clonePhase == ClonePhase.error && files.isEmpty) {
      return SliverToBoxAdapter(
        child: SectionError(
          error: filesLoad.error ?? filesLoad.value?.error ?? 'Clone failed',
        ),
      );
    }

    if (effectiveLoading && files.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: PrDiffSkeleton(),
        ),
      );
    }
    if (effectiveError != null && files.isEmpty) {
      return SliverToBoxAdapter(child: SectionError(error: effectiveError));
    }

    // Read directly from the repository stream rather than going through
    // `prFileContentProvider(...).future`. The Riverpod StreamProvider's
    // `.future` getter races with the SWR cache yield — when the cached
    // value is yielded before the internal listener attaches, `.future`
    // never sees it and hangs forever. `.first` on the stream is reliable.
    final repo = ref.read(prRepositoryProvider(prRef));
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final selectedShas = scope.selectedShas;
    final imageHeadRef = selectedShas.length == 1
        ? selectedShas.first
        : pr.headSha;
    final fetcher = pr.headSha.isEmpty || repo == null
        ? null
        : (String path) => repo
              .watchFileContent(path, pr.headSha)
              .first
              .timeout(const Duration(seconds: 15));
    final resolveImageDiff = repo?.resolveImageDiff;
    // Listened to for as long as this tab holds the controller: with nothing
    // unsent it lives only while something follows it.
    ref.listen(prInlineCommentsControllerProvider(prRef), (_, _) {});
    final inlineCommentsController = ref.read(
      prInlineCommentsControllerProvider(prRef).notifier,
    );
    final issueCommentsAsync = ref.watch(prIssueCommentsProvider(prRef));
    final issueComments = issueCommentsAsync.value ?? const [];

    // Capture the scope notifier here so the callbacks below don't close
    // over `ref`. The diff view stashes [onToggleViewed] in its State and
    // may invoke it after this element has been deactivated (e.g. when the
    // keyboard handler fires during a tab/route transition) and `ref.read`
    // from an unmounted element throws.
    final scopeNotifier = ref.read(prDiffScopeProvider.notifier);
    // Listened to, so the toggles live as long as this tab even with the file
    // tree closed, without a toggle rebuilding the whole diff.
    ref.listen(prViewedOverridesProvider(prRef), (_, _) {});
    final viewedOverrides = ref.read(prViewedOverridesProvider(prRef).notifier);
    final repoId = prRepoIdFor(ref, pr);
    final spaceId = ref.watch(prSpaceProvider(PrSpaceKey.of(pr))).value;

    final diff = PrDiffView(
      key: diffKey,
      files: files,
      comments: comments,
      commits: commits,
      selectedCommitShas: scope.selectedShas,
      onCommitSelectionChanged: scopeNotifier.updateSelection,
      fetchFileContent: fetcher,
      inlineCommentsController: inlineCommentsController,
      issueComments: issueComments,
      showToolbar: false,
      splitView: splitView,
      totalCommitsCount: pr.commitsCount,
      onRequestSidebarSearch: onRequestSidebarSearch,
      onShowFileTree: onShowFileTree,
      onOpenFileInEditor: onOpenFileInEditor,
      workspaceId: workspaceId,
      repoId: repoId,
      spaceId: spaceId,
      resolveImageDiff: resolveImageDiff,
      imageDiffBaseRef: pr.baseSha,
      imageDiffHeadRef: imageHeadRef,
      onToggleViewed: ({required path, required viewed}) {
        // The file tree fades the row from this; the diff already flipped.
        viewedOverrides.set(path, viewed: viewed);
        if (pr.externalId.isEmpty) {
          return;
        }

        repo?.markFileAsViewed(
          prNumber: prRef.number,
          externalId: pr.externalId,
          path: path,
          viewed: viewed,
        );
      },
    );
    // The forge capped its listing: say the diff is partial, never present
    // it as the whole change.
    if (scoped || !ref.watch(prFilesTruncatedProvider(prRef))) {
      return diff;
    }
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: PrFilesTruncatedNotice(
            forge:
                ref.watch(prRepoRowProvider(prRef))?.forge ??
                prRef.forge ??
                ForgeHost.github,
            shownCount: allFiles.length,
            htmlUrl: pr.htmlUrl,
          ),
        ),
        diff,
      ],
    );
  }
}

/// Section error.
class SectionError extends StatelessWidget {
  /// Creates a [SectionError].
  const SectionError({super.key, required this.error});

  /// The error to display.
  final Object error;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            AppIcons.triangleAlert,
            size: 32,
            color: tokens.textErrorPrimary,
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).failedToLoad,
            style: CcTypography.body.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            error.toString(),
            style: CcTypography.caption.copyWith(color: tokens.textTertiary),
          ),
        ],
      ),
    );
  }
}
