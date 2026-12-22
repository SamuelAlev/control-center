import 'package:control_center/features/observability/presentation/widgets/runs/run_detail_view.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/runs_list.dart';
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Observability → Runs: every agent run of a workspace, newest first, and
/// one run at a time — where a run's logs are read.
///
/// The list and a run are sibling routes sharing one page, so this screen
/// updates in place when a run opens: the list stays mounted underneath (its
/// filters live in the URL) and Back returns to it as it was.
class RunsScreen extends StatefulWidget {
  /// Creates the screen, showing the run [runId] when given.
  const RunsScreen({super.key, this.runId});

  /// The open run's id, decoded whole from the route, or null for the list.
  final String? runId;

  @override
  State<RunsScreen> createState() => _RunsScreenState();
}

class _RunsScreenState extends State<RunsScreen> {
  /// The filter the list last showed: a run's location carries none, so the
  /// list keeps it while a run is open and Back returns to it.
  RunsFilter? _listFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspaceId = context.currentWorkspaceId;
    if (workspaceId == null) {
      return const SizedBox.shrink();
    }
    final id = widget.runId;
    final last = _listFilter;
    final filter = id == null || last == null || last.workspaceId != workspaceId
        ? runsFilterOf(workspaceId, GoRouterState.of(context).uri)
        : last;
    if (id == null) {
      _listFilter = filter;
    }
    return PageWrapper(
      title: l10n.runsPageTitle,
      subtitle: l10n.runsPageSubtitle,
      child: IndexedStack(
        index: id == null ? 0 : 1,
        sizing: StackFit.expand,
        children: [
          RunsList(filter: filter),
          if (id == null)
            const SizedBox.shrink()
          else
            RunDetailView(
              key: ValueKey(id),
              workspaceId: workspaceId,
              runId: id,
              listFilter: filter,
            ),
        ],
      ),
    );
  }
}
