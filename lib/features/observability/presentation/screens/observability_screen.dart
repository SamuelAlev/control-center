import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/observability/presentation/widgets/tabs/insights_tab.dart';
import 'package:control_center/features/observability/presentation/widgets/tabs/live_tab.dart';
import 'package:control_center/features/observability/presentation/widgets/tabs/quality_tab.dart';
import 'package:control_center/features/observability/presentation/widgets/tabs/usage_tab.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:control_center/shared/widgets/scoped_shortcuts.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// The observability hub: four tabs over the workspace run-log feed — Usage
/// (lifetime token totals, the activity calendar, the per-model trend and
/// split), Insights (time-ranged KPIs, charts, breakdowns, per-agent and
/// per-run rows), Live (roster, quotas, goal, fleet) and Quality (benchmark,
/// evals). Code executions, every script agents ran, sit one click away in
/// the header.
class ObservabilityScreen extends StatelessWidget {
  /// Creates an [ObservabilityScreen].
  const ObservabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final uri = GoRouterState.of(context).uri;
    final selectedIndex = switch (uri.queryParameters['tab']) {
      'insights' => 1,
      'live' => 2,
      'quality' => 3,
      _ => 0,
    };
    return ScopedShortcuts(
      scope: '/observability',
      bindings: const {},
      child: PageWrapper(
        title: l10n.navObservability,
        subtitle: l10n.obsScreenSubtitle,
        actions: [
          CcButton(
            variant: CcButtonVariant.secondary,
            size: CcButtonSize.sm,
            icon: AppIcons.activity,
            onPressed: () => context.go(runsRoute(context.currentWorkspaceId!)),
            child: Text(l10n.observabilityRunsButton),
          ),
          CcButton(
            variant: CcButtonVariant.secondary,
            size: CcButtonSize.sm,
            icon: AppIcons.scrollText,
            onPressed: () =>
                context.go(codeExecutionsRoute(context.currentWorkspaceId!)),
            child: Text(l10n.codeExecutionsTitle),
          ),
        ],
        child: CcTabView(
          selectedIndex: selectedIndex,
          onChanged: (i) {
            final tab = switch (i) {
              1 => 'insights',
              2 => 'live',
              3 => 'quality',
              _ => 'usage',
            };
            context.go('${uri.path}?tab=$tab');
          },
          scrollable: false,
          expand: true,
          tabs: [
            CcTabViewEntry(
              label: Text(l10n.obsTabUsage),
              content: const UsageTab(),
            ),
            CcTabViewEntry(
              label: Text(l10n.obsTabInsights),
              content: const InsightsTab(),
            ),
            CcTabViewEntry(
              label: Text(l10n.obsTabLive),
              content: const LiveTab(),
            ),
            CcTabViewEntry(
              label: Text(l10n.obsTabQuality),
              content: const QualityTab(),
            ),
          ],
        ),
      ),
    );
  }
}
