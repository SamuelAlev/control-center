import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';

/// The models a workspace's runs can be started on, as the server sees them:
/// the lanes it can start for the caller and the models each lists.
abstract interface class RunModelsRepository {
  /// Every usable model for [workspaceId], in the order the server lists
  /// them. A lane that needs the caller's own sign-in lists only when they
  /// have one.
  Future<List<RunModelOption>> list({required String workspaceId});
}
