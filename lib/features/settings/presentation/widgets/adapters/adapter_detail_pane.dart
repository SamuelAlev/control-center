import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/adapters/adapter_launch_controls.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/claude_accounts_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/claude_compaction_section.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The detail pane for the runner selected in the rail: detection state,
/// version and path on top (the two facts that differ between one machine and
/// another) and the launch configuration. Claude Code also owns its logins
/// here — which account `claude -p` signs in as is an adapter fact, not a
/// page-level one.
///
/// The launch configuration shows regardless of detection status: it can be
/// set ahead of installing the CLI, before the runner ever turns up on the
/// filesystem.
class AdapterDetailPane extends StatelessWidget {
  /// Creates an [AdapterDetailPane].
  const AdapterDetailPane({
    super.key,
    required this.detected,
    required this.signInExpired,
  });

  /// The runner shown.
  final DetectedAdapter detected;

  /// Whether this runner has an expired account sign-in.
  final bool signInExpired;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final status = detected.status;
    final hasExpiredSignIn = detected.isFound && signInExpired;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  detected.adapter.name,
                  style: CcTypography.title.copyWith(color: tokens.textPrimary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              CcStatusTag(
                tone: hasExpiredSignIn
                    ? CcStatusTone.caution
                    : switch (status) {
                        DetectionStatus.found => CcStatusTone.positive,
                        DetectionStatus.checking => CcStatusTone.neutral,
                        DetectionStatus.notFound => CcStatusTone.neutral,
                      },
                label: hasExpiredSignIn
                    ? l10n.claudeAccountExpired
                    : switch (status) {
                        DetectionStatus.found => l10n.available,
                        DetectionStatus.checking => l10n.checking,
                        DetectionStatus.notFound => l10n.unavailable,
                      },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            switch (status) {
              DetectionStatus.found => l10n.installedVersion(
                detected.version ?? 'unknown',
              ),
              DetectionStatus.checking => l10n.checkingEllipsis,
              DetectionStatus.notFound => l10n.notFoundLabel,
            },
            style: CcTypography.caption.copyWith(
              color: detected.isFound
                  ? tokens.textSuccessPrimary
                  : tokens.textTertiary,
            ),
          ),
          if (detected.isFound && detected.path != null) ...[
            const SizedBox(height: 2),
            Text(
              detected.path!,
              style: CcFonts.code(
                textStyle: CcTypography.caption.copyWith(
                  color: tokens.textTertiary,
                ),
              ),
            ),
          ],
          if (detected.adapter.transport == AdapterTransport.claudeCli) ...[
            const SizedBox(height: AppSpacing.lg),
            const ClaudeAccountsSection(),
            const SizedBox(height: AppSpacing.lg),
            const ClaudeCompactionSection(),
          ],
          const SizedBox(height: AppSpacing.lg),
          SettingsGroup(
            title: l10n.adaptersLaunchGroup,
            description: l10n.adaptersLaunchGroupDescription,
            showRule: true,
            gap: AppSpacing.md,
            children: [AdapterLaunchControls(adapterId: detected.adapter.id)],
          ),
        ],
      ),
    );
  }
}
