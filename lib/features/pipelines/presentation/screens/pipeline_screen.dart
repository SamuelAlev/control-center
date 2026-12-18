import 'package:cc_ui/cc_ui.dart';
import 'package:collection/collection.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipeline_editor_screen.dart';
import 'package:control_center/features/pipelines/presentation/widgets/built_in_pipeline_view.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One pipeline: the editor for the member's own, a read-only view
/// for a built-in.
///
/// The editor never opens on a built-in. It saves as it goes (a trigger added
/// or removed rewrites the graph), and the server refuses every write to a
/// built-in but switching it on or off.
class PipelineScreen extends ConsumerWidget {
  /// Creates a [PipelineScreen].
  const PipelineScreen({super.key, required this.pipelineId});

  /// The pipeline to open.
  final String pipelineId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return PipelineEditorScreen(pipelineId: pipelineId);
    }
    final pipelines = ref.watch(pipelinesProvider(workspaceId));
    final loaded = pipelines.value;
    if (loaded == null && !pipelines.hasError) {
      return PageWrapper(
        title: pipelineId,
        child: const Center(child: CcSpinner()),
      );
    }
    final pipeline = loaded?.firstWhereOrNull(
      (t) => t.pipelineId == pipelineId,
    );
    if (pipeline != null && pipeline.isBuiltIn) {
      return BuiltInPipelineView(pipeline: pipeline);
    }
    return PipelineEditorScreen(
      key: ValueKey(pipelineId),
      pipelineId: pipelineId,
    );
  }
}
