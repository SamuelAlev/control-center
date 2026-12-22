import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart'
    show splitModelRef;
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/observability/providers/insights_providers.dart';
import 'package:control_center/features/observability/providers/observability_providers.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the Runs page lists: one workspace, optionally narrowed to a space,
/// a conversation or the child conversations of one, a run role, a model
/// ([obsModelKey]), a status and how the run ended.
@immutable
class RunsFilter {
  /// Creates a filter.
  const RunsFilter({
    required this.workspaceId,
    this.spaceId,
    this.conversationId,
    this.childOf,
    this.role,
    this.model,
    this.status,
    this.endReason,
  });

  /// The workspace whose runs these are.
  final String workspaceId;

  /// Only this space's runs.
  final String? spaceId;

  /// Only this conversation's runs.
  final String? conversationId;

  /// Only the runs of this conversation's child conversations (any depth
  /// below it is the server's call: `agent_run_log.page` `child_of`).
  final String? childOf;

  /// Only runs of this role (the conversation's agent, or a checker).
  final RunRole? role;

  /// Only runs on this model ([obsModelKey]).
  final String? model;

  /// Only runs in this state.
  final RunStatus? status;

  /// Only runs that ended this way.
  final RunEndReason? endReason;

  /// The runs this filter's scope reads (its space or conversation), before
  /// the narrowing filters apply.
  RunsFilter get scope => RunsFilter(
    workspaceId: workspaceId,
    spaceId: spaceId,
    conversationId: conversationId,
  );

  /// Whether [run] passes the narrowing filters that a run row can answer
  /// for itself; [childOf] is the server's ([mergeLiveRuns]).
  bool matches(AgentRunLog run) =>
      (role == null || run.runRole == role) &&
      (model == null || obsModelKey(run) == model) &&
      (status == null || run.status == status) &&
      (endReason == null || run.endReason == endReason);

  /// A copy with the fields given by name replaced; `null` in [change]
  /// clears that field.
  RunsFilter copyWith(Map<String, Object?> change) {
    T? pick<T>(String key, T? current) =>
        change.containsKey(key) ? change[key] as T? : current;
    return RunsFilter(
      workspaceId: workspaceId,
      spaceId: pick('spaceId', spaceId),
      conversationId: pick('conversationId', conversationId),
      childOf: pick('childOf', childOf),
      role: pick('role', role),
      model: pick('model', model),
      status: pick('status', status),
      endReason: pick('endReason', endReason),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is RunsFilter &&
      other.workspaceId == workspaceId &&
      other.spaceId == spaceId &&
      other.conversationId == conversationId &&
      other.childOf == childOf &&
      other.role == role &&
      other.model == model &&
      other.status == status &&
      other.endReason == endReason;

  @override
  int get hashCode => Object.hash(
    workspaceId,
    spaceId,
    conversationId,
    childOf,
    role,
    model,
    status,
    endReason,
  );
}

/// The filter a Runs location names.
RunsFilter runsFilterOf(String workspaceId, Uri uri) {
  String? read(String key) {
    final value = uri.queryParameters[key];
    return value == null || value.isEmpty ? null : value;
  }

  final status = read(runsStatusParam);
  return RunsFilter(
    workspaceId: workspaceId,
    spaceId: read(runsSpaceParam),
    conversationId: read(runsConversationParam),
    childOf: read(runsChildOfParam),
    role: RunRole.tryParse(read(runsRoleParam)),
    model: read(runsModelParam),
    status: RunStatus.values.where((s) => s.name == status).firstOrNull,
    endReason: RunEndReasonWire.tryParse(read(runsEndReasonParam)),
  );
}

/// The location of the list [filter] describes.
String runsLocationOf(RunsFilter filter) => runsRoute(
  filter.workspaceId,
  spaceId: filter.spaceId,
  conversationId: filter.conversationId,
  childOf: filter.childOf,
  role: filter.role?.wire,
  model: filter.model,
  status: filter.status?.name,
  endReason: filter.endReason?.wire,
);

/// How many runs one page of the Runs list fetches.
const int kRunsPageSize = 50;

/// The most child runs a run's detail lists.
const int kRunChildrenLimit = 200;

/// Newest first: by start, then by id (the server pages in the same order).
int runsNewestFirst(AgentRunLog a, AgentRunLog b) {
  final byStart = b.startedAt.compareTo(a.startedAt);
  return byStart != 0 ? byStart : b.id.compareTo(a.id);
}

/// The live runs of a filter's scope, newest first: a conversation's or a
/// space's own watch, or the workspace's share of the recent-runs window
/// ([kObservabilityRunWindow]). The Runs list lays them over the pages it
/// fetched, so a run that starts or changes while the page is open shows.
final runsScopeProvider = Provider.autoDispose
    .family<AsyncValue<List<AgentRunLog>>, RunsFilter>((ref, filter) {
      final ws = filter.workspaceId;
      final AsyncValue<List<AgentRunLog>> source;
      if (filter.conversationId case final conversationId?) {
        source = ref.watch(
          conversationRunLogsProvider((
            workspaceId: ws,
            conversationId: conversationId,
          )),
        );
      } else if (filter.spaceId case final spaceId?) {
        source = ref.watch(
          spaceRunLogsProvider((workspaceId: ws, spaceId: spaceId)),
        );
      } else {
        source = ref
            .watch(allRunLogsProvider)
            .whenData(
              (all) => [
                for (final run in all)
                  if (run.workspaceId == ws) run,
              ],
            );
      }
      return source.whenData((runs) => [...runs]..sort(runsNewestFirst));
    });

/// The pages of runs fetched for a filter so far.
@immutable
class RunsPages {
  /// Creates the pages.
  const RunsPages({
    required this.runs,
    required this.done,
    this.loadingMore = false,
    this.moreError,
  });

  /// The runs fetched, newest first.
  final List<AgentRunLog> runs;

  /// Whether the last page came back short: no older run matches.
  final bool done;

  /// Whether the next page is being fetched.
  final bool loadingMore;

  /// Why the last fetch of the next page failed, if it did.
  final Object? moreError;

  /// A copy with the given fields replaced; [moreError] is replaced always.
  RunsPages copyWith({
    List<AgentRunLog>? runs,
    bool? done,
    bool? loadingMore,
    Object? moreError,
  }) => RunsPages(
    runs: runs ?? this.runs,
    done: done ?? this.done,
    loadingMore: loadingMore ?? this.loadingMore,
    moreError: moreError,
  );
}

/// One page of [filter]'s runs from the server (`agent_run_log.page`): the
/// filters are applied there, and [before] is the last run of the previous
/// page.
Future<List<AgentRunLog>> fetchRunsPage(
  Ref ref,
  RunsFilter filter, {
  String? before,
}) {
  final model = filter.model;
  final split = model == null ? null : splitModelRef(model);
  return ref
      .read(agentRunLogPagerProvider)
      .page(
        workspaceId: filter.workspaceId,
        limit: kRunsPageSize,
        spaceId: filter.spaceId,
        conversationId: filter.conversationId,
        childOf: filter.childOf,
        runRole: filter.role,
        // A run that names no lane is keyed by its model id alone; the
        // server filters by lane and model only, and the list's own match
        // narrows such a choice ([mergeLiveRuns]).
        adapterId: split?.adapterId,
        modelId: split?.modelId,
        status: filter.status,
        endReason: filter.endReason,
        beforeRunId: before,
      );
}

/// The runs fetched for a filter, a page at a time, newest first. The first
/// page is fetched when the filter is first read; [loadMore] fetches the
/// next one.
class RunsPagesNotifier extends AsyncNotifier<RunsPages> {
  /// Creates the pages of [filter].
  RunsPagesNotifier(this.filter);

  /// What the pages list.
  final RunsFilter filter;

  @override
  Future<RunsPages> build() async {
    final page = await fetchRunsPage(ref, filter);
    return RunsPages(runs: page, done: page.length < kRunsPageSize);
  }

  /// Fetches the page after the last run fetched. Does nothing while a page
  /// is being fetched or once every run is fetched.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.done || current.loadingMore) {
      return;
    }
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final page = await fetchRunsPage(
        ref,
        filter,
        before: current.runs.isEmpty ? null : current.runs.last.id,
      );
      if (!ref.mounted) {
        return;
      }
      final known = {for (final r in current.runs) r.id};
      state = AsyncData(
        RunsPages(
          runs: [
            ...current.runs,
            for (final r in page)
              if (!known.contains(r.id)) r,
          ],
          done: page.length < kRunsPageSize,
        ),
      );
    } on Object catch (error) {
      if (ref.mounted) {
        state = AsyncData(current.copyWith(moreError: error));
      }
    }
  }
}

/// [RunsPagesNotifier] per filter.
final runsPagesProvider = AsyncNotifierProvider.autoDispose
    .family<RunsPagesNotifier, RunsPages, RunsFilter>(RunsPagesNotifier.new);

/// The fetched [pages] with the [live] runs of the filter's scope laid over
/// them, newest first:
///
/// - a live copy of a fetched run replaces it; a run that no longer passes
///   [filter] leaves;
/// - a live run not fetched joins when it passes [filter] and is not older
///   than the last run fetched (every live run once the pages are done), so
///   an older one waits for its page instead of opening a gap. Under a
///   [RunsFilter.childOf] filter none joins: whether a run's conversation is
///   a child of that one is the server's answer, so new runs come with the
///   next fetch.
List<AgentRunLog> mergeLiveRuns(
  RunsFilter filter,
  RunsPages pages,
  List<AgentRunLog> live,
) {
  final liveById = {for (final r in live) r.id: r};
  final merged = <String, AgentRunLog>{};
  for (final run in pages.runs) {
    final fresh = liveById[run.id];
    final current = fresh ?? run;
    if (filter.matches(current)) {
      merged[run.id] = current;
    }
  }
  final oldest = pages.runs.isEmpty ? null : pages.runs.last;
  for (final run in live) {
    if (filter.childOf != null ||
        merged.containsKey(run.id) ||
        pages.runs.any((r) => r.id == run.id) ||
        !filter.matches(run)) {
      continue;
    }
    if (pages.done || oldest == null || runsNewestFirst(run, oldest) <= 0) {
      merged[run.id] = run;
    }
  }
  return merged.values.toList()..sort(runsNewestFirst);
}

/// The runs `filter` lists, newest first: the pages fetched from the server
/// with the live runs of its scope laid over them ([mergeLiveRuns]).
final runsListProvider = Provider.autoDispose
    .family<AsyncValue<RunsPages>, RunsFilter>((ref, filter) {
      final pages = ref.watch(runsPagesProvider(filter));
      final live =
          ref.watch(runsScopeProvider(filter.scope)).value ??
          const <AgentRunLog>[];
      return pages.whenData(
        (p) => p.copyWith(
          runs: mergeLiveRuns(filter, p, live),
          moreError: p.moreError,
        ),
      );
    });

/// The models the filter menu offers: those of the runs in view (the live
/// window of the scope and the pages fetched), with the current choice
/// always among them.
final runsFilterValuesProvider = Provider.autoDispose
    .family<({List<String> models}), RunsFilter>((
      ref,
      filter,
    ) {
      final runs = [
        ...?ref.watch(runsScopeProvider(filter.scope)).value,
        ...?ref.watch(runsListProvider(filter)).value?.runs,
      ];
      final models = {
        for (final r in runs)
          if (obsModelKey(r).isNotEmpty) obsModelKey(r),
        ?filter.model,
      }.toList()..sort();
      return (models: models);
    });

/// One run, read by id. Refreshed by invalidating it.
final runByIdProvider = FutureProvider.autoDispose.family<AgentRunLog?, RunKey>(
  (ref, key) {
    return ref
        .watch(agentRunLogRepositoryProvider)
        .getById(key.workspaceId, key.runId);
  },
);

/// The runs a run started (its lane's own subagent runs),
/// fetched from the server (`agent_run_log.page` by `parent_run_id`).
final _fetchedChildrenProvider = FutureProvider.autoDispose
    .family<List<AgentRunLog>, AgentRunLog>((ref, run) async {
      final ws = run.workspaceId;
      if (ws == null) {
        return const [];
      }
      return ref
          .read(agentRunLogPagerProvider)
          .page(workspaceId: ws, parentRunId: run.id, limit: kRunChildrenLimit);
    });

/// The runs a run started, oldest first: those fetched by parent, with the
/// live copies of its conversation's runs laid over them (a child that
/// starts or changes while the run is open shows).
final runChildrenProvider = Provider.autoDispose
    .family<List<AgentRunLog>, AgentRunLog>((ref, run) {
      final fetched =
          ref.watch(_fetchedChildrenProvider(run)).value ??
          const <AgentRunLog>[];
      final ws = run.workspaceId;
      final conversationId = run.conversationId;
      final live = ws == null || conversationId == null
          ? const <AgentRunLog>[]
          : ref
                    .watch(
                      conversationRunLogsProvider((
                        workspaceId: ws,
                        conversationId: conversationId,
                      )),
                    )
                    .value ??
                const <AgentRunLog>[];
      final byId = <String, AgentRunLog>{
        for (final r in fetched) r.id: r,
        for (final r in live)
          if (r.parentRunId == run.id) r.id: r,
      };
      return byId.values.toList()..sort((a, b) => -runsNewestFirst(a, b));
    });
