import 'package:cc_domain/core/domain/value_objects/app_locale.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/ports/goal_turn_text_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/mode_prompts.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/services/lane_tool_forms.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart'
    show AdapterTransport;
import 'package:cc_harness/context.dart' show ToolCallForms;

export 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart'
    show AgentPromptParts, PromptPartScope, PromptSection, PromptSkill;

/// Builds the full prompt of the agent of a conversation ([RunActor]) by
/// layering its run scope, instructions, skills index, child-conversation
/// rules, mode and per-turn context (wake, goal, children, memory,
/// conversation) via [PromptBuilder].
///
/// The `conversation` each method takes is the one the run is in (null reads
/// as a root with no children): a child gets its rules and `parent`, and a
/// conversation at the deepest level, or a checker run, is not told to
/// spawn.
///
/// There is ONE assembly here, in [_standingBrief] plus the per-turn tail the
/// callers append, and every public method derives from it:
/// [execute] the whole prompt, [buildParts] its standing/per-turn split,
/// [buildPersistentBrief] the standing half alone and [inspectSections] the
/// attributed spans. One chain cannot drift from itself.
class BuildAgentPromptUseCase {
  /// Creates a [BuildAgentPromptUseCase].
  const BuildAgentPromptUseCase();

  /// Builds the full prompt combining the standing brief and per-turn
  /// context.
  ///
  /// [transport] selects the tool-discovery wording ([PromptBuilder.toolCatalog]);
  /// with [hasRepl] (scripts can run now) it decides how the turn's texts
  /// name a tool ([laneToolForms]). [skills] is the skills index of the
  /// actor's selection; [children] the conversation's child conversations;
  /// [spaceMemory] the rendered memory of the run's space
  /// (`renderSpaceMemorySection`).
  ///
  /// A thin wrapper over [buildParts] so the flattened prompt and its split are
  /// one assembly, not two that can drift.
  String execute({
    required String prompt,
    required RunActor actor,
    required bool hasRepl,
    List<PromptSkill> skills = const [],
    Conversation? conversation,
    List<Conversation> children = const [],
    String? spaceMemory,
    String? memoryContext,
    String? conversationContext,
    List<PromptConversationEntry>? conversationEntries,
    Mode mode = Mode.chat,
    ModePromptContext? modeContext,
    WakeContext? wakeContext,
    GoalTurnText? goalText,
    AppLocale? locale,
    AdapterTransport? transport,
  }) => buildParts(
    hasRepl: hasRepl,
    prompt: prompt,
    actor: actor,
    skills: skills,
    conversation: conversation,
    children: children,
    spaceMemory: spaceMemory,
    memoryContext: memoryContext,
    conversationContext: conversationContext,
    conversationEntries: conversationEntries,
    mode: mode,
    modeContext: modeContext,
    wakeContext: wakeContext,
    goalText: goalText,
    locale: locale,
    transport: transport,
  ).fullPrompt;

  /// Builds the structured parts of the same assembly [execute] flattens:
  /// the standing brief, the genuinely-new per-turn context (minus the
  /// conversation window) and the full prompt.
  ///
  /// A native-resumed turn sends [AgentPromptParts.resumePrompt] instead of
  /// [AgentPromptParts.fullPrompt], so the standing instructions and the
  /// conversation already in the session are never replayed.
  AgentPromptParts buildParts({
    required String prompt,
    required RunActor actor,
    required bool hasRepl,
    List<PromptSkill> skills = const [],
    Conversation? conversation,
    List<Conversation> children = const [],
    String? spaceMemory,
    String? memoryContext,
    String? conversationContext,
    List<PromptConversationEntry>? conversationEntries,
    Mode mode = Mode.chat,
    ModePromptContext? modeContext,
    WakeContext? wakeContext,
    GoalTurnText? goalText,
    AppLocale? locale,
    AdapterTransport? transport,
  }) => _turnTail(
    _standingBrief(
      actor: actor,
      conversation: conversation,
      skills: skills,
      mode: mode,
      modeContext: modeContext,
      transport: transport,
    ),
    conversation: conversation,
    children: children,
    spaceMemory: spaceMemory,
    memoryContext: memoryContext,
    conversationContext: conversationContext,
    conversationEntries: conversationEntries ?? const [],
    wakeContext: wakeContext,
    goalText: goalText,
    locale: locale,
    forms: laneToolForms(transport: transport, mode: mode, hasRepl: hasRepl),
  ).parts(prompt);

  /// Builds the persistent brief (run scope, protocols, instructions,
  /// skills, contract, mode). This content is stable across turns and can be
  /// cached or written to disk.
  String buildPersistentBrief({
    required RunActor actor,
    Conversation? conversation,
    List<PromptSkill> skills = const [],
    Mode mode = Mode.chat,
    ModePromptContext? modeContext,
    AppLocale? locale,
    AdapterTransport? transport,
  }) {
    return _standingBrief(
      actor: actor,
      conversation: conversation,
      skills: skills,
      mode: mode,
      modeContext: modeContext,
      transport: transport,
    ).locale(locale).buildPersistentBrief();
  }

  /// Builds the standing sections of the `<context>` block for INSPECTION.
  ///
  /// The same chain [execute] runs, then the space's memory, memory and
  /// locale, minus the layers
  /// that only exist for a concrete dispatch (wake context, goal, roster, the
  /// injected conversation window and the user prompt itself), returned as
  /// attributed [PromptSection]s so the context explorer can show each named
  /// span with its own size and content.
  List<PromptSection> inspectSections({
    required RunActor actor,
    Conversation? conversation,
    List<PromptSkill> skills = const [],
    String? spaceMemory,
    String? memoryContext,
    Mode mode = Mode.chat,
    ModePromptContext? modeContext,
    AppLocale? locale,
    AdapterTransport? transport,
  }) {
    final builder = _standingBrief(
      actor: actor,
      conversation: conversation,
      skills: skills,
      mode: mode,
      modeContext: modeContext,
      transport: transport,
    ).spaceMemory(spaceMemory).memoryContext(memoryContext).locale(locale);
    return builder.sections();
  }

  /// Whether [actor] may start child conversations: a root's or a depth-1
  /// child's agent, never a checker.
  static bool _canSpawn(RunActor actor, Conversation? conversation) =>
      !actor.isChecker && (conversation?.canSpawn ?? true);

  /// The standing half of the assembly: everything stable across the turns of
  /// a conversation. Shared by every public builder method.
  static PromptBuilder _standingBrief({
    required RunActor actor,
    required Conversation? conversation,
    required List<PromptSkill> skills,
    required Mode mode,
    ModePromptContext? modeContext,
    AdapterTransport? transport,
  }) => PromptBuilder()
      .runScope(actor)
      .toolCatalog(transport: transport)
      .resourceProtocols(mode: mode)
      .workspaceLayout()
      .instructions(actor.instructions)
      .skills(skills)
      .childRules(conversation, mode: mode, task: actor.task)
      .executionContract(mode: mode, canSpawn: _canSpawn(actor, conversation))
      .executionProcedure(mode: mode, canSpawn: _canSpawn(actor, conversation))
      .wakes()
      .mode(mode, ctx: modeContext);

  /// The per-turn half: why the run started, the goal it pursues or
  /// reviews, the conversation's children, the space's memory, what memory
  /// answered, the injected
  /// conversation window and the response language.
  static PromptBuilder _turnTail(
    PromptBuilder builder, {
    required Conversation? conversation,
    required List<Conversation> children,
    required ToolCallForms forms,
    String? spaceMemory,
    String? memoryContext,
    String? conversationContext,
    List<PromptConversationEntry>? conversationEntries,
    WakeContext? wakeContext,
    GoalTurnText? goalText,
    AppLocale? locale,
  }) => builder
      .wakeContext(
        wakeContext,
        forms: forms,
        items: goalText?.wakeItems ?? const {},
      )
      .goal(goalText?.section)
      .roster(conversation, children)
      .spaceMemory(spaceMemory)
      .memoryContext(memoryContext)
      .conversationContext(conversationContext)
      .conversationEntries(conversationEntries ?? const [])
      .locale(locale);
}
