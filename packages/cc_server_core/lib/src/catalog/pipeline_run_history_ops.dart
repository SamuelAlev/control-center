import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_history.dart';
import 'package:cc_host/cc_host.dart' show RepoOp, WatchQuery;
import 'package:cc_server_core/src/catalog/catalog_wire.dart';
import 'package:cc_server_core/src/catalog/orchestration_cap_ops.dart'
    show pipelineRunToWireFor;
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';

/// `pipeline_run.listOlder`: the runs below the live list
/// (`pipeline_run.watchForWorkspace`), one page at a time.
///
/// The dispatcher binds the workspace and checks membership; both cursors
/// are resolved inside that workspace. A run about a pull request or a space
/// the caller may not see is left out, as it is from the live list. Without
/// a [history] store the list is its live rows only and every page is empty.
List<RepoOp> buildPipelineRunHistoryOps({
  required PipelineRunHistoryStore? history,
  required PrDataGate prData,
}) => [
  RepoOp(
    name: 'pipeline_run.listOlder',
    kind: RepoOpKind.read,
    handler: (ctx) async {
      final beforeId = ctx.args['before_id'];
      final cursor = ctx.args['cursor'];
      // No cursor names no position: nothing is listed from the top.
      if (history == null || (beforeId is! String && cursor is! String)) {
        return {'runs': const <Object?>[], 'next_cursor': null};
      }
      final statuses = <PipelineRunStatus>{};
      for (final name in stringListArg(ctx.args['statuses'])) {
        try {
          statuses.add(PipelineRunStatus.fromString(name));
        } on FormatException {
          throw ValidationException('Unknown pipeline run status: $name');
        }
      }
      final page = await history.olderRuns(
        ctx.workspaceId!,
        beforeRunId: beforeId is String ? beforeId : null,
        cursor: cursor is String ? cursor : null,
        statuses: statuses,
        limit: switch (ctx.args['limit']) {
          final int n => n.clamp(1, kPipelineRunPageMax),
          _ => kPipelineRunPageDefault,
        },
      );
      // The cursor follows the rows read, not the rows shown: a page a
      // viewer sees none of still leads to the next one.
      final view = await prData.view(ctx.workspaceId!, ctx.userId);
      return {
        'runs': [
          for (final run in page.runs)
            if (view.canSeeRun(run)) pipelineRunToWireFor(ctx, run),
        ],
        'next_cursor': page.nextCursor,
      };
    },
  ),
];

/// `pipeline_run.watchCounts`: how many runs the workspace holds per status,
/// over its whole history.
///
/// Counted per scope and judged by the caller's view, so it never counts a
/// run the list would not show them.
List<WatchQuery> buildPipelineRunHistoryWatches({
  required PipelineRunHistoryStore? history,
  required PrDataGate prData,
}) => [
  WatchQuery(
    name: 'pipeline_run.watchCounts',
    handler: (ctx) => prData.render(
      ctx.workspaceId!,
      ctx.userId,
      history?.watchScopeCounts(ctx.workspaceId!) ??
          Stream.value(const <PipelineRunScopeCount>[]),
      (groups, view) {
        final counts = <String, int>{};
        for (final group in groups) {
          if (view.canSeeRunScope(group.triggerScope, group.stateScope)) {
            final status = group.status.toStorageString();
            counts[status] = (counts[status] ?? 0) + group.count;
          }
        }
        return {'counts': counts};
      },
    ),
  ),
];
