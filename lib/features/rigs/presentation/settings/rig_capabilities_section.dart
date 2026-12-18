import 'dart:async';

import 'package:cc_data/cc_data.dart' show RigBackendView;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/rigs/providers/rig_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What this host can boot, and what would make it able to.
///
/// Every backend is listed in every state, including "nothing installed" — a
/// backend that disappears when it is missing is indistinguishable from one we
/// do not support, which leaves the operator with a greyed-out tab and nowhere
/// to find out what it needs. So an unavailable backend keeps its row and gains
/// the exact command that would fix it.
class CapabilitiesSection extends ConsumerStatefulWidget {
  /// Creates a [CapabilitiesSection].
  const CapabilitiesSection({super.key});

  @override
  ConsumerState<CapabilitiesSection> createState() =>
      _CapabilitiesSectionState();
}

class _CapabilitiesSectionState extends ConsumerState<CapabilitiesSection> {
  String? _installingBackend;

  Future<void> _install(RigBackendView backend) async {
    final action = backend.setupAction;
    if (action == null || _installingBackend != null) {
      return;
    }
    setState(() => _installingBackend = backend.backend);
    final l10n = AppLocalizations.of(context);
    try {
      await ref.read(rigRepositoryProvider).installBackendSetup(action);
      ref.invalidate(rigCapabilitiesProvider);
      if (mounted) {
        CcToastScope.of(context).show(l10n.rigIosAutomationInstalled);
      }
    } on Object catch (error) {
      if (mounted) {
        CcToastScope.of(context).show('$error', variant: CcToastVariant.danger);
      }
    } finally {
      if (mounted) {
        setState(() => _installingBackend = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final capabilities = ref.watch(rigCapabilitiesProvider);

    return SectionCard(
      label: l10n.rigsCapabilitiesTitle,
      padding: const EdgeInsets.only(top: AppSpacing.md),
      headerPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: capabilities.when(
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
          child: Center(child: CcSpinner()),
        ),
        error: (e, _) => Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: CcAlert(
            title: failureMessage(l10n, e),
            variant: CcAlertVariant.danger,
          ),
        ),
        data: (backends) {
          if (backends.isEmpty) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: Text(
                l10n.rigsUnsupportedServer,
                style: CcTypography.caption.copyWith(color: t.textTertiary),
              ),
            );
          }
          final available = backends.where((b) => b.available).length;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: SettingsSummary(
                  facts: [
                    SettingsFact(
                      label: l10n.rigBackendAvailable,
                      value: l10n.settingsCountOfTotal(
                        available,
                        backends.length,
                      ),
                      tone: available > 0
                          ? CcStatusTone.positive
                          : CcStatusTone.caution,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              for (final backend in backends) ...[
                const CcDivider(),
                BackendRow(
                  backend: backend,
                  setupLoading: _installingBackend == backend.backend,
                  onSetup: backend.setupAction == null
                      ? null
                      : () => unawaited(_install(backend)),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
            ],
          );
        },
      ),
    );
  }
}

/// One backend: whether it can boot, what it can host, and what would
/// make it able to.
class BackendRow extends StatelessWidget {
  /// Creates a [BackendRow].
  const BackendRow({
    super.key,
    required this.backend,
    this.onSetup,
    this.setupLoading = false,
  });

  /// The backend this row describes.
  final RigBackendView backend;

  /// Runs the backend-owned setup action.
  final VoidCallback? onSetup;

  /// Whether setup is currently executing.
  final bool setupLoading;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final needsDetail =
        backend.installHint != null ||
        !backend.enforcedEgress ||
        backend.setupAction != null;

    return SettingsEntityRow(
      title: backend.label,
      icon: backend.available ? AppIcons.circleCheck : AppIcons.monitor,
      tone: backend.available ? CcStatusTone.positive : CcStatusTone.neutral,
      // The check glyph says available; only the absence gets a word.
      statusLabel: backend.available ? null : l10n.rigBackendUnavailable,
      subtitle: backend.note,
      meta: [
        if (backend.version != null) SettingsMetaFact(value: backend.version!),
        for (final surface in backend.surfaces) CcChip(label: surface),
        if (!backend.enforcedEgress)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(AppIcons.circleAlert, size: 12, color: t.warn),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  l10n.rigEgressNotEnforced,
                  style: CcTypography.caption.copyWith(
                    color: t.textWarningPrimary,
                  ),
                ),
              ),
            ],
          ),
      ],
      // The install command, verbatim and copyable — a hint that paraphrases
      // the command is a hint you have to translate, and retyping a path off a
      // screenshot is how typos get made. Not behind a disclosure: for an
      // unavailable backend it is the only actionable thing on the row.
      detail:
          needsDetail &&
              (backend.installHint != null || backend.setupAction != null)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (backend.installHint != null)
                  SettingsField(
                    label: l10n.rigsInstallHintLabel,
                    layout: SettingsFieldLayout.stacked,
                    child: SettingsCopyField(value: backend.installHint),
                  ),
                if (backend.installHint != null && onSetup != null)
                  const SizedBox(height: AppSpacing.sm),
                if (onSetup != null)
                  CcButton(
                    size: CcButtonSize.sm,
                    variant: CcButtonVariant.secondary,
                    loading: setupLoading,
                    onPressed: setupLoading ? null : onSetup,
                    child: Text(
                      setupLoading
                          ? l10n.rigInstallingIosAutomation
                          : l10n.rigInstallIosAutomation,
                    ),
                  ),
              ],
            )
          : null,
    );
  }
}
