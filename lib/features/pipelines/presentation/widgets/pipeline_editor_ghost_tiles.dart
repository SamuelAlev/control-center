import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_geometry.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_quick_insert.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Placeholder at the entry anchor when the pipeline has no start triggers.
class PipelineEditorGhostTriggerTile extends StatelessWidget {
  /// Creates a [PipelineEditorGhostTriggerTile].
  const PipelineEditorGhostTriggerTile({super.key, required this.onAddTrigger});

  /// Ghost-picker pick.
  final void Function(String eventType) onAddTrigger;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return SizedBox(
      width: kPipelineEditorNodeWidth,
      height: kPipelineEditorNodeHeight,
      child: CustomPaint(
        painter: PipelineDashedRectPainter(color: tokens.borderSecondary),
        child: PipelineTriggerGhostPicker(
          onPick: onAddTrigger,
          child: Row(
            children: [
              const SizedBox(width: 12),
              Icon(AppIcons.plus, size: 14, color: tokens.textTertiary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.pipelineAddTrigger,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: tokens.textSecondary,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Strokes the outline of its box in dashes: the edge of something that is
/// not a step (an empty slot, an Agent node's definition).
class PipelineDashedRectPainter extends CustomPainter {
  /// Creates a [PipelineDashedRectPainter].
  PipelineDashedRectPainter({required this.color});

  /// Stroke colour.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..addRect(Offset.zero & size);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const dash = 5.0;
    const gap = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = (distance + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant PipelineDashedRectPainter old) =>
      old.color != color;
}
