import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/features/agents/providers/run_activity_providers.dart';
import 'package:control_center/features/code_mode/presentation/widgets/code_execution_record_link.dart';
import 'package:control_center/features/observability/presentation/tool_render/tool_call_card.dart';
import 'package:control_center/features/observability/presentation/widgets/run_activity_stats.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/transcript/widgets/script_record_link.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Inline live activity card for a single agent run inside
/// `PipelineStepDetailPanel`, replacing navigation into the hidden
/// pipeline/review conversation.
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
  late bool _toolsExpanded;

  @override
  void initState() {
    super.initState();
    _toolsExpanded =
        widget.log.status == RunStatus.running ||
        widget.log.status == RunStatus.error;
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

    final transcriptAsync = ref.watch(
      runTranscriptProvider((workspaceId: widget.workspaceId, runId: log.id)),
    );
    final segments = transcriptAsync.asData?.value ?? const <TranscriptSegment>[];
    final toolSegments = segments.whereType<ToolSegment>().toList();
    final narrative = _latestNarrative(segments, log.summary);
    final hasCost =
        log.cost.totalTokens > 0 ||
        log.cost.costMicros > 0 ||
        (log.cost.durationMs ?? 0) > 0 ||
        log.childCostMicros > 0;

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
          if (hasCost || toolSegments.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            RunActivityStatBar(
              cost: log.cost,
              toolCount: toolSegments.length,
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
          if (toolSegments.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            CcButton(
              variant: CcButtonVariant.ghost,
              size: CcButtonSize.sm,
              icon: _toolsExpanded
                  ? AppIcons.chevronDown
                  : AppIcons.chevronRight,
              onPressed: () =>
                  setState(() => _toolsExpanded = !_toolsExpanded),
              child: Text('${l10n.toolCalls} (${toolSegments.length})'),
            ),
            if (_toolsExpanded) ...[
              const SizedBox(height: AppSpacing.xs),
              ScriptRecordLinkScope(
                builder: codeExecutionRecordLinkBuilder(
                  workspaceId: widget.workspaceId,
                  runId: log.id,
                ),
                child: TranscriptToolList(segments: toolSegments),
              ),
            ],
          ],
        ],
      ),
    );
  }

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
