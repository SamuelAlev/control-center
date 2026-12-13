import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How many runs a workspace holds in each status, over its whole history —
/// the feed behind the filter rail. The live list
/// ([workspacePipelineRunsProvider]) carries only the newest runs, so
/// counting it stops at its length.
final pipelineRunStatusCountsProvider = StreamProvider.autoDispose
    .family<Map<PipelineRunStatus, int>, String>(
      (ref, workspaceId) => ref
          .watch(pipelineRunHistoryReaderProvider)
          .watchStatusCounts(workspaceId),
    );

/// The older pages fetched for one status filter (null key: every status).
@immutable
class PipelineRunOlderPages {
  /// Creates a [PipelineRunOlderPages].
  const PipelineRunOlderPages({
    this.runs = const [],
    this.cursor,
    this.exhausted = false,
    this.loading = false,
  });

  /// The fetched runs, newest first. All older than every live run.
  final List<PipelineRun> runs;

  /// Where the next page starts; null before the first page.
  final String? cursor;

  /// Whether the history has no page after these.
  final bool exhausted;

  /// Whether a page is being fetched.
  final bool loading;
}

/// What the runs list holds besides the live rows.
@immutable
class PipelineRunHistoryState {
  /// Creates a [PipelineRunHistoryState].
  const PipelineRunHistoryState({
    this.retained = const [],
    this.older = const {},
  });

  /// Runs that newer ones pushed out of the live list after paging began,
  /// newest first. Kept so the list has no hole between the live rows and
  /// the fetched pages.
  final List<PipelineRun> retained;

  /// The fetched pages per status filter (null: every status).
  final Map<PipelineRunStatus?, PipelineRunOlderPages> older;

  /// Whether any page was asked for, which is when [retained] starts.
  bool get paging => older.isNotEmpty;

  /// Whether the filter [status] may have a page not fetched yet.
  bool hasMore(PipelineRunStatus? status) =>
      !(older[status]?.exhausted ?? false);
}

/// The rows of [before] that [after] no longer carries because newer runs
/// pushed them past its end, in order. A row that vanished from inside the
/// list was deleted, and is not one of them.
List<PipelineRun> pipelineRunsSlidOut(
  List<PipelineRun> before,
  List<PipelineRun> after,
) {
  // A list that got shorter lost rows; nothing was pushed out of it.
  if (before.isEmpty || after.isEmpty || after.length < before.length) {
    return const [];
  }
  final ids = {for (final run in after) run.id};
  final tail = after.last;
  final at = before.indexWhere((run) => run.id == tail.id);
  final below = at >= 0
      ? before.skip(at + 1)
      // Every row of `before` was replaced: all of it is older than `after`.
      : before.where((run) => !run.startedAt.isAfter(tail.startedAt));
  return [
    for (final run in below)
      if (!ids.contains(run.id)) run,
  ];
}

/// The runs list for one status filter: the live rows [head] first (so a new
/// run lands on top), then the ones that slid out of it, then the fetched
/// pages. One row per run; the live one wins.
List<PipelineRun> pipelineRunsWithHistory({
  required List<PipelineRun> head,
  required PipelineRunHistoryState history,
  required PipelineRunStatus? status,
}) {
  final seen = <String>{};
  return [
    for (final run in head.followedBy(history.retained))
      if ((status == null || run.status == status) && seen.add(run.id)) run,
    // A fetched run is re-read while it is in flight ([PipelineRunHistoryNotifier]),
    // so it may have left the status it was fetched under.
    for (final run in history.older[status]?.runs ?? const <PipelineRun>[])
      if ((status == null || run.status == status) && seen.add(run.id)) run,
  ];
}

/// Holds what a workspace's runs list has loaded below its live rows, and
/// fetches the next page ([loadOlder]).
class PipelineRunHistoryNotifier extends Notifier<PipelineRunHistoryState> {
  /// Creates the notifier for [workspaceId].
  PipelineRunHistoryNotifier(this.workspaceId);

  /// The workspace whose history this is.
  final String workspaceId;

  /// Most consecutive pages one [loadOlder] reads while they come back
  /// empty: a page can hold only runs this viewer may not see.
  static const int _maxEmptyPages = 5;

  /// Most in-flight runs one refresh re-reads. Runs old enough to be paged
  /// in are almost all finished; this only bounds a pathological history.
  static const int _maxOpenRefresh = 50;

  bool _refreshing = false;

  @override
  PipelineRunHistoryState build() {
    ref
      ..listen(workspacePipelineRunsProvider(workspaceId), (previous, next) {
        final before = previous?.value;
        final after = next.value;
        if (before == null || after == null || !state.paging) {
          return;
        }
        final slid = pipelineRunsSlidOut(before, after);
        if (slid.isNotEmpty) {
          state = PipelineRunHistoryState(
            retained: [...slid, ...state.retained],
            older: state.older,
          );
        }
        unawaited(_refreshOpen());
      })
      // A run that ends below the live rows changes no live row, only the
      // counts.
      ..listen(
        pipelineRunStatusCountsProvider(workspaceId),
        (_, _) => unawaited(_refreshOpen()),
      );
    return const PipelineRunHistoryState();
  }

  /// A run below the live rows gets no live updates. One still in flight is
  /// read again whenever the workspace's runs or counts change, so it does
  /// not stay "running" in the list after it ended.
  Future<void> _refreshOpen() async {
    final open = {
      for (final run in state.retained)
        if (!run.isTerminal) run.id,
      for (final pages in state.older.values)
        for (final run in pages.runs)
          if (!run.isTerminal) run.id,
    };
    if (open.isEmpty || _refreshing) {
      return;
    }
    _refreshing = true;
    try {
      final reader = ref.read(pipelineRunRepositoryProvider);
      final fresh = <String, PipelineRun?>{};
      for (final id in open.take(_maxOpenRefresh)) {
        fresh[id] = await reader.getRun(id);
      }
      if (!ref.mounted) {
        return;
      }
      // A run that is gone was deleted: it leaves the list.
      List<PipelineRun> reread(List<PipelineRun> runs) => [
        for (final run in runs)
          if (!fresh.containsKey(run.id)) run else ?fresh[run.id],
      ];
      state = PipelineRunHistoryState(
        retained: reread(state.retained),
        older: {
          for (final MapEntry(:key, value: pages) in state.older.entries)
            key: PipelineRunOlderPages(
              runs: reread(pages.runs),
              cursor: pages.cursor,
              exhausted: pages.exhausted,
              loading: pages.loading,
            ),
        },
      );
    } on Object {
      // The next change to the workspace's runs tries again.
    } finally {
      _refreshing = false;
    }
  }

  void _setPages(PipelineRunStatus? status, PipelineRunOlderPages pages) {
    state = PipelineRunHistoryState(
      retained: state.retained,
      older: {...state.older, status: pages},
    );
  }

  /// Fetches the next page of runs in [status] (null: every status) below
  /// what the list holds. A no-op while one is loading or none is left.
  Future<void> loadOlder(PipelineRunStatus? status) async {
    final pages = state.older[status] ?? const PipelineRunOlderPages();
    if (pages.loading || pages.exhausted) {
      return;
    }
    // The first page starts below the oldest run the list holds live.
    String? beforeRunId;
    if (pages.cursor == null) {
      final head = ref.read(workspacePipelineRunsProvider(workspaceId)).value;
      final oldest = state.retained.isNotEmpty
          ? state.retained.last
          : (head == null || head.isEmpty ? null : head.last);
      if (oldest == null) {
        return;
      }
      beforeRunId = oldest.id;
    }
    _setPages(
      status,
      PipelineRunOlderPages(
        runs: pages.runs,
        cursor: pages.cursor,
        loading: true,
      ),
    );
    final reader = ref.read(pipelineRunHistoryReaderProvider);
    final fetched = <PipelineRun>[];
    var cursor = pages.cursor;
    try {
      for (var i = 0; i < _maxEmptyPages; i++) {
        final page = await reader.olderRuns(
          workspaceId,
          beforeRunId: cursor == null ? beforeRunId : null,
          cursor: cursor,
          statuses: {?status},
        );
        fetched.addAll(page.runs);
        cursor = page.nextCursor;
        if (cursor == null || fetched.isNotEmpty) {
          break;
        }
      }
    } on Object {
      // A server without the history ops, or one that went away: the list
      // ends at what it holds rather than asking again on every scroll.
      cursor = null;
    }
    if (!ref.mounted) {
      return;
    }
    _setPages(
      status,
      PipelineRunOlderPages(
        runs: [...pages.runs, ...fetched],
        cursor: cursor,
        exhausted: cursor == null,
      ),
    );
  }
}

/// What a workspace's runs list has loaded below its live rows.
final pipelineRunHistoryProvider = NotifierProvider.autoDispose
    .family<PipelineRunHistoryNotifier, PipelineRunHistoryState, String>(
      PipelineRunHistoryNotifier.new,
    );

/// Names one runs list: a workspace and a status filter (null: every status).
typedef PipelineRunListKey = ({String workspaceId, PipelineRunStatus? status});

/// The runs list for a status filter, newest first: the live rows, then the
/// history loaded below them ([pipelineRunsWithHistory]). Null until the
/// live rows arrive.
final pipelineRunListProvider = Provider.autoDispose
    .family<List<PipelineRun>?, PipelineRunListKey>((ref, key) {
      final head = ref.watch(workspacePipelineRunsProvider(key.workspaceId));
      if (head.hasError || !head.hasValue) {
        return null;
      }
      return pipelineRunsWithHistory(
        head: head.requireValue,
        history: ref.watch(pipelineRunHistoryProvider(key.workspaceId)),
        status: key.status,
      );
    });
