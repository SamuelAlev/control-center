import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_type_visuals.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_connect_port.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_geometry.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_ghost_tiles.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/graph_node_card.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/widgets.dart';

/// The editor tile of an Agent node: a definition, not a step.
///
/// It has no flow input and no flow output: a dashed outline on the quieter
/// surface, an "Agent" eyebrow, the model and skills it sets, and one diamond
/// output port whose links reach the agent input of the nodes that run it.
class PipelineEditorAgentTile extends StatefulWidget {
  /// Creates a [PipelineEditorAgentTile].
  const PipelineEditorAgentTile({
    super.key,
    required this.step,
    required this.selected,
    required this.connectSource,
    required this.onSelect,
    required this.onMoveUpdate,
    required this.onMoveEnd,
    required this.onConnectDragStart,
    required this.onConnectDragUpdate,
    required this.onConnectDragEnd,
    this.onConnectDragCancel,
    this.onConnectHandleHover,
  });

  /// The Agent node.
  final PipelineStepDefinition step;

  /// Whether the tile is the editor's selection.
  final bool selected;

  /// Whether a link drag started here.
  final bool connectSource;

  /// Tap / keyboard select.
  final VoidCallback onSelect;

  /// Live drag of the tile, in definition-space delta.
  final void Function(Offset delta) onMoveUpdate;

  /// Commit the drag.
  final VoidCallback onMoveEnd;

  /// Pointer landed on the output port.
  final VoidCallback onConnectDragStart;

  /// Port-drag pointer, in global coordinates.
  final void Function(Offset globalPosition) onConnectDragUpdate;

  /// Port-drag released.
  final void Function(Offset globalPosition) onConnectDragEnd;

  /// Port-drag cancelled.
  final VoidCallback? onConnectDragCancel;

  /// Pointer entered/left the output port.
  final ValueChanged<bool>? onConnectHandleHover;

  @override
  State<PipelineEditorAgentTile> createState() =>
      _PipelineEditorAgentTileState();
}

class _PipelineEditorAgentTileState extends State<PipelineEditorAgentTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final spec = widget.step.config.agent;
    final title = spec?.label ?? widget.step.config.label ?? widget.step.id;
    final settings = spec?.settings;
    final skills = spec?.skills;
    final subtitle = l10n.pipelineAgentTileSubtitle(
      settings == null
          ? l10n.pipelineAgentModelUnsetDefault
          : modelRefOf(settings),
      skills == null
          ? l10n.pipelineAgentSkillsAllShort
          : l10n.pipelineAgentSkillsSome(skills.length),
    );
    return MouseRegion(
      opaque: false,
      hitTestBehavior: HitTestBehavior.deferToChild,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: SizedBox(
        width: kPipelineEditorTileExtentWidth,
        height: kPipelineEditorNodeHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              top: 0,
              width: kPipelineEditorNodeWidth,
              height: kPipelineEditorNodeHeight,
              child: Semantics(
                container: true,
                button: true,
                selected: widget.selected,
                label: l10n.pipelineAgentTileSemantics(title),
                value: subtitle,
                onTap: widget.onSelect,
                child: ExcludeSemantics(
                  child: IgnorePointer(
                    child: CustomPaint(
                      foregroundPainter: widget.selected
                          ? null
                          : PipelineDashedRectPainter(
                              color: widget.connectSource
                                  ? tokens.accent
                                  : tokens.fgTertiary,
                            ),
                      child: GraphNodeCard(
                        glyph: Icon(
                          AppIcons.userCog,
                          size: 14,
                          color: tokens.textSecondary,
                        ),
                        title: title,
                        subtitle: subtitle,
                        selected: widget.selected,
                        hovered: _hovered,
                        fill: tokens.bgSecondary,
                        border: widget.selected ? null : tokens.bgSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              width: kPipelineEditorNodeWidth - 20,
              height: kPipelineEditorNodeHeight,
              child: ExcludeSemantics(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  supportedDevices: const {
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.touch,
                    PointerDeviceKind.stylus,
                    PointerDeviceKind.invertedStylus,
                    PointerDeviceKind.unknown,
                  },
                  onTap: widget.onSelect,
                  onPanUpdate: (d) => widget.onMoveUpdate(d.delta),
                  onPanEnd: (_) => widget.onMoveEnd(),
                ),
              ),
            ),
            Positioned(
              left: 0,
              width: kPipelineEditorNodeWidth,
              top: -18,
              child: Text(
                l10n.pipelineAgentEyebrow,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: pipelineNodeEyebrowStyle(tokens),
              ),
            ),
            Positioned(
              key: PipelineEditorConnectPort.keyFor(widget.step.id),
              left: kPipelineEditorNodeWidth - 20,
              top: (kPipelineEditorNodeHeight - 40) / 2,
              child: PipelineEditorConnectPort(
                tooltip: l10n.pipelineAgentDragToLink,
                emphasized: widget.connectSource || widget.selected,
                agent: true,
                onDragStart: widget.onConnectDragStart,
                onDragUpdate: widget.onConnectDragUpdate,
                onDragEnd: widget.onConnectDragEnd,
                onDragCancel: widget.onConnectDragCancel,
                onHoverChange: widget.onConnectHandleHover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
