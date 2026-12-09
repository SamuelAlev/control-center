import 'package:cc_domain/cc_domain.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/server_build_provider.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/desktop_update_action.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → Server → Maintenance, under About: the build identity of this client and the
/// connected server, plus the desktop "Check for updates" action.
///
/// This is the truth surface of the version-identity work: one CI-stamped
/// const ([BuildInfo]) compiles into both the app and the server it spawns,
/// so a mismatch here is a REAL stale binary (a bundled `cc_server` that
/// predates the app), not a drifted hand-typed string. The updater itself is
/// separate: macOS/Windows prompt through Sparkle/WinSparkle (release notes
/// + explicit confirm), Linux opens the release page. In the browser the
/// button stays, disabled: the site decides the version, not this page.
class AboutSection extends ConsumerWidget {
  /// Creates an [AboutSection].
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final server = ref.watch(serverBuildProvider);
    final older = serverOlderThanClient(server);

    // No label: the card sits alone under the page's About heading.
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _VersionRow(
            label: l10n.aboutAppVersion,
            value: '${BuildInfo.buildVersion} (${BuildInfo.buildGitSha})',
          ),
          _VersionRow(
            label: l10n.aboutServerVersion,
            value: server?.version == null
                ? l10n.aboutServerUnknown
                : '${server!.version} (${server.gitSha ?? '—'})',
          ),
          if (server?.catalogVersion != null)
            _VersionRow(
              label: l10n.aboutRpcCatalog,
              value: 'v${server!.catalogVersion}',
            ),
          if (older == true) ...[
            const SizedBox(height: 8),
            CcAlert(
              title: l10n.serverStaleTitle,
              description: Text(
                l10n.serverStaleBody(
                  server!.version ?? '?',
                  BuildInfo.buildVersion,
                ),
              ),
              variant: CcAlertVariant.warning,
              icon: AppIcons.alertTriangle,
            ),
          ],
          const SizedBox(height: 12),
          if (ref.watch(runsInBrowserProvider))
            // Not [DesktopUpdateAction]: its controller drives the desktop
            // updater, which a browser does not have.
            SettingsUnavailable(
              reason: l10n.settingsUpdatesComeWithSite,
              placement: SettingsReasonPlacement.below,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: CcButton(
                  onPressed: null,
                  variant: CcButtonVariant.secondary,
                  child: Text(l10n.updateCheckButton),
                ),
              ),
            )
          else
            const DesktopUpdateAction(),
        ],
      ),
    );
  }
}

class _VersionRow extends StatelessWidget {
  const _VersionRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 200,
            child: Text(
              label,
              style: CcTypography.bodySm.copyWith(color: t?.textTertiary),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: CcTypography.body.copyWith(color: t?.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
