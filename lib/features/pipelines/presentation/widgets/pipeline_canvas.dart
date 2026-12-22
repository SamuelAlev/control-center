import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_run_attempts.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_label.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:collection/collection.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_canvas_background.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_edge_geometry.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_graph_layout.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_node_metrics.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_node_subtitle.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_status_visuals.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_step_detail_panel.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/canvas/graph_canvas_viewport.dart';
import 'package:control_center/shared/widgets/graph_node_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders a [PipelineDefinition] as a pannable, centered node graph. When
/// [runId] is set, nodes recolor based on the latest step run status and
/// tapping a node opens a side sheet with its run details (status, duration,
/// error, input/output, branch index). A step that dispatched agents also
/// shows what they have cost so far under its duration, live while it runs.
///
/// Uses a custom Flutter-native canvas so the look matches the editor.
class PipelineCanvas extends ConsumerStatefulWidget {
  /// Creates a [PipelineCanvas].
  const PipelineCanvas({
    super.key,
    required this.definition,
    this.runId,
    this.attempt,
    this.runStatus,
    this.initialSelectedStepId,
  });

  /// The pipeline to render.
  final PipelineDefinition definition;

  /// Optional pipeline run ID. When supplied, nodes recolor per step status
  /// and tapping a node opens its run details.
  final String? runId;

  /// A superseded attempt of the run to draw instead of the one it is on
  /// (1-based): each node then shows its step as that attempt left it, and no
  /// cost, which is kept per step across attempts rather than per attempt.
  final int? attempt;

  /// The run's status when the caller already holds it live. Without it the
  /// canvas goes by its own watch of the run.
  final PipelineRunStatus? runStatus;

  /// Step whose detail panel should be open when the canvas first builds —
  /// used to land directly on the failed step of a failed run.
  final String? initialSelectedStepId;

  @override
  ConsumerState<PipelineCanvas> createState() => _PipelineCanvasState();
}

class _PipelineCanvasState extends ConsumerState<PipelineCanvas> {
  /// Node width adapts to the title: every node is at least 180px and a
  /// long title may widen its node (and, through [PipelineGraphLayout], only
  /// its own column) up to twice that; the card title wraps to two lines
  /// inside the widened node.
  static const double _nodeMinWidth = pipelineNodeMinWidth;
  static const double _nodeHeight = 68;

  /// Bounds for the step sidebar, as a fraction-free pair: narrow enough to
  /// read a step's meta, wide enough to hold a JSON payload open.
  static const double _panelMinWidth = 280;
  static const double _panelMaxWidth = 620;

  final _edgeCache = PipelineEdgeGeometryCache();
  List<PipelineStepDefinition> _layoutSteps = const [];
  Map<String, double> _layoutWidths = const {};
  Map<String, Offset> _layout = const {};
  Rect _bounds = Rect.zero;
  GlobalKey _graphKey = GlobalKey();
  String? _selectedStepId;

  /// The sidebar's current width, updated as the seam is dragged. Held here,
  /// not in the [CcResizable]'s controller (unmounted while no step is
  /// selected), so a dragged width survives closing and reopening the panel.
  double _panelWidth = 360;

  @override
  void initState() {
    super.initState();
    _selectedStepId = widget.initialSelectedStepId;
  }

  @override
  void didUpdateWidget(covariant PipelineCanvas old) {
    super.didUpdateWidget(old);
    // When the screen switches to a different run, re-land on that run's
    // initial (failed/last) step rather than keeping the prior run's
    // selection, which would point at a step the new run never executed.
    if (old.runId != widget.runId || old.attempt != widget.attempt) {
      _selectedStepId = widget.initialSelectedStepId;
    }
    if (old.runId != widget.runId ||
        old.definition.pipelineId != widget.definition.pipelineId) {
      _graphKey = GlobalKey();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    // Agent nodes (resources) never run, so the run view leaves them out.
    final renderable = widget.definition.steps
        .where((s) => s.kind == StepKind.trigger || s.kind.doesWork)
        .toList();

    if (renderable.isEmpty) {
      return Center(
        child: Text(
          l10n.pipelinesNoSteps,
          style: TextStyle(color: tokens.textTertiary),
        ),
      );
    }

    final stepRunsAsync = widget.runId == null
        ? const AsyncValue<List<PipelineStepRun>>.data([])
        : ref.watch(pipelineStepRunsForRunProvider(widget.runId!));

    // Node labels are templates (`Code analysis · {{repo_name}}`), so a run's
    // canvas resolves them against that run rather than printing the braces.
    final run = widget.runId == null
        ? null
        : ref.watch(pipelineRunProvider(widget.runId!)).asData?.value;

    final latestByStepId = <String, PipelineStepRun>{};
    final attempt = widget.attempt;
    final runEnded =
        attempt == null &&
        ((widget.runStatus ?? run?.status)?.isTerminal ?? false);
    stepRunsAsync.whenData((rows) {
      final runs = run == null || attempt == null
          ? rows
          : pipelineStepRunsAsOfAttempt(run, attempt, rows);
      for (final sr in runs) {
        // A finished run has no running step. A row that still says so is a
        // snapshot from before the run ended (the step stream paints its
        // cached answer first), and drawing it would tick a duration on a
        // step that is over.
        if (runEnded && sr.status == PipelineStepStatus.running) {
          continue;
        }
        final prev = latestByStepId[sr.stepId];
        if (prev == null || sr.startedAt.isAfter(prev.startedAt)) {
          latestByStepId[sr.stepId] = sr;
        }
      }
    });
    ref.watch(pipelineClockProvider); // tick for live duration display
    final now = DateTime.now();

    // What each step's agents have cost so far, as the node prints it. Live:
    // a running step's figure moves as its agents spend. Steps that
    // dispatched no agent (or have spent nothing yet) print none.
    final costs = <String, String>{
      if (run != null && attempt == null)
        for (final MapEntry(:key, :value)
            in ref
                .watch(
                  pipelineStepCostProvider((
                    workspaceId: run.workspaceId,
                    runId: run.id,
                  )),
                )
                .entries)
          if (value > 0) key: fmtMicros(value, decimals: 2),
    };

    // Each node's rendered width: measured from its title (and trailing
    // duration) so a long name widens the node up to the 2x cap instead of
    // ellipsizing on one line.
    final labels = {
      for (final step in renderable)
        step.id: renderStepLabel(
          step.config.label,
          state: run?.state ?? const {},
          trigger: run?.triggerPayload,
          fallback: step.id,
        ),
    };
    final widths = {
      for (final step in renderable)
        step.id: pipelineNodeWidth(
          labels[step.id]!,
          latestByStepId[step.id],
          now,
          tokens,
          costs[step.id],
        ),
    };

    _resolveLayout(renderable, widths);
    final graph = GraphCanvasViewport(
      key: _graphKey,
      bounds: _bounds,
      sceneBuilder: (shift) => Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: PipelineEdgesPainter(
                    steps: renderable,
                    color: tokens.borderSecondary,
                    nodeWidths: widths,
                    nodeHeight: _nodeHeight,
                    offset: shift,
                    positions: _layout,
                    edgeCache: _edgeCache,
                  ),
                ),
              ),
            ),
          ),
          for (final step in renderable)
            _buildNode(
              step,
              labels[step.id]!,
              latestByStepId[step.id],
              costs[step.id],
              tokens,
              shift,
              now,
              _layout[step.id] ?? Offset.zero,
              widths[step.id] ?? _nodeMinWidth,
            ),
        ],
      ),
    );

    final selectedStepId = _selectedStepId;
    final panelOpen = widget.runId != null && selectedStepId != null;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () {
          if (_selectedStepId != null) {
            setState(() => _selectedStepId = null);
          }
        },
      },
      // Only a home for Escape on arrival: the nodes and controls are the
      // Tab stops, and a stop spanning the canvas would come before them.
      child: Focus(
        autofocus: true,
        skipTraversal: true,
        child: !panelOpen
            ? graph
            : LayoutBuilder(
                builder: (context, constraints) {
                  // Selecting a node docks its run detail as a resizable
                  // sidebar, flush against the graph: CcResizable's hairline is
                  // the only seam, so the panel reads as part of the page
                  // instead of a card floating in a padded gutter.
                  final total = constraints.maxWidth;
                  final panelWidth = _panelWidth.clamp(
                    _panelMinWidth,
                    total <= _panelMinWidth
                        ? _panelMinWidth
                        : (total * 0.6).clamp(_panelMinWidth, _panelMaxWidth),
                  );
                  return CcResizable(
                    axis: Axis.horizontal,
                    onResize: (extents) => _panelWidth = extents[1],
                    regions: [
                      CcResizableRegion(
                        initialExtent: total - panelWidth,
                        minExtent: 200,
                        builder: (context) => graph,
                      ),
                      CcResizableRegion(
                        initialExtent: panelWidth,
                        minExtent: _panelMinWidth,
                        maxExtent: _panelMaxWidth,
                        builder: (context) => ColoredBox(
                          color: tokens.bgPrimary,
                          child: PipelineStepDetailPanel(
                            step: widget.definition.step(selectedStepId),
                            stepRun: latestByStepId[selectedStepId],
                            label: labels[selectedStepId],
                            now: now,
                            archived: attempt != null,
                            onClose: () =>
                                setState(() => _selectedStepId = null),
                            elevated: false,
                            bordered: false,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }

  Widget _buildNode(
    PipelineStepDefinition step,
    String label,
    PipelineStepRun? stepRun,
    String? cost,
    DesignSystemTokens tokens,
    Offset translate,
    DateTime now,
    Offset layoutPosition,
    double width,
  ) {
    final selected = step.id == _selectedStepId;
    final position = layoutPosition + translate;
    final status = stepRun?.status;
    final sc = status != null ? pipelineStepStatusColors(status, tokens) : null;
    final isTrigger = step.kind == StepKind.trigger;

    final dot =
        sc?.dot ?? (isTrigger ? tokens.fgBrandPrimary : tokens.fgQuaternary);

    final duration = pipelineNodeDuration(stepRun, now);

    final l10n = AppLocalizations.of(context);

    // RTL carve-out: a DAG canvas — node placement is canvas-coordinate math
    // over the laid-out graph, and diagram canvases stay LTR per policy.
    return Positioned(
      key: ValueKey(step.id),
      left: position.dx,
      top: position.dy,
      width: width,
      height: _nodeHeight,
      child: RepaintBoundary(
        child: CcTappable(
          onPressed: widget.runId == null
              ? null
              : () => setState(() => _selectedStepId = step.id),
          semanticLabel: label,
          semanticButton: widget.runId != null,
          // What the card paints besides its name, in one place.
          semanticValue: [
            if (status != null) _statusLabel(status, l10n),
            if (duration != null) formatPipelineDuration(duration),
            ?cost,
          ].join(', '),
          semanticSelected: selected,
          builder: (context, states) => ExcludeSemantics(
            child: GraphNodeCard(
              glyph: _statusGlyph(status, isTrigger, dot),
              title: label,
              // The status in words under the name (not glyph/color alone);
              // the duration sits right-aligned in the trailing meta.
              subtitle: status != null ? _statusLabel(status, l10n) : null,
              subtitleColor: sc?.foreground,
              trailing: duration != null
                  ? formatPipelineDuration(duration)
                  : null,
              trailingDetail: cost,
              selected: selected,
              fill: isTrigger ? tokens.bgBrandPrimary : null,
              border: isTrigger ? tokens.borderBrand : null,
              hovered: states.contains(WidgetState.hovered),
              stacked: isSubPipelineStep(step),
            ),
          ),
        ),
      ),
    );
  }

  /// Localized status word for a node's screen-reader value, so the status a
  /// sighted operator reads from the glyph is also announced.
  String _statusLabel(PipelineStepStatus status, AppLocalizations l10n) {
    return switch (status) {
      PipelineStepStatus.pending => l10n.pipelineStatusPending,
      PipelineStepStatus.running => l10n.pipelineStatusRunning,
      PipelineStepStatus.suspended => l10n.pipelineStatusSuspended,
      PipelineStepStatus.completed => l10n.pipelineStatusCompleted,
      PipelineStepStatus.failed => l10n.pipelineStatusFailed,
      PipelineStepStatus.skipped => l10n.pipelineStatusSkipped,
      PipelineStepStatus.cancelled => l10n.pipelineStatusCancelled,
    };
  }

  void _resolveLayout(
    List<PipelineStepDefinition> steps,
    Map<String, double> widths,
  ) {
    if (listEquals(_layoutSteps, steps) &&
        const MapEquality<String, double>().equals(_layoutWidths, widths)) {
      return;
    }
    _layoutSteps = steps;
    _layoutWidths = widths;
    _layout = PipelineGraphLayout.compute(
      steps,
      nodeWidths: widths,
      nodeHeight: _nodeHeight,
    );
    Rect? bounds;
    for (final entry in _layout.entries) {
      final rect =
          entry.value & Size(widths[entry.key] ?? _nodeMinWidth, _nodeHeight);
      bounds = bounds?.expandToInclude(rect) ?? rect;
    }
    _bounds = bounds ?? Rect.zero;
  }

  /// Status indicator for a node: a spinner while running, otherwise a glyph,
  /// so step state reads by shape and not color alone (Status-Never-Alone).
  Widget _statusGlyph(PipelineStepStatus? status, bool isTrigger, Color color) {
    if (status == PipelineStepStatus.running) {
      return CcSpinner(size: 14, color: color);
    }
    final icon = status != null
        ? pipelineStepStatusIcon(status)
        : (isTrigger ? AppIcons.zap : AppIcons.circle);
    return Icon(icon, size: 14, color: color);
  }
}
