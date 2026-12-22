import 'package:cc_domain/features/dispatch/domain/entities/agent_goal_run.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/goal_contract.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/dispatch/presentation/dispatch_text.dart';
import 'package:control_center/features/dispatch/presentation/widgets/goals/goal_contract_editor.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_choice.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the contract editor for a paused [goal]; Save sends
/// `agentGoalRuns.setContract`. A refusal (`goal_not_paused`,
/// `goal_contract_invalid`) shows its sentence and keeps the dialog open.
Future<void> showGoalContractDialog(BuildContext context, AgentGoalRun goal) =>
    showCcDialog<void>(
      context: context,
      builder: (_) => _ContractDialog(goal: goal),
    );

class _ContractDialog extends ConsumerStatefulWidget {
  const _ContractDialog({required this.goal});

  final AgentGoalRun goal;

  @override
  ConsumerState<_ContractDialog> createState() => _ContractDialogState();
}

class _ContractDialogState extends ConsumerState<_ContractDialog> {
  late GoalContract? _contract = widget.goal.contract;
  bool _valid = true;
  bool _busy = false;
  String? _error;

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(agentGoalRunRepositoryProvider)
          .setContract(widget.goal.workspaceId, widget.goal.id, _contract);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } on Object catch (e) {
      if (mounted) {
        setState(
          () =>
              _error = dispatchFailureMessage(AppLocalizations.of(context), e),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CcDialog(
      title: l10n.goalContractEditTitle,
      maxWidth: 720,
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 560),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              GoalContractEditor(
                initial: widget.goal.contract,
                onChanged: (contract, valid) => setState(() {
                  _contract = contract;
                  _valid = valid;
                }),
              ),
              if (_error case final error?) ...[
                const SizedBox(height: AppSpacing.md),
                CcAlert(variant: CcAlertVariant.danger, title: error),
              ],
            ],
          ),
        ),
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.ghost,
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        CcButton(
          loading: _busy,
          onPressed: _valid && !_busy ? _save : null,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

/// Opens the run settings dialog as the checker picker of a paused [goal]:
/// any listed model, or no separate checker; the choice is saved with
/// `agentGoalRuns.setChecker`, and a refusal is said in a toast.
Future<void> showGoalCheckerDialog(
  BuildContext context,
  WidgetRef ref,
  AgentGoalRun goal,
) async {
  final l10n = AppLocalizations.of(context);
  final toast = CcToastScope.maybeOf(context);
  final choice = await showRunSettingsDialog(
    context: context,
    workspaceId: goal.workspaceId,
    current: goal.checker,
    defaultRow: (
      title: l10n.goalCheckerNone,
      detail: l10n.goalCheckerNoneWeaker,
    ),
  );
  if (choice == null) {
    return;
  }
  try {
    await ref
        .read(agentGoalRunRepositoryProvider)
        .setChecker(goal.workspaceId, goal.id, switch (choice) {
          RunSettingsPicked(:final settings) => settings,
          RunSettingsUseDefault() => null,
        });
  } on Object catch (e) {
    toast?.show(dispatchFailureMessage(l10n, e), variant: CcToastVariant.danger);
  }
}
