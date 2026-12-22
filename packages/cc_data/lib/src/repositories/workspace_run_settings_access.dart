import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';

/// Typed access to the two workspace run-settings keys:
/// [defaultRunSettingsSettingKey] (what a conversation without its own
/// settings runs on) and [smallTaskRunSettingsSettingKey] (titles, side
/// questions, the goal interview).
///
/// Values travel as `encodeRunSettingsSetting` JSON through the ordinary
/// workspace-settings ops; an unset, unreadable or half-written value reads
/// as null. Writing null clears the key. Writes are admin-only server-side.
extension WorkspaceRunSettingsAccess on WorkspaceSettingsRepository {
  /// The workspace default run settings of [workspaceId], or null.
  Future<RunSettings?> defaultRunSettings(String workspaceId) async =>
      decodeRunSettingsSetting(
        await get(workspaceId, defaultRunSettingsSettingKey),
      );

  /// The live workspace default run settings of [workspaceId].
  Stream<RunSettings?> watchDefaultRunSettings(String workspaceId) =>
      _watch(workspaceId, defaultRunSettingsSettingKey);

  /// Sets (or, with null, clears) the workspace default of [workspaceId].
  Future<void> setDefaultRunSettings(
    String workspaceId,
    RunSettings? settings,
  ) => _set(workspaceId, defaultRunSettingsSettingKey, settings);

  /// The small-task run settings of [workspaceId], or null (short tasks then
  /// fall back to the catalog's small model, then the workspace default).
  Future<RunSettings?> smallTaskRunSettings(String workspaceId) async =>
      decodeRunSettingsSetting(
        await get(workspaceId, smallTaskRunSettingsSettingKey),
      );

  /// The live small-task run settings of [workspaceId].
  Stream<RunSettings?> watchSmallTaskRunSettings(String workspaceId) =>
      _watch(workspaceId, smallTaskRunSettingsSettingKey);

  /// Sets (or, with null, clears) the small-task run settings of
  /// [workspaceId].
  Future<void> setSmallTaskRunSettings(
    String workspaceId,
    RunSettings? settings,
  ) => _set(workspaceId, smallTaskRunSettingsSettingKey, settings);

  Stream<RunSettings?> _watch(String workspaceId, String key) => watchAll(
    workspaceId,
  ).map((all) => decodeRunSettingsSetting(all[key])).distinct();

  Future<void> _set(String workspaceId, String key, RunSettings? settings) =>
      set(
        workspaceId,
        key,
        settings == null ? null : encodeRunSettingsSetting(settings),
      );
}
