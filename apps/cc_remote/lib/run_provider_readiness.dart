import 'package:cc_remote/providers.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether a model can run in a workspace, as far as the model list tells.
enum PhoneRunModelsReadiness {
  /// The list is still being read, or another workspace is active: nothing
  /// is said and nothing is blocked.
  loading,

  /// At least one model is listed.
  ready,

  /// The server listed no model and no lane failed: nothing can answer, so
  /// sending is off and the composer says how to connect a provider.
  none,

  /// The list could not be read, or is empty only because a lane's list
  /// failed: nothing is blocked and the composer offers to read it again.
  unknown,
}

/// What [phoneRunModelsProvider] says about workspace [String]
/// ([PhoneRunModelsReadiness]). Only a complete, empty list is
/// [PhoneRunModelsReadiness.none]: a lane that could not be listed makes the
/// answer unknown, never "no provider".
///
/// The phone has no page to connect a provider on, so its composer only says
/// where. The list is read again when the app comes back to the foreground
/// with an incomplete answer ([refreshIncompletePhoneRunModels]), when the
/// model sheet opens on one, and when the person asks to check again, so a
/// provider connected on the desktop clears the notice by itself.
final phoneRunModelsReadinessProvider = Provider.autoDispose
    .family<PhoneRunModelsReadiness, String>((ref, workspaceId) {
      final active = ref.watch(activeWorkspaceIdProvider).value;
      final models = ref.watch(phoneRunModelsProvider(workspaceId));
      // A refresh keeps the previous answer until the new one is in.
      if (active != workspaceId) return PhoneRunModelsReadiness.loading;
      if (models.hasError) return PhoneRunModelsReadiness.unknown;
      if (!models.hasValue) return PhoneRunModelsReadiness.loading;
      return models.requireValue.isEmpty
          ? PhoneRunModelsReadiness.none
          : PhoneRunModelsReadiness.ready;
    });
