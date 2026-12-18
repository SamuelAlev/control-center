import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/code_mode/presentation/settings/code_mode_limits_section.dart';
import 'package:control_center/features/code_mode/providers/code_mode_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Settings → Workspace → Code mode.
///
/// Holds the limits, folded away because most workspaces never touch them.
/// A server that runs scripts says nothing about it (every run here has
/// `repl` exactly when it does); one that cannot says so first, with the
/// server's own reason.
///
/// A demo server runs no scripts and refuses the write, so the limits are
/// not offered at all; the notice still says why.
class CodeModeSettingsView extends ConsumerWidget {
  /// Creates a [CodeModeSettingsView].
  const CodeModeSettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null || workspaceId.isEmpty) {
      return const SizedBox.shrink();
    }
    final status = ref.watch(codeModeStatusProvider(workspaceId));
    final isAdmin =
        ref.watch(myWorkspaceRoleProvider(workspaceId))?.isAdmin ?? false;
    final demo = ref.watch(isDemoServerProvider);

    final List<Widget> sections;
    if (status.value case final s?) {
      sections = [
        if (!s.available)
          SectionCard(
            child: CcAlert(
              title: l10n.codeModeUnavailable,
              description: Text(
                l10n.codeModeUnavailableNote(s.reason ?? l10n.codeModeNoReason),
              ),
              variant: CcAlertVariant.warning,
            ),
          ),
        if (!demo)
          CodeModeLimitsSection(
            workspaceId: workspaceId,
            status: s,
            canEdit: isAdmin,
          ),
      ];
    } else if (status.hasError) {
      sections = [
        SectionCard(
          child: CcAlert(
            title: failureMessage(l10n, status.error!),
            variant: CcAlertVariant.danger,
          ),
        ),
      ];
    } else {
      sections = const [
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
          child: Center(child: CcSpinner()),
        ),
      ];
    }
    return SettingsPage(
      title: l10n.codeModeTitle,
      subtitle: l10n.codeModeSubtitle,
      actions: [
        CcButton(
          variant: CcButtonVariant.secondary,
          size: CcButtonSize.sm,
          icon: AppIcons.scrollText,
          onPressed: () => context.go(codeExecutionsRoute(workspaceId)),
          child: Text(l10n.codeModeViewExecutions),
        ),
      ],
      sections: sections,
    );
  }
}
