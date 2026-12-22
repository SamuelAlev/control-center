import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart'
    show McpServerGrant, McpToolView;

/// Trusted identity scope for an MCP `tools/call`, derived from the transport
/// (dispatch-written `X-CC-*` headers on the loopback HTTP server), never from
/// model-supplied arguments.
///
/// Mirrors the built-in harness's `McpToolBridge` scoping semantics so the two
/// transports enforce the same invariant: `workspace_id` is the isolation
/// boundary and is FORCED to the scope's value when the tool schema declares
/// it; other identity fields are filled when omitted unless the tool requires
/// or forces them as identifiers of the current run.
class McpCallScope {
  /// Creates a call scope. Empty strings are treated as absent.
  const McpCallScope({
    this.workspaceId,
    this.conversationId,
    this.runRole,
    this.spaceId,
    this.attested = false,
    this.personalMcpUserId,
    this.mcpServers = McpServerGrant.none,
    this.runId,
    this.runLogId,
    this.readOnly = false,
    this.actingUserId,
  }) : assert(
         actingUserId == null || attested,
         'only a run grant names the person a run acts for',
       ),
       assert(
         personalMcpUserId == null || attested,
         'only a run grant can hand out a member\'s own MCP servers',
       ),
       assert(
         identical(mcpServers, McpServerGrant.none) || attested,
         'only a run grant can hand out configured MCP servers',
       ),
       assert(!readOnly || attested, 'only a run grant names a read-only run');

  /// Header carrying a run's own secret to the MCP transport.
  static const String runGrantHeader = 'X-CC-Agent-Run';

  /// Whether these values came from the run's grant rather than from headers
  /// the caller wrote.
  ///
  /// The `X-CC-*` identity headers live in a `.mcp.json` the agent can read
  /// and the bearer token is server-wide, so a sandboxed process can send any
  /// values it likes. A per-run secret can only name its own run.
  final bool attested;

  /// The member whose own MCP servers the run this scope proves may use: the
  /// person who started it, decided once per run. Null for none. Only an
  /// [attested] scope can name one.
  final String? personalMcpUserId;

  /// The configured MCP servers the run this scope proves may call, decided
  /// once per run from their grants. Only an [attested] scope names any.
  final McpServerGrant mcpServers;

  /// The run this scope proves (its dispatch id), or null for a caller that
  /// is not an attested run. Only the agent run gateway sets it, from the
  /// run's grant.
  final String? runId;

  /// Whether the run this scope proves is read-only: every call is admitted
  /// only when `ReadOnlyRunProfile.admits` it, and `tools/list` shows only
  /// those tools. Only an [attested] scope sets it, from the run's grant.
  final bool readOnly;

  /// The member the run this scope proves acts for, or null: a run nobody
  /// is accountable for (automation, a triggered pipeline), and every caller
  /// that is not an attested run. Only an [attested] scope names one, from
  /// the run's own grant, so the model never chooses it.
  ///
  /// No role rides along: a role read when the run started is stale the
  /// moment the person is demoted, so whoever needs one reads membership at
  /// the call.
  final String? actingUserId;

  /// The run's `agent_run_logs` row, when it has one. What audit rows that
  /// cascade with the run (code executions) are keyed by; a run without a
  /// run-log row writes none.
  final String? runLogId;

  /// The external MCP layers this caller may see: an attested run gets its
  /// own workspace's servers, and [personalMcpUserId]'s own, each only as
  /// far as [mcpServers] admits; any other caller (the owner's token, a
  /// paired device) gets none.
  McpToolView get toolView => attested
      ? McpToolView(
          workspaceId: workspaceId,
          personalUserId: personalMcpUserId,
          servers: mcpServers,
        )
      : McpToolView.shared;

  /// The workspace the calling agent runs in. When set, tools that declare a
  /// `workspace_id` argument have it overridden to this value.
  final String? workspaceId;

  /// The conversation (message stream) the agent's run belongs to, injected
  /// into an empty `conversation_id` argument.
  final String? conversationId;

  /// What the calling run does in [conversationId]: its agent's work, or a
  /// check. The agent is the conversation; a tool that acts as it reads
  /// [conversationId] and this from the scope, never from a model argument.
  final RunRole? runRole;

  /// The space that conversation lives in, injected into an empty `space_id`
  /// argument.
  ///
  /// Carried separately from [conversationId] on purpose: a conversation owns
  /// its own uuid, so filling `space_id` from the conversation id — as this
  /// did while the two were aliased — names no space. Guardrail resolution
  /// keys on the space, so that made every `ActionScopeType.space` rule
  /// unmatchable for MCP tool calls.
  final String? spaceId;

  /// Whether any component is present.
  bool get isEmpty =>
      (workspaceId == null || workspaceId!.isEmpty) &&
      (conversationId == null || conversationId!.isEmpty) &&
      runRole == null &&
      (spaceId == null || spaceId!.isEmpty);

  /// The scope key ([firstMissing]) of the calling run's [runRole].
  static const String runRoleKey = 'run_role';

  /// The first required identity field absent from this trusted context.
  ///
  /// Keys are `workspace_id`, `conversation_id`, `space_id` and [runRoleKey];
  /// a tool that acts as the calling agent requires both `conversation_id`
  /// and [runRoleKey].
  String? firstMissing(Iterable<String> keys) {
    for (final key in keys) {
      final value = switch (key) {
        'workspace_id' => workspaceId,
        runRoleKey => runRole?.wire,
        'conversation_id' => conversationId,
        'space_id' => spaceId,
        _ => null,
      };
      if (value == null || value.isEmpty) {
        return key;
      }
    }
    return null;
  }

  /// Applies this scope to [args] for a tool whose input schema is [schema].
  ///
  /// Returns a new map; [args] is not mutated. Only argument names the schema
  /// declares under `properties` are touched. Keys in [force] are overwritten
  /// with the scope's value, or removed when it has no trusted value. Tools
  /// opt in per argument when the argument names this run rather than a target.
  /// [callerIdentityKeys] are always forced.
  Map<String, dynamic> apply(
    Map<String, dynamic> args,
    Map<String, dynamic> schema, {
    Set<String> force = const {},
  }) {
    final props = schema['properties'];
    if (props is! Map<String, dynamic> || isEmpty) {
      return args;
    }
    final scoped = Map<String, dynamic>.from(args);
    final ws = workspaceId;
    // workspace_id is the isolation boundary: FORCE it, overriding any value
    // the model supplied. A dispatched agent must never be able to name a
    // different workspace than the one it runs in.
    if (ws != null && ws.isNotEmpty && props.containsKey('workspace_id')) {
      scoped['workspace_id'] = ws;
    }
    void fillIfEmpty(String key, String? value) {
      if (!props.containsKey(key)) {
        return;
      }
      if (value == null || value.isEmpty) {
        if (force.contains(key)) {
          scoped.remove(key);
        }
        return;
      }
      final existing = scoped[key];
      // Forced keys name this run, not a model-selected target.
      if (force.contains(key) || existing == null || existing == '') {
        scoped[key] = value;
      }
    }

    fillIfEmpty('conversation_id', conversationId);
    fillIfEmpty('space_id', spaceId);
    // The calling run's own conversation, for a tool that bounds what it
    // reads by whom the run acts for. Only an attested scope names it:
    // header-only values are whatever the caller chose to write.
    if (props.containsKey(callerConversationKey)) {
      final caller = conversationId;
      if (attested && caller != null && caller.isNotEmpty) {
        scoped[callerConversationKey] = caller;
      } else {
        scoped.remove(callerConversationKey);
      }
    }
    // Caller identities name the CALLER on every tool that declares them,
    // never a model-chosen value: they drive sender attribution and the
    // per-pair rate limit. With no trusted caller the model's value is
    // dropped, so the tool refuses for a missing argument instead of acting
    // as whoever the model named.
    for (final key in callerIdentityKeys) {
      if (!props.containsKey(key)) {
        continue;
      }
      final caller = conversationId;
      if (caller == null || caller.isEmpty) {
        scoped.remove(key);
      } else {
        scoped[key] = caller;
      }
    }
    return scoped;
  }

  /// The argument that always names the calling run's conversation: FORCED
  /// to [conversationId] by [apply] when the scope is [attested], removed
  /// otherwise. Unlike `conversation_id` (a target most tools let the model
  /// choose), the model can never set it.
  static const String callerConversationKey = 'caller_conversation_id';

  /// Arguments that always name the calling agent and are therefore FORCED to
  /// its principal id, [conversationId], by [apply], whatever the tool's
  /// `forcedScopeKeys` say.
  ///
  /// A tool that names its caller under one of these keys gets the forcing,
  /// and the hiding from the model-facing schema wherever the run can supply
  /// the agent, by declaring the key; nothing else to opt into. Every tool
  /// declaring one of these keys means "the agent calling": the sender of a
  /// message (`send_message`, `add_review_node`), the requester, the reviewer
  /// recording a verdict.
  static const Set<String> callerIdentityKeys = {
    'sender_id',
    'requester_id',
    'reviewer_id',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is McpCallScope &&
          workspaceId == other.workspaceId &&
          conversationId == other.conversationId &&
          runRole == other.runRole &&
          spaceId == other.spaceId &&
          attested == other.attested &&
          personalMcpUserId == other.personalMcpUserId &&
          mcpServers == other.mcpServers &&
          runId == other.runId &&
          runLogId == other.runLogId &&
          readOnly == other.readOnly &&
          actingUserId == other.actingUserId;

  @override
  int get hashCode => Object.hash(
    workspaceId,
    conversationId,
    runRole,
    spaceId,
    attested,
    personalMcpUserId,
    mcpServers,
    runId,
    runLogId,
    readOnly,
    actingUserId,
  );
}
