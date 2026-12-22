import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The words for an Agent node rule [issue] (see `pipelineAgentIssues`), or
/// null for an issue of another kind. [nameOf] turns a step id carried in
/// [PipelineIssue.key] into the name the canvas shows.
String? pipelineAgentIssueText(
  AppLocalizations l10n,
  PipelineIssue issue, {
  required String Function(String stepId) nameOf,
}) {
  final key = issue.key ?? '';
  return switch (issue.kind) {
    PipelineIssueKind.agentMissing => l10n.pipelineIssueAgentMissing,
    PipelineIssueKind.agentRefInvalid => l10n.pipelineIssueAgentRefInvalid(
      nameOf(key),
    ),
    PipelineIssueKind.agentNodeEmpty => l10n.pipelineIssueAgentNodeEmpty,
    PipelineIssueKind.agentNodeUnlinked => l10n.pipelineIssueAgentNodeUnlinked,
    PipelineIssueKind.agentLinkMisplaced =>
      l10n.pipelineIssueAgentLinkMisplaced,
    PipelineIssueKind.agentNodeWired => l10n.pipelineIssueAgentNodeWired,
    PipelineIssueKind.agentSkillInvalid => l10n.pipelineIssueAgentSkillInvalid(
      key,
    ),
    PipelineIssueKind.agentModelIncomplete =>
      l10n.pipelineIssueAgentModelIncomplete,
    PipelineIssueKind.unknownVariable ||
    PipelineIssueKind.variableNotUpstream ||
    null => null,
  };
}

/// The Agent node rule issues of one node, worded, each with a glyph that
/// says whether it blocks saving (error) or not (warning). Renders nothing
/// when [issues] holds none it can word.
class PipelineNodeIssues extends StatelessWidget {
  /// Creates a [PipelineNodeIssues].
  const PipelineNodeIssues({
    super.key,
    required this.issues,
    required this.nameOf,
  });

  /// The node's issues.
  final List<PipelineIssue> issues;

  /// Names a step id the way the canvas does.
  final String Function(String stepId) nameOf;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final rows = [
      for (final issue in issues)
        if (pipelineAgentIssueText(l10n, issue, nameOf: nameOf)
            case final String text)
          (issue.severity == PipelineIssueSeverity.error, text),
    ];
    if (rows.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xs,
        children: [
          for (final (blocks, text) in rows)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 2),
                  child: Icon(
                    blocks ? AppIcons.circleAlert : AppIcons.triangleAlert,
                    size: 14,
                    semanticLabel: blocks
                        ? l10n.pipelineIssueError
                        : l10n.pipelineIssueWarning,
                    color: blocks
                        ? tokens.fgErrorPrimary
                        : tokens.fgWarningPrimary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    text,
                    style: CcTypography.bodySm.copyWith(
                      color: blocks
                          ? tokens.textErrorPrimary
                          : tokens.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
