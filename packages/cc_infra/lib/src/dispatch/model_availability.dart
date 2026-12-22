import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// Whether the workspace [workspaceId] can run [settings]: its adapter is
/// installed and its model is one that adapter lists for the workspace.
///
/// A model choice that comes from a run or a command (a sub-agent's model, a
/// goal's checker) is checked here before anything is stored: an unknown
/// model is refused, never replaced by another one.
typedef ModelAvailability =
    Future<bool> Function(String workspaceId, RunSettings settings);
