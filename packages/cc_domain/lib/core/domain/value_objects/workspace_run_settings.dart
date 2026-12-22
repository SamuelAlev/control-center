import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// Workspace setting holding the run settings a conversation without its own
/// runs on (`RunSettings.toJson` as JSON). Edited in Settings → Models.
const String defaultRunSettingsSettingKey = 'default_run_settings';

/// Workspace setting holding the run settings of short tasks (titles, side
/// questions, the goal interview), as JSON.
const String smallTaskRunSettingsSettingKey = 'small_task_run_settings';

/// Reads a stored run-settings setting; null when [raw] is unset, not JSON,
/// or names no adapter or no model.
RunSettings? decodeRunSettingsSetting(String? raw) {
  if (raw == null || raw.trim().isEmpty) {
    return null;
  }
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }
    return RunSettings.tryFromJson(decoded);
  } on FormatException {
    return null;
  } on TypeError {
    return null;
  }
}

/// The stored form of a run-settings setting.
String encodeRunSettingsSetting(RunSettings settings) =>
    jsonEncode(settings.toJson());

/// The run settings a short task uses: the workspace's
/// [smallTaskRunSettingsSettingKey] setting, else the catalog's small model,
/// else the workspace default. Null turns the task off.
RunSettings? smallTaskRunSettings({
  required RunSettings? setting,
  required RunSettings? smallModel,
  required RunSettings? workspaceDefault,
}) => setting ?? smallModel ?? workspaceDefault;

/// Splits a model reference as the model list prints it (`adapter/model`)
/// at its first slash; null when either side is empty. A model id may hold
/// further slashes (`openrouter/anthropic/claude`); an adapter id never does.
({String adapterId, String modelId})? splitModelRef(String ref) {
  final trimmed = ref.trim();
  final sep = trimmed.indexOf('/');
  if (sep <= 0 || sep == trimmed.length - 1) {
    return null;
  }
  return (
    adapterId: trimmed.substring(0, sep),
    modelId: trimmed.substring(sep + 1),
  );
}

/// The `data.kind` of a run's model override that is not `adapter/model`
/// ([splitModelRef] finds no adapter and model in it); a client localizes it.
const String modelOverrideInvalidKind = 'model_override_invalid';

/// The `adapter/model` form of [settings], as the model list prints it.
String modelRefOf(RunSettings settings) =>
    '${settings.adapterId}/${settings.modelId}';
