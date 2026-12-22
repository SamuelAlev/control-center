import 'dart:math' as math;

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_canvas_layers.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_edge_handle.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_geometry.dart';
import 'package:flutter/widgets.dart';

/// One link from an Agent node to the agent input of a node that runs it.
typedef PipelineAgentLink = ({String agentId, String targetId});

/// Every link drawn on the canvas: each node's `agentRefs` that name a step
/// present in [steps], in link order.
List<PipelineAgentLink> pipelineAgentLinks(List<PipelineStepDefinition> steps) {
  final known = {for (final step in steps) step.id};
  return [
    for (final step in steps)
      for (final ref in step.config.agentRefs)
        if (known.contains(ref)) (agentId: ref, targetId: step.id),
  ];
}

/// Agent-input centre in scene space: the middle of the bottom edge of the
/// tile at [origin], away from the flow input on the left edge.
Offset pipelineEditorAgentInputScene(Offset origin, Offset shift) => Offset(
  origin.dx + shift.dx + kPipelineEditorNodeWidth / 2,
  origin.dy + shift.dy + kPipelineEditorNodeHeight,
);

/// The two control points of an agent link: out of the Agent node's port to
/// the right, into the agent input from below.
(Offset, Offset) _controls(Offset start, Offset end) {
  final reach = math.max(40.0, (end - start).distance / 3);
  return (start + Offset(reach, 0), end + Offset(0, reach));
}

/// The curve of an agent link from [start] (an Agent node's output port) to
/// [end] (an agent input).
Path pipelineAgentLinkPath(Offset start, Offset end) {
  final (c1, c2) = _controls(start, end);
  return Path()
    ..moveTo(start.dx, start.dy)
    ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy);
}

/// The midpoint of [pipelineAgentLinkPath], where its unlink handle sits.
Offset pipelineAgentLinkMidpoint(Offset start, Offset end) {
  final (c1, c2) = _controls(start, end);
  return (start + c1 * 3.0 + c2 * 3.0 + end) / 8.0;
}

/// Scene-space ends of [link], from [positions] (definition-space
/// top-lefts).
({Offset start, Offset end})? pipelineAgentLinkEnds(
  PipelineAgentLink link,
  Map<String, Offset> positions,
  Offset shift,
) {
  final from = positions[link.agentId];
  final to = positions[link.targetId];
  if (from == null || to == null) {
    return null;
  }
  return (
    start: pipelineEditorOutputPortScene(from, shift),
    end: pipelineEditorAgentInputScene(to, shift),
  );
}

/// Where the wire of a connect-drag from [connectFrom] ends: the input the
/// hovered node would take (its agent input when the drag starts at an
/// Agent node), else the insert slot's input, else the pointer.
Offset? pipelineEditorConnectGhostEnd({
  required List<PipelineStepDefinition> steps,
  required String? connectFrom,
  required String? hoverId,
  required Offset? insertTopLeft,
  required Offset? pointerScene,
  required Map<String, Offset> dragPositions,
  required Offset shift,
}) {
  final byId = {for (final step in steps) step.id: step};
  final source = byId[connectFrom];
  final toAgent = source != null && isPipelineAgentNode(source);
  final hovered = byId[hoverId];
  final origin = hovered == null
      ? insertTopLeft
      : pipelineEditorNodeOffset(hovered, dragPositions);
  if (origin == null) {
    return pointerScene;
  }
  return toAgent
      ? pipelineEditorAgentInputScene(origin, shift)
      : pipelineEditorInputPortScene(origin, shift);
}

/// Whether a connect-drag from [source] may end on [target]: an Agent node
/// reaches only the agent input of a node that runs an agent, any other
/// node only a flow input (see [pipelineLinkAllowed]).
bool pipelineEditorCanConnect(
  PipelineStepDefinition source,
  PipelineStepDefinition target,
) =>
    target.kind != StepKind.trigger &&
    pipelineLinkAllowed(
      source: source,
      target: target,
      toAgentInput: isPipelineAgentNode(source),
    );

/// The types the drop picker offers for a connect-drag from [source]: from
/// an Agent node, only the nodes that run an agent; from any other node,
/// everything but definitions.
NodeTypeLibrary pipelineInsertLibrary(
  NodeTypeLibrary library,
  PipelineStepDefinition? source,
) {
  final fromAgent = source != null && isPipelineAgentNode(source);
  return NodeTypeLibrary([
    for (final type in library.types)
      if (fromAgent
          ? type.defaultKind.doesWork &&
                kAgentRunningBodyKeys.contains(type.defaultBodyKey)
          : type.defaultKind != StepKind.resource)
        type,
  ]);
}

/// The agent links of the editor scene: one dashed curve per link, in a
/// layer under the tiles, plus a midpoint handle per link that unlinks it.
List<Widget> pipelineAgentLinkChildren({
  required List<PipelineStepDefinition> steps,
  required Map<String, Offset> positions,
  required Offset shift,
  required String? highlightStepId,
  required Color color,
  required Color highlightColor,
  required void Function(String agentId, String targetId) onUnlink,
}) {
  final links = pipelineAgentLinks(steps);
  if (links.isEmpty) {
    return const [];
  }
  final ends = <(PipelineAgentLink, ({Offset start, Offset end}))>[
    for (final link in links)
      if (pipelineAgentLinkEnds(link, positions, shift) case final e?)
        (link, e),
  ];
  return [
    Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(
          painter: PipelineAgentLinksPainter(
            links: [
              for (final (link, e) in ends)
                (
                  start: e.start,
                  end: e.end,
                  highlighted:
                      highlightStepId != null &&
                      (link.agentId == highlightStepId ||
                          link.targetId == highlightStepId),
                ),
            ],
            color: color,
            highlightColor: highlightColor,
          ),
        ),
      ),
    ),
    for (final (link, e) in ends)
      PipelineSceneSlot(
        key: ValueKey('pipeline-agent-link-${link.agentId}-${link.targetId}'),
        left: pipelineAgentLinkMidpoint(e.start, e.end).dx,
        top: pipelineAgentLinkMidpoint(e.start, e.end).dy,
        child: FractionalTranslation(
          translation: const Offset(-0.5, -0.5),
          child: PipelineEditorEdgeHandle(
            routeKey: null,
            onDisconnect: () => onUnlink(link.agentId, link.targetId),
          ),
        ),
      ),
  ];
}

/// Paints agent links as dashed curves, so they never read as the solid
/// flow edges that decide what runs next.
class PipelineAgentLinksPainter extends CustomPainter {
  /// Creates a [PipelineAgentLinksPainter].
  PipelineAgentLinksPainter({
    required this.links,
    required this.color,
    required this.highlightColor,
  });

  /// Scene-space ends of each link, and whether it touches the selection.
  final List<({Offset start, Offset end, bool highlighted})> links;

  /// Stroke at rest.
  final Color color;

  /// Stroke of a link touching the selected node.
  final Color highlightColor;

  @override
  void paint(Canvas canvas, Size size) {
    for (final link in links) {
      final paint = Paint()
        ..color = link.highlighted ? highlightColor : color
        ..style = PaintingStyle.stroke
        ..strokeWidth = link.highlighted ? 2 : 1.5;
      paintDashedPath(
        canvas,
        pipelineAgentLinkPath(link.start, link.end),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PipelineAgentLinksPainter old) =>
      old.color != color ||
      old.highlightColor != highlightColor ||
      old.links.length != links.length ||
      Iterable<int>.generate(links.length).any((i) => old.links[i] != links[i]);
}

/// Strokes [path] in 6px dashes with 4px gaps.
void paintDashedPath(Canvas canvas, Path path, Paint paint) {
  const dash = 6.0;
  const gap = 4.0;
  for (final metric in path.computeMetrics()) {
    var distance = 0.0;
    while (distance < metric.length) {
      final next = math.min(distance + dash, metric.length);
      canvas.drawPath(metric.extractPath(distance, next), paint);
      distance += dash + gap;
    }
  }
}
