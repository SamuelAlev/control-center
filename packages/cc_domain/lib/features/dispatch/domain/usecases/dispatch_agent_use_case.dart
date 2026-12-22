import 'package:cc_domain/core/domain/ports/mode_resolver.dart';
import 'package:cc_domain/core/domain/value_objects/app_locale.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/code_mode/domain/ports/code_execution_port.dart';
import 'package:cc_domain/features/dispatch/domain/ports/goal_turn_text_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/mode_prompts.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_agent_prompt_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_conversation_context_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_memory_context_use_case.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';

/// The most history, in characters, a dispatch inlines into the prompt.
/// Older history is fetched on demand, so dispatch stays small and prompt
/// prefixes stay stable.
const int maxConversationContextChars = 50000;

/// The fully-resolved result of preparing an agent dispatch, containing
/// the effective prompt, the actor, its resolved adapter and the mode.
class PreparedDispatch {
  /// Creates a [PreparedDispatch] with the given resolved values.
  const PreparedDispatch({
    required this.effectivePrompt,
    required this.promptParts,
    required this.actor,
    required this.adapter,
    required this.mode,
    this.rawUserText = '',
  });

  /// The fully-built prompt text, including all layers.
  ///
  /// Identical to `promptParts.fullPrompt`; kept as its own field because
  /// every existing dispatch callsite reads it.
  final String effectivePrompt;

  /// The same prompt split into its standing brief and per-turn delta.
  ///
  /// A native-resumed turn sends `promptParts.resumePrompt` — the new message
  /// plus the new per-turn context only — instead of [effectivePrompt], so the
  /// standing instructions and the conversation the session already holds are
  /// never replayed.
  final AgentPromptParts promptParts;

  /// The user's message verbatim, before any context layering.
  ///
  /// [effectivePrompt] is wrapped as `<context>…</context>\n\n<text>`, which
  /// means a leading-slash test against it always fails, so `/plan`, `/goal`,
  /// `/loop` and `/skill:<name>` parsing reads this field instead.
  final String rawUserText;

  /// Who runs: the conversation, the run role and the run settings.
  final RunActor actor;

  /// The lane `actor.settings.adapterId` names. Its `transport` says what a
  /// read-only run can be held to (`ReadOnlyRunProfile.enforcedOn`).
  final Adapter adapter;

  /// The conversation mode (chat, pr_review, etc.).
  final Mode mode;

  /// The conversation the run belongs to.
  String get conversationId => actor.conversationId;

  /// The CLI name of [adapter].
  String get cliName => adapter.cliName;
}

/// Orchestrates the agent dispatch flow for one [RunActor]: resolves its
/// lane, builds the prompt with all layers, determines the mode and returns
/// a [PreparedDispatch] ready for the dispatch port.
class DispatchAgentUseCase {
  /// Creates a [DispatchAgentUseCase].
  DispatchAgentUseCase({
    required this._conversations,
    required this._goalTurnText,
    required this._codeExecutions,
    this._memoryContextUseCase,
    this._conversationContextUseCase,
    this._modeResolver,
    this._locale,
  });

  /// The conversations, for the prompt's child-conversation section; null
  /// where none run (a client, a test).
  final ConversationRepository? _conversations;

  /// The goal text of a wake-started run (a segment's goal block, a
  /// reviewer's prompt); null where no goals run (a client, a test).
  final GoalTurnTextPort? _goalTurnText;

  /// The server's script runs, whose availability says whether this run
  /// gets `repl` (on every transport: Claude Code and ACP runs reach it
  /// through the MCP endpoint), and so how its prompt names a tool; null
  /// where no scripts run (a client, a test).
  final CodeExecutionPort? _codeExecutions;
  final BuildMemoryContextUseCase? _memoryContextUseCase;
  final BuildConversationContextUseCase? _conversationContextUseCase;
  final ModeResolver? _modeResolver;
  final AppLocale? _locale;
  final _buildPrompt = const BuildAgentPromptUseCase();

  void _log(String message) =>
      CcDomainLog.info('DispatchAgentUseCase: $message');

  /// The lane [actor]'s settings name. Throws
  /// [RunSettingsUnavailableException] (`run_settings_unavailable`, no
  /// source: who resolved the actor says where its settings came from) when
  /// no lane of this server has that id, or when the model or effort is not
  /// a value a run takes ([RunSettings.isRunnable]): the run never moves to
  /// another lane.
  static Adapter adapterFor(RunActor actor) {
    final settings = actor.settings;
    final adapter = predefinedAdapters
        .where((a) => a.id == settings.adapterId)
        .firstOrNull;
    if (adapter == null || !settings.isRunnable) {
      throw RunSettingsUnavailableException(
        adapterId: settings.adapterId,
        modelId: settings.modelId,
        effort: settings.effort,
        source: null,
      );
    }
    return adapter;
  }

  /// Executes the full dispatch preparation for [actor], returning a
  /// [PreparedDispatch].
  ///
  /// The actor's workspace and conversation scope every read, so an id from
  /// another workspace resolves to nothing instead of being read.
  /// [freshHistory] leaves the conversation's history out of the prompt (a
  /// run that starts fresh). [spaceMemory] is the rendered memory of the
  /// run's space, as the person the run acts for may see it. [skills] is the
  /// skills index of the actor's selection. Throws
  /// [RunSettingsUnavailableException] for a lane this server does not have
  /// ([adapterFor]).
  Future<PreparedDispatch> execute({
    required RunActor actor,
    required String prompt,
    required bool freshHistory,
    required WakeContext wakeContext,
    String? spaceId,
    required String? spaceMemory,
    List<PromptSkill> skills = const [],
  }) async {
    final adapter = adapterFor(actor);
    // Each read keeps its own try/catch, so one failing (memory store down,
    // tree lookup error) yields an empty layer and logs, and never aborts
    // the others: the prompt still assembles. They run concurrently.
    // Read once, so the goal text and the turn's texts agree.
    final hasRepl = _codeExecutions?.availability.isAvailable ?? false;
    final results = await Future.wait<Object?>([
      _resolveMode(actor),
      _loadMemoryContext(actor, prompt),
      // A fresh run starts with no history from before it: no conversation
      // window. Memory, the checklist and the repository stay.
      if (freshHistory)
        Future<ConversationContextParts?>.value()
      else
        _loadConversationContext(actor, spaceId, prompt),
      _loadTree(actor),
      _loadGoalText(actor: actor, wakeContext: wakeContext, hasRepl: hasRepl),
    ]);

    final mode = results[0]! as Mode;
    final memoryContext = results[1] as String?;
    final conversationParts = results[2] as ConversationContextParts?;
    final tree = results[3]! as _TreeView;
    final goalText = results[4] as GoalTurnText?;

    final modeContext = mode == Mode.plan
        ? ModePromptContext(planGoal: prompt)
        : null;

    // One assembly produces the flattened prompt AND its standing/per-turn
    // split. Order is fixed by the builder, never by which concurrent read
    // finished first.
    final promptParts = _buildPrompt.buildParts(
      prompt: prompt,
      actor: actor,
      hasRepl: hasRepl,
      skills: skills,
      conversation: tree.conversation,
      children: tree.children,
      spaceMemory: spaceMemory,
      memoryContext: memoryContext,
      conversationContext: conversationParts?.text,
      conversationEntries: conversationParts?.entries,
      mode: mode,
      modeContext: modeContext,
      wakeContext: wakeContext,
      goalText: goalText,
      locale: _locale,
      transport: adapter.transport,
    );

    return PreparedDispatch(
      effectivePrompt: promptParts.fullPrompt,
      promptParts: promptParts,
      actor: actor,
      adapter: adapter,
      mode: mode,
      rawUserText: prompt,
    );
  }

  /// Resolves the conversation's mode, defaulting to [Mode.chat] when there
  /// is no resolver wired.
  Future<Mode> _resolveMode(RunActor actor) async {
    final resolver = _modeResolver;
    if (resolver == null) {
      return Mode.chat;
    }
    return resolver.resolveForConversation(
      actor.workspaceId,
      actor.conversationId,
    );
  }

  /// Loads the memory context: the workspace's policies and facts and the
  /// conversation's notes. Best-effort: a failure logs and yields null
  /// rather than aborting the dispatch.
  Future<String?> _loadMemoryContext(RunActor actor, String prompt) async {
    final useCase = _memoryContextUseCase;
    if (useCase == null) {
      _log('Memory context: skipped (use case not wired)');
      return null;
    }
    try {
      final memoryContext = await useCase.execute(
        workspaceId: actor.workspaceId,
        conversationId: actor.conversationId,
        taskDescription: prompt,
      );
      _log(
        'Memory context: ${memoryContext.length} chars for '
        'conversation=${actor.conversationId} role=${actor.role.wire}',
      );
      return memoryContext;
    } catch (e, st) {
      _log('Memory context: build failed — $e\n$st');
      return null;
    }
  }

  /// Loads the conversation-history block of the actor's conversation alone,
  /// scoped to its workspace and [spaceId]. Best-effort: a failure logs and
  /// yields null.
  Future<ConversationContextParts?> _loadConversationContext(
    RunActor actor,
    String? spaceId,
    String prompt,
  ) async {
    final useCase = _conversationContextUseCase;
    if (useCase == null || spaceId == null) {
      _log('Conversation context: skipped');
      return null;
    }
    try {
      // Older history is retrieved on demand via the get_messages MCP tool,
      // and the use case still surfaces semantically-relevant older
      // messages. The context inspection sizes the same block.
      final context = await useCase.executeStructured(
        workspaceId: actor.workspaceId,
        spaceId: spaceId,
        conversationId: actor.conversationId,
        readerRole: actor.role,
        taskDescription: prompt,
        characterBudget: maxConversationContextChars,
      );
      _log(
        'Conversation context: ${context.text.length} chars, '
        '${context.entries.length} entries',
      );
      return context;
    } catch (e, st) {
      _log('Conversation context: build failed — $e\n$st');
      return null;
    }
  }

  /// The run's conversation and its children, for the prompt's child
  /// rules and child-conversation section. Best-effort: a failed lookup
  /// yields neither and logs.
  Future<_TreeView> _loadTree(RunActor actor) async {
    final conversations = _conversations;
    if (conversations == null) {
      return const _TreeView(null, []);
    }
    try {
      final conversation = await conversations.getById(
        workspaceId: actor.workspaceId,
        conversationId: actor.conversationId,
      );
      if (conversation == null || actor.isChecker) {
        return _TreeView(conversation, const []);
      }
      final children = await conversations.childrenOf(
        workspaceId: actor.workspaceId,
        parentConversationId: actor.conversationId,
      );
      return _TreeView(conversation, children);
    } catch (e, st) {
      _log('Child conversations: lookup failed — $e\n$st');
      return const _TreeView(null, []);
    }
  }

  /// The goal text of a run the wake queue started (none for a run with a
  /// cause of its own, so a person's message costs no read). [hasRepl] is
  /// whether scripts can run now, on any transport. Best-effort: a failure
  /// logs and yields null.
  Future<GoalTurnText?> _loadGoalText({
    required RunActor actor,
    required WakeContext wakeContext,
    required bool hasRepl,
  }) async {
    final port = _goalTurnText;
    if (port == null || !wakeContext.hasWakes) {
      return null;
    }
    try {
      return await port.forRun(
        workspaceId: actor.workspaceId,
        role: actor.role,
        conversationId: actor.conversationId,
        wakeContext: wakeContext,
        hasRepl: hasRepl,
      );
    } catch (e, st) {
      _log('Goal text: build failed — $e\n$st');
      return null;
    }
  }
}

/// The run's conversation and its child conversations, as the prompt reads
/// them.
final class _TreeView {
  const _TreeView(this.conversation, this.children);

  final Conversation? conversation;
  final List<Conversation> children;
}
