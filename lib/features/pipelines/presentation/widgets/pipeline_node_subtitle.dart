import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart'
    show NodeType;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Whether [step] runs another pipeline as one step. Its card is drawn as a
/// stack on both canvases.
bool isSubPipelineStep(PipelineStepDefinition step) =>
    step.bodyKey == BuiltInBodyKeys.callFlow;

/// The workspace's pipeline names by pipeline id, for the editor nodes that
/// name another pipeline. Absent in a tree that has none to offer; a node
/// then shows the pipeline id.
class PipelineNameScope extends InheritedWidget {
  /// Provides [names] to the editor canvas under [child].
  const PipelineNameScope({
    super.key,
    required this.names,
    required super.child,
  });

  /// Pipeline name by pipeline id.
  final Map<String, String> names;

  /// The name of the pipeline [pipelineId], or the id when it is not known.
  static String nameOf(BuildContext context, String pipelineId) =>
      context
          .dependOnInheritedWidgetOfExactType<PipelineNameScope>()
          ?.names[pipelineId] ??
      pipelineId;

  @override
  bool updateShouldNotify(PipelineNameScope old) {
    if (old.names.length != names.length) {
      return true;
    }
    return names.entries.any((e) => old.names[e.key] != e.value);
  }
}

/// The line under an editor node's title: what the node does, in its own
/// words. A sub-pipeline node names the pipeline it runs, and says so when
/// none is picked, since it cannot run without one. Any other node shows the
/// first line of its prompt or script, else the name of the agent it defines,
/// else its type.
String pipelineNodeSubtitle(
  BuildContext context,
  PipelineStepDefinition step,
  NodeType? type,
) {
  final config = step.config;
  if (isSubPipelineStep(step)) {
    final id = config.extras['pipelineId'];
    return id is String && id.isNotEmpty
        ? PipelineNameScope.nameOf(context, id)
        : AppLocalizations.of(context).nodeConfigCallNoPipeline;
  }
  for (final text in [config.prompt, config.script]) {
    for (final line in (text ?? '').split('\n')) {
      if (line.trim().isNotEmpty) {
        return line.trim();
      }
    }
  }
  final agentName = config.agent?.label?.trim();
  if (agentName != null && agentName.isNotEmpty) {
    return agentName;
  }
  return type?.displayName ?? step.bodyKey;
}
