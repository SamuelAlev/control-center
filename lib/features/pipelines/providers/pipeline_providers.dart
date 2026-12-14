import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_history.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_template_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart';
import 'package:collection/collection.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/pipelines/providers/pipeline_run_agent_logs.dart';
import 'package:control_center/features/pipelines/providers/tracked_pipeline_engine.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
export 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
export 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_attempt.dart';
export 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
export 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart';
export 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart';

/// The [PipelineRunReader] the UI reads through — the cc_data RpcX adapter
/// over the connected server. Read-only: run rows are written only by the
/// server's engine, and the UI changes a run through the `pipeline.*` engine
/// ops ([pipelineEngineProvider]).
final pipelineRunRepositoryProvider = Provider<PipelineRunReader>((ref) {
  return RpcPipelineRunRepository(ref.watch(rpcClientProvider));
});

/// The [PipelineRunHistoryReader] the runs list reads past its live rows
/// through: the connected server's counts and older pages.
final pipelineRunHistoryReaderProvider = Provider<PipelineRunHistoryReader>(
  (ref) => RpcPipelineRunRepository(ref.watch(rpcClientProvider)),
);

/// The [PipelineTemplateRepository] the UI reads/writes through — RPC-backed
/// (see [pipelineRunRepositoryProvider]). Save-time schema validation lives on
/// the server-side write path.
final pipelineTemplateRepositoryProvider = Provider<PipelineTemplateRepository>(
  (ref) {
    return RpcPipelineTemplateRepository(ref.watch(rpcClientProvider));
  },
);

/// The [PipelineTriggerConfigRepository] the UI edits triggers through —
/// RPC-backed. The server validates every write and mints webhook tokens.
final pipelineTriggerRepositoryProvider =
    Provider<PipelineTriggerConfigRepository>((ref) {
      return RpcPipelineTriggerRepository(ref.watch(rpcClientProvider));
    });

/// Provides the [NodeTypeLibrary] used to populate the editor sidebar.
/// Pure data — web-safe. A demo drops shell nodes; the server refuses the
/// same body on save.
final nodeTypeLibraryProvider = Provider<NodeTypeLibrary>((ref) {
  final library = defaultNodeTypeLibrary();
  if (ref.watch(isDemoServerProvider)) {
    return withoutBashNodes(library);
  }
  return library;
});

/// Provides the pipeline engine the UI drives, typed as [PipelineEnginePort].
///
/// The engine itself lives in the connected `cc_server` on every client
/// (desktop, web, phone): this is the `pipeline.*` RPC surface over it, and
/// run state streams back over the `pipeline_run.watch*` subscriptions.
///
/// Wrapped in [TrackedPipelineEngine], so every request a client makes is
/// recorded.
final pipelineEngineProvider = Provider<PipelineEnginePort>(
  (ref) => TrackedPipelineEngine(
    // The engine runs in the connected server on every platform; the client
    // only forwards start / cancel / retry / kill over RPC.
    RpcPipelineEnginePort(ref.watch(rpcClientProvider)),
    ref.watch(analyticsProvider),
  ),
);

/// Watches every persisted template in `workspaceId`, built-ins first.
final pipelineTemplatesProvider = StreamProvider.autoDispose
    .family<List<PipelineDefinition>, String>((ref, workspaceId) {
      return ref
          .watch(pipelineTemplateRepositoryProvider)
          .watchForWorkspace(workspaceId);
    });

/// Watches all pipeline runs for a specific workspace.
final workspacePipelineRunsProvider = StreamProvider.autoDispose
    .family<List<PipelineRun>, String>((ref, workspaceId) {
      return ref
          .watch(pipelineRunRepositoryProvider)
          .watchForWorkspace(workspaceId);
    });

/// How long the running-run count must hold still before the sidebar badge
/// follows it. See [runningPipelineCountProvider].
const _badgeSettleDelay = Duration(milliseconds: 700);

/// The number of runs currently `running` in the family's workspace, SETTLED by
/// [_badgeSettleDelay] — the feed behind the sidebar's pipelines badge.
/// Counting `running` straight off the run stream turns each of those into a `1` badge that
/// blinks on and off, which reads as a bug and points at nothing the operator can act on.
/// `distinct()` runs BEFORE the debounce on purpose: the run stream re-emits on every
/// pipeline mutation (progress ticks, step transitions) and feeding those no-op repeats
/// into the timer would keep resetting it, so a long, chatty run would never surface a
/// badge at all.
final runningPipelineCountProvider = StreamProvider.autoDispose
    .family<int, String>((ref, workspaceId) {
      return _settled(
        ref
            .watch(pipelineRunRepositoryProvider)
            .watchForWorkspace(workspaceId)
            .map(
              (runs) => runs
                  .where((run) => run.status == PipelineRunStatus.running)
                  .length,
            )
            .distinct(),
        _badgeSettleDelay,
      );
    });

/// Trailing-debounces [source]: emits a value only once [delay] has passed with
/// nothing newer arriving and drops the emission if the settled value matches
/// what was last emitted. A burst that returns to where it started therefore
/// produces no emission at all — which is what keeps a sub-second pipeline run
/// from reaching the widget tree.
Stream<T> _settled<T>(Stream<T> source, Duration delay) {
  StreamSubscription<T>? subscription;
  Timer? timer;
  late T pending;
  var hasPending = false;
  var hasEmitted = false;
  late T lastEmitted;
  late StreamController<T> controller;

  void flush() {
    timer = null;
    if (!hasPending) {
      return;
    }
    hasPending = false;
    if (hasEmitted && pending == lastEmitted) {
      return;
    }
    hasEmitted = true;
    lastEmitted = pending;
    controller.add(pending);
  }

  controller = StreamController<T>(
    onListen: () {
      subscription = source.listen(
        (value) {
          pending = value;
          hasPending = true;
          timer?.cancel();
          timer = Timer(delay, flush);
        },
        onError: controller.addError,
        onDone: () {
          timer?.cancel();
          flush();
          controller.close();
        },
      );
    },
    onCancel: () async {
      timer?.cancel();
      timer = null;
      await subscription?.cancel();
      subscription = null;
    },
  );
  return controller.stream;
}

/// Watches step runs for a single pipeline run. Used by the canvas overlay
/// and the step timeline.
final pipelineStepRunsForRunProvider = StreamProvider.autoDispose
    .family<List<PipelineStepRun>, String>((ref, runId) {
      return ref
          .watch(pipelineRunRepositoryProvider)
          .watchStepRunsForPipeline(runId);
    });

/// Identifies a pipeline run within a workspace, for workspace-scoped run-log
/// queries. A record (value equality) so it works as a provider family key.
typedef PipelineRunKey = ({String workspaceId, String runId});

/// The agent run logs dispatched during a pipeline run (newest first),
/// workspace-scoped and live: a run dispatched or finished after the panel
/// opened shows up (see [watchPipelineRunAgentLogs]). The step detail panel
/// filters these to a single step run (by `pipelineStepId`) so it can show
/// what the step's agent is doing, not just the step's terminal status.
final pipelineRunAgentLogsProvider = StreamProvider.autoDispose
    .family<List<AgentRunLog>, PipelineRunKey>((ref, key) {
      return watchPipelineRunAgentLogs(
        reader: ref.watch(agentRunLogRepositoryProvider),
        workspaceId: key.workspaceId,
        pipelineRunId: key.runId,
        // A step that changed state (finished, retried) may have settled or
        // dispatched a run; only the states matter, not every row write.
        stepChanges: ref
            .watch(pipelineRunRepositoryProvider)
            .watchStepRunsForPipeline(key.runId)
            .map(
              (steps) => [
                for (final s in steps)
                  '${s.id}:${s.status.name}:${s.priorAttempts.length}',
              ].join(','),
            )
            .distinct(),
      );
    });

/// Per-step cost (in micro-dollars) for a pipeline run, rolled up from the agent
/// run logs each step dispatched and keyed by the template step id. Live: it
/// follows [pipelineRunAgentLogsProvider], so a running step's cost moves as
/// its agents spend. A step's total covers every firing of it, superseded
/// tries included: a retry does not refund what the failed try cost. Empty
/// until the logs arrive, and for a run that dispatched no agent.
final pipelineStepCostProvider = Provider.autoDispose
    .family<Map<String, int>, PipelineRunKey>((ref, key) {
      final logs =
          ref.watch(pipelineRunAgentLogsProvider(key)).value ??
          const <AgentRunLog>[];
      final byStep = <String, int>{};
      for (final log in logs) {
        final stepId = log.pipelineStepId;
        if (stepId == null) {
          continue;
        }
        byStep[stepId] = (byStep[stepId] ?? 0) + log.cost.costMicros;
      }
      return byStep;
    });

/// Clock that ticks every second so duration displays stay live for active runs.
final pipelineClockProvider = StreamProvider.autoDispose<int>((ref) {
  return Stream.periodic(const Duration(seconds: 1), (i) => i + 1);
});

/// Watches a single pipeline run by ID, emitting on every status change.
final pipelineRunProvider = StreamProvider.autoDispose
    .family<PipelineRun?, String>((ref, runId) {
      return ref.watch(pipelineRunRepositoryProvider).watchRun(runId);
    });

/// Watches pipeline triggers for a specific workspace.
final pipelineTriggersForWorkspaceProvider = StreamProvider.autoDispose
    .family<List<PipelineTrigger>, String>((ref, workspaceId) {
      return ref
          .watch(pipelineTriggerRepositoryProvider)
          .watchForWorkspace(workspaceId);
    });

/// The enabled templates in `workspaceId` that can be started by hand — i.e.
/// those that are enabled AND have an enabled `manual` trigger. Drives the run
/// page's pipeline picker. Sorted by name. Combines the templates and triggers
/// streams so it reacts to either changing.
final manuallyRunnablePipelinesProvider =
    Provider.family<AsyncValue<List<PipelineDefinition>>, String>((
      ref,
      workspaceId,
    ) {
      final templatesAsync = ref.watch(pipelineTemplatesProvider(workspaceId));
      final triggersAsync = ref.watch(
        pipelineTriggersForWorkspaceProvider(workspaceId),
      );
      if (templatesAsync.hasError) {
        return AsyncValue.error(
          templatesAsync.error!,
          templatesAsync.stackTrace!,
        );
      }
      if (triggersAsync.hasError) {
        return AsyncValue.error(
          triggersAsync.error!,
          triggersAsync.stackTrace!,
        );
      }
      final templates = templatesAsync.value;
      final triggers = triggersAsync.value;
      if (templates == null || triggers == null) {
        return const AsyncValue.loading();
      }
      final manualTemplateIds = triggers
          .where(
            (t) => t.enabled && t.eventType == PipelineTrigger.manualEventType,
          )
          .map((t) => t.templateId)
          .toSet();
      final runnable =
          templates
              .where(
                (t) => t.isEnabled && manualTemplateIds.contains(t.templateId),
              )
              .toList()
            ..sort(
              (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
            );
      return AsyncValue.data(runnable);
    });

/// The `manual` trigger for a single template, or null if the template is not
/// manually runnable. Used by the editor's "allow manual run" toggle.
final manualTriggerForTemplateProvider =
    Provider.family<
      AsyncValue<PipelineTrigger?>,
      ({String workspaceId, String templateId})
    >((ref, args) {
      final triggersAsync = ref.watch(
        pipelineTriggersForWorkspaceProvider(args.workspaceId),
      );
      return triggersAsync.whenData(
        (triggers) => triggers.firstWhereOrNull(
          (t) =>
              t.templateId == args.templateId &&
              t.eventType == PipelineTrigger.manualEventType,
        ),
      );
    });
