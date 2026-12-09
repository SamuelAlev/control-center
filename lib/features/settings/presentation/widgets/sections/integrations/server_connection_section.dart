import 'package:cc_domain/cc_domain.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/server_build_provider.dart';
import 'package:control_center/core/server/server_connection_config.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/providers/server_connection_provider.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/connection_error_alert.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:control_center/shared/widgets/server_connect/server_connect_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → Integrations section for the client's paired servers (PRD 15
/// §10): the local in-app server (desktop; shown disabled in the browser,
/// which cannot host one), every paired remote server with
/// its identity fingerprint, in-app switching and adding a server by invite
/// code / URL — the URL field carries a discovery button listing `cc_server`
/// instances found on the LAN (mDNS) and the tailnet (desktop).
class ServerConnectionSection extends ConsumerStatefulWidget {
  /// Creates a [ServerConnectionSection].
  const ServerConnectionSection({super.key});

  @override
  ConsumerState<ServerConnectionSection> createState() =>
      _ServerConnectionSectionState();
}

class _ServerConnectionSectionState
    extends ConsumerState<ServerConnectionSection> {
  Object? _actionError;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _actionError = null);
    try {
      await action();
    } on Object catch (e) {
      if (mounted) {
        setState(() => _actionError = e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(serverListProvider);
    final notifier = ref.read(serverListProvider.notifier);
    final l10n = AppLocalizations.of(context);
    // Stale-binary detection (LOCAL mode): the spawned prebuilt cc_server is
    // older than this app — the honest explanation for missing-op errors
    // after an update. Same comparison the About section shows.
    final serverBuild = ref.watch(serverBuildProvider);
    final staleLocal =
        state.currentServerId == 'local' &&
        serverOlderThanClient(serverBuild) == true;
    final inBrowser = ref.watch(runsInBrowserProvider);

    return SectionCard(
      label: l10n.serverConnection,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // A browser cannot start a server of its own. The row stays, inert,
          // so the choice the desktop app offers is still visible here.
          SettingsUnavailable(
            reason: inBrowser ? l10n.settingsDesktopAppOnly : null,
            placement: SettingsReasonPlacement.below,
            child: _ServerRow(
              icon: AppIcons.monitor,
              title: l10n.serverModeLocal,
              subtitle: l10n.serverModeLocalDescription,
              facts: [
                // In the browser the build is the remote server's, not a
                // local one's.
                if (!inBrowser && serverBuild?.version != null)
                  SettingsMetaFact(value: serverBuild!.version!),
              ],
              isActive: !inBrowser && state.currentServerId == 'local',
              busy: inBrowser || state.busy,
              onSwitch: () => _run(() => notifier.switchTo('local')),
            ),
          ),
          if (!inBrowser && staleLocal) ...[
            const SizedBox(height: 8),
            CcAlert(
              title: l10n.serverStaleTitle,
              description: Text(
                l10n.serverStaleBody(
                  serverBuild!.version ?? '?',
                  BuildInfo.buildVersion,
                ),
              ),
              variant: CcAlertVariant.warning,
              icon: AppIcons.alertTriangle,
            ),
          ],
          const SizedBox(height: 8),
          for (final entry in state.entries) ...[
            _ServerRow(
              icon: AppIcons.cloud,
              title: entry.name,
              subtitle: _entryUrl(entry),
              facts: [
                SettingsMetaFact(value: _entryFingerprint(entry), code: true),
              ],
              isActive: state.currentServerId == entry.serverId,
              insecure: entry.descriptor.insecureAllowed,
              busy: state.busy,
              onSwitch: () => _run(() => notifier.switchTo(entry.serverId)),
              onRemove: state.currentServerId == entry.serverId
                  ? null
                  : () => _run(() => notifier.remove(entry.serverId)),
              removeHint: state.currentServerId == entry.serverId
                  ? l10n.serverListRemoveActiveHint
                  : null,
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              CcButton(
                onPressed: state.busy ? null : _showAddDialog,
                variant: CcButtonVariant.secondary,
                child: Text(l10n.serverListAddTitle),
              ),
            ],
          ),
          if (_actionError != null) ...[
            const SizedBox(height: 8),
            ConnectionErrorAlert(
              error: _actionError!,
              title: l10n.serverSwitchFailedTitle,
            ),
          ],
        ],
      ),
    );
  }

  /// The address this server is reached at, or null when none is recorded.
  String? _entryUrl(ServerEntry entry) =>
      entry.descriptor.paths.firstOrNull?.rpcUri?.toString();

  /// The pinned identity fingerprint, truncated for the row. It is machine
  /// truth, so it renders in the mono face beside the row rather than inside
  /// the sentence describing the server.
  String _entryFingerprint(ServerEntry entry) {
    final fp = entry.pinnedFingerprint;
    return fp.length > 12 ? fp.substring(0, 12) : fp;
  }

  Future<void> _showAddDialog({String prefillUrl = ''}) async {
    final pairedIds = {
      for (final e in ref.read(serverListProvider).entries) e.serverId,
    };
    final result = await showCcDialog<ServerConnectCredentials>(
      context: context,
      builder: (dialogContext) => ServerConnectDialog(
        title: AppLocalizations.of(dialogContext).serverListAddTitle,
        prefillUrl: prefillUrl,
        excludeServerIds: pairedIds,
      ),
    );
    if (result == null || !mounted) {
      // Dismissed, or an SSO round-trip is finishing in the browser: on the
      // desktop its credential comes back on the `control-center://pair`
      // channel and the app switches itself, so there is nothing to do here.
      return;
    }
    await _run(
      () => ref
          .read(serverListProvider.notifier)
          .addServer(
            rawUrl: result.rawUrl,
            inviteCode: result.inviteCode,
            deviceId: result.deviceId,
            psk: result.psk,
          ),
    );
  }
}

/// One server row: identity, active badge or switch action, optional remove.
class _ServerRow extends StatelessWidget {
  const _ServerRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isActive,
    required this.busy,
    this.facts = const [],
    this.insecure = false,
    this.onSwitch,
    this.onRemove,
    this.removeHint,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final List<SettingsMetaFact> facts;
  final bool isActive;
  final bool busy;
  final bool insecure;
  final VoidCallback? onSwitch;
  final VoidCallback? onRemove;
  final String? removeHint;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsEntityRow(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      title: title,
      icon: icon,
      // Active is the state that matters here: which server this client is
      // actually talking to. Everything else is "reachable, not in use".
      tone: isActive ? CcStatusTone.positive : CcStatusTone.neutral,
      statusLabel: isActive ? l10n.serverListActive : null,
      subtitle: subtitle,
      meta: [
        ...facts,
        if (insecure)
          CcBadge(
            label: l10n.serverListInsecureBadge,
            variant: CcBadgeVariant.danger,
          ),
      ],
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isActive && onSwitch != null)
            CcButton(
              onPressed: busy ? null : onSwitch,
              variant: CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              child: Text(l10n.serverListSwitch),
            ),
          if (onRemove != null) ...[
            const SizedBox(width: AppSpacing.sm),
            CcIconButton(
              icon: AppIcons.trash2,
              size: CcButtonSize.sm,
              variant: CcButtonVariant.destructive,
              tooltip: removeHint ?? l10n.remove,
              onPressed: busy ? null : onRemove,
            ),
          ],
        ],
      ),
    );
  }
}
