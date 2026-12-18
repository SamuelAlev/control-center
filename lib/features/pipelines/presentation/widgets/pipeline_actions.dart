import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_duplicate.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

/// First unused `pipeline_N` id. A timestamp suffix is used only when the
/// list has not loaded yet — guessing `pipeline_1` against an unknown set is
/// how two clicks would collide.
String allocatePipelineId(Iterable<String>? existingIds) {
  if (existingIds == null) {
    return 'pipeline_${DateTime.now().millisecondsSinceEpoch}';
  }
  final taken = existingIds.toSet();
  var i = 1;
  var candidate = 'pipeline_$i';
  while (taken.contains(candidate)) {
    i += 1;
    candidate = 'pipeline_$i';
  }
  return candidate;
}

/// Switches the pipeline on or off, which is the one change a built-in takes.
///
/// Sends the stored definition with the flag flipped, never a list row's or an
/// editor's view of it: the server refuses a built-in that differs in anything
/// else.
Future<void> setPipelineEnabled(
  BuildContext context,
  WidgetRef ref, {
  required String workspaceId,
  required String pipelineId,
  required bool enabled,
}) async {
  final l10n = AppLocalizations.of(context);
  final toasts = CcToastScope.of(context);
  final repo = ref.read(pipelineRepositoryProvider);
  try {
    final stored = await repo.getById(workspaceId, pipelineId);
    if (stored == null) {
      return;
    }
    // copyWith, not a hand-rebuilt definition: flipping one flag must not
    // drop the pipeline's declared inputs or its concurrency cap.
    await repo.upsert(stored.copyWith(isEnabled: enabled));
  } on Object catch (e) {
    toasts.show(l10n.errorWithDetail('$e'), variant: CcToastVariant.danger);
  }
}

/// Copies the pipeline and its triggers into a new one of the member's own,
/// then opens the copy in the editor.
///
/// Everything the flow needs is read before the first await: the row that
/// started it may be rebuilt, or gone, by the time the server answers.
Future<void> duplicatePipelineAndOpen(
  BuildContext context,
  WidgetRef ref, {
  required String workspaceId,
  required String pipelineId,
}) async {
  final l10n = AppLocalizations.of(context);
  final toasts = CcToastScope.of(context);
  final router = GoRouter.of(context);
  final pipelines = ref.read(pipelineRepositoryProvider);
  final triggers = ref.read(pipelineTriggerRepositoryProvider);
  void failed(Object e) =>
      toasts.show(l10n.errorWithDetail('$e'), variant: CcToastVariant.danger);

  final PipelineCopy copy;
  try {
    final source = await pipelines.getById(workspaceId, pipelineId);
    if (source == null) {
      return;
    }
    final existing = await pipelines.forWorkspace(workspaceId);
    copy = duplicatePipeline(
      source: source,
      triggers: await triggers.forWorkspace(workspaceId),
      pipelineId: allocatePipelineId(existing.map((t) => t.pipelineId)),
      name: l10n.pipelineCopyName(source.name),
      newTriggerId: () => const Uuid().v4(),
    );
    await pipelines.upsert(copy.pipeline);
  } on Object catch (e) {
    failed(e);
    return;
  }
  // The copy exists now. A trigger the server refuses is said, and the editor
  // still opens: it offers to add one.
  for (final trigger in copy.triggers) {
    try {
      await triggers.insert(trigger);
    } on Object catch (e) {
      failed(e);
      break;
    }
  }
  router.go(pipelineEditorRoute(workspaceId, copy.pipeline.pipelineId));
}

/// The switch that turns a pipeline on or off.
///
/// A built-in the product depends on shows it on and locked, and says why on
/// hover; the server refuses to switch one off whatever the client sends.
class PipelineSwitch extends ConsumerWidget {
  /// Creates a [PipelineSwitch].
  const PipelineSwitch({
    super.key,
    required this.pipeline,
    required this.semanticLabel,
  });

  /// The pipeline the switch belongs to.
  final PipelineDefinition pipeline;

  /// The switch's accessible name.
  final String semanticLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (pipelineIsAlwaysOn(pipeline)) {
      final why = AppLocalizations.of(context).pipelineAlwaysOn;
      return CcTooltip(
        message: why,
        child: Semantics(
          hint: why,
          child: CcSwitch(
            value: true,
            onChanged: null,
            semanticLabel: semanticLabel,
          ),
        ),
      );
    }
    return CcSwitch(
      value: pipeline.isEnabled,
      semanticLabel: semanticLabel,
      onChanged: (value) => unawaited(
        setPipelineEnabled(
          context,
          ref,
          workspaceId: pipeline.workspaceId,
          pipelineId: pipeline.pipelineId,
          enabled: value,
        ),
      ),
    );
  }
}
