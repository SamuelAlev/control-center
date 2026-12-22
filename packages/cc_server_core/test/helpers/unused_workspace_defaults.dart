import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_infra/cc_infra.dart' show WorkspaceDefaultRunSettings;

/// The workspace default run settings rule over a store that never writes,
/// for a catalog whose tests never pass a runnable model (their
/// `runModelAvailable` refuses every one, so no pick reaches it).
WorkspaceDefaultRunSettings unusedWorkspaceDefaults() =>
    WorkspaceDefaultRunSettings(store: _NeverWrites());

class _NeverWrites implements WorkspaceSettingFirstWrite {
  @override
  Future<bool> setIfAbsent(String workspaceId, String key, String value) =>
      throw StateError('no test here picks a runnable model');
}
