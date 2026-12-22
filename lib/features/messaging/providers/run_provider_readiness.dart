import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether a model can run in a workspace, as far as the model list tells.
enum RunModelsReadiness {
  /// The list is still being read: nothing is said and nothing is blocked.
  loading,

  /// At least one model is listed.
  ready,

  /// The server listed no model and no lane failed: nothing can answer, so
  /// sending is off and the composer says how to connect a provider.
  none,

  /// The list could not be read, or is empty only because a lane's list
  /// failed: nobody knows, so nothing is blocked and the composer offers to
  /// read it again.
  unknown,
}

/// What [runModelOptionsProvider] says about workspace [String]
/// ([RunModelsReadiness]).
///
/// Only a complete, empty list is [RunModelsReadiness.none]: a lane that
/// could not be listed makes the answer unknown, never "no provider".
///
/// Connecting or removing a provider, or a Claude account, in Settings reads
/// the list again, fresh from the server (`refreshRunModels`), so the
/// composer follows without a restart. A provider connected on another
/// client, or a CLI installed on the server, is picked up when the person
/// asks to check again, opens the model picker, or comes back to the app
/// while the last answer was incomplete (`refreshIncompleteRunModels`): each
/// reads the list fresh too.
final runModelsReadinessProvider = Provider.autoDispose
    .family<RunModelsReadiness, String>((ref, workspaceId) {
      final models = ref.watch(runModelOptionsProvider(workspaceId));
      // A refresh keeps the previous answer until the new one is in.
      if (models.hasError) {
        return RunModelsReadiness.unknown;
      }
      if (!models.hasValue) {
        return RunModelsReadiness.loading;
      }
      return models.requireValue.isEmpty
          ? RunModelsReadiness.none
          : RunModelsReadiness.ready;
    });

/// Whether sending is off in workspace [String] because no model can run
/// there ([RunModelsReadiness.none]).
final runProvidersMissingProvider = Provider.autoDispose.family<bool, String>(
  (ref, workspaceId) =>
      ref.watch(runModelsReadinessProvider(workspaceId)) ==
      RunModelsReadiness.none,
);
