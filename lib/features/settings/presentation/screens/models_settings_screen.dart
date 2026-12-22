import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/run_model_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/workspace_budget_section.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/widgets.dart';

/// Settings → Workspace → Models: the model and effort a run gets when
/// nothing names one, the model short tasks (titles, summaries) use, and the
/// workspace's monthly budget.
class ModelsSettingsScreen extends StatelessWidget {
  /// Creates a [ModelsSettingsScreen].
  const ModelsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspaceId = context.currentWorkspaceId;
    if (workspaceId == null) {
      return const SizedBox.shrink();
    }
    return SettingsPage(
      title: l10n.settingsModelsTitle,
      subtitle: l10n.settingsModelsDescription,
      sections: [
        RunModelSection(workspaceId: workspaceId, slot: RunModelSlot.standard),
        RunModelSection(workspaceId: workspaceId, slot: RunModelSlot.smallTask),
        WorkspaceBudgetSection(workspaceId: workspaceId),
      ],
    );
  }
}
