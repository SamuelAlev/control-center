import 'dart:async';

import 'package:control_center/features/pr_review/providers/pr_detail_polling_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/shared/providers/last_checked_provider.dart';
import 'package:control_center/shared/widgets/refresh_control.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The PR-level header cluster beside the Overview title: refresh and
/// freshness. Review and merge lead the PR rail (`PrSidebarActions`); every
/// other pull request action is in its menu in the title bar, after the
/// breadcrumb (`PrTitleBarMenu`).
class PrDetailActions extends ConsumerWidget {
  /// Creates a [PrDetailActions].
  const PrDetailActions({super.key, required this.prRef});

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Refresh + freshness indicator: re-fetches all PR data (detail, comments,
    // reviews, checks, diff) and spins while the fetch is in flight; its hover
    // card reports "Checked {time}".
    return _PrRefreshButton(prRef: prRef);
  }
}

/// The toolbar refresh control for a PR detail view: re-fetches all PR data via
/// [PrDetailPollingNotifier.refreshAll] and spins the icon until every fetch
/// settles (the detail streams are live, so a forced re-fetch never re-enters a
/// loading state on its own). The in-flight state lives in the notifier, so a
/// refresh triggered by the `pr.detail-refresh` shortcut spins this icon too.
/// Its hover card reports data freshness.
class _PrRefreshButton extends ConsumerWidget {
  const _PrRefreshButton({required this.prRef});

  final PrRef prRef;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lastChecked = ref.watch(
      lastCheckedProvider.select(
        (m) => m['pr-detail:${prRef.repoFullName}#${prRef.number}'],
      ),
    );
    final refreshing = ref.watch(
      prDetailPollingProvider(prRef).select((s) => s.refreshing),
    );
    return RefreshControl(
      lastChecked: lastChecked,
      isLoading: refreshing,
      // refreshAll never throws and guards its own re-entrancy.
      onRefresh: () => unawaited(
        ref.read(prDetailPollingProvider(prRef).notifier).refreshAll(),
      ),
    );
  }
}
