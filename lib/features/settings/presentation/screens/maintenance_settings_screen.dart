import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_page_heading.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/about_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/backup_snapshots_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/diagnostics_defaults_button.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/embedding_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/import_holds_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/logging_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/privacy_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/sandboxing_sections.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/server_notices_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/system_behavior_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/workspace_backups_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/workspace_data_section.dart';
import 'package:control_center/features/settings/providers/backup_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/demo_unavailable.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → Server → Maintenance: what keeps the install healthy, on one
/// page.
///
/// Three subjects, each under its own heading and each reachable by a link of
/// its own (the ids match `server.maintenance`'s `SettingsNavItem.sections`):
///
///  * `diagnostics`: how agent processes are isolated, semantic search, what
///    the app does in the background, what it logs and what it reports.
///  * `backup`: whole-install snapshots, then export, import and delete for
///    one workspace. A problem only the server owner can fix (a workspace
///    that failed its integrity check, an import that needs review) comes
///    first, because the fix is right below it.
///  * `about`: the build this install runs, and its updates.
class MaintenanceSettingsScreen extends ConsumerWidget {
  /// Creates a [MaintenanceSettingsScreen].
  const MaintenanceSettingsScreen({super.key, this.openAt});

  /// The subject a link asked for, or null for the top of the page.
  final String? openAt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return SettingsPage.subjects(
      title: l10n.settingsMaintenance,
      subtitle: l10n.settingsMaintenanceDescription,
      openAt: openAt,
      subjects: [
        SettingsSubject(
          id: 'diagnostics',
          heading: SettingsPageHeading(
            title: l10n.settingsDiagnostics,
            description: l10n.settingsDiagnosticsDescription,
            trailing: const DiagnosticsDefaultsButton(),
          ),
          sections: const [
            SandboxingSections(),
            EmbeddingSection(),
            SystemBehaviorSection(),
            LoggingSection(),
            PrivacySection(),
          ],
        ),
        SettingsSubject(
          id: 'backup',
          heading: SettingsPageHeading(
            title: l10n.settingsBackupRestore,
            description: l10n.settingsBackupRestoreDescription,
          ),
          sections: _backup(ref),
        ),
        SettingsSubject(
          id: 'about',
          heading: SettingsPageHeading(
            title: l10n.settingsAbout,
            description: l10n.settingsAboutDescription,
          ),
          sections: const [AboutSection()],
        ),
      ],
    );
  }

  List<Widget> _backup(WidgetRef ref) {
    // demo: `backup.*` and `workspaces.export`/`import` are not exposed, and
    // each card would otherwise sit in a failed-load state. Answering before
    // any of them is built also keeps their providers from asking.
    if (ref.watch(isDemoServerProvider)) {
      return const [
        SectionCard(
          child: DemoUnavailable(
            capability: DemoCapability.serverAdmin,
            compact: true,
          ),
        ),
      ];
    }
    final hasImportHolds = ref.watch(heldGrantsProvider).isNotEmpty;
    return [
      if (showServerNotices(ref)) const ServerNoticesSection(),
      if (hasImportHolds) const ImportHoldsSection(),
      const BackupSnapshotsSection(),
      const WorkspaceBackupsSection(),
      const WorkspaceDataSection(),
    ];
  }
}
