import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_labels.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Asks the host to stop [run]. A not-found answer means the run is gone (it
/// already ended, or it is in a space this viewer may no longer read): the
/// live list drops it by itself and nothing is reported as a failure. Any
/// other refusal is shown, like every other failed action.
Future<void> stopAgentRun(
  BuildContext context,
  WidgetRef ref,
  String workspaceId,
  AgentRunLog run,
) async {
  final l10n = AppLocalizations.of(context);
  final toasts = CcToastScope.maybeOf(context);
  try {
    await ref
        .read(remoteAgentRunLogOpsProvider)
        .stop(run.workspaceId ?? workspaceId, run.id);
  } on RemoteRpcException catch (e) {
    if (e.code != RpcErrorCodes.notFound) {
      toasts?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    }
  } on Object catch (e) {
    toasts?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
  }
}

/// One run in the Runs list: its state, which conversation ran it (a child
/// as `<root> › <child>`) and in which space, the model and
/// effort, when it started, how long it took and what it cost. Tapping it
/// opens the run; Stop shows while it is live.
class AgentRunRow extends ConsumerWidget {
  /// Creates the row for [log].
  const AgentRunRow({
    super.key,
    required this.log,
    required this.workspaceId,
    required this.onOpen,
    this.where,
  });

  /// The run.
  final AgentRunLog log;

  /// The workspace the run belongs to (a run row's own `workspaceId` is
  /// nullable, so it cannot be the only source).
  final String workspaceId;

  /// Opens the run.
  final VoidCallback onOpen;

  /// Where it ran (its conversation's label), when the list spans several.
  final String? where;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final status = runStatusLabel(l10n, log.status);
    final model = runModelLabel(log);
    final who = runWhoLabel(ref, l10n, log);
    final caption = CcTypography.caption.copyWith(color: t.textTertiary);
    final numeric = CcFonts.numeric(
      textStyle: CcTypography.numeric.copyWith(color: t.textSecondary),
    );
    return CcTappable(
      onPressed: onOpen,
      borderRadius: AppRadii.brMd,
      semanticLabel: l10n.runsRowLabel(
        who,
        status,
        DateFormat.yMMMd(
          Localizations.localeOf(context).toString(),
        ).add_Hm().format(log.startedAt.toLocal()),
      ),
      builder: (context, states) => Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: states.contains(WidgetState.hovered)
              ? t.bgSecondary
              : t.bgPrimary,
          borderRadius: AppRadii.brMd,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 92,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: CcBadge(
                  variant: runStatusVariant(log.status),
                  label: status,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [who, ?where].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CcTypography.bodySm.copyWith(
                      color: t.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (model.isNotEmpty)
                    Text(
                      model,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: caption,
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            SizedBox(
              width: 96,
              child: AppTimestamp.relative(log.startedAt, style: caption),
            ),
            SizedBox(
              width: 72,
              child: Text(
                runDurationLabel(l10n, log),
                textAlign: TextAlign.end,
                style: numeric,
              ),
            ),
            SizedBox(
              width: 72,
              child: Text(
                fmtMicros(log.cost.costMicros),
                textAlign: TextAlign.end,
                style: numeric,
              ),
            ),
            SizedBox(
              width: 36,
              child: log.isRunning
                  ? CcIconButton(
                      icon: AppIcons.circleStop,
                      tooltip: l10n.stop,
                      // The host stops the process and settles the run as
                      // stopped by a person; the client writes no run log.
                      onPressed: () =>
                          stopAgentRun(context, ref, workspaceId, log),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
