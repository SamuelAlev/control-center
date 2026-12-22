import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_graph_mermaid.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/plan/plan_decision_actions.dart';
import 'package:control_center/features/messaging/providers/plan_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/markdown/styled_markdown_body.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The plan tab: one plan a Plan-mode conversation delivered, read-only —
/// its goal and status, the person's answers while it is proposed, the
/// step graph, every step and the clarifications it was built from.
class PlanTabView extends ConsumerWidget {
  /// Creates the view of plan [planId] of [conversationId].
  const PlanTabView({
    required this.workspaceId,
    required this.conversationId,
    required this.spaceId,
    required this.planId,
    super.key,
  });

  /// The plan's workspace.
  final String workspaceId;

  /// The conversation the plan was delivered in.
  final String conversationId;

  /// That conversation's space.
  final String spaceId;

  /// The plan.
  final String planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final async = ref.watch(
      planDocumentProvider((
        workspaceId: workspaceId,
        conversationId: conversationId,
        planId: planId,
      )),
    );
    Widget note(String text) => Center(
      child: Text(
        text,
        style: CcTypography.caption.copyWith(color: tokens.textTertiary),
      ),
    );
    return async.when(
      loading: () => const Center(child: CcSpinner()),
      error: (_, _) => note(l10n.planUnavailable),
      data: (plan) => plan == null
          ? note(l10n.planUnavailable)
          : ListView(
              padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
              children: [
                Text(
                  plan.goal,
                  style: CcTypography.title.copyWith(color: tokens.textPrimary),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  [
                    planStatusLabel(plan.status, l10n),
                    l10n.planStepCount(plan.graph.nodes.length),
                    if (plan.revision > 1)
                      l10n.planRevisionLabel(plan.revision),
                  ].join('  ·  '),
                  style: CcTypography.caption.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: PlanDecisionActions(plan: plan, spaceId: spaceId),
                ),
                const SizedBox(height: AppSpacing.lg),
                StyledMarkdownBody(data: planMarkdown(plan, l10n)),
              ],
            ),
    );
  }
}

/// A plan's status in words.
String planStatusLabel(PlanDocumentStatus status, AppLocalizations l10n) =>
    switch (status) {
      PlanDocumentStatus.proposed => l10n.planStatusProposed,
      PlanDocumentStatus.approved => l10n.planStatusApproved,
      PlanDocumentStatus.rejected => l10n.planStatusRejected,
      PlanDocumentStatus.superseded => l10n.planStatusSuperseded,
    };

/// The body of the plan tab as markdown: the step graph (a mermaid
/// diagram), the steps in order with what each depends on, and the
/// clarifications.
String planMarkdown(PlanDocument plan, AppLocalizations l10n) {
  final nodes = plan.graph.nodes;
  final titles = {for (final n in nodes) n.key: n.title};
  final out = StringBuffer();
  final mermaid = planGraphToMermaid(plan.graph);
  if (mermaid.isNotEmpty) {
    out
      ..writeln('```mermaid')
      ..writeln(mermaid)
      ..writeln('```')
      ..writeln();
  }
  if (nodes.isNotEmpty) {
    out
      ..writeln('## ${l10n.planStepsHeading}')
      ..writeln();
    for (final (i, node) in nodes.indexed) {
      out.writeln('${i + 1}. **${_inline(node.title)}**');
      final description = node.description.trim();
      if (description.isNotEmpty) {
        out
          ..writeln()
          ..writeln('   ${description.replaceAll('\n', '\n   ')}');
      }
      if (node.dependsOn.isNotEmpty) {
        final names = node.dependsOn.map((k) => _inline(titles[k] ?? k));
        out
          ..writeln()
          ..writeln('   ${l10n.planDependsOn(names.join(', '))}');
      }
      out.writeln();
    }
  }
  if (plan.clarifications.isNotEmpty) {
    out
      ..writeln('## ${l10n.planClarificationsHeading}')
      ..writeln();
    for (final c in plan.clarifications) {
      out
        ..writeln('- **${_inline(c.question)}**')
        ..writeln('  ${_inline(c.answer)}');
    }
  }
  return out.toString();
}

/// One line of model text made safe for an inline markdown position.
String _inline(String text) =>
    text.replaceAll('\n', ' ').replaceAll('*', r'\*').trim();
