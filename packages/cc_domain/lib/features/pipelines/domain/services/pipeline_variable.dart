/// Where a pipeline variable comes from.
enum PipelineVariableSource {
  /// Set for every run (`workspace_id`, `pipeline_run_id`, `step_id`).
  run,

  /// A key of the payload the run's trigger sends.
  trigger,

  /// A declared input, filled in when the pipeline is run by hand.
  input,

  /// Written by a step that runs before the reader.
  step,

  /// The item a loop step is working on; exists only in that step's prompt.
  loop,
}

/// The shape of a pipeline variable's value, as far as it is known.
enum PipelineVariableType {
  /// A string.
  text,

  /// A number.
  number,

  /// True or false.
  boolean,

  /// A list; renders as JSON.
  list,

  /// A map; renders as JSON.
  object,

  /// Not known before the run (an agent's output, a loop item).
  any,
}

/// One key a body writes or a trigger sends, as a compile-time fact.
class PipelineVariableSpec {
  /// Creates a [PipelineVariableSpec].
  const PipelineVariableSpec(
    this.key,
    this.type,
    this.description, {
    this.optional = false,
  });

  /// The state / payload key.
  final String key;

  /// The value's shape.
  final PipelineVariableType type;

  /// What the value is, in one sentence.
  final String description;

  /// Whether a run may not have it (a conditional payload field, a write a
  /// body makes only in one mode).
  final bool optional;
}

/// A variable one step can read: a key, where it comes from and what it is.
class PipelineVariable {
  /// Creates a [PipelineVariable].
  const PipelineVariable({
    required this.key,
    required this.source,
    required this.type,
    this.description,
    this.sourceId,
    this.sourceLabel,
    this.mayBeMissing = false,
  });

  /// The key, as written between the braces of `{{key}}`.
  final String key;

  /// Where the value comes from.
  final PipelineVariableSource source;

  /// The value's shape.
  final PipelineVariableType type;

  /// What the value is, or null when nothing is known beyond its source.
  final String? description;

  /// What provides it: a step id, a trigger event type or an input key. Null
  /// for [PipelineVariableSource.run].
  final String? sourceId;

  /// The provider's own name (a step's label, an input's label), when it has
  /// one. A trigger has none here: the client names event types.
  final String? sourceLabel;

  /// Whether some runs reach the reader without it: one of several triggers
  /// does not send it, the payload field is conditional, or the step that
  /// writes it can be skipped or routed around.
  final bool mayBeMissing;

  /// The `{{key}}` reference a template uses to read it.
  String get reference => '{{$key}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PipelineVariable &&
          key == other.key &&
          source == other.source &&
          type == other.type &&
          description == other.description &&
          sourceId == other.sourceId &&
          sourceLabel == other.sourceLabel &&
          mayBeMissing == other.mayBeMissing;

  @override
  int get hashCode => Object.hash(
    key,
    source,
    type,
    description,
    sourceId,
    sourceLabel,
    mayBeMissing,
  );
}
