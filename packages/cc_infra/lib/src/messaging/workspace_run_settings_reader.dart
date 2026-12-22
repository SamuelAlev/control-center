import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';

/// The run settings a workspace's short tasks run on, or null when there are
/// none: titles, side answers and the goal interview are then off, never run
/// on some other model.
typedef SmallTaskSettingsOf = Future<RunSettings?> Function(String workspaceId);

/// The workspace's default run settings (Settings → Models), or null when
/// none is set.
typedef WorkspaceDefaultSettingsOf =
    Future<RunSettings?> Function(String workspaceId);

/// Reads the workspace-level run settings, per call, so an edit in Settings
/// → Models applies to the next run without a restart.
class WorkspaceRunSettingsReader {
  /// Creates the reader over the workspace settings and `smallModelOf`, the
  /// model catalog's small model for the workspace (null when the catalog
  /// names none).
  const WorkspaceRunSettingsReader({
    required this._settings,
    required this._smallModelOf,
  });

  final WorkspaceSettingsRepository _settings;
  final Future<RunSettings?> Function(String workspaceId) _smallModelOf;

  /// The workspace default ([defaultRunSettingsSettingKey]).
  Future<RunSettings?> workspaceDefault(String workspaceId) async =>
      decodeRunSettingsSetting(
        await _settings.get(workspaceId, defaultRunSettingsSettingKey),
      );

  /// What short tasks run on: the [smallTaskRunSettingsSettingKey] setting,
  /// else the catalog's small model, else the workspace default
  /// ([smallTaskRunSettings]).
  Future<RunSettings?> smallTask(String workspaceId) async {
    final setting = decodeRunSettingsSetting(
      await _settings.get(workspaceId, smallTaskRunSettingsSettingKey),
    );
    // The setting wins: nothing else is asked when it is set.
    if (setting != null) {
      return setting;
    }
    return smallTaskRunSettings(
      setting: null,
      smallModel: await _smallModelOf(workspaceId),
      workspaceDefault: await workspaceDefault(workspaceId),
    );
  }
}
