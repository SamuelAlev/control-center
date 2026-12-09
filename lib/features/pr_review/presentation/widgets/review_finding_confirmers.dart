import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The agents that confirmed a finding, one badge each, by name. A confirmer
/// is stored as an agent id, which means nothing to a reader; an agent that
/// no longer exists reads as an unknown agent rather than as its id.
class ReviewFindingConfirmers extends ConsumerWidget {
  /// Creates a [ReviewFindingConfirmers].
  const ReviewFindingConfirmers({super.key, required this.agentIds});

  /// Ids of the confirming agents.
  final List<String> agentIds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final id in agentIds)
          CcBadge(
            label:
                ref.watch(agentDetailProvider(id)).value?.name ??
                l10n.teamUnknownAgent,
            variant: CcBadgeVariant.brand,
          ),
      ],
    );
  }
}
