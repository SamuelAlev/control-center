import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/server_build_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The warning that the connected server's build is older than this app.
///
/// What fixes it depends on who runs the server: the app restarts the server
/// it bundles, while a server running elsewhere has to be updated and its
/// `cc_server` process restarted by whoever operates it.
class ServerStaleAlert extends ConsumerWidget {
  /// Creates a [ServerStaleAlert] for the stale [server] build.
  const ServerStaleAlert({required this.server, super.key});

  /// The connected server's build identity.
  final ServerBuild server;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final bundled = ref.watch(appHostsServerProvider);
    final serverVersion = server.version ?? '?';
    return CcAlert(
      title: bundled ? l10n.serverStaleTitle : l10n.serverStaleRemoteTitle,
      description: Text(
        bundled
            ? l10n.serverStaleBody(serverVersion, BuildInfo.buildVersion)
            : l10n.serverStaleRemoteBody(serverVersion, BuildInfo.buildVersion),
      ),
      variant: CcAlertVariant.warning,
      icon: AppIcons.alertTriangle,
    );
  }
}

/// The one-line remedy shown where a missing server op reveals a stale server:
/// restart the app when it hosts the server, otherwise restart the server.
String staleServerHint(AppLocalizations l10n, WidgetRef ref) =>
    ref.watch(appHostsServerProvider)
    ? l10n.agentActivityUnsupportedHint
    : l10n.agentActivityUnsupportedHintRemote;
