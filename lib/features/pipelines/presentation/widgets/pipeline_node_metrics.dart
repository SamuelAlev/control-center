import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:collection/collection.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_formatting.dart';
import 'package:control_center/shared/widgets/graph_node_card.dart';
import 'package:flutter/widgets.dart';

/// The narrowest a run-graph node is drawn. A long title may widen its node
/// (and, through the graph layout, only its own column) up to
/// [pipelineNodeMaxWidth]; the card title wraps to two lines inside it.
const double pipelineNodeMinWidth = 180;

/// The widest a run-graph node is drawn: twice [pipelineNodeMinWidth].
const double pipelineNodeMaxWidth = 360;

/// A step run's duration: finished runs report their wall clock, a running
/// one ticks against [now]; pending or never-run steps have none (the node
/// renders no duration then).
Duration? pipelineNodeDuration(PipelineStepRun? stepRun, DateTime now) {
  if (stepRun == null || stepRun.status == PipelineStepStatus.pending) {
    return null;
  }
  return stepRun.finishedAt != null
      ? stepRun.finishedAt!.difference(stepRun.startedAt)
      : (stepRun.isTerminal
            ? Duration.zero
            : now.difference(stepRun.startedAt));
}

/// A node's rendered width: the title's single-line width plus the card's
/// fixed chrome (horizontal padding, the 14px glyph + its gap and the
/// trailing meta when present), clamped to [pipelineNodeMinWidth]..
/// [pipelineNodeMaxWidth].
///
/// The trailing meta is the duration over the [cost]; the wider of the two
/// sets the column, so a node is as wide as what it prints.
double pipelineNodeWidth(
  String label,
  PipelineStepRun? stepRun,
  DateTime now,
  DesignSystemTokens tokens,
  String? cost,
) {
  var w =
      GraphNodeCard.horizontalPadding * 2 +
      14 +
      AppSpacing.sm +
      _measure(label, GraphNodeCard.titleStyle(color: tokens.textPrimary));
  final duration = pipelineNodeDuration(stepRun, now);
  final meta = GraphNodeCard.metaStyle(color: tokens.textTertiary);
  final trailing = [
    if (duration != null) _measure(formatPipelineDuration(duration), meta),
    if (cost != null) _measure(cost, meta),
  ];
  if (trailing.isNotEmpty) {
    w += AppSpacing.sm + trailing.max;
  }
  return w.clamp(pipelineNodeMinWidth, pipelineNodeMaxWidth).toDouble();
}

/// Single-line rendered width of [text] in [style] (the exact styles
/// [GraphNodeCard] renders with, so the measurement matches the pixels).
double _measure(String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    maxLines: 1,
    textDirection: TextDirection.ltr,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}
