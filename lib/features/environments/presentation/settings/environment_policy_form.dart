import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/environments/presentation/settings/environment_advanced.dart';
import 'package:control_center/features/environments/presentation/settings/environment_form_fields.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Where a definition runs and when it starts and stops on its own.
///
/// Placement, auto-create and the fork rule are the choices every definition
/// makes. Following the PR head, the idle stop and the two caps keep working
/// defaults, so they sit under Advanced.
class EnvironmentPolicyForm extends StatelessWidget {
  /// Creates an [EnvironmentPolicyForm].
  const EnvironmentPolicyForm({super.key, required this.form});

  /// The draft.
  final EnvironmentForm form;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EnvironmentSelectField(
          form: form,
          path: const ['placement'],
          label: l10n.environmentsPlacement,
          fallback: 'host',
          options: [
            CcSelectOption(
              value: 'host',
              label: l10n.environmentsPlacementHost,
            ),
            CcSelectOption(value: 'rig', label: l10n.environmentsPlacementRig),
          ],
        ),
        environmentFieldGap,
        EnvironmentSelectField(
          form: form,
          path: const ['policy', 'autoCreate'],
          label: l10n.environmentsAutoCreate,
          fallback: 'off',
          options: [
            CcSelectOption(value: 'off', label: l10n.environmentsAutoCreateOff),
            CcSelectOption(
              value: 'prSpaces',
              label: l10n.environmentsAutoCreatePrs,
            ),
            CcSelectOption(
              value: 'allSpaces',
              label: l10n.environmentsAutoCreateAll,
            ),
          ],
        ),
        environmentFieldGap,
        EnvironmentSelectField(
          form: form,
          path: const ['policy', 'forkPrs'],
          label: l10n.environmentsForkPrs,
          // Unset still means something: show what would actually happen.
          fallback: form.state.parsed?.forkPolicy.name,
          options: [
            CcSelectOption(value: 'rig', label: l10n.environmentsForkRig),
            CcSelectOption(
              value: 'approval',
              label: l10n.environmentsForkApproval,
            ),
            CcSelectOption(value: 'deny', label: l10n.environmentsForkDeny),
          ],
        ),
        environmentFieldGap,
        EnvironmentAdvanced(
          form: form,
          values: const [
            (['policy', 'followPrHead'], true),
            (['policy', 'idleStopMinutes'], 240),
            (['policy', 'maxRunning'], 6),
            (['policy', 'rigTtlHours'], 24),
          ],
          children: [
            EnvironmentCheckField(
              form: form,
              path: const ['policy', 'followPrHead'],
              label: l10n.environmentsFollowPrHead,
              description: l10n.environmentsFollowPrHeadHelp,
              fallback: true,
            ),
            EnvironmentNumberField(
              form: form,
              path: const ['policy', 'idleStopMinutes'],
              label: l10n.environmentsIdleStop,
              description: l10n.environmentsIdleStopHelp,
              fallback: 240,
            ),
            EnvironmentNumberField(
              form: form,
              path: const ['policy', 'maxRunning'],
              label: l10n.environmentsMaxRunning,
              fallback: 6,
            ),
            EnvironmentNumberField(
              form: form,
              path: const ['policy', 'rigTtlHours'],
              label: l10n.environmentsRigTtl,
              fallback: 24,
            ),
          ],
        ),
      ],
    );
  }
}
