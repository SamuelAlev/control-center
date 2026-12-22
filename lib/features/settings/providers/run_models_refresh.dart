import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// [refreshRunModels] after a change made in Settings (a provider, a Claude
/// account): the workspace the person is in reads its list fresh, every
/// other one from the caches that read refreshed.
void refreshActiveRunModels(WidgetRef ref) =>
    refreshRunModels(ref, ref.read(activeWorkspaceIdProvider));

/// [refreshActiveRunModels] from a provider.
void refreshActiveRunModelsFrom(Ref ref) =>
    refreshRunModelsFrom(ref, ref.read(activeWorkspaceIdProvider));
