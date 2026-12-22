import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:collection/collection.dart';

/// Who runs a pipeline step: system prompt text, the skills offered and the
/// lane, model and effort.
///
/// The config of an Agent node (`agent.definition`) and, with the same shape,
/// the inline "Define here" block of a node that runs an agent
/// (`conversation.promptAgent`, `flow.forEach`, `human.gate`, `goal.pursue`).
/// Stored under the node config's `agent` key; every field is optional.
class PipelineAgentSpec {
  /// Creates a [PipelineAgentSpec].
  const PipelineAgentSpec({
    this.prompt,
    this.skills,
    this.adapterId,
    this.modelId,
    this.effort,
    this.label,
  });

  /// Reads the stored form written by [toJson].
  factory PipelineAgentSpec.fromJson(Map<String, dynamic> json) {
    final rawSkills = json['skills'];
    return PipelineAgentSpec(
      prompt: json['prompt'] as String?,
      skills: rawSkills is List
          ? List<String>.unmodifiable(rawSkills.whereType<String>())
          : null,
      adapterId: json['adapterId'] as String?,
      modelId: json['modelId'] as String?,
      effort: json['effort'] as String?,
      label: json['label'] as String?,
    );
  }

  /// System prompt text, taken literally (no `{{key}}` rendering): it is who
  /// the agent is, not what the step asks.
  final String? prompt;

  /// Skill refs (`slug` or `repo:<repoId>:<slug>`) the agent is offered.
  /// Null states nothing (every skill stays offered); a list, even an empty
  /// one, is exactly the skills offered.
  final List<String>? skills;

  /// The lane the agent runs on; meaningful only with [modelId].
  final String? adapterId;

  /// The model, as [adapterId] names it.
  final String? modelId;

  /// The model's reasoning level, or null for its default.
  final String? effort;

  /// The agent's display name (`QA`, `Lead`).
  final String? label;

  /// The run settings this spec states, or null when it names no complete
  /// lane and model pair.
  RunSettings? get settings =>
      RunSettings.tryOf(adapterId: adapterId, modelId: modelId, effort: effort);

  /// The prompt, trimmed, or null when blank.
  String? get promptText {
    final text = prompt?.trim();
    return text == null || text.isEmpty ? null : text;
  }

  /// Whether this spec defines anything a run uses: a prompt, a model or at
  /// least one skill. A spec that defines nothing cannot stand in for an
  /// agent.
  bool get definesAnything =>
      promptText != null ||
      settings != null ||
      (skills != null && skills!.isNotEmpty);

  /// The stored form; absent fields are left out.
  Map<String, dynamic> toJson() => {
    if (prompt != null) 'prompt': prompt,
    if (skills != null) 'skills': skills,
    if (adapterId != null) 'adapterId': adapterId,
    if (modelId != null) 'modelId': modelId,
    if (effort != null) 'effort': effort,
    if (label != null) 'label': label,
  };

  /// Copy with the given fields replaced; a `clear…` flag sets its field to
  /// null ([clearSettings] clears the adapter, the model and the effort).
  PipelineAgentSpec copyWith({
    String? prompt,
    List<String>? skills,
    String? adapterId,
    String? modelId,
    String? effort,
    String? label,
    bool clearPrompt = false,
    bool clearSkills = false,
    bool clearSettings = false,
    bool clearEffort = false,
    bool clearLabel = false,
  }) => PipelineAgentSpec(
    prompt: clearPrompt ? null : prompt ?? this.prompt,
    skills: clearSkills ? null : skills ?? this.skills,
    adapterId: clearSettings ? null : adapterId ?? this.adapterId,
    modelId: clearSettings ? null : modelId ?? this.modelId,
    effort: clearSettings || clearEffort ? null : effort ?? this.effort,
    label: clearLabel ? null : label ?? this.label,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PipelineAgentSpec &&
          prompt == other.prompt &&
          const ListEquality<String>().equals(skills, other.skills) &&
          adapterId == other.adapterId &&
          modelId == other.modelId &&
          effort == other.effort &&
          label == other.label;

  @override
  int get hashCode => Object.hash(
    prompt,
    skills == null ? null : const ListEquality<String>().hash(skills),
    adapterId,
    modelId,
    effort,
    label,
  );

  @override
  String toString() =>
      'PipelineAgentSpec(label: $label, model: $adapterId/$modelId, '
      'effort: $effort, skills: $skills)';
}
