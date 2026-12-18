import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable_catalog.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_labels.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Hands the variables the selected node can read to every field of its
/// settings panel.
///
/// A field asks for them where it is built, so making a field
/// variable-aware is a change of widget, not a parameter threaded through
/// every section of the panel.
class PipelineVariableScope extends InheritedWidget {
  /// Creates a [PipelineVariableScope].
  const PipelineVariableScope({
    super.key,
    required this.variables,
    required this.triggerLabel,
    required super.child,
  });

  /// The scope of the node [stepId] in the graph of [steps] and run
  /// [inputs]: what it can read as the graph stands, so connecting a node
  /// changes it at once.
  static Widget forNode(
    BuildContext context, {
    required List<PipelineStepDefinition> steps,
    required List<PipelineInput> inputs,
    required String stepId,
    required Widget child,
  }) {
    final l10n = AppLocalizations.of(context);
    return PipelineVariableScope(
      variables: PipelineVariableCatalog(
        steps: steps,
        inputs: inputs,
      ).forStep(stepId),
      triggerLabel: (eventType) => triggerEventLabel(l10n, eventType),
      child: child,
    );
  }

  /// What the node can read.
  final PipelineStepVariables variables;

  /// Names a trigger event type for a person (`schedule` to "On a schedule").
  final String Function(String eventType) triggerLabel;

  /// The variables in scope at [context], or none outside a node panel.
  static PipelineStepVariables of(BuildContext context) =>
      maybeOf(context)?.variables ?? PipelineStepVariables.none;

  /// The scope at [context], or null outside a node panel.
  static PipelineVariableScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PipelineVariableScope>();

  @override
  bool updateShouldNotify(PipelineVariableScope oldWidget) =>
      !identical(oldWidget.variables, variables);
}

final RegExp _key = RegExp(r'^\$?[a-zA-Z0-9_.]+$');
final RegExp _onePlaceholder = RegExp(r'^\{\{\s*(\$?[a-zA-Z0-9_.]+)\s*\}\}$');
final RegExp _anyPlaceholder = RegExp(r'\{\{\s*(\$?[a-zA-Z0-9_.]+)\s*\}\}');

// A node stores some variables as a bare key (the loop's list, a switch key,
// the input keys) and the rest as `{{key}}` inside a template. The panel
// shows both the same way, in braces; these convert at its edge, so what is
// saved keeps the shape every body already reads.

/// How a stored bare [key] is shown: in braces. Text that is not a single
/// key (already a template, or empty) is shown as it is.
String variableAsReference(String key) {
  final trimmed = key.trim();
  return _key.hasMatch(trimmed) ? '{{$trimmed}}' : key;
}

/// What is stored for a field that holds one key: the key inside the braces
/// when [text] is exactly one reference, else [text] trimmed.
String variableAsKey(String text) {
  final trimmed = text.trim();
  return _onePlaceholder.firstMatch(trimmed)?.group(1) ?? trimmed;
}

/// How a stored list of bare [keys] is shown: `{{a}}, {{b}}`.
String variablesAsReferences(Iterable<String> keys) =>
    keys.map(variableAsReference).join(', ');

/// The keys a list field holds: every reference in [text], and every bare
/// name typed between commas or spaces.
List<String> variablesAsKeys(String text) => [
  for (final part
      in text
          .replaceAllMapped(_anyPlaceholder, (m) => ' ${m.group(1)} ')
          .split(RegExp(r'[,\s]+')))
    if (part.trim().isNotEmpty) part.trim(),
];
