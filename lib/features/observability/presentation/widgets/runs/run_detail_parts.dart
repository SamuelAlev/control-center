import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/code_mode/presentation/widgets/code_execution_record_link.dart';
import 'package:control_center/features/observability/presentation/tool_render/tool_call_card.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/agent_run_row.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/transcript/widgets/script_record_link.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// One labeled fact of a run (when it started, its model, how it ended).
class RunFact extends StatelessWidget {
  /// Creates the fact.
  const RunFact({super.key, required this.label, required this.child});

  /// What the fact is.
  final String label;

  /// Its value.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: CcTypography.caption.copyWith(color: t.textTertiary),
        ),
        const SizedBox(height: AppSpacing.xxs),
        DefaultTextStyle.merge(
          style: CcTypography.bodySm.copyWith(color: t.textPrimary),
          child: child,
        ),
      ],
    );
  }
}

/// A titled section of the run page.
class RunSection extends StatelessWidget {
  /// Creates the section.
  const RunSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  /// The section's title.
  final String title;

  /// Its body.
  final Widget child;

  /// An action beside the title.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: CcTypography.body.copyWith(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          child,
        ],
      ),
    );
  }
}

/// The run that started this one and the runs it started.
class RunLineage extends ConsumerWidget {
  /// Creates the lineage of [run].
  const RunLineage({super.key, required this.run, required this.workspaceId});

  /// The run.
  final AgentRunLog run;

  /// Its workspace.
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final children = ref.watch(runChildrenProvider(run));
    final parent = run.parentRunId;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (parent != null)
          RunSection(
            title: l10n.runDetailParent,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: CcButton(
                variant: CcButtonVariant.secondary,
                size: CcButtonSize.sm,
                onPressed: () => context.go(runRoute(workspaceId, parent)),
                child: Text(parent),
              ),
            ),
          ),
        if (children.isNotEmpty)
          RunSection(
            title: l10n.runDetailChildren,
            child: Column(
              children: [
                for (final child in children)
                  AgentRunRow(
                    log: child,
                    workspaceId: workspaceId,
                    onOpen: () => context.go(runRoute(workspaceId, child.id)),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A run's tool-call transcript, script calls linked to their records.
class RunTranscript extends ConsumerWidget {
  /// Creates the transcript of [run].
  const RunTranscript({
    super.key,
    required this.run,
    required this.workspaceId,
  });

  /// The run.
  final AgentRunLog run;

  /// Its workspace.
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final segments =
        ref
            .watch(
              runTranscriptProvider((workspaceId: workspaceId, runId: run.id)),
            )
            .asData
            ?.value
            .whereType<ToolSegment>()
            .toList() ??
        const <ToolSegment>[];
    return ScriptRecordLinkScope(
      builder: codeExecutionRecordLinkBuilder(
        workspaceId: workspaceId,
        runId: run.id,
      ),
      child: TranscriptToolList(segments: segments),
    );
  }
}

/// A run's log file path, with Copy.
class RunLogPath extends StatelessWidget {
  /// Creates the row for [path].
  const RunLogPath({super.key, required this.path});

  /// The server-side path, shown, never opened.
  final String path;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    return RunFact(
      label: l10n.runDetailLogPath,
      child: Row(
        children: [
          Expanded(
            // RTL carve-out: a path reads left to right.
            child: Text(
              path,
              textDirection: TextDirection.ltr,
              style: CcFonts.code(
                textStyle: CcTypography.caption.copyWith(
                  color: t.textSecondary,
                ),
              ),
            ),
          ),
          CcIconButton(
            icon: AppIcons.copy,
            tooltip: l10n.runDetailCopyLogPath,
            onPressed: () => Clipboard.setData(ClipboardData(text: path)),
          ),
        ],
      ),
    );
  }
}
