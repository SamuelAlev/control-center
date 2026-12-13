import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';

/// Most runs one history page carries.
const int kPipelineRunPageMax = 200;

/// How many runs a history page carries when the caller names no size.
const int kPipelineRunPageDefault = 100;

/// A stretch of a workspace's run history older than what the live list
/// (`PipelineRunReader.watchForWorkspace`) carries.
class PipelineRunPage {
  /// Creates a [PipelineRunPage].
  const PipelineRunPage({required this.runs, this.nextCursor});

  /// Nothing older.
  static const PipelineRunPage empty = PipelineRunPage(runs: []);

  /// List rows, most recent first.
  final List<PipelineRun> runs;

  /// Where the next page starts, or null when the history ends here. A page
  /// may be short (or empty) and still name a next one.
  final String? nextCursor;
}

/// How many runs of one status share the same scope: the keys of the trigger
/// payload and of the state that name the repository or space a run works on.
/// Visibility is decided per group, so a count never includes a run its
/// viewer could not open.
class PipelineRunScopeCount {
  /// Creates a [PipelineRunScopeCount].
  const PipelineRunScopeCount({
    required this.status,
    required this.triggerScope,
    required this.stateScope,
    required this.count,
  });

  /// The status the group's runs are in.
  final PipelineRunStatus status;

  /// The scope keys of the runs' trigger payload (text values only).
  final Map<String, Object?> triggerScope;

  /// The scope keys of the runs' state (text values only).
  final Map<String, Object?> stateScope;

  /// How many runs are in the group.
  final int count;
}

/// The whole run history of a workspace, as the server reads it: counts over
/// every run, and the runs older than the live list.
abstract interface class PipelineRunHistoryStore {
  /// Watches every run of [workspaceId], counted by status and scope.
  Stream<List<PipelineRunScopeCount>> watchScopeCounts(String workspaceId);

  /// At most [limit] list rows of [workspaceId] older than the run
  /// [beforeRunId], or than [cursor] (a [PipelineRunPage.nextCursor]), most
  /// recent first. [statuses] empty means every status.
  Future<PipelineRunPage> olderRuns(
    String workspaceId, {
    String? beforeRunId,
    String? cursor,
    Set<PipelineRunStatus> statuses = const {},
    required int limit,
  });
}

/// The whole run history of a workspace, as a client reads it.
abstract interface class PipelineRunHistoryReader {
  /// Watches how many runs [workspaceId] holds in each status, over its
  /// whole history rather than the live list's newest rows.
  Stream<Map<PipelineRunStatus, int>> watchStatusCounts(String workspaceId);

  /// The runs of [workspaceId] older than the run [beforeRunId], or than
  /// [cursor] (a [PipelineRunPage.nextCursor]). [statuses] empty means every
  /// status.
  Future<PipelineRunPage> olderRuns(
    String workspaceId, {
    String? beforeRunId,
    String? cursor,
    Set<PipelineRunStatus> statuses = const {},
  });
}
