import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// The task an eval suite runs against a fixture (PRD 21 §5).
class EvalTask {
  /// Creates an [EvalTask].
  const EvalTask({
    required this.prompt,
    this.settings,
    this.mode = 'chat',
    this.setup = const {},
  });

  /// Parses from a suite's `taskJson`.
  factory EvalTask.fromJson(Map<String, dynamic> json) => EvalTask(
    prompt: json['prompt'] as String? ?? '',
    settings: RunSettings.tryFromJson(
      (json['settings'] as Map?)?.cast<String, dynamic>(),
    ),
    mode: json['mode'] as String? ?? 'chat',
    setup: (json['setup'] as Map?)?.cast<String, dynamic>() ?? const {},
  );

  /// Parses from a JSON string.
  factory EvalTask.fromJsonString(String source) => EvalTask.fromJson(
    source.trim().isEmpty
        ? const {}
        : jsonDecode(source) as Map<String, dynamic>,
  );

  /// The task prompt the agent runs.
  final String prompt;

  /// The adapter, model and effort the task runs on, or null for the
  /// workspace default.
  final RunSettings? settings;

  /// The conversation mode.
  final String mode;

  /// Opaque per-task setup (e.g. seeded bug ids, expected-signal config).
  final Map<String, dynamic> setup;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => {
    'prompt': prompt,
    if (settings case final s?) 'settings': s.toJson(),
    'mode': mode,
    if (setup.isNotEmpty) 'setup': setup,
  };

  /// Serializes to a JSON string.
  String toJsonString() => jsonEncode(toJson());

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EvalTask &&
          prompt == other.prompt &&
          settings == other.settings &&
          mode == other.mode &&
          _mapEquals(setup, other.setup);

  @override
  int get hashCode => Object.hash(prompt, settings, mode, setup.length);
}

bool _mapEquals(Map<String, dynamic> a, Map<String, dynamic> b) {
  if (a.length != b.length) {
    return false;
  }
  for (final e in a.entries) {
    if (b[e.key] != e.value) {
      return false;
    }
  }
  return true;
}
