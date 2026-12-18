import 'package:cc_domain/core/domain/value_objects/script_call_origin.dart';

/// Severity of a confirmation request, used by the UI to colour the modal.
enum ConfirmationSeverity {
  /// Read-only operation that's still worth flagging (e.g. network egress
  /// to a non-allowlisted host).
  info,

  /// Mutates the workspace or sends a message externally.
  warning,

  /// Destructive (force-push, delete branch, `rm -rf`, package install).
  destructive,
}

/// What kind of privileged operation is being confirmed.
enum ConfirmationKind {
  /// A shell command (e.g. `git push`, `npm install`).
  command,

  /// A file write outside the allowed roots.
  fileWrite,

  /// Network egress to a non-allowlisted host.
  networkEgress,

  /// An agent requesting a capability escalation.
  capabilityEscalation,
}

/// How long a remembered decision should persist.
enum RememberScope {
  /// Single use — always re-prompt.
  once,

  /// Current session only (in-memory, never persisted).
  session,

  /// All future invocations in this workspace.
  workspace,

  /// All future invocations for this specific agent.
  agent,
}

/// Request payload surfaced to the user for inline approval of a privileged
/// agent action.
class ConfirmationRequest {
  /// Creates a new [ConfirmationRequest].
  const ConfirmationRequest({
    required this.spaceId,
    required this.title,
    required this.detail,
    this.conversationId,
    this.severity = ConfirmationSeverity.warning,
    this.command,
    this.kind = ConfirmationKind.command,
    this.rememberChoice,
    this.fingerprint,
    this.workspaceId,
    this.actionClasses = const [],
    this.agentId,
    this.constraintJson,
    this.withdrawn,
    this.origin,
    this.runId,
    this.onUnanswered,
    this.actingUserId,
    this.answeredByActingPersonOrAdmin = false,
  });

  /// The member the asking run acts for, when the producer knows one. Null
  /// for a run nobody is accountable for and for asks outside a run.
  final String? actingUserId;

  /// Whether only [actingUserId] or a workspace admin may answer.
  ///
  /// Set by the server for an agent changing Control Center itself (a card
  /// asking about a control-plane effect class): the run acts with one
  /// person's authority, so another member's click must not stand in for
  /// theirs. An admin may answer because the action itself was already
  /// checked against the acting person's own authority. False keeps the
  /// routed audience, as for every other card.
  final bool answeredByActingPersonOrAdmin;

  /// Called by the approver, before it resolves the request to `false`, when
  /// no person answered: the deadline passed, the asker withdrew it, or the
  /// host shut down. A producer that stores a decision stores none for such
  /// a `false` (an hour without an answer is not a "no"). An approver that
  /// never calls it leaves every `false` looking like a person's deny, which
  /// is the stricter reading.
  final void Function()? onUnanswered;

  /// The run whose agent asked, when the producer knows it (`agent_run_logs`
  /// id). A server-started run's unanswered approval expires at the
  /// workspace's expiry; one whose run is unknown keeps the default timeout.
  final String? runId;

  /// The SPACE the request originated from — the container, not one of its
  /// conversations. Every producer supplies a space id and the phone narrows
  /// on one, so naming it after a conversation only invited the two ids to be
  /// mixed up now that they are different values.
  final String spaceId;

  /// The conversation inside [spaceId] whose run is blocked, when the producer
  /// knows it. A space hosts several conversations side by side, and the
  /// inline prompt belongs to the one whose agent asked, not to whichever of
  /// its siblings happens to be open. Null for space-level asks (MCP calls
  /// without a run, operator RPCs), which every conversation of the space
  /// may answer.
  final String? conversationId;

  /// The workspace the action belongs to. Authorizes the remote-approval
  /// surface: `confirmation.respond` requires the responding user to be a
  /// member of this workspace and `confirmation.watchPending` filters each
  /// snapshot to the subscriber's own workspaces. Null only on hosts without
  /// identity wiring (single-user); production always sets it.
  final String? workspaceId;

  /// Short headline ("Push to main", "Install package").
  final String title;

  /// Long-form description of what the agent is about to do.
  final String detail;

  /// Severity tier.
  final ConfirmationSeverity severity;

  /// Verbatim command the agent is about to run, if applicable.
  final String? command;

  /// What kind of operation is being confirmed.
  final ConfirmationKind kind;

  /// When non-null, the UI offers a time-boxed "remember this decision"
  /// answer scoped to this value. Null when the action has nothing narrow to
  /// remember (no branch, command, path, host or tool to name), when policy
  /// could not be consulted, and on cards that confirm one thing on purpose
  /// (a folder's exec grant, a destructive operation a person started).
  final RememberScope? rememberChoice;

  /// Canonical fingerprint of the matched command (exact token sequence).
  /// Used to look up / persist remembered decisions.
  final String? fingerprint;

  /// The effect classes this card asks about, as wire names: the ones policy
  /// asked about, or every declared class when a gate asks on its own.
  ///
  /// Carried so answering with "remember this" can materialize a real policy
  /// rule for exactly those effects.
  final List<String> actionClasses;

  /// The agent whose action this is (scopes an `agent`-scoped remember).
  final String? agentId;

  /// The argument constraint the approved action matched, as stored JSON.
  ///
  /// This is what makes a standing approval NARROW: remembering "yes" to a
  /// push to `feature/x` grants pushes to `feature/*`, not to `main`.
  final String? constraintJson;

  /// Completes when the asker stops waiting for an answer: a hook that timed
  /// out, a run that ended while its approval was still on screen.
  ///
  /// A port that shows the request withdraws it then and resolves the
  /// approval as denied, so no stale prompt is left for someone to answer
  /// about work that is no longer waiting on it. Null means the asker waits
  /// for as long as the port does.
  final Future<void>? withdrawn;

  /// Set when a code mode script's nested call raised this request. The card
  /// says the request came from a script and links to its transcript row.
  /// Null for a call the model made directly.
  final ScriptCallOrigin? origin;
}

/// Wire DTO for a pending agent-action confirmation — the
/// `confirmation.watchPending` snapshot entry + the payload the phone renders.
/// Mirrors the host's `pendingConfirmationToWire` shape.
class ConfirmationRequestDto {
  /// Creates a [ConfirmationRequestDto].
  const ConfirmationRequestDto({
    required this.id,
    required this.spaceId,
    required this.title,
    required this.detail,
    required this.severity,
    this.command,
    required this.createdAt,
    this.conversationId,
    this.workspaceId,
    this.rememberScope,
    this.actionClasses = const [],
    this.origin,
  });

  /// Factory from the wire map.
  factory ConfirmationRequestDto.fromJson(Map<String, dynamic> json) =>
      ConfirmationRequestDto(
        id: json['id'] as String,
        spaceId: json['space_id'] as String? ?? '',
        conversationId: json['conversation_id'] as String?,
        workspaceId: json['workspace_id'] as String?,
        title: json['title'] as String? ?? '',
        detail: json['detail'] as String? ?? '',
        severity: json['severity'] as String? ?? 'warning',
        command: json['command'] as String?,
        createdAt: json['created_at'] as String? ?? '',
        rememberScope: json['remember_scope'] as String?,
        actionClasses: [
          for (final c in (json['action_classes'] as List? ?? const []))
            c.toString(),
        ],
        origin: ScriptCallOrigin.fromJson(json['origin']),
      );

  /// Stable id echoed back in `confirmation.respond`.
  final String id;

  /// The space the request originated from.
  final String spaceId;

  /// The conversation whose run is blocked, or null when the request is not
  /// tied to one (see [ConfirmationRequest.conversationId]).
  final String? conversationId;

  /// The workspace the request belongs to, when the host knew one.
  ///
  /// `confirmation.watchPending` is host-global (the server filters it to
  /// workspaces the subscriber belongs to, but does not narrow further), so a
  /// workspace-scoped surface needs this to tell "an agent in THIS project is
  /// stuck" from "some agent somewhere is". Null on a request the dispatch
  /// stack raised without one — treated as belonging to whatever workspace is
  /// being viewed rather than hidden, because an unattributable blocked agent
  /// still blocks.
  final String? workspaceId;

  /// Short headline ("Push to main").
  final String title;

  /// Long-form description of what the agent is about to do.
  final String detail;

  /// Severity tier name (`info` / `warning` / `destructive`).
  final String severity;

  /// Verbatim command, when applicable.
  final String? command;

  /// ISO-8601 creation timestamp.
  final String createdAt;

  /// The scope a "remember this decision" answer would apply at, or null when
  /// this request is not rememberable (the server decides).
  final String? rememberScope;

  /// The effect classes that prompted, for the remember affordance's label.
  final List<String> actionClasses;

  /// The script the request came from (wire key `origin`, the
  /// [ScriptCallOrigin.toJson] shape), or null for a direct call.
  final ScriptCallOrigin? origin;

  /// Whether the responder may turn this into a standing approval.
  ///
  /// The server decides: it leaves [rememberScope] unset when there is nothing
  /// narrow to remember. Severity does not veto it, since pushes are
  /// destructive and asking again for every push to the same branch is the
  /// friction a time-boxed, branch-scoped approval exists to remove.
  bool get isRememberable => rememberScope != null && actionClasses.isNotEmpty;
}

/// Port used by sandbox hooks to interrupt an in-flight agent and ask the
/// user to approve a destructive operation.
abstract interface class ConfirmationPort {
  /// Surfaces [request] in the UI. Resolves once the user accepts or denies.
  /// Returns true on accept, false on deny / timeout.
  ///
  /// This is also the cancel path: when [ConfirmationRequest.withdrawn]
  /// completes first, the port takes the prompt down and resolves false.
  Future<bool> requestApproval(ConfirmationRequest request);
}
