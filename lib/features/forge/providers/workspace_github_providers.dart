import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_connect_mode.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/auth/providers/oauth_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/providers/provider_apps_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// This workspace's GitHub identity as the server reports it.
///
/// Presence flags only — the private key and client secret never leave the
/// server.
class WorkspaceGitHubStatusView {
  /// Creates a [WorkspaceGitHubStatusView].
  const WorkspaceGitHubStatusView({required this.app, required this.mode});

  /// Decodes a `workspaceGitHub.status` payload.
  factory WorkspaceGitHubStatusView.fromJson(Map<String, dynamic> json) =>
      WorkspaceGitHubStatusView(
        app: ProviderAppStatusView.fromJson(json),
        mode: WorkspaceConnectMode.fromWire(json['connect_mode'] as String?),
      );

  /// The workspace's own App credentials (used only in
  /// [WorkspaceConnectMode.own]).
  final ProviderAppStatusView app;

  /// Whose apps the workspace uses; its own App applies only in
  /// [WorkspaceConnectMode.own].
  final WorkspaceConnectMode mode;
}

/// The current workspace's GitHub identity, or null when the card should not
/// render (demo, non-admin). Completes with the server's error when it
/// cannot answer.
final workspaceGitHubStatusProvider =
    FutureProvider<WorkspaceGitHubStatusView?>((ref) async {
      if (ref.watch(isDemoServerProvider)) {
        return null;
      }
      final workspaceId = ref.watch(activeWorkspaceIdProvider);
      if (workspaceId == null) {
        return null;
      }
      final role = ref.watch(myWorkspaceRoleProvider(workspaceId));
      if (role == null || !role.isAdmin) {
        return null;
      }
      final data = await ref
          .watch(rpcClientProvider)
          .call('workspaceGitHub.status', overlayWorkspaceArgs(workspaceId));
      return WorkspaceGitHubStatusView.fromJson(data);
    });

/// Saves one field of this workspace's GitHub App credentials.
Future<void> saveWorkspaceGitHubApp(
  WidgetRef ref,
  Map<String, String> fields,
) async {
  final workspaceId = ref.read(activeWorkspaceIdProvider);
  await ref.read(rpcClientProvider).call('workspaceGitHub.save', {
    ...fields,
    ...overlayWorkspaceArgs(workspaceId),
  });
  // The field that asked may be gone by now; using its ref then throws.
  if (ref.context.mounted) {
    ref.invalidate(workspaceGitHubStatusProvider);
  }
}

/// Asks GitHub whether this workspace's App credentials actually work.
Future<WorkspaceGitHubStatusView> testWorkspaceGitHubApp(WidgetRef ref) async {
  final workspaceId = ref.read(activeWorkspaceIdProvider);
  final data = await ref
      .read(rpcClientProvider)
      .call('workspaceGitHub.test', overlayWorkspaceArgs(workspaceId));
  if (ref.context.mounted) {
    ref.invalidate(workspaceGitHubStatusProvider);
  }
  return WorkspaceGitHubStatusView.fromJson(data);
}

/// The GitHub App setup ops (manifest, install link, installations).
final githubAppSetupProvider = Provider<RemoteGitHubAppSetup>(
  (ref) => RemoteGitHubAppSetup(ref.watch(rpcClientProvider)),
);

/// The installations a workspace's GitHub lane can see, from the App's
/// cached listing. Never completes with an error: a failure reads as "none
/// yet".
final githubInstallationsProvider =
    AsyncNotifierProvider.family<
      GitHubInstallationsNotifier,
      List<GitHubInstallationView>,
      String
    >(GitHubInstallationsNotifier.new);

/// Reads one workspace's GitHub App installations, and asks GitHub afresh on
/// an admin's explicit refresh.
class GitHubInstallationsNotifier
    extends AsyncNotifier<List<GitHubInstallationView>> {
  /// Creates the notifier for [workspaceId].
  GitHubInstallationsNotifier(this.workspaceId);

  /// The workspace whose GitHub lane is listed.
  final String workspaceId;

  @override
  Future<List<GitHubInstallationView>> build() async {
    try {
      return await ref
          .watch(githubAppSetupProvider)
          .installations(workspaceId: workspaceId);
    } on Object {
      return const [];
    }
  }

  /// Asks GitHub afresh (after installing the App somewhere). The server
  /// honours it only for a workspace admin; a failure throws to the caller
  /// and keeps the listing shown.
  Future<void> refresh() async {
    final fresh = await ref
        .read(githubAppSetupProvider)
        .installations(workspaceId: workspaceId, refresh: true);
    state = AsyncData(fresh);
  }
}
