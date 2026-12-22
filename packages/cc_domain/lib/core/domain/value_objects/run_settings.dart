/// The lane, model and effort a run uses.
///
/// The three travel together: a model id only means something on its lane
/// ([adapterId]: the built-in harness, Claude Code, an ACP runner), and the
/// effort vocabulary comes from that lane and model.
class RunSettings {
  /// Creates [RunSettings].
  RunSettings({required this.adapterId, required this.modelId, this.effort}) {
    if (adapterId.trim().isEmpty) {
      throw ArgumentError('RunSettings.adapterId must not be empty');
    }
    if (modelId.trim().isEmpty) {
      throw ArgumentError('RunSettings.modelId must not be empty');
    }
    final level = effort;
    if (level != null && level.trim().isEmpty) {
      throw ArgumentError('RunSettings.effort must be null or non-empty');
    }
  }

  /// Reads the wire/stored map written by [toJson].
  ///
  /// Returns null when [json] is null or names no adapter or no model: stored
  /// settings are optional everywhere, and a half-written value is no value.
  static RunSettings? tryFromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }
    return tryOf(
      adapterId: json['adapter_id'] as String?,
      modelId: json['model_id'] as String?,
      effort: json['effort'] as String?,
    );
  }

  /// Builds settings from nullable columns; null unless both the adapter and
  /// the model are present.
  static RunSettings? tryOf({
    required String? adapterId,
    required String? modelId,
    String? effort,
  }) {
    if (adapterId == null ||
        adapterId.trim().isEmpty ||
        modelId == null ||
        modelId.trim().isEmpty) {
      return null;
    }
    final level = effort == null || effort.trim().isEmpty ? null : effort;
    return RunSettings(adapterId: adapterId, modelId: modelId, effort: level);
  }

  /// The longest model id or effort a run takes.
  static const int maxValueLength = 256;

  /// Whether [value] may reach a run as a model id or an effort: not
  /// starting with `-` (a CLI would read it as an option), no control
  /// character, at most [maxValueLength] long. The value object stays
  /// lenient (a stored value of another shape still reads); the checks of
  /// what may run ([isRunnable]) refuse it.
  static bool isPlainValue(String value) =>
      value.isNotEmpty &&
      value.length <= maxValueLength &&
      !value.startsWith('-') &&
      !value.codeUnits.any((c) => c < 0x20 || c == 0x7f);

  /// Whether the model id and the effort are both [isPlainValue]: settings
  /// of another shape never run.
  bool get isRunnable =>
      isPlainValue(modelId) && (effort == null || isPlainValue(effort!));

  /// The adapter (lane) id, e.g. the built-in harness or Claude Code.
  final String adapterId;

  /// The model id as that adapter names it.
  final String modelId;

  /// The reasoning level id of [modelId] on [adapterId], or null for the
  /// model's own default.
  final String? effort;

  /// The wire/stored form.
  Map<String, dynamic> toJson() => {
    'adapter_id': adapterId,
    'model_id': modelId,
    if (effort != null) 'effort': effort,
  };

  /// Copy with; [removeEffort] clears the effort.
  RunSettings copyWith({
    String? adapterId,
    String? modelId,
    String? effort,
    bool removeEffort = false,
  }) => RunSettings(
    adapterId: adapterId ?? this.adapterId,
    modelId: modelId ?? this.modelId,
    effort: removeEffort ? null : effort ?? this.effort,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RunSettings &&
          adapterId == other.adapterId &&
          modelId == other.modelId &&
          effort == other.effort;

  @override
  int get hashCode => Object.hash(adapterId, modelId, effort);

  @override
  String toString() => 'RunSettings($adapterId/$modelId, effort: $effort)';
}
