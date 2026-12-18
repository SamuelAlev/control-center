import 'package:cc_domain/features/mcp/domain/value_objects/capability_tier.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_harness/tools.dart';

/// Tool def.
class ToolDef {
  /// Creates a new [ToolDef].
  const ToolDef({
    required this.name,
    required this.description,
    required this.inputSchema,
    this.meta,
  });

  /// Unique tool identifier.
  final String name;

  /// Human-readable description of what the tool does.
  final String description;

  /// JSON Schema describing the tool's expected input parameters.
  final Map<String, dynamic> inputSchema;

  /// What the listing tells a client about this entry beyond the tool
  /// itself (MCP's `_meta`), or null for nothing. Set only by the server's
  /// own listing, never taken from an external server's definition.
  final Map<String, Object>? meta;

  /// To json. `_meta` is written only when [meta] has an entry, so an entry
  /// without one keeps its bytes.
  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'inputSchema': inputSchema,
    if (meta case final meta? when meta.isNotEmpty) '_meta': meta,
  };
}

/// Call result content.
class CallResultContent {
  /// Creates a new [CallResultContent].
  const CallResultContent({
    required this.type,
    required this.text,
    this.data,
    this.mimeType,
  });

  /// Creates an image content piece carrying base64 [data] of [mimeType]
  /// (MCP's `{type: 'image', data, mimeType}` shape).
  ///
  /// [text] stays empty: a text-only consumer joins the text pieces and must
  /// not end up with a megabyte of base64 spliced into the transcript.
  factory CallResultContent.image({
    required String data,
    required String mimeType,
  }) => CallResultContent(
    type: 'image',
    text: '',
    data: data,
    mimeType: mimeType,
  );

  /// MIME-like content type (e.g. 'text', 'image').
  final String type;

  /// Raw content payload. Empty for image pieces.
  final String text;

  /// Base64 payload for an image piece; null for text.
  final String? data;

  /// MIME type for an image piece (e.g. `image/png`); null for text.
  final String? mimeType;

  /// Whether this piece carries a usable image payload.
  bool get isImage => type == 'image' && (data?.isNotEmpty ?? false);

  /// To json.
  Map<String, dynamic> toJson() => {
    'type': type,
    'text': text,
    if (data != null) 'data': data,
    if (mimeType != null) 'mimeType': mimeType,
  };
}

/// Call result.
class CallResult {
  /// Creates a successful result containing the given [text], and the same
  /// result as a [structured] value when the tool has one.
  factory CallResult.success(String text, {Object? structured}) => CallResult(
    content: [CallResultContent(type: 'text', text: text)],
    structured: structured,
  );

  /// Creates a successful result pairing [text] with one or more images
  /// (base64 `data` keyed by its MIME type, in order).
  factory CallResult.withImages(
    String text,
    List<({String data, String mimeType})> images,
  ) => CallResult(
    content: [
      CallResultContent(type: 'text', text: text),
      for (final image in images)
        CallResultContent.image(data: image.data, mimeType: image.mimeType),
    ],
  );

  /// Creates an error result containing the given error [text].
  factory CallResult.error(String text) => CallResult(
    content: [CallResultContent(type: 'text', text: text)],
    isError: true,
  );

  /// Creates a new [CallResult].
  const CallResult({
    required this.content,
    this.isError = false,
    this.structured,
  });

  /// Ordered list of content pieces returned by the tool.
  final List<CallResultContent> content;

  /// Whether this result represents an error.
  final bool isError;

  /// The result as a JSON value (MCP's `structuredContent`), when the tool
  /// produces one alongside its text: an external server's structured
  /// content, or `ask_user`'s `{selected, text, skipped}`.
  ///
  /// What a code mode script's call resolves to, and what the harness bridge
  /// hands on as its structured result. It is not part of [toJson]: the
  /// `tools/call` reply an MCP client reads stays the text it always was, and
  /// the text already carries the same content.
  final Object? structured;

  /// To json.
  Map<String, dynamic> toJson() => {
    'content': content.map((c) => c.toJson()).toList(),
    'isError': isError,
  };
}

/// Mcp tool.
abstract class McpTool {
  /// The ONE phrasing for a missing/invalid required argument.
  ///
  /// Agents pattern-match error text to self-correct, so four spellings of one
  /// failure is four things a model has to have learned. This surface had
  /// exactly that for `workspace_id` alone: `Missing or invalid argument:
  /// workspace_id` (83), `Missing workspace_id` (15), the same with
  /// ` (expected string)` appended (11), and one with a trailing period (3).
  /// Compose new messages from [missingArgument] so the next tool cannot
  /// invent a fifth.
  static String missingArgument(String name) =>
      'Missing or invalid argument: $name';

  /// Reads a required string argument, or the canonical error for it.
  ///
  /// Returns `(value, null)` on success and `(null, error)` otherwise, so a
  /// call site reads:
  ///
  /// ```dart
  /// final (workspaceId, err) = McpTool.requireString(args, 'workspace_id');
  /// if (err != null) return err;
  /// ```
  ///
  /// An empty string counts as missing: every one of these arguments is an id
  /// or a name, and `''` is never a valid one — accepting it only moves the
  /// failure somewhere less legible.
  static (String?, CallResult?) requireString(
    Map<String, dynamic> args,
    String name,
  ) {
    final value = args[name];
    if (value is! String || value.isEmpty) {
      return (null, CallResult.error(missingArgument(name)));
    }
    return (value, null);
  }

  /// Reads a caller-supplied `limit`, clamped to `1..max`.
  ///
  /// Every list tool read `arguments['limit']` verbatim, so a model (or
  /// anything speaking MCP) could ask for a million rows and get them —
  /// through the context window on one side and the phone's WebSocket on the
  /// other. Clamping rather than rejecting is deliberate: an over-large limit
  /// is an optimistic guess, not an attack, and the honest answer to it is the
  /// first [max] rows.
  ///
  /// A non-numeric or absent value falls back to [fallback]; zero and
  /// negatives clamp up to 1, because "give me nothing" is never what a caller
  /// means and an empty result reads as "there is nothing there".
  static int clampLimit(
    Map<String, dynamic> args,
    int fallback, {
    int max = 500,
  }) {
    final raw = args['limit'];
    final value = raw is num ? raw.toInt() : fallback;
    if (value < 1) {
      return 1;
    }
    return value > max ? max : value;
  }

  /// Name.
  String get name;

  /// Description.
  String get description;

  /// Input schema.
  Map<String, dynamic> get inputSchema;

  /// Whether this tool mutates user-visible or external state and should
  /// route through `ConfirmationPort.requestApproval` before running.
  ///
  /// Defaults to `false`. Override `true` on tools that publish, mutate
  /// org-wide state (agent hire/fire), or change external systems (tickets,
  /// GitHub PR state).
  bool get requiresApproval => false;

  /// Builds the confirmation payload surfaced to the user when
  /// [requiresApproval] is true. Return `null` to skip the confirmation
  /// for these specific [arguments] (e.g. internal-only spaces). The
  /// dispatcher provides a fallback when this returns `null` despite
  /// [requiresApproval] being `true`.
  ApprovalPayload? buildConfirmationRequest(Map<String, dynamic> arguments) =>
      null;

  /// What the approval card says when policy asks about this call, written
  /// by the server from what [arguments] name (a space's own name, what a
  /// delete takes with it, a pipeline's changed steps), or null for the
  /// generic copy of the call's effect classes.
  ///
  /// [scope] is the calling run's, so a lookup is made as the person the run
  /// acts for; a target they may not see is described by nothing more than
  /// the arguments already say. Never the model's own wording: a person
  /// approves what the server says will happen. Asked on both lanes, only
  /// when a card is about to go up.
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async => null;

  /// The capability tier of this tool for the given [arguments].
  ///
  /// This is the per-args approval primitive (PRD 01 phase 1.5): the same tool
  /// can resolve to a different [CapabilityTier] depending on its arguments
  /// (e.g. a `gh` wrapper is `read` for `gh pr view` but `exec` for
  /// `gh pr merge`). The approval gate auto-approves any tier at or below the
  /// active `ApprovalMode` ceiling and prompts above it.
  ///
  /// The default preserves CC's historical behaviour: a tool that opts into
  /// [requiresApproval] is `write` (prompts under the default `always-ask`
  /// mode); everything else is `read` (never prompts). Tools with argument-
  /// dependent risk override this.
  ToolApproval toolApproval(Map<String, dynamic> arguments) =>
      requiresApproval ? ToolApproval.write : ToolApproval.read;

  /// Scope arguments this tool takes from the transport even when the model
  /// supplied a value.
  ///
  /// Empty by default: `agent_id`, `space_id` and `conversation_id` are filled
  /// only when the caller omitted them, because most tools use those names for
  /// a TARGET. A tool whose argument means "the run I am in" lists it here so
  /// the model cannot redirect the call.
  Set<String> get forcedScopeKeys => const {};

  /// Identity fields that must exist in the trusted run context before this
  /// tool can execute. Model-supplied arguments cannot fill missing context.
  Set<String> get requiredScopeKeys => const {};

  /// Whether an HTTP caller must prove which run it is.
  ///
  /// True for tools that reach the host. They refuse a call whose identity
  /// rests only on `X-CC-*` headers; see `McpCallScope.attested`.
  bool get requiresRunGrant => false;

  /// The unified-guardrail effect classes this tool can produce (PRD 24 §1).
  /// Every MCP tool DECLARES its worst-case classes; a ratchet test holds the
  /// line. Default is empty (a pure read/query tool); mutating tools (PR
  /// create/publish, ticket sync writes, skill install, file writes) override.
  Set<ActionClass> get actionClasses => const {};

  /// The JSON Schema of [CallResult.structured], when the tool returns one.
  /// Shown to code mode scripts (`describeTool`) and handed to the harness;
  /// not advertised in `tools/list`, whose entries are unchanged.
  Map<String, dynamic>? get outputSchema => null;

  /// What a script receives from a completed call, in one or two sentences a
  /// script author can code against (see `HarnessTool.resultNote`), or null
  /// when the tool states none. Shown in `repl`'s description for a direct
  /// tool and returned by `describeTool`; required for every direct tool a
  /// script may call by `result_note_pin_test.dart`.
  String? get resultNote => null;

  /// The external MCP server this tool is bridged from, or null for a
  /// Control Center tool. A code mode script finds the tool under this
  /// namespace.
  String? get serverName => null;

  /// Whether a call blocks on a person for most of its life (a question
  /// form). A code mode script's deadline is held while such a call runs, as
  /// it is while an approval card waits, because the time is the person's,
  /// not the script's.
  bool get waitsOnPerson => false;

  /// Whether a code mode script may call this tool, on either surface.
  ///
  /// True for nearly every tool: a script's call passes the gate a direct
  /// call passes. False for a tool whose safety rests on the model reading
  /// its result before it moves on, or that multiplies the run: one that
  /// starts or messages another agent run, creates or decides an approval,
  /// proposes or changes policy, installs or updates skills, creates a
  /// runtime profile or leaves plan mode, and the script tool and catalogue
  /// searches themselves. A script fanning out such calls in a loop is a
  /// different thing from the model making one and reading the answer, so
  /// the model calls them directly.
  bool get scriptCallable => true;

  /// Why a code mode script may not make this call with [arguments], or null
  /// when it may.
  ///
  /// For a tool a script may call ([scriptCallable]) that takes an argument
  /// a script may not use: one that assigns work to another agent run,
  /// starts or messages one (`create_ticket`'s `assignee`). Both surfaces ask
  /// it for a script's call before the approval step, so a refused call
  /// raises no card; the refusal is what the script reads, and it says to
  /// make the call directly instead. Never asked for a direct call.
  String? scriptArgumentRefusal(Map<String, dynamic> arguments) => null;

  /// What this call runs that the caller handed it, or null when it runs
  /// nothing of the caller's: an argv, as its JSON list, or a command.
  ///
  /// The guard audits the call as `<name>: <content>` and digests the
  /// content, and refuses a code mode script's call whose summary is over
  /// the 16 KiB the audit stores whole, before policy or a card. A
  /// script-callable tool that spawns a process or runs on the host states
  /// it, or states that it runs nothing it is handed, in
  /// `script_executed_content_pin_test.dart`.
  String? executedContent(Map<String, dynamic> arguments) => null;

  /// Whether this tool changes state. Remote human sessions use this metadata
  /// for their workspace write-permission gate, independent of whether an
  /// agent would be asked for confirmation or which guardrail class applies.
  /// Tools with writes outside those two policies override this explicitly.
  bool get isMutating => requiresApproval || actionClasses.isNotEmpty;

  /// Definition.
  ToolDef get definition =>
      ToolDef(name: name, description: description, inputSchema: inputSchema);

  /// Call.
  ///
  /// [abandoned] completes when the caller stops waiting for the result: it
  /// cancelled the request or dropped the connection. Null when the transport
  /// cannot tell.
  Future<CallResult> call(
    Map<String, dynamic> arguments, {
    Future<void>? abandoned,
  }) async {
    try {
      return abandoned == null
          ? await run(arguments)
          : await runUntilAbandoned(arguments, abandoned);
    } catch (e) {
      return CallResult.error('$e');
    }
  }

  /// A call the in-process harness makes for one of its runs, with the run's
  /// own [scope] (attested: built from the run's context, never written by
  /// the caller). Most tools need nothing beyond the arguments the scope was
  /// forced into, so this is [call]. A tool that must know which run is
  /// calling (`complete_goal`) overrides it to read [scope].
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) => call(arguments, abandoned: abandoned);

  /// Run.
  Future<CallResult> run(Map<String, dynamic> arguments);

  /// Runs knowing when the caller stops waiting.
  ///
  /// Most tools finish long before any client gives up and ignore the signal.
  /// A tool that blocks on a human (`ask_user`) overrides this so the state
  /// it opened for the caller closes when nobody is left to read the result.
  Future<CallResult> runUntilAbandoned(
    Map<String, dynamic> arguments,
    Future<void> abandoned,
  ) => run(arguments);
}

/// Lightweight, transport-agnostic confirmation payload returned by
/// [McpTool.buildConfirmationRequest]. The dispatcher wraps it in a
/// `ConfirmationRequest` once it knows the conversation id.
class ApprovalPayload {
  /// Creates an [ApprovalPayload].
  const ApprovalPayload({
    required this.title,
    required this.detail,
    this.isDestructive = false,
  });

  /// Short headline shown in the prompt.
  final String title;

  /// Longer explanation of what the agent is about to do.
  final String detail;

  /// When true, the UI styles the prompt as destructive.
  final bool isDestructive;
}
