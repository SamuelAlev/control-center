import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/ports/run_transcript_relay_port.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/features/agents/providers/run_activity_providers.dart';
import 'package:control_center/features/code_mode/presentation/widgets/code_execution_record_link.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/transcript_flow.dart';
import 'package:control_center/features/observability/presentation/widgets/run_activity_stats.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/transcript/widgets/script_record_link.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How close to the bottom of the panel counts as "following" the live tail,
/// in pixels.
const double _kFollowThreshold = 48;

/// One agent run inside `PipelineStepDetailPanel`: its status, cost and the
/// timeline of what it did — reasoning, tool calls and text, in order.
///
/// A step's agent works in a hidden conversation, so this card is where its
/// work is watched. The timeline streams while the run executes and replays
/// the persisted record afterwards. It opens expanded for a run that is
/// working or failed; a finished run shows its last words until expanded.
///
/// The card does not scroll on its own: it grows inside the panel's scroll
/// view and keeps that view pinned to the newest activity while the reader
/// is at the tail, never pulling them back once they scroll up.
class PipelineStepActivityView extends ConsumerStatefulWidget {
  /// Creates a [PipelineStepActivityView].
  const PipelineStepActivityView({
    super.key,
    required this.workspaceId,
    required this.log,
    required this.tokens,
    required this.l10n,
  });

  /// Owning workspace id for run-scoped transcript queries.
  final String workspaceId;

  /// The run log to display.
  final AgentRunLog log;

  /// Active design tokens.
  final DesignSystemTokens tokens;

  /// Localized copy.
  final AppLocalizations l10n;

  @override
  ConsumerState<PipelineStepActivityView> createState() =>
      _PipelineStepActivityViewState();
}

class _PipelineStepActivityViewState
    extends ConsumerState<PipelineStepActivityView> {
  late bool _expanded;

  /// The transcript frame the tail was last followed for.
  List<TranscriptSegment>? _followed;

  @override
  void initState() {
    super.initState();
    _expanded = widget.log.isActive || widget.log.status == RunStatus.error;
  }

  (IconData, Color, String) _status() => switch (widget.log.status) {
    RunStatus.completed => (
      AppIcons.checkCircle,
      widget.tokens.fgSuccessSecondary,
      widget.l10n.runStatusCompleted,
    ),
    RunStatus.error => (
      AppIcons.circleAlert,
      widget.tokens.textErrorPrimary,
      widget.l10n.failed,
    ),
    RunStatus.running => (
      AppIcons.loader,
      widget.tokens.textTertiary,
      widget.l10n.running,
    ),
    RunStatus.pending => (
      AppIcons.clock,
      widget.tokens.textTertiary,
      widget.l10n.runStatusQueued,
    ),
  };

  /// Keeps the enclosing scroll view on the newest activity of a live run.
  ///
  /// Called during build, where the scroll metrics still describe the frame
  /// the reader is looking at: when they were at the tail (or this is the
  /// run's first activity) the view moves to the new tail after layout.
  /// `jumpTo`, not `animateTo`: reduced-motion-safe and jitter-free when a
  /// fast run appends several segments a second.
  void _followTail(List<TranscriptSegment> segments) {
    if (identical(segments, _followed)) {
      return;
    }
    final first = _followed == null;
    _followed = segments;
    if (!widget.log.isActive || !_expanded) {
      return;
    }
    final position = Scrollable.maybeOf(context)?.position;
    if (position == null) {
      return;
    }
    final atTail =
        !position.hasContentDimensions ||
        position.maxScrollExtent - position.pixels < _kFollowThreshold;
    if (!first && !atTail) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && position.hasContentDimensions) {
        position.jumpTo(position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final log = widget.log;
    final tokens = widget.tokens;
    final l10n = widget.l10n;
    final (icon, color, label) = _status();
    final micros = log.totalCostMicrosWithChildren;
    final trailer = <String>[
      if (log.completedAt != null)
        formatPipelineDuration(log.completedAt!.difference(log.startedAt)),
      if (micros > 0) fmtMicros(micros, decimals: 2),
    ].join(' · ');

    final key = (workspaceId: widget.workspaceId, runId: log.id);
    final transcript = ref.watch(runTranscriptProvider(key));
    final segments = transcript.asData?.value ?? const <TranscriptSegment>[];
    final toolCount = segments.whereType<ToolSegment>().length;
    final hasCost =
        log.cost.totalTokens > 0 ||
        log.cost.costMicros > 0 ||
        (log.cost.durationMs ?? 0) > 0 ||
        log.childCostMicros > 0;
    // A finished run with nothing to open keeps the card to its header.
    final canExpand =
        log.isActive || transcript.hasError || segments.isNotEmpty;
    // The run's last words stand in whenever the timeline is not drawn: a
    // collapsed card, or a run (often a failed one) that recorded nothing.
    final narrative = _expanded && canExpand
        ? null
        : _latestNarrative(segments, log.summary);
    if (segments.isNotEmpty) {
      _followTail(segments);
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        border: Border.all(color: tokens.borderSecondary),
        borderRadius: AppRadii.brSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 13, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  height: 1.3,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (trailer.isNotEmpty)
                Text(
                  trailer,
                  style: TextStyle(
                    color: tokens.textTertiary,
                    fontSize: 11,
                    height: 1.3,
                    fontFeatures: CcTypography.numeralFeatures,
                  ),
                ),
            ],
          ),
          if (hasCost || toolCount > 0) ...[
            const SizedBox(height: AppSpacing.xs),
            RunActivityStatBar(
              cost: log.cost,
              toolCount: toolCount,
              childCostMicros: log.childCostMicros,
            ),
          ],
          if (narrative != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              narrative,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: tokens.textSecondary,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
          if (_expanded && canExpand) ...[
            const SizedBox(height: AppSpacing.sm),
            _timeline(transcript, segments),
          ],
          if (canExpand) ...[
            const SizedBox(height: AppSpacing.xs),
            CcButton(
              variant: CcButtonVariant.ghost,
              size: CcButtonSize.sm,
              icon: _expanded ? AppIcons.chevronUp : AppIcons.chevronDown,
              onPressed: () => setState(() => _expanded = !_expanded),
              child: Text(_expanded ? l10n.showLess : l10n.showMore),
            ),
          ],
        ],
      ),
    );
  }

  /// The run's timeline, or the reason there is none to show.
  Widget _timeline(
    AsyncValue<List<TranscriptSegment>> transcript,
    List<TranscriptSegment> segments,
  ) {
    final l10n = widget.l10n;
    // Dispatched by hand rather than through `when`: a stream that errors
    // before its first value reports AsyncLoading WITH the error attached and
    // `when` would send that to `loading` — a spinner that never resolves.
    if (transcript.hasError) {
      if (transcript.error is RunActivityUnsupportedException) {
        // Not "this run recorded nothing": the server has no such op, which
        // in practice means the app is talking to a stale server binary.
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _note(l10n.agentActivityUnsupported),
            _note(l10n.agentActivityUnsupportedHint),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _note(l10n.agentActivityLoadFailed),
          const SizedBox(height: AppSpacing.xs),
          CcButton(
            size: CcButtonSize.sm,
            onPressed: () => ref.invalidate(
              runTranscriptProvider((
                workspaceId: widget.workspaceId,
                runId: widget.log.id,
              )),
            ),
            child: Text(l10n.retry),
          ),
        ],
      );
    }
    if (!transcript.hasValue) {
      return const CcSpinner(size: 14, strokeWidth: 2);
    }
    if (segments.isEmpty) {
      // A terminal run with nothing recorded IS "not recorded".
      return _note(
        widget.log.isActive
            ? l10n.agentActivityWaiting
            : l10n.agentActivityNotRecorded,
      );
    }
    return ScriptRecordLinkScope(
      builder: codeExecutionRecordLinkBuilder(
        workspaceId: widget.workspaceId,
        runId: widget.log.id,
      ),
      // `live: null` is the supported persisted path: rows render from
      // `segments` directly instead of re-reading a delta registry.
      child: TranscriptFlow(
        segments: segments,
        codeFont: ref.watch(codeFontFamilyProvider),
        isLive: widget.log.isActive,
      ),
    );
  }

  Widget _note(String text) => Text(
    text,
    style: TextStyle(
      color: widget.tokens.textTertiary,
      fontSize: 12,
      height: 1.4,
    ),
  );

  String? _latestNarrative(
    List<TranscriptSegment> segments,
    String? fallbackSummary,
  ) {
    for (var i = segments.length - 1; i >= 0; i--) {
      final seg = segments[i];
      if (seg is TextSegment) {
        final t = seg.text.trim();
        if (t.isNotEmpty) {
          return t;
        }
      }
      if (seg is ReasoningSegment) {
        final t = seg.text.trim();
        if (t.isNotEmpty) {
          return t;
        }
      }
    }
    final summary = fallbackSummary?.trim();
    if (summary != null && summary.isNotEmpty) {
      return summary;
    }
    return null;
  }
}
