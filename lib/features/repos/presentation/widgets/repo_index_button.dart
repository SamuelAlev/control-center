import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/repos/providers/repo_index_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_hover_reveal.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Compact per-repo "index code" action: a button that starts the `index_code`
/// pipeline, becomes a small progress loader (N/M files) while it runs, then a
/// status icon — indexed ✓ / grammars-missing ⚠ / failed ⚠. Tapping re-runs.
///
/// Sits among a row's hover actions, but only the resting states wait for
/// [rowActive]: a queued or running index and a warning are news the user
/// should not have to hover to find.
class RepoIndexButton extends ConsumerStatefulWidget {
  /// Creates a [RepoIndexButton].
  const RepoIndexButton({
    required this.repo,
    required this.workspaceId,
    required this.rowActive,
    super.key,
  });

  /// The repo to index.
  final Repo repo;

  /// Workspace whose `index_code` pipeline to run.
  final String workspaceId;

  /// Whether the row holding this button is hovered or focused.
  final bool rowActive;

  @override
  ConsumerState<RepoIndexButton> createState() => _RepoIndexButtonState();
}

class _RepoIndexButtonState extends ConsumerState<RepoIndexButton> {
  static const String _pipelineId = IndexCodePipeline.id;

  String? _runId;
  bool _starting = false;

  Future<void> _start() async {
    if (_starting || ref.read(isDemoServerProvider)) {
      return;
    }
    setState(() => _starting = true);
    try {
      final run = await ref
          .read(pipelineEngineProvider)
          .start(
            _pipelineId,
            workspaceId: widget.workspaceId,
            triggerEventType: 'RepoAdded',
            triggerPayload: {
              'repo_id': widget.repo.id,
              'repo_local_path': widget.repo.path,
              // A re-index of a repo that was analyzed when it was added.
              IndexCodePipeline.analyzeInputKey: false,
            },
            dedupKey: widget.repo.id,
          );
      // Dedup: a run is already active for this repo — attach to it.
      final runId =
          run?.id ??
          (await ref
                  .read(pipelineRunRepositoryProvider)
                  .activeForDedupKey(
                    pipelineId: _pipelineId,
                    workspaceId: widget.workspaceId,
                    dedupKey: widget.repo.id,
                  ))
              ?.id;
      if (mounted) {
        setState(() {
          _runId = runId;
          _starting = false;
        });
      }
    } on Object catch (e, st) {
      AppLog.e(
        'RepoIndex',
        'failed to start indexing ${widget.repo.id}',
        e,
        st,
      );
      if (mounted) {
        setState(() => _starting = false);
      }
    }
  }

  Future<void> _cancel() async {
    final runId = _runId;
    if (runId == null) {
      return;
    }
    await ref
        .read(pipelineEngineProvider)
        .cancel(ref.requireWorkspaceId(), runId);
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(isDemoServerProvider)) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;

    Widget idleButton() => SettingsHoverReveal(
      active: widget.rowActive,
      child: _IconAction(
        icon: AppIcons.scanSearch,
        color: tokens.textTertiary,
        tooltip: l10n.indexCode,
        onPress: _start,
      ),
    );

    if (_starting && _runId == null) {
      return const CcSpinner(size: 14);
    }

    final runId = _runId;
    if (runId == null) {
      return idleButton();
    }

    final run = ref.watch(pipelineRunProvider(runId)).asData?.value;

    // Waiting behind the pipeline's concurrency cap. A spinner here would
    // report work that is not happening — the run has not started and there is
    // no progress to show — so it reads as a wait, with the same cancel.
    if (run?.status == PipelineRunStatus.queued) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppIcons.clock, size: 14, color: tokens.textTertiary),
          const SizedBox(width: 6),
          Text(
            l10n.pipelineStatusQueued,
            style: CcTypography.caption.copyWith(color: tokens.textTertiary),
          ),
          _IconAction(
            icon: AppIcons.x,
            color: tokens.textTertiary,
            tooltip: l10n.cancel,
            onPress: _cancel,
          ),
        ],
      );
    }

    // Run loading, or actively running → progress loader.
    if (run == null || !run.isTerminal) {
      final progress = ref
          .watch(repoIndexProgressProvider(runId))
          .asData
          ?.value;
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CcSpinner(size: 14),
          if (progress != null && progress.total > 0) ...[
            const SizedBox(width: 6),
            Text(
              '${progress.done}/${progress.total}',
              style: CcTypography.caption.copyWith(color: tokens.textTertiary),
            ),
          ],
          _IconAction(
            icon: AppIcons.x,
            color: tokens.textTertiary,
            tooltip: l10n.cancel,
            onPress: _cancel,
          ),
        ],
      );
    }

    // Cancelled → offer to run again.
    if (run.status == PipelineRunStatus.cancelled) {
      return idleButton();
    }

    final summary = run.state['index_summary'];
    final nativeAvailable =
        summary is Map && summary['nativeAvailable'] == true;
    final symbols = summary is Map && summary['symbols'] is int
        ? summary['symbols'] as int
        : 0;

    if (run.status == PipelineRunStatus.completed && nativeAvailable) {
      return SettingsHoverReveal(
        active: widget.rowActive,
        child: _IconAction(
          icon: AppIcons.circleCheck,
          color: tokens.textPrimary,
          tooltip: l10n.indexedSymbolsCount(symbols),
          onPress: _start,
        ),
      );
    }
    if (run.status == PipelineRunStatus.completed) {
      // Completed but nothing indexed — grammars aren't installed.
      return _IconAction(
        icon: AppIcons.triangleAlert,
        color: tokens.warn,
        tooltip: l10n.indexNoGrammars,
        onPress: _start,
      );
    }

    // Failed.
    return _IconAction(
      icon: AppIcons.triangleAlert,
      color: tokens.danger,
      tooltip: l10n.indexFailed,
      onPress: _start,
    );
  }
}

class _IconAction extends StatelessWidget {
  const _IconAction({
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onPress,
  });

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return CcIconButton(
      icon: icon,
      color: color,
      size: CcButtonSize.sm,
      tooltip: tooltip,
      onPressed: onPress,
    );
  }
}
