import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/observability/presentation/obs_format.dart';
import 'package:control_center/features/observability/presentation/widgets/obs_widgets.dart';
import 'package:control_center/features/observability/providers/live_agents_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Maps an [ObsAgentState] to its roster tone.
ObsTone obsAgentStateTone(ObsAgentState state) => switch (state) {
  ObsAgentState.running => ObsTone.success,
  ObsAgentState.idle => ObsTone.neutral,
  ObsAgentState.failed => ObsTone.danger,
};

/// The agent roster section: one row per conversation's agent (a child
/// conversation indented under its parent) with status, title, space, model,
/// current activity, tokens, cost and a stop control. Selection and drawer docking
/// are owned by the parent tab; this widget never scrolls.
class AgentRosterSection extends ConsumerWidget {
  /// Creates an [AgentRosterSection].
  const AgentRosterSection({
    super.key,
    required this.roster,
    required this.selectedKey,
    required this.onSelectAgent,
  });

  /// The roster rows, in order ([obsLiveAgentsProvider]).
  final List<ObsAgentRow> roster;

  /// The selected row's [ObsAgentRow.key], if any.
  final String? selectedKey;

  /// Row-tap callback; toggle semantics are handled by the caller.
  final ValueChanged<String?> onSelectAgent;

  Future<void> _kill(WidgetRef ref, int pid) async {
    await ref.read(processDetectionServiceProvider).killProcess(pid);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ObsSection(
      title: l10n.obsAgentsTitle,
      icon: AppIcons.bot,
      child: Column(
        children: [
          for (final agent in roster)
            _AgentRow(
              agent: agent,
              selected: agent.key == selectedKey,
              onTap: () => onSelectAgent(agent.key),
              onKill: agent.active?.pid == null
                  ? null
                  : () => _kill(ref, agent.active!.pid!),
              tone: obsAgentStateTone(agent.state),
            ),
        ],
      ),
    );
  }
}

class _AgentRow extends ConsumerWidget {
  const _AgentRow({
    required this.agent,
    required this.selected,
    required this.onTap,
    required this.onKill,
    required this.tone,
  });

  final ObsAgentRow agent;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onKill;
  final ObsTone tone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final cost = agent.latest.cost;
    final title = ref.watch(obsAgentTitleProvider(agent));
    final summary = agent.latest.summary?.trim() ?? '';
    final at = agent.latest.lastOutputAt ?? agent.latest.startedAt;
    final status = switch (agent.state) {
      ObsAgentState.running => l10n.obsStatusRunning,
      ObsAgentState.idle => l10n.obsAgentStatusIdle,
      ObsAgentState.failed => l10n.failed,
    };
    final activity = [
      agent.conversationLabel,
      if (agent.model.isNotEmpty) agent.model,
      if (summary.isNotEmpty) summary else status,
      relTime(at),
    ].join(' · ');

    return Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: AppSpacing.xs,
        start: agent.depth * AppSpacing.lg,
      ),
      child: CcTappable(
        onPressed: onTap,
        borderRadius: AppRadii.brLg,
        builder: (context, states) {
          final hovered = states.contains(WidgetState.hovered);
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: hovered || selected ? t.bgSecondary : t.bgPrimary,
              borderRadius: AppRadii.brLg,
              border: Border.all(
                color: selected ? t.borderBrand : t.borderPrimary,
              ),
            ),
            child: Row(
              children: [
                ObsStatusDot(tone: tone),
                const SizedBox(width: AppSpacing.sm),
                SizedBox(
                  width: 160,
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          title ?? l10n.agent,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CcTypography.body.copyWith(
                            color: t.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (agent.isChild) ...[
                        const SizedBox(width: AppSpacing.xs),
                        CcBadge(
                          label: l10n.obsAgentKindSub,
                          variant: CcBadgeVariant.brand,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    activity,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CcTypography.bodySm.copyWith(color: t.textSecondary),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                _stat(
                  context,
                  fmtTokens(cost.totalTokens),
                  l10n.obsRosterTokensLabel,
                ),
                const SizedBox(width: AppSpacing.lg),
                _stat(context, fmtMicros(cost.costMicros), l10n.obsStatCost),
                const SizedBox(width: AppSpacing.sm),
                if (onKill != null)
                  CcIconButton(
                    icon: AppIcons.circleStop,
                    onPressed: onKill,
                    tooltip: l10n.obsKillAgent,
                  )
                else
                  const SizedBox(width: 28),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _stat(BuildContext context, String value, String label) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: CcFonts.numeric(
            textStyle: CcTypography.numeric.copyWith(color: t.textPrimary),
          ),
        ),
        Text(
          label,
          style: CcTypography.caption.copyWith(color: t.textQuaternary),
        ),
      ],
    );
  }
}
