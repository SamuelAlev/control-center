import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';

/// Base exception for all application errors.
sealed class AppException implements Exception {
  /// Creates an [AppException] with the given [message] and optional [code].
  const AppException(this.message, {this.code});

  /// Human-readable error message.
  final String message;

  /// Optional machine-readable error code.
  final String? code;

  @override
  String toString() =>
      '$runtimeType($message${code != null ? ', code: $code' : ''})';
}

/// Exception thrown when a network request fails.
class NetworkException extends AppException {
  /// Creates a [NetworkException].
  const NetworkException(
    super.message, {
    this.statusCode,
    this.responseBody,
    super.code,
  });

  /// HTTP status code, if applicable.
  final int? statusCode;

  /// Raw response body, if available.
  final String? responseBody;
}

/// Exception thrown when authentication fails or credentials are missing.
class AuthException extends AppException {
  /// Creates an [AuthException].
  const AuthException(super.message, {super.code});
}

/// The acting person has no usable sign-in of their own for [lane], so the
/// action they asked for cannot run as them.
///
/// [lane] is the sign-in lane wire (`github`, `linear`, `google`) or, for a
/// token-only forge, the forge wire (`gitlab`, `bitbucket`). RPC maps it to
/// `unauthorized` with `data: {kind: 'needs_sign_in', lane: <lane>}` so the
/// client can offer that sign-in instead of showing an error.
class NeedsSignInException extends AuthException {
  /// Creates a [NeedsSignInException] for [lane].
  const NeedsSignInException(this.lane, [String? message])
    : super(message ?? 'Sign in to continue.', code: 'needs_sign_in');

  /// The lane (or token-only forge) the person has to sign in to.
  final String lane;
}

/// Only the server owner may do this. RPC maps it to `unauthorized` with
/// `data: {kind: 'server_owner_required'}`, the refusal the dispatcher gives
/// an op that declares `ServerAuthority.serverOwner`, so a client can say "ask
/// this server's operator" instead of reporting a failure. Clients read the
/// wire shape back with `serverOwnerRequiredFromRpc`.
class ServerOwnerRequiredException extends AuthException {
  /// Creates a [ServerOwnerRequiredException].
  const ServerOwnerRequiredException(super.message)
    : super(code: 'server_owner_required');
}

/// The `data.kind` a server answers, with its unauthorized code and a `level`,
/// when the caller lacks the per-repository grant an op needs.
const String repoGrantRequiredKind = 'repo_grant_required';

/// The error `data` of a [RepoGrantRequiredException] refusal: the one wire
/// shape both the dispatcher's grant gates and handler refusals answer.
Map<String, Object?> repoGrantRequiredData(RepoGrantLevel level) => {
  'kind': repoGrantRequiredKind,
  'level': level.wireName,
};

/// The caller holds less than [level] on a repository the op reads or
/// changes. RPC maps it to `unauthorized` with
/// `data: {kind: 'repo_grant_required', level: <RepoGrantLevel.wireName>}`,
/// the refusal the dispatcher's grant gates give, so a client can say "ask
/// for access to this repository" instead of guessing from an uncoded
/// refusal.
class RepoGrantRequiredException extends AuthException {
  /// Creates a [RepoGrantRequiredException] for [level].
  const RepoGrantRequiredException(this.level, super.message)
    : super(code: repoGrantRequiredKind);

  /// The grant the op needs.
  final RepoGrantLevel level;
}

/// A repository's [forge] refused the acting person, or the link no longer
/// names the repository it was made for: their sign-in cannot read it
/// (`forge_cannot_read`), the forge could not confirm that it can
/// (`forge_unconfirmed`), or the owner/name now names another repository
/// (`repo_replaced`). RPC maps it to `unauthorized` with
/// `data: {kind: <code>, forge: <forge wire>}`, so a client names the forge.
class ForgeAccessRefusedException extends AuthException {
  /// Creates a [ForgeAccessRefusedException] on [forge].
  const ForgeAccessRefusedException(
    super.message, {
    required String super.code,
    required this.forge,
  });

  /// The forge the repository lives on.
  final ForgeHost forge;
}

/// Exception thrown when a requested resource is not found.
class NotFoundException extends AppException {
  /// Creates a [NotFoundException].
  const NotFoundException(super.message, {super.code});
}

/// Exception thrown when opening a local directory in an external editor / IDE
/// fails — the editor is unknown, not installed, the path is empty, or the OS
/// launch process errored. The message is surfaced to the user verbatim.
class EditorLaunchException extends AppException {
  /// Creates an [EditorLaunchException].
  const EditorLaunchException(super.message, {super.code});
}

/// Exception thrown when lazily materializing a PR's branch into a local
/// copy-on-write worktree fails (no GitHub remote/token, fetch/checkout error,
/// or the source repo is mid-operation). The message is shown to the user.
class PrWorktreeException extends AppException {
  /// Creates a [PrWorktreeException].
  const PrWorktreeException(super.message, {super.code});
}

/// Exception thrown when a server fails to start or encounters a runtime error.
class ServerException extends AppException {
  /// Creates a [ServerException].
  const ServerException(super.message, {this.cause, super.code});

  /// The underlying error that caused the server failure.
  final Object? cause;
}

/// Exception thrown when concurrent modifications conflict.
class ConcurrencyConflictException extends AppException {
  /// Creates a [ConcurrencyConflictException].
  const ConcurrencyConflictException(super.message, {super.code});
}

/// Thrown when an operation targets an entity that belongs to a different
/// workspace than the one the caller supplied.
///
/// Workspace isolation is enforced by requiring an explicit `workspaceId` on
/// every workspace-scoped operation and rejecting any access where the target
/// entity's workspace does not match. This is surfaced verbatim to agents (the
/// MCP layer wraps thrown exceptions into a tool error), so a cross-workspace
/// access attempt is an explicit, debuggable denial rather than a silent
/// no-op or — worse — a leak. [toString] returns just the message so the agent
/// sees a clean explanation.
class WorkspaceMismatchException extends AppException {
  /// Creates a [WorkspaceMismatchException].
  const WorkspaceMismatchException(super.message, {super.code});

  @override
  String toString() => message;
}

/// Thrown when a request carries an argument that fails semantic validation
/// (an unknown enum value, an out-of-range number, a malformed structure).
/// Maps to the RPC `validation` error code; the message is client-safe.
class ValidationException extends AppException {
  /// Creates a [ValidationException].
  const ValidationException(super.message, {super.code});

  @override
  String toString() => message;
}

/// Thrown when a board-approval decision is not legal from the approval's
/// current state (e.g. approving an already-rejected approval, or resubmitting
/// one that was never sent back for revision). Surfaced verbatim to agents.
class InvalidApprovalTransitionException extends AppException {
  /// Creates an [InvalidApprovalTransitionException].
  const InvalidApprovalTransitionException(super.message, {super.code});

  @override
  String toString() => message;
}

/// Thrown when no run can start because neither the conversation nor its
/// workspace names run settings (a lane, a model and an effort). The composer
/// answers it by opening the model dialog instead of sending.
class RunSettingsMissingException extends AppException {
  /// Creates a [RunSettingsMissingException].
  const RunSettingsMissingException()
    : super(
        'Pick a model for this conversation or set a workspace default model '
        'before sending.',
        code: kind,
      );

  /// The `data.kind` a client localizes.
  static const String kind = 'run_settings_missing';

  @override
  String toString() => message;
}

/// Where the run settings of a [RunSettingsUnavailableException] came from.
enum RunSettingsSource {
  /// The conversation's own settings.
  conversation('conversation'),

  /// The workspace default (the conversation has none of its own).
  workspaceDefault('workspace_default');

  const RunSettingsSource(this.wire);

  /// The `data.source` value on the wire.
  final String wire;
}

/// Thrown when run settings are set ([source]: the conversation's own, or
/// the workspace default it falls back to) but this server cannot run them
/// now: their lane is not installed or not known here, or it no longer
/// offers the model or the effort. Unlike [RunSettingsMissingException],
/// picking the same settings again cannot help.
class RunSettingsUnavailableException extends AppException {
  /// Creates a [RunSettingsUnavailableException].
  RunSettingsUnavailableException({
    required this.adapterId,
    required this.modelId,
    required this.source,
    this.effort,
  }) : super(
         '${switch (source) {
           RunSettingsSource.conversation => "This conversation's model",
           RunSettingsSource.workspaceDefault => 'The workspace default model',
           null => "This run's model",
         }} '
         '($adapterId/$modelId${effort == null ? '' : ' at $effort effort'}) '
         'cannot run on this server now: its lane is not installed here or '
         'no longer offers it. Pick another model'
         '${source == RunSettingsSource.workspaceDefault ? ' for this conversation, or change the workspace default' : ''}.',
         code: kind,
       );

  /// The `data.kind` a client localizes (shared with a refusal of settings
  /// a request sent, which carries no [source]).
  static const String kind = 'run_settings_unavailable';

  /// The lane the settings name.
  final String adapterId;

  /// The model the settings name.
  final String modelId;

  /// The effort the settings name, if any.
  final String? effort;

  /// Where the settings came from; null for settings that are neither the
  /// conversation's own nor the workspace default (a pipeline step's agent,
  /// a goal's checker).
  final RunSettingsSource? source;

  @override
  String toString() => message;
}

/// Thrown when the agent bus refuses a spawn or a message: too deep, too
/// many child conversations, a title taken or invalid, a text too long, a
/// rate limit, a cycle of waiting agents or an unknown recipient. [code] is the refusal kind (`AgentBusRefusal`'s
/// kinds); [message] reaches the calling agent verbatim.
class AgentBusRefusedException extends AppException {
  /// Creates a refusal with a readable [message] and its [kind].
  const AgentBusRefusedException(super.message, {required String kind})
    : super(code: kind);

  @override
  String toString() => message;
}

/// Thrown when "Start with AI" on a ticket is refused. [code] is the refusal
/// kind (`TicketAiStart.alreadyStartedKind`, `closedKind` or `noSpaceKind`; a
/// missing workspace default is a [RunSettingsMissingException] instead);
/// [conversationId] is the conversation the ticket already has, for the
/// already-started kind.
class TicketAiStartRefusedException extends AppException {
  /// Creates a refusal with a readable [message] and its [kind].
  const TicketAiStartRefusedException(
    super.message, {
    required String kind,
    this.conversationId,
  }) : super(code: kind);

  /// The conversation the ticket already has, when it was started before.
  final String? conversationId;

  @override
  String toString() => message;
}

/// Thrown when a space memory's text was saved by someone else since the
/// writer read it: the save named a revision that is no longer the stored
/// one. [currentRevision] is the stored revision; read again and merge.
class SpaceMemoryConflictException extends AppException {
  /// Creates a conflict with the stored [currentRevision].
  const SpaceMemoryConflictException({required this.currentRevision})
    : super(
        'The space memory changed since it was read. Read it again, merge '
        'the change and save with the revision it shows now.',
        code: kind,
      );

  /// The `data.kind` a client localizes.
  static const String kind = 'space_memory_conflict';

  /// The revision the memory is at now.
  final int currentRevision;

  @override
  String toString() => message;
}

/// Thrown when a change of a space memory is over one of its limits. [code]
/// is [tooLongKind] or [attachmentsFullKind].
class SpaceMemoryRefusedException extends AppException {
  /// Creates a refusal with a readable [message] and its [kind].
  const SpaceMemoryRefusedException(super.message, {required String kind})
    : super(code: kind);

  /// The text would be longer than `SpaceMemoryLimits.maxContentChars`.
  static const String tooLongKind = 'space_memory_too_long';

  /// The memory already holds `SpaceMemoryLimits.maxAttachments`
  /// attachments.
  static const String attachmentsFullKind = 'space_memory_attachments_full';

  /// A run that acts for no person (a schedule's, a webhook's) asked to
  /// change a space memory: such a run reads its space's memory but never
  /// changes it.
  static const String requiresPersonKind = 'space_memory_requires_person';

  @override
  String toString() => message;
}

/// Thrown when a delegation hop is refused by the deterministic delegation
/// guards (PRD 22 §3): it would push the chain past the depth cap, form a cycle
/// (A→B→…→A), exceed the delegator's autonomy ceiling, or spend a budget
/// envelope that is already exhausted.
///
/// The [message] carries the guard's named reason and is surfaced verbatim to
/// the agent via the MCP tool boundary, so a refused delegation is an explicit,
/// debuggable denial — never a silent no-op or a laundered privilege. [toString]
/// returns just the message so the agent sees a clean explanation.
class DelegationRefusedException extends AppException {
  /// Creates a [DelegationRefusedException].
  const DelegationRefusedException(super.message, {super.code});

  @override
  String toString() => message;
}

/// Thrown when a goal would become the second active goal of one
/// conversation. One active goal per conversation is enforced by a partial
/// unique index on `agent_goal_runs`; the repository translates its violation
/// into this, so callers refuse with the `goal_already_active` kind instead of
/// reading a storage error.
class GoalAlreadyActiveException extends AppException {
  /// Creates a [GoalAlreadyActiveException] for [conversationId] in
  /// [workspaceId].
  const GoalAlreadyActiveException({
    required this.workspaceId,
    required this.conversationId,
  }) : super(
         'This conversation already has an active goal. Pause, complete or '
         'cancel it first.',
         code: kind,
       );

  /// The refusal kind clients localize.
  static const String kind = 'goal_already_active';

  /// The workspace the goals are in.
  final String workspaceId;

  /// The conversation that already has an active goal.
  final String conversationId;

  @override
  String toString() => message;
}

/// Thrown when `complete_goal` is called by anything but the goal's active
/// segment: another agent, another conversation, or a run that is not the
/// goal's `activeRunId` (or when the conversation has no active goal).
class GoalNotActiveSegmentException extends AppException {
  /// Creates a [GoalNotActiveSegmentException] with an agent-readable
  /// [message].
  const GoalNotActiveSegmentException(super.message) : super(code: kind);

  /// The refusal kind.
  static const String kind = 'goal_not_active_segment';

  @override
  String toString() => message;
}

/// Thrown when the server refuses a goal action and says why in [message]
/// (for the agent or the person) with its [code] as the refusal kind:
/// `complete_goal`'s evidence does not cover every "Done means" item
/// ([evidenceIncompleteKind]), a claim is already being verified
/// ([claimPendingKind]), or `agentGoalRuns.approveCompletion` named a goal
/// that is not waiting for a person's review ([notInReviewKind]).
class GoalRefusedException extends AppException {
  /// Creates a refusal with a readable [message] and its [kind].
  const GoalRefusedException(super.message, {required String kind})
    : super(code: kind);

  /// The evidence leaves a criterion of the contract uncovered.
  static const String evidenceIncompleteKind = 'goal_evidence_incomplete';

  /// The goal already holds a claim the server is verifying.
  static const String claimPendingKind = 'goal_claim_pending';

  /// The goal is not paused for a person's review (`hold: needsReview`).
  static const String notInReviewKind = 'goal_not_in_review';

  @override
  String toString() => message;
}

/// `steering.release` named the cards a provider's usage-limit pause holds
/// (`limit:<runId>`): they go out only through the pause's own resume.
/// [resetsAt] is the provider's reported reset, when a card carries it.
class SteeringHeldByLimitException extends AppException {
  /// Creates the refusal.
  const SteeringHeldByLimitException({this.resetsAt})
    : super(
        'These messages wait for the usage limit to reset; they are sent '
        'when the paused work resumes.',
        code: kind,
      );

  /// The `data.kind` a client localizes.
  static const String kind = 'steering_held_by_limit';

  /// When the provider said its limit resets, or null.
  final DateTime? resetsAt;
}

/// `steering.release` with `held_by: stop` by someone none of whose cards
/// are held there, while other people's are: a release starts a run on the
/// writer's sign-in, so only the writer sends a held card. [othersHeld] is
/// how many of other people's cards stay held.
class SteeringNotYoursException extends AppException {
  /// Creates the refusal.
  const SteeringNotYoursException({required this.othersHeld})
    : super(
        'These held messages were written by someone else; only the person '
        'who wrote a message can send it.',
        code: kind,
      );

  /// The `data.kind` a client localizes.
  static const String kind = 'steering_not_yours';

  /// How many held cards of other people stay held.
  final int othersHeld;
}

/// A move on an improvement proposal its state refuses, or a review that
/// cannot start; [code] is the `data.kind` a client localizes.
class ImprovementRefusedException extends AppException {
  /// Creates a refusal with a readable [message] and its [kind].
  const ImprovementRefusedException(super.message, {required String kind})
    : super(code: kind);

  /// The proposal was already decided (accepted, rejected, expired).
  static const String alreadyDecidedKind = 'improvement_already_decided';

  /// A skill change is accepted only after a campaign reported no
  /// regression.
  static const String campaignRequiredKind = 'improvement_campaign_required';

  /// The text changed after the proposal was applied; rollback refuses.
  static const String changedSinceKind = 'improvement_changed_since';

  /// What the proposal changes is gone or no longer matches.
  static const String targetMissingKind = 'improvement_target_missing';

  /// A campaign is already running or passed for the proposal.
  static const String campaignStateKind = 'improvement_campaign_state';

  /// A review ran in the conversation less than the cooldown ago.
  static const String cooldownKind = 'improvement_review_cooldown';

  /// A review of the conversation is already waiting to run.
  static const String reviewQueuedKind = 'improvement_review_queued';

  /// A workspace-scoped policy or a skill change needs a workspace admin.
  static const String adminRequiredKind = 'improvement_admin_required';

  @override
  String toString() => message;
}

/// A raise of a pipeline run's cost cap (`pipeline_run.raiseCap`) refused.
/// [code] is the `data.kind` clients localize; [currentMicros] is the cap as
/// stored when the refusal was made (`data.max_cost_micros`), so a client
/// that lost a race shows the fresh value.
class PipelineCapRefusedException extends AppException {
  /// Creates a refusal with a readable [message], its [kind] and the stored
  /// cap.
  const PipelineCapRefusedException(
    super.message, {
    required String kind,
    required this.currentMicros,
  }) : super(code: kind);

  /// The cap as stored, or null when there is none.
  final int? currentMicros;

  /// Only the run's requester (a workspace admin when the run has none)
  /// raises its cap.
  static const String notYoursKind = 'pipeline_run_not_yours';

  /// Not an integer above both the current cap and what was spent, above
  /// the ceiling (`kPipelineCapMaxMicros`), a removal, or a raise of a run
  /// with no cap.
  static const String invalidKind = 'pipeline_cap_invalid';

  /// Another raise landed first; [currentMicros] is the cap it set.
  static const String changedKind = 'pipeline_cap_changed';

  @override
  String toString() => message;
}

/// A child-conversation rule refused an action. [code] is the `data.kind`
/// clients localize.
class ChildConversationRefusedException extends AppException {
  /// Creates a refusal with a readable [message] and its [kind].
  const ChildConversationRefusedException(super.message, {required String kind})
    : super(code: kind);

  /// The action needs a child conversation and the target is a root
  /// (`conversation.closeChild` on a root).
  static const String notChildKind = 'conversation_not_child';

  /// A child conversation's mode cannot change: it is always chat.
  static const String childModeKind = 'conversation_child_mode';

  /// A child conversation cannot be the target of a chat bridge, a
  /// schedule, a wake rule, a goal or a ticket start.
  static const String childTargetKind = 'conversation_child_target';

  /// A child conversation is archived, unarchived and deleted only with its
  /// tree, from its root.
  static const String childArchiveKind = 'conversation_child_archive';

  /// A child conversation is not forked: a fork is a root, which would
  /// carry a read-only reviewer's work into a writable conversation.
  static const String childForkKind = 'conversation_child_fork';

  @override
  String toString() => message;
}

/// A run of an archived conversation (a root or a child of an archived
/// tree) was asked for: a person's message, a retry, a plan's approval or
/// any other start. A person unarchives the root first. [code] is
/// [kind], the `data.kind` clients localize (the same word a skipped wake
/// carries, `WakeStateReasons.conversationArchived`).
class ConversationArchivedException extends AppException {
  /// Creates the refusal.
  const ConversationArchivedException()
    : super(
        'This conversation is archived. Unarchive it to start its agent '
        'again.',
        code: kind,
      );

  const ConversationArchivedException._(super.message, {required String code})
    : super(code: code);

  /// The refusal kind.
  static const String kind = 'conversation_archived';

  @override
  String toString() => message;
}

/// The space is archived: nothing starts in it and no conversation is
/// opened in it (a new one, a thread, a fork, a reopened tree, a run of a
/// conversation in it) until a person restores the space. A
/// [ConversationArchivedException] (everything in an archived space is),
/// with its own [kind] for clients to localize.
class SpaceArchivedException extends ConversationArchivedException {
  /// Creates the refusal.
  const SpaceArchivedException()
    : super._(
        'This space is archived. Restore it to start its agents again.',
        code: kind,
      );

  /// The refusal kind.
  static const String kind = 'space_archived';
}

/// Thrown when an agent's `complete_ticket` output does not satisfy the
/// ticket's declared `expectedOutputSchema` (strict contract mode).
///
/// The MCP tool boundary catches this and returns the [violations] verbatim to
/// the still-running agent, which fixes its payload and re-calls — the error
/// path is the retry loop. When [terminal] is true the rejection cap has been
/// hit and the ticket has been failed; the agent should stop retrying.
class OutputContractViolationException extends AppException {
  /// Creates an [OutputContractViolationException].
  const OutputContractViolationException(
    super.message, {
    required this.violations,
    this.terminal = false,
    super.code,
  });

  /// Human-readable JSON-path violation messages from the schema validator.
  final List<String> violations;

  /// Whether the rejection cap was reached and the ticket has been failed.
  final bool terminal;

  @override
  String toString() => message;
}

/// Thrown when the forge refuses to merge a pull request: GitHub answers the
/// merge `PUT` with `405` and a reason (merge conflicts, a required check, a
/// protection rule). Typed so the reason reaches the client instead of dying
/// as a generic network error, and so a conflict can be told apart from the
/// rest — a conflict has a fix (resolve it), the others have a wait.
class PrNotMergeableException extends AppException {
  /// Creates a [PrNotMergeableException]. [message] is the forge's own reason.
  const PrNotMergeableException(
    super.message, {
    this.hasConflicts = false,
    super.code,
  });

  /// Whether the forge refused because the branch conflicts with its base.
  final bool hasConflicts;

  @override
  String toString() => message;
}

/// Thrown when a member cannot be removed yet: documents only they own would
/// be left with nobody able to share, move or delete them. The caller names
/// who takes them over and tries again. Mapped to RPC `validation` with
/// `data.kind = 'documents_need_owner'`.
class DocumentsNeedOwnerException extends ValidationException {
  /// Creates a [DocumentsNeedOwnerException] for [count] documents.
  const DocumentsNeedOwnerException(this.count)
    : super(
        'This member is the only owner of $count document(s). Choose who '
        'takes them over.',
        code: kind,
      );

  /// How many documents need a new owner.
  final int count;

  /// The `data.kind` clients localize.
  static const String kind = 'documents_need_owner';
}

/// Thrown when the caller holds read access to a document (or parent) but lacks
/// the higher permission (`edit`, `share`, `delete`) required for the requested
/// mutation. Mapped to RPC `unauthorized` with `data.kind = 'document_permission_denied'`.
class DocumentPermissionDeniedException extends AuthException {
  /// Creates a [DocumentPermissionDeniedException].
  const DocumentPermissionDeniedException(super.message) : super(code: kind);

  /// The `data.kind` clients localize.
  static const String kind = 'document_permission_denied';

  @override
  String toString() => message;
}
