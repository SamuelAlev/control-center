import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';

/// The agent a child-conversation call comes from: one run of the agent of
/// one conversation, and the person that run acts for.
class AgentCaller {
  /// Creates an [AgentCaller].
  const AgentCaller({
    required this.workspaceId,
    required this.conversationId,
    required this.runId,
    required this.requestedByUserId,
  });

  /// The workspace of the conversation.
  final String workspaceId;

  /// The conversation whose agent calls. Every call acts inside its tree:
  /// its own children and its parent.
  final String conversationId;

  /// The caller's current run.
  final String runId;

  /// The person the caller's run acts for; null for a run nobody asked for.
  final String? requestedByUserId;
}

/// What `spawn_agent` asks for: a new child conversation of the caller's.
class SpawnAgentRequest {
  /// Creates a [SpawnAgentRequest].
  const SpawnAgentRequest({
    required this.title,
    required this.task,
    this.model,
    this.effort,
    this.instructions,
    this.skills,
    this.readOnly = false,
  });

  /// The child's purpose title ("Audit the auth module"): its conversation
  /// title and how its parent addresses it. Unique, case-insensitive, among
  /// the caller's children.
  final String title;

  /// What the child must do (its brief).
  final String task;

  /// `adapter/model` as the model list prints it; null keeps the parent's
  /// lane and model.
  final String? model;

  /// The effort level id; null keeps the parent's when the model is the
  /// parent's, else the model's default.
  final String? effort;

  /// Background the child needs and cannot find by itself. Model text like
  /// [task]: stored with it as the child's brief, never as the
  /// conversation's operator instructions.
  final String? instructions;

  /// The skill refs offered to the child; null offers what the parent has.
  final List<String>? skills;

  /// Whether the child is confined to the read-only run profile.
  final bool readOnly;
}

/// The outcome of a spawn: the child conversation, and whether its run
/// started now, waits for a free slot of its parent, or waits for
/// something else ([waitingFor]).
class SpawnedAgent {
  /// Creates a [SpawnedAgent].
  const SpawnedAgent({
    required this.child,
    required this.queued,
    this.waitingFor,
  });

  /// The new child conversation.
  final Conversation child;

  /// True when the parent already runs its maximum and this one waits.
  final bool queued;

  /// Why its first run has not started, when it waits for something other
  /// than a slot: the wake's waiting kind (`budget_blocked`, `take_over`,
  /// `rate_cap_conversation`, `rate_cap_workspace`, a guard's reason, or
  /// `held` after a person's stop). The child is idle meanwhile; if the wake
  /// ends without a run, its parent receives a report saying so.
  final String? waitingFor;
}

/// How one message reached one recipient.
enum AgentDelivery {
  /// Pushed into the recipient's live run at its next turn boundary.
  injected,

  /// Handed to the recipient's pending wait.
  consumed,

  /// A wake was queued that starts or resumes the recipient.
  woken,

  /// The recipient's parent already runs its maximum of children: the
  /// message starts the recipient when a slot frees.
  queued,

  /// The recipient's runs are held after a person's stop: the message waits
  /// until a person resumes it (writes in it, or resumes its held work),
  /// and nothing runs before.
  held,

  /// The recipient's wake waits for something that clears by itself or
  /// expires: the budget, a person's take-over of the worktree, a rate cap
  /// ([AgentSendReceipt.waitingFor] says which). The message is delivered
  /// when a run takes it, and stays unread if the wake expires.
  waiting,
}

/// The receipt of `agent_send`.
class AgentSendReceipt {
  /// Creates an [AgentSendReceipt].
  const AgentSendReceipt({
    required this.messages,
    required this.deliveries,
    this.waitingFor = const {},
  });

  /// The recorded messages, one per recipient (a broadcast to `all` records
  /// one per child).
  final List<AgentMessage> messages;

  /// How it reached each recipient, by the name the caller addressed it by:
  /// a child's title, or `parent`.
  final Map<String, AgentDelivery> deliveries;

  /// For each [AgentDelivery.waiting] recipient, by the same name: the
  /// wake's waiting kind.
  final Map<String, String> waitingFor;
}

/// One line of `agent_list`: a child conversation of the caller.
class AgentRosterEntry {
  /// Creates an [AgentRosterEntry].
  const AgentRosterEntry({
    required this.child,
    required this.unread,
    required this.costMicros,
    required this.lastRunId,
  });

  /// The child conversation.
  final Conversation child;

  /// Messages addressed to the caller by this child that it has not read.
  final int unread;

  /// What the child's runs cost so far, in micro-dollars.
  final int costMicros;

  /// The child's latest run, or null before its first run starts.
  final String? lastRunId;
}

/// Why `agent_wait` returned.
enum AgentWaitEnd {
  /// At least one message for the caller arrived.
  message,

  /// At least one awaited child settled.
  settled,

  /// No awaited child runs, and those that did not settle wait for a person
  /// ([AgentWaitResult.held]).
  held,

  /// The timeout passed with neither.
  timeout,
}

/// The result of `agent_wait`.
class AgentWaitResult {
  /// Creates an [AgentWaitResult].
  const AgentWaitResult({
    required this.end,
    required this.messages,
    required this.settled,
    this.held = const [],
  });

  /// Why the wait returned.
  final AgentWaitEnd end;

  /// The messages the wait consumed (they count as delivered).
  final List<AgentMessage> messages;

  /// The awaited children that are no longer running and wait for nobody.
  final List<Conversation> settled;

  /// The awaited children a person's stop holds: their runs were stopped
  /// and nothing of theirs runs until a person resumes them. Not settled.
  final List<Conversation> held;

  /// The titles of [settled].
  List<String> get settledTitles => [for (final c in settled) c.title];
}

/// The door between a conversation's agent and the agents of its child
/// conversations.
///
/// One server-side implementation serves every lane. A tool call acts inside
/// the caller's own tree (its direct children by title, its parent as
/// `parent`) and for the person the caller acts for; no call takes a
/// conversation id from a model. A refusal is an `AgentBusRefusedException`
/// carrying its `kind`.
abstract interface class SubAgentPort {
  /// Creates a child conversation of the caller's and starts its agent in
  /// the background.
  Future<SpawnedAgent> spawn(AgentCaller caller, SpawnAgentRequest request);

  /// Sends [text] from the caller to [to]: a child's title, `parent`, or
  /// `all` (every child of the caller that is not stopped).
  ///
  /// [expectsReply] records a question; [replyTo] names the question this
  /// answers.
  Future<AgentSendReceipt> send(
    AgentCaller caller, {
    required String to,
    required String text,
    bool expectsReply = false,
    bool progress = false,
    String? replyTo,
  });

  /// Waits until one of the children titled [titles] (every child of the
  /// caller when null) settles, a message for the caller arrives, or
  /// [timeout] passes.
  Future<AgentWaitResult> wait(
    AgentCaller caller, {
    List<String>? titles,
    required Duration timeout,
  });

  /// The caller's children.
  Future<List<AgentRosterEntry>> list(AgentCaller caller);

  /// Closes the caller's child [title] for good: ends its live run, cancels
  /// its pending wakes and marks it stopped. The caller must be its parent.
  Future<Conversation> stop(AgentCaller caller, {required String title});

  /// A person's stop of [conversationId]'s live run (a root or a child):
  /// the run ends, the runs of its running descendants end too and their
  /// later wakes are held; every conversation stays.
  Future<void> stopRunForPerson({
    required String workspaceId,
    required String conversationId,
    required String userId,
  });

  /// Archives the tree rooted at [conversationId] ([archived] true) or
  /// reopens it: the one way any conversation is archived or reopened. A
  /// child is refused (`conversation_child_archive`): it goes with its root.
  /// Archiving stops every live run of the tree first, cancels its pending
  /// and held wakes and ends its waits; a running or queued child is left
  /// idle, so reopening restores the tree as it was. A wake for an archived
  /// conversation never starts a run. Returns the ids changed.
  ///
  /// [withSpace] marks an archive as its space's
  /// ([Conversation.archivedWithSpace]), which is what the space's restore
  /// reopens; a person's archive is not marked. A tree already archived
  /// keeps its mark, and a reopen clears it.
  Future<List<String>> setTreeArchived({
    required String workspaceId,
    required String conversationId,
    required bool archived,
    required bool withSpace,
  });

  /// A person's final stop of the child [conversationId]: as [stop], for a
  /// person. Refused on a root (`conversation_not_child`).
  Future<Conversation> closeChild({
    required String workspaceId,
    required String conversationId,
    required String userId,
  });
}
