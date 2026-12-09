import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_reader.dart';

/// The agent runs one pipeline run dispatched, newest first, kept current.
///
/// The server has no watch for "the runs of this pipeline run", only a
/// one-shot read ([AgentRunLogReader.forPipelineRun]). A step's agent run is
/// written about a second after its step row, so a single read taken when the
/// run page opens misses it for good. This re-reads whenever the workspace's
/// unfinished runs gain or lose one of this pipeline run's runs (a dispatch, a
/// finish) and whenever [stepChanges] fires, and overlays the unfinished rows
/// from that stream so status, cost and tokens move while a run executes.
///
/// A read that fails after the first success keeps the last good list; only a
/// failed first read is reported.
Stream<List<AgentRunLog>> watchPipelineRunAgentLogs({
  required AgentRunLogReader reader,
  required String workspaceId,
  required String pipelineRunId,
  Stream<Object?> stepChanges = const Stream.empty(),
}) {
  late final StreamController<List<AgentRunLog>> controller;
  final subscriptions = <StreamSubscription<Object?>>[];
  var settled = const <AgentRunLog>[];
  var live = const <AgentRunLog>[];
  // Empty, not unknown: the read on listen already covers "none unfinished".
  var liveIds = '';
  var loaded = false;
  var reading = false;
  var stale = false;

  void emit() {
    if (!loaded || controller.isClosed) {
      return;
    }
    final liveById = {for (final l in live) l.id: l};
    final settledIds = {for (final s in settled) s.id};
    controller.add([
      // Dispatched since the last read: newest, so first.
      for (final l in live)
        if (!settledIds.contains(l.id)) l,
      // A finished row from the read wins over a late unfinished frame.
      for (final s in settled) s.isActive ? (liveById[s.id] ?? s) : s,
    ]);
  }

  Future<void> read() async {
    if (reading) {
      stale = true;
      return;
    }
    reading = true;
    try {
      do {
        stale = false;
        settled = await reader.forPipelineRun(workspaceId, pipelineRunId);
        loaded = true;
      } while (stale && !controller.isClosed);
      emit();
    } on Object catch (error, stackTrace) {
      if (!loaded && !controller.isClosed) {
        controller.addError(error, stackTrace);
      }
    } finally {
      reading = false;
    }
  }

  controller = StreamController<List<AgentRunLog>>(
    onListen: () {
      subscriptions
        ..add(
          reader.watchNonTerminalForWorkspace(workspaceId).listen((all) {
            live = [
              for (final l in all)
                if (l.pipelineRunId == pipelineRunId) l,
            ];
            final ids = (live.map((l) => l.id).toList()..sort()).join(',');
            if (ids != liveIds) {
              liveIds = ids;
              unawaited(read());
            } else {
              emit();
            }
            // The one-shot read below still serves a host without the watch.
          }, onError: (Object _) {}),
        )
        ..add(
          stepChanges.listen((_) => unawaited(read()), onError: (Object _) {}),
        );
      unawaited(read());
    },
    onCancel: () async {
      for (final s in subscriptions) {
        await s.cancel();
      }
      subscriptions.clear();
      await controller.close();
    },
  );
  return controller.stream;
}
