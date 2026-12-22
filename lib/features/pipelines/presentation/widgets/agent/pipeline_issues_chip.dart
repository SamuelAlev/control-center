import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Header action naming how many nodes of the draft break an Agent node
/// rule; pressing it selects the first, whose inspector words the problem.
/// Renders nothing while the draft has none.
class PipelineIssuesChip extends StatelessWidget {
  /// Creates a [PipelineIssuesChip].
  const PipelineIssuesChip({
    super.key,
    required this.issues,
    required this.onOpenStep,
  });

  /// The draft's Agent node rule issues (`pipelineAgentIssues`).
  final List<PipelineIssue> issues;

  /// Selects a node.
  final ValueChanged<String> onOpenStep;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final located = [
      for (final issue in issues)
        if (issue.stepId case final String id) (id, issue.severity),
    ];
    if (located.isEmpty) {
      return const SizedBox.shrink();
    }
    final blocking = located.any((e) => e.$2 == PipelineIssueSeverity.error);
    final first = located
        .where((e) => !blocking || e.$2 == PipelineIssueSeverity.error)
        .first
        .$1;
    final nodes = {for (final (id, _) in located) id}.length;
    return CcButton(
      key: const ValueKey('pipeline-issues-chip'),
      size: CcButtonSize.sm,
      variant: CcButtonVariant.ghost,
      icon: blocking ? AppIcons.circleAlert : AppIcons.triangleAlert,
      onPressed: () => onOpenStep(first),
      child: Text(
        blocking
            ? l10n.pipelineIssuesBlocking(nodes)
            : l10n.pipelineIssuesWarnings(nodes),
      ),
    );
  }
}
