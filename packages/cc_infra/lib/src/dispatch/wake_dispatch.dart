import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart';
import 'package:cc_infra/src/dispatch/steering_session_view.dart';

/// Creates the queue's one timer (`Timer.new` outside tests).
typedef WakeTimerFactory = Timer Function(Duration delay, void Function() fire);

/// One run the wake queue starts: the plain agent dispatch
/// (`MessagingService.dispatchAgentRun`) with the wakes' context.
class WakeDispatchRequest {
  /// Creates a request.
  const WakeDispatchRequest({
    required this.workspaceId,
    required this.spaceId,
    required this.conversationId,
    required this.runRole,
    required this.wakeContext,
    required this.requestedByUserId,
    required this.costCapMicros,
    required this.expectedOutputSchema,
    required this.freshHistory,
    required this.readOnly,
    this.goalId,
    this.parentRunId,
  });

  /// The request that delivers [wakes] (one conversation, one run role, one
  /// way of running: the queue's batch) with [wakeContext].
  factory WakeDispatchRequest.forWakes(
    List<Wake> wakes, {
    required WakeContext wakeContext,
  }) {
    final first = wakes.first;
    final options = first.runOptions;
    final spawn = wakes
        .where((w) => w.reason == WakeReason.assignment)
        .firstOrNull;
    return WakeDispatchRequest(
      workspaceId: first.workspaceId,
      spaceId: first.spaceId,
      conversationId: first.conversationId,
      runRole: first.runRole,
      wakeContext: wakeContext,
      requestedByUserId: first.requestedByUserId,
      costCapMicros: options?.costCapMicros,
      expectedOutputSchema: options?.outputSchema == null
          ? null
          : Map<String, dynamic>.of(options!.outputSchema!),
      freshHistory: options?.freshHistory ?? false,
      readOnly: options?.readOnly ?? false,
      goalId: wakes
          .map((w) => w.detail.goalId)
          .where((id) => id != null)
          .firstOrNull,
      parentRunId: spawn?.detail.sourceRunId,
    );
  }

  /// Owning workspace.
  final String workspaceId;

  /// The conversation's space.
  final String spaceId;

  /// The conversation the run belongs to.
  final String conversationId;

  /// What the run does in [conversationId]: its agent, or a checker.
  final RunRole runRole;

  /// Why the run exists: the wakes it delivers.
  final WakeContext wakeContext;

  /// The person the run acts for; null for a bot run.
  final String? requestedByUserId;

  /// The run's cost cap; null for the default.
  final int? costCapMicros;

  /// The `submit_output` schema the run must satisfy.
  final Map<String, dynamic>? expectedOutputSchema;

  /// Start with no history from before the run.
  final bool freshHistory;

  /// Run with the review mode's capabilities.
  final bool readOnly;

  /// The goal one of the wakes belongs to: the goal a `checker` run
  /// reviews.
  final String? goalId;

  /// The run that spawned the child conversation whose first run this
  /// request starts (its spawn's `assignment` wake): the new run is that
  /// run's child (cost role `sub`).
  final String? parentRunId;

  /// The run's turn input: a fixed server sentence, never stored as a
  /// person's message ([wakeTurnInput]).
  String get prompt => wakeTurnInput;
}

/// Starts the run for a [WakeDispatchRequest]. Returns its run id, or null
/// when no run started. May throw `ReadOnlyRunUnavailableException`.
typedef WakeRunDispatcher = Future<String?> Function(WakeDispatchRequest run);

/// Posts one system row into a conversation (message type `system`).
typedef WakeSystemRowSender =
    Future<void> Function({
      required String workspaceId,
      required String spaceId,
      required String conversationId,
      required String content,
      required Map<String, Object?> metadata,
    });

/// What the wake queue asks of the rest of the server, as functions so the
/// runtime wires them and tests fake them.
class WakeQueuePorts {
  /// Creates the ports.
  const WakeQueuePorts({
    required this.workspaceActive,
    required this.conversationSpace,
    required this.isChild,
    required this.targetRefusal,
    required this.isMember,
    required this.takenOver,
    required this.budgetBlocked,
    required this.liveSessions,
    required this.hasLiveRun,
    required this.dispatch,
    required this.postSystemRow,
  });

  /// Whether the workspace is registered and not deleted. Asked before the
  /// workspace's database is opened.
  final Future<bool> Function(String workspaceId) workspaceActive;

  /// The space of the conversation in that workspace, or null when the
  /// conversation is not there.
  final Future<String?> Function(String workspaceId, String conversationId)
  conversationSpace;

  /// Whether the conversation is a child conversation (another
  /// conversation's agent started it): only the reasons a child takes
  /// (`WakeReason.allowedForChild`) may wake its agent.
  final Future<bool> Function(String workspaceId, String conversationId)
  isChild;

  /// Why a run of the role in the conversation cannot start now (a skip
  /// kind: `run_settings_missing`, `run_settings_unavailable`,
  /// `agent_deleted` for a conversation that is gone,
  /// `agent_not_dispatchable` for a closed child; or a kind the wake waits
  /// out, `space_archived`), or null when it can.
  final Future<String?> Function(
    String workspaceId,
    String conversationId,
    RunRole role,
  )
  targetRefusal;

  /// Whether the user is still a member of the workspace.
  final Future<bool> Function(String workspaceId, String userId) isMember;

  /// Whether a person holds the space's worktree (take-over).
  final Future<bool> Function(String workspaceId, String spaceId) takenOver;

  /// Whether the workspace's budget blocks every run in it
  /// (`BudgetGovernanceService.blockFor`).
  final Future<bool> Function(String workspaceId) budgetBlocked;

  /// The live dispatch sessions in the conversation (any workspace: the
  /// queue filters by workspace and run role).
  final List<SteeringSessionView> Function(String conversationId) liveSessions;

  /// Whether a run of the role is active in the conversation (its run log),
  /// with or without a session yet.
  final Future<bool> Function(
    String workspaceId,
    String conversationId,
    RunRole role,
  )
  hasLiveRun;

  /// Starts a run.
  final WakeRunDispatcher dispatch;

  /// Posts a system row.
  final WakeSystemRowSender postSystemRow;
}

/// The `kind` metadata of the row a wake-started run leaves.
const String wakeDeliveredRowKind = 'wake';

/// The `kind` metadata of the row a skipped wake leaves.
const String wakeSkippedRowKind = 'wake_skipped';

/// Whether a run that delivered [wakes] leaves a "Woke …" row: not when
/// every one of them is marked [WakeFields.quietDelivery] (a goal's first
/// segment, which the person's own `/goal` message just announced).
bool wantsDeliveredRow(List<Wake> wakes) =>
    !wakes.every((w) => w.detail.fields[WakeFields.quietDelivery] == true);

/// The compact row a wake-started run leaves in its conversation.
String deliveredRowText(List<Wake> wakes, {required String agentName}) {
  final first = wakes.first;
  final more = wakes.length == 1 ? '' : ' (and ${wakes.length - 1} more)';
  return 'Woke $agentName: [${wakeLabel(first)}] ${wakeHeadline(first)}$more';
}

/// The row's metadata: which wakes, why, from where, and the run;
/// `wakeHeadline` is the first wake's headline as the frame builder writes
/// it ([wakeHeadline]: record pieces neutralised and cut), so a client need
/// not parse it out of the text.
Map<String, Object?> deliveredRowMetadata(
  List<Wake> wakes, {
  required String runId,
}) => {
  'kind': wakeDeliveredRowKind,
  'wakeIds': [for (final w in wakes) w.id],
  'wakeReason': wakes.first.reason.wire,
  'wakeOrigin': wakeLabel(wakes.first),
  'wakeHeadline': wakeHeadline(wakes.first),
  'wakeRunId': runId,
  'wakeRunRole': wakes.first.runRole.wire,
  'wakeSourceAddress': ?wakes.first.detail.sourceAddress,
};

/// The compact row a skipped wake leaves.
String skippedRowText(Wake wake, String kind) =>
    'A wake was not delivered ($kind): [${wakeLabel(wake)}] '
    '${wakeHeadline(wake)}';

/// The skipped row's metadata (a missed slot is a skip of kind
/// `wake_missed`), with its `wakeHeadline` as [deliveredRowMetadata] has it.
Map<String, Object?> skippedRowMetadata(Wake wake, String kind) => {
  'kind': wakeSkippedRowKind,
  'wakeId': wake.id,
  'wakeReason': wake.reason.wire,
  'wakeOrigin': wakeLabel(wake),
  'wakeHeadline': wakeHeadline(wake),
  'wakeSkipKind': kind,
  'wakeRunRole': wake.runRole.wire,
  'wakeSourceAddress': ?wake.detail.sourceAddress,
};
