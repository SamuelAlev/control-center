import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_tab_kinds.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_title_bar_menu.dart';
import 'package:control_center/features/pr_review/providers/pr_ref_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// What trails the pull request's breadcrumb in the title bar: its menu, keyed
/// by the pull request the route names. Composed into the title bar by
/// `lib/di/breadcrumb_actions_registry.dart`.
Widget? pullRequestBreadcrumbActions(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
) {
  final prRef = prRefFromRouteState(state);
  if (prRef == null) {
    return null;
  }
  return PrTitleBarMenu(
    key: ValueKey(prRef),
    prRef: prRef,
    // Ask AI shows the review it starts: the detail screen opens the review
    // artifact tab for `?tab=`. The forge and commit scope stay; a comment
    // deep link does not, or the screen would jump back to that comment.
    onAskAi: () => context.go(
      state.uri
          .replace(
            queryParameters: {
              for (final e in state.uri.queryParameters.entries)
                if (e.key != 'comment') e.key: e.value,
              'tab': PrTabKinds.reviewArtifact,
            },
          )
          .toString(),
    ),
  );
}
