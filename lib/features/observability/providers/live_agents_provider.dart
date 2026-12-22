import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/observability/providers/insights_providers.dart';
import 'package:control_center/features/observability/providers/observability_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Where one conversation's agent stands, for the Live roster.
enum ObsAgentState {
  /// A run of it is in flight.
  running,

  /// Its latest run failed.
  failed,

  /// Its latest run finished.
  idle,
}

/// One conversation's agent in the Live roster: where it works, under which
/// conversation (a child conversation sits under its parent), on which
/// model, and its latest and in-flight runs.
@immutable
class ObsAgentRow {
  /// Creates a row.
  const ObsAgentRow({
    required this.conversationId,
    required this.conversationLabel,
    required this.model,
    required this.latest,
    required this.active,
    this.parentConversationId,
    this.depth = 0,
  });

  /// Its conversation (`''` for a run outside any).
  final String conversationId;

  /// The conversation's label (see [obsConversationLabels]).
  final String conversationLabel;

  /// The model its latest run used ([obsModelKey]).
  final String model;

  /// Its newest run.
  final AgentRunLog latest;

  /// Its newest run still in flight, if any.
  final AgentRunLog? active;

  /// The conversation that spawned this one, when the runs in view show it
  /// (the child's first run names a run of its parent as its parent run).
  final String? parentConversationId;

  /// How deep the row sits under the roots of the roster.
  final int depth;

  /// The row's identity: its conversation.
  String get key => conversationId;

  /// Whether it is a child conversation's agent.
  bool get isChild => parentConversationId != null;

  /// Where it stands.
  ObsAgentState get state => active != null
      ? ObsAgentState.running
      : latest.status == RunStatus.error
      ? ObsAgentState.failed
      : ObsAgentState.idle;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObsAgentRow &&
          conversationId == other.conversationId &&
          parentConversationId == other.parentConversationId &&
          depth == other.depth &&
          conversationLabel == other.conversationLabel &&
          model == other.model &&
          latest == other.latest &&
          active == other.active;

  @override
  int get hashCode => Object.hash(
    conversationId,
    parentConversationId,
    depth,
    conversationLabel,
    model,
    latest,
    active,
  );
}

/// The most rows the Live roster shows: every running agent, then the most
/// recently active others.
const int kObsLiveAgentRows = 40;

/// The agents of the active workspace's conversations, built from its recent
/// runs: running first, then by latest activity, at most [kObsLiveAgentRows];
/// a child conversation's row follows its parent's.
final obsLiveAgentsProvider = Provider.autoDispose<List<ObsAgentRow>>((ref) {
  final runs = ref.watch(workspaceRunLogsProvider);
  final labels = obsConversationLabels(runs, ref.watch(obsSpaceNamesProvider));
  final conversationOfRun = {for (final r in runs) r.id: r.conversationId};
  final latest = <String, AgentRunLog>{};
  final active = <String, AgentRunLog>{};
  final parentOf = <String, String>{};
  for (final run in runs) {
    final key = run.conversationId ?? '';
    // A run whose parent run is in another conversation is a child
    // conversation's run started by its parent.
    final parentConversation = conversationOfRun[run.parentRunId];
    if (parentConversation != null && parentConversation != key) {
      parentOf[key] = parentConversation;
    }
    final prev = latest[key];
    if (prev == null || run.startedAt.isAfter(prev.startedAt)) {
      latest[key] = run;
    }
    // The NEWEST uncompleted run, so a stop targets the live process rather
    // than an older orphaned run's stale pid.
    if (run.completedAt == null) {
      final prevActive = active[key];
      if (prevActive == null || run.startedAt.isAfter(prevActive.startedAt)) {
        active[key] = run;
      }
    }
  }
  final sorted =
      [
        for (final e in latest.entries)
          ObsAgentRow(
            conversationId: e.key,
            parentConversationId: parentOf[e.key],
            conversationLabel: labels[e.key] ?? '—',
            model: obsModelKey(e.value),
            latest: e.value,
            active: active[e.key],
          ),
      ]..sort((a, b) {
        final running = (a.active == null ? 1 : 0) - (b.active == null ? 1 : 0);
        return running != 0
            ? running
            : b.latest.startedAt.compareTo(a.latest.startedAt);
      });
  final rows = nestObsAgentRows(sorted);
  return rows.length > kObsLiveAgentRows
      ? rows.sublist(0, kObsLiveAgentRows)
      : rows;
});

/// Orders [sorted] as a tree: each root (a row whose parent is not in view)
/// in the order given, directly followed by its children in the order given,
/// each with its [ObsAgentRow.depth].
List<ObsAgentRow> nestObsAgentRows(List<ObsAgentRow> sorted) {
  final inView = {for (final r in sorted) r.conversationId};
  final out = <ObsAgentRow>[];
  void add(ObsAgentRow row, int depth) {
    out.add(
      ObsAgentRow(
        conversationId: row.conversationId,
        parentConversationId: row.parentConversationId,
        depth: depth,
        conversationLabel: row.conversationLabel,
        model: row.model,
        latest: row.latest,
        active: row.active,
      ),
    );
    for (final child in sorted) {
      if (child.parentConversationId == row.conversationId) {
        add(child, depth + 1);
      }
    }
  }

  for (final row in sorted) {
    if (!inView.contains(row.parentConversationId)) {
      add(row, 0);
    }
  }
  return out;
}

/// The title of [ObsAgentRow]'s conversation, null until it loads (and for
/// a run outside any conversation). Read from the space's live list, shared
/// by every row of that space ([spaceConversationProvider]): no call per
/// row, and a rename shows at once.
final obsAgentTitleProvider = Provider.autoDispose.family<String?, ObsAgentRow>(
  (ref, row) {
    final spaceId = row.latest.spaceId;
    if (spaceId == null || row.conversationId.isEmpty) {
      return null;
    }
    return ref
        .watch(
          spaceConversationProvider((
            spaceId: spaceId,
            conversationId: row.conversationId,
          )),
        )
        ?.title;
  },
);
