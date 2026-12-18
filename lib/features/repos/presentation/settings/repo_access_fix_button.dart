import 'package:cc_domain/core/domain/value_objects/repo_access.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/auth/providers/provider_sign_in_controller.dart'
    show externalUrlOpenerProvider;
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The fix for a repository row whose GitHub App does not reach it: "Install
/// GitHub App" when the App is missing on the owner, "Choose repositories"
/// when the repository is not in its installation. Opens the page the
/// server named. Sits under the row's path, so a narrow row keeps its name.
///
/// Renders nothing for any other [issue], without a page to open, and for a
/// member who is not an admin (the banner above the list says who to ask).
class RepoAccessFixButton extends ConsumerWidget {
  /// Creates a [RepoAccessFixButton] for [issue] in [workspaceId].
  const RepoAccessFixButton({
    required this.issue,
    required this.workspaceId,
    super.key,
  });

  /// What blocks automation on the row's repository.
  final RepoAccessIssue issue;

  /// The workspace the repository is linked to.
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final url = issue.installUrl;
    final label = switch (issue.state) {
      RepoAccessState.appNotInstalled => l10n.githubInstallApp,
      RepoAccessState.repoNotSelected => l10n.repoAccessChooseRepos,
      _ => null,
    };
    final isAdmin =
        ref.watch(myWorkspaceRoleProvider(workspaceId))?.isAdmin ?? false;
    if (label == null || url == null || !isAdmin) {
      return const SizedBox.shrink();
    }
    final open = ref.watch(externalUrlOpenerProvider);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: CcButton(
        size: CcButtonSize.sm,
        variant: CcButtonVariant.secondary,
        icon: AppIcons.externalLink,
        onPressed: () => open(url),
        child: Text(label),
      ),
    );
  }
}
