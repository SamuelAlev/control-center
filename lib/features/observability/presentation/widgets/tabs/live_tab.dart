import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/observability/presentation/widgets/agent_transcript_drawer.dart';
import 'package:control_center/features/observability/presentation/widgets/obs_widgets.dart';
import 'package:control_center/features/observability/presentation/widgets/sections/agent_roster_section.dart';
import 'package:control_center/features/observability/presentation/widgets/sections/fleet_section.dart';
import 'package:control_center/features/observability/presentation/widgets/sections/goal_section.dart';
import 'package:control_center/features/observability/presentation/widgets/sections/quota_section.dart';
import 'package:control_center/features/observability/providers/live_agents_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The Live tab: every current-state surface — the roster of the agents of
/// the workspace's conversations (stop, live elapsed, transcript drawer), quota limits, the active goal budget and the
/// fleet workers / jobs. Re-ticks every second so elapsed durations stay live.
class LiveTab extends ConsumerStatefulWidget {
  /// Creates a [LiveTab].
  const LiveTab({super.key});

  @override
  ConsumerState<LiveTab> createState() => _LiveTabState();
}

class _LiveTabState extends ConsumerState<LiveTab> {
  Timer? _ticker;
  String? _selectedKey;

  @override
  void initState() {
    super.initState();
    // 1s re-tick keeps "running for 12s" labels live without re-querying.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return const SizedBox.shrink();
    }
    final roster = ref.watch(obsLiveAgentsProvider);
    final agentsSection = roster.isEmpty
        ? ObsSection(
            title: l10n.obsAgentsTitle,
            icon: AppIcons.bot,
            child: CcEmptyState(
              icon: AppIcons.bot,
              message: l10n.obsRosterEmpty,
              description: l10n.obsRosterEmptyDescription,
            ),
          )
        : AgentRosterSection(
            roster: roster,
            selectedKey: _selectedKey,
            onSelectAgent: (key) =>
                setState(() => _selectedKey = key == _selectedKey ? null : key),
          );

    final list = ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        agentsSection,
        const SizedBox(height: AppSpacing.lg),
        const QuotaSection(),
        const SizedBox(height: AppSpacing.lg),
        const GoalSection(),
        const SizedBox(height: AppSpacing.lg),
        const FleetSection(),
      ],
    );

    final selected = roster.where((a) => a.key == _selectedKey).firstOrNull;
    if (selected == null) {
      return list;
    }
    return Row(
      children: [
        Expanded(child: list),
        AgentTranscriptDrawer(
          agent: selected,
          onClose: () => setState(() => _selectedKey = null),
          onKill: selected.active?.pid == null
              ? null
              : () => ref
                    .read(processDetectionServiceProvider)
                    .killProcess(selected.active!.pid!),
        ),
      ],
    );
  }
}
