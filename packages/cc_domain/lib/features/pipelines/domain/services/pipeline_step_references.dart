import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';

const TemplateRenderer _renderer = TemplateRenderer();

/// One place a step reads a variable: the reference and the field it is in.
class PipelineStepReference {
  /// Creates a [PipelineStepReference].
  const PipelineStepReference(this.ref, this.field);

  /// What is read: `key`, `$state.key` or `$trigger.key`.
  final String ref;

  /// The config field holding it (`prompt`, `extras.title`, `inputKeys`).
  final String field;
}

/// Every variable [step]'s configuration reads, field by field.
///
/// Covers both ways a node names a variable: a `{{placeholder}}` in a field a
/// body renders, and a bare key in a field that holds a key name (the loop's
/// list, a switch key, an input key). A field no body reads is not listed.
List<PipelineStepReference> pipelineStepReferences(
  PipelineStepDefinition step,
) {
  final out = <PipelineStepReference>[];
  void template(Object? value, String field) {
    if (value is String) {
      for (final ref in _renderer.placeholders(value)) {
        out.add(PipelineStepReference(ref, field));
      }
    } else if (value is List) {
      for (final entry in value) {
        template(entry, field);
      }
    }
  }

  void bare(Object? value, String field) {
    if (value is String && value.trim().isNotEmpty) {
      out.add(PipelineStepReference(value.trim(), field));
    }
  }

  final c = step.config;
  final extras = c.extras;
  template(c.label, 'label');
  template(c.prompt, 'prompt');
  template(c.script, 'script');
  template(c.repoIds, 'repoIds');
  for (final key in c.inputKeys) {
    bare(key, 'inputKeys');
  }
  for (final key in const ['title', 'body', 'spaceName', 'spaceId']) {
    template(extras[key], 'extras.$key');
  }
  template(extras[kPrCommentMessageKey], 'extras.$kPrCommentMessageKey');
  template(extras['agentIds'], 'extras.agentIds');
  if (step.bodyKey == BuiltInBodyKeys.createSpace) {
    template(extras['conversationTitle'], 'extras.conversationTitle');
  }
  if (step.bodyKey == BuiltInBodyKeys.callFlow) {
    final inputs = extras['inputs'];
    if (inputs is Map) {
      for (final value in inputs.values) {
        template(value, 'extras.inputs');
      }
    }
  }
  if (step.bodyKey == BuiltInBodyKeys.forEach) {
    bare(extras['iterableKey'], 'extras.iterableKey');
  }
  if (step.bodyKey == BuiltInBodyKeys.condition) {
    bare(extras['switchKey'], 'extras.switchKey');
    final predicate = extras['predicate'];
    if (predicate is Map) {
      _predicate(predicate, template, bare);
    }
  }
  bare(c.runWhen?.key, 'extras.runWhen');
  return out;
}

void _predicate(
  Map<Object?, Object?> node,
  void Function(Object?, String) template,
  void Function(Object?, String) bare,
) {
  switch (node['type']) {
    case 'fileExists':
      template(node['paths'], 'extras.predicate.paths');
      template(node['path'], 'extras.predicate.paths');
      bare(node['baseKey'] ?? 'repo_local_path', 'extras.predicate.baseKey');
    case 'comparison':
      final left = node['left'];
      // A left operand with braces is a template; without, it is the key.
      if (left is String && left.contains('{{')) {
        template(left, 'extras.predicate.left');
      } else {
        bare(left, 'extras.predicate.left');
      }
    default:
      final of = node['of'];
      for (final child in of is Map ? [of] : (of is List ? of : const [])) {
        if (child is Map) {
          _predicate(child, template, bare);
        }
      }
  }
}
