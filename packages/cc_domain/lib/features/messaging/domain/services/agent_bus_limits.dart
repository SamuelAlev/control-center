import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/services/unicode_composition.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';

/// Why the agent bus refused a spawn or a message. [kind] is the `data.kind`
/// a client localizes; [message] reaches the calling agent verbatim.
class AgentBusRefusal {
  /// Creates an [AgentBusRefusal].
  const AgentBusRefusal(this.kind, this.message);

  /// Spawning would nest deeper than [AgentBusLimits.maxDepth].
  static const String depthExceededKind = 'agent_depth_exceeded';

  /// The root conversation already has [AgentBusLimits.maxChildrenPerRoot]
  /// child conversations that are not stopped.
  static const String rosterFullKind = 'agent_roster_full';

  /// The text is longer than [AgentBusLimits.maxMessageChars].
  static const String tooLongKind = 'agent_message_too_long';

  /// The sender wrote to that recipient too often within the window.
  static const String rateLimitedKind = 'agent_rate_limited';

  /// The conversations of one tree already sent
  /// [AgentBusLimits.maxMessagesPerTurn] messages since the root's turn
  /// began.
  static const String turnCeilingKind = 'agent_turn_ceiling';

  /// The question would close a cycle of agents waiting on each other.
  static const String replyCycleKind = 'agent_reply_cycle';

  /// The answer names no question, or a question addressed to someone else.
  static const String badReplyKind = 'agent_bad_reply';

  /// The tree's bus stayed busy longer than a spawn or a send waits for it
  /// (a database that stopped answering): try again.
  static const String busyKind = 'agent_bus_busy';

  /// An answer to a question that already has its answer: a question takes
  /// one.
  static const String answeredKind = 'agent_question_answered';

  /// Another child of the same parent already has that title
  /// (case-insensitive): pick another.
  static const String titleTakenKind = 'agent_title_taken';

  /// The title is empty, longer than [AgentBusLimits.maxTitleLength] or
  /// reserved ([AgentBusLimits.reservedTitleKeys]).
  static const String titleInvalidKind = 'agent_title_invalid';

  /// No child of the caller has that title (and it is not `parent`).
  static const String unknownTitleKind = 'agent_unknown_title';

  /// The recipient child was closed and receives nothing, or the spawning
  /// conversation was closed or archived and takes no child.
  static const String childClosedKind = 'agent_child_closed';

  /// The machine kind.
  final String kind;

  /// The readable reason.
  final String message;

  @override
  bool operator ==(Object other) =>
      other is AgentBusRefusal &&
      other.kind == kind &&
      other.message == message;

  @override
  int get hashCode => Object.hash(kind, message);

  @override
  String toString() => 'AgentBusRefusal($kind: $message)';
}

/// The outcome of [AgentBusLimits.checkSpawn].
sealed class SpawnVerdict {
  const SpawnVerdict();
}

/// The child may start now.
final class SpawnNow extends SpawnVerdict {
  /// Creates [SpawnNow].
  const SpawnNow();
}

/// The child is recorded but waits: its parent already has
/// [AgentBusLimits.maxRunningPerParent] running children.
final class SpawnQueued extends SpawnVerdict {
  /// Creates [SpawnQueued].
  const SpawnQueued();
}

/// The spawn is refused.
final class SpawnRefused extends SpawnVerdict {
  /// Creates [SpawnRefused].
  const SpawnRefused(this.refusal);

  /// Why.
  final AgentBusRefusal refusal;
}

/// The limits the server enforces on child conversations and the messages
/// their agents exchange. Pure: the caller reads the tree and the bus, this
/// decides.
///
/// Every limit is enforced at the chokepoint that spawns or records, never
/// by prompt instruction. A child is addressed only by its parent (by title)
/// and addresses only its parent, so every check takes one tree (a root
/// conversation and its descendants) and nothing else.
class AgentBusLimits {
  /// Creates [AgentBusLimits].
  const AgentBusLimits({
    this.maxDepth = Conversation.maxSpawnDepth,
    this.maxChildrenPerRoot = 8,
    this.maxRunningPerParent = 4,
    this.maxMessageChars = defaultMaxMessageChars,
    this.maxPerPairWindow = 10,
    this.pairWindow = const Duration(minutes: 1),
    this.maxMessagesPerTurn = 100,
  });

  /// The default for [maxMessageChars].
  static const int defaultMaxMessageChars = 16384;

  /// The longest child title.
  static const int maxTitleLength = 80;

  /// How deep children nest: a root spawns at depth 1, a child may spawn
  /// once more at depth 2.
  final int maxDepth;

  /// The most child conversations of one root tree (both depths) that are
  /// not stopped.
  final int maxChildrenPerRoot;

  /// The most running children of one parent; more spawns queue.
  final int maxRunningPerParent;

  /// The most characters one message, task or instructions may carry.
  final int maxMessageChars;

  /// The most messages one sender writes to one recipient per [pairWindow].
  final int maxPerPairWindow;

  /// The sliding window of the pair rate limit.
  final Duration pairWindow;

  /// The most messages the conversations of one tree send one another in
  /// one turn of the root ([turnStartOf]), a broadcast counting once per
  /// recipient and spawn briefs included. A hard ceiling, not a rate: two
  /// agents answering each other cannot go on until a budget stops them. A
  /// person's next message in the root, or any other start of the root's
  /// agent that is not agent traffic, begins a new turn.
  final int maxMessagesPerTurn;

  /// The wake reasons that are agent traffic: a run of a conversation of the
  /// tree they start continues the tree's turn instead of beginning one (a
  /// child's first run is its `assignment`; a `recovery` resumes what a
  /// restart cut short).
  static const Set<WakeReason> busWakeReasons = {
    WakeReason.assignment,
    WakeReason.peerMessage,
    WakeReason.peerReply,
    WakeReason.childCompleted,
    WakeReason.recovery,
  };

  /// When the tree's current turn began, given the runs of every
  /// conversation of the tree ([treeRuns]): the start of its newest agent
  /// run that agent traffic did not start (a person's message in the root or
  /// in any child, a schedule, a goal, a ticket). Checker runs do not count.
  /// Null when it has none: every message of the tree counts.
  static DateTime? turnStartOf(Iterable<AgentRunLog> treeRuns) {
    DateTime? start;
    for (final run in treeRuns) {
      if (run.runRole != RunRole.agent ||
          busWakeReasons.contains(run.wakeReason)) {
        continue;
      }
      if (start == null || run.startedAt.isAfter(start)) {
        start = run.startedAt;
      }
    }
    return start;
  }

  /// Whether [message] counts toward [maxMessagesPerTurn]: everything an
  /// agent sent, but not the report the server writes when a run ends, and
  /// not an answer to a question (an answer is never refused by the
  /// ceiling: the agent that asked is waiting on it). The exemption holds
  /// because a question takes one answer ([AgentBusRefusal.answeredKind]):
  /// two agents cannot keep each other running on answers.
  static bool countsTowardCeiling(AgentMessage message) =>
      countsTowardCeilingKind(message.kind);

  /// [countsTowardCeiling] by kind (for a count the database takes).
  static bool countsTowardCeilingKind(AgentMessageKind kind) =>
      kind != AgentMessageKind.report && kind != AgentMessageKind.answer;

  /// The refusal for [adding] more messages on top of [sentThisTurn], or
  /// null when they fit under [maxMessagesPerTurn].
  AgentBusRefusal? checkTurnCeiling({
    required int sentThisTurn,
    required int adding,
  }) {
    if (sentThisTurn + adding <= maxMessagesPerTurn) {
      return null;
    }
    return AgentBusRefusal(
      AgentBusRefusal.turnCeilingKind,
      'Refused: the conversations of this tree already sent $sentThisTurn '
      'messages to one another since the root\'s turn began (at most '
      '$maxMessagesPerTurn). Stop messaging and spawning: finish with what '
      'you have and give your final answer. A new message from a person in '
      'any conversation of the tree starts a new turn.',
    );
  }

  /// The addresses the bus gives a meaning of its own (`parent`, `all`) and
  /// the name a caller is shown as (`you`), as [titleKey]s: no child may be
  /// titled one of them.
  static const Set<String> reservedTitleKeys = {'parent', 'all', 'you'};

  /// [title] as a child's title is stored: what was typed, trimmed, every
  /// run of blanks inside it one space. Invisible characters and spelling
  /// variants stay; [titleKey] compares past them.
  static String normaliseTitle(String title) =>
      title.trim().replaceAll(_blanks, ' ');

  /// The key two child titles are compared by, everywhere (the insert, a
  /// rename, an address, a wait, the reserved names): the title without its
  /// invisible characters (zero-width, joiners, bidi controls, the soft
  /// hyphen, variation selectors: [_invisible]), composed
  /// ([composeCanonically]: "u" + U+0308 is "ü"), full-width Latin as
  /// ASCII ("ａｌｌ" is "all"), blanks collapsed, then case-folded: Dart's
  /// one-to-one case mapping (`toUpperCase().toLowerCase()`) and after it the
  /// full foldings it leaves alone ([_fullFoldings]: "ß" is "ss"). Empty
  /// when nothing visible is left. Stored with the child
  /// (`conversations.title_key`): SQLite folds ASCII only.
  static String titleKey(String title) =>
      _widthFolded(composeCanonically(title.replaceAll(_invisible, '')))
          .trim()
          .replaceAll(_blanks, ' ')
          .toUpperCase()
          .toLowerCase()
          .replaceAllMapped(_fullFolded, (m) => _fullFoldings[m[0]]!);

  /// Default-ignorable characters (`DerivedCoreProperties.txt`) a title can
  /// hide in: the soft hyphen, combining grapheme joiner, Arabic letter mark,
  /// Hangul fillers, Mongolian selectors, zero-width and bidi controls, word
  /// joiners and invisible operators, variation selectors, the byte order
  /// mark and tags.
  static final RegExp _invisible = RegExp(
    '[\u00AD\u034F\u061C\u115F\u1160\u17B4\u17B5\u180B-\u180F'
    '\u200B-\u200F\u202A-\u202E\u2060-\u206F\u3164\uFE00-\uFE0F'
    '\uFEFF\uFFA0\u{1BCA0}-\u{1BCA3}\u{1D173}-\u{1D17A}'
    '\u{E0000}-\u{E0FFF}]',
    unicode: true,
  );

  /// [text] with full-width ASCII (U+FF01 to U+FF5E) as ASCII and the
  /// ideographic space as a space.
  static String _widthFolded(String text) => String.fromCharCodes([
    for (final rune in text.runes)
      if (rune >= 0xFF01 && rune <= 0xFF5E)
        rune - 0xFEE0
      else if (rune == 0x3000)
        0x20
      else
        rune,
  ]);

  /// The full case foldings (`CaseFolding.txt` status F) of letters Dart's
  /// case mapping keeps as they are.
  static const Map<String, String> _fullFoldings = {
    'ß': 'ss',
    'ẞ': 'ss',
    'ŉ': 'ʼn',
    'և': 'եւ',
    'ﬀ': 'ff',
    'ﬁ': 'fi',
    'ﬂ': 'fl',
    'ﬃ': 'ffi',
    'ﬄ': 'ffl',
    'ﬅ': 'st',
    'ﬆ': 'st',
    'ﬓ': 'մն',
    'ﬔ': 'մե',
    'ﬕ': 'մի',
    'ﬖ': 'վն',
    'ﬗ': 'մխ',
  };

  static final RegExp _fullFolded = RegExp('[${_fullFoldings.keys.join()}]');

  static final RegExp _blanks = RegExp(r'\s+');

  /// Whether [title] names [conversation] the way the bus compares titles.
  static bool titled(Conversation conversation, String title) =>
      titleKey(conversation.title) == titleKey(title);

  /// The refusal for a child [title] that is empty, longer than
  /// [maxTitleLength] once normalised ([normaliseTitle]), reserved
  /// ([reservedTitleKeys]), or that a sibling in [siblings] already has
  /// ([titleKey]); null when it may be used. [siblings] are the parent's
  /// children, stopped ones included (a closed child keeps its title).
  AgentBusRefusal? checkTitle(
    String title, {
    required Iterable<Conversation> siblings,
    String? exceptConversationId,
  }) {
    final normalised = normaliseTitle(title);
    final key = titleKey(normalised);
    if (key.isEmpty || normalised.length > maxTitleLength) {
      return const AgentBusRefusal(
        AgentBusRefusal.titleInvalidKind,
        'A child conversation needs a short purpose title (1 to '
        '$maxTitleLength characters), such as "Audit the auth module".',
      );
    }
    if (reservedTitleKeys.contains(key)) {
      return AgentBusRefusal(
        AgentBusRefusal.titleInvalidKind,
        '"$normalised" is how the tools address a parent, every child or the '
        'caller; pick a title that says what the child does.',
      );
    }
    for (final sibling in siblings) {
      if (sibling.id != exceptConversationId &&
          titleKey(sibling.title) == key) {
        return AgentBusRefusal(
          AgentBusRefusal.titleTakenKind,
          'Another child conversation is already titled "$normalised". Pick '
          'a different title.',
        );
      }
    }
    return null;
  }

  /// Decides whether [parent] may start one more child conversation, given
  /// [tree]: every conversation of its root's tree (the root and all its
  /// descendants, stopped ones too).
  SpawnVerdict checkSpawn({
    required Conversation parent,
    required List<Conversation> tree,
  }) {
    if (parent.spawnDepth + 1 > maxDepth) {
      return SpawnRefused(
        AgentBusRefusal(
          AgentBusRefusal.depthExceededKind,
          'Spawn refused: a conversation at depth ${parent.spawnDepth} cannot '
          'start child conversations; they nest at most $maxDepth deep. Do '
          'the work yourself or ask your parent.',
        ),
      );
    }
    final active = activeChildren(tree);
    if (active >= maxChildrenPerRoot) {
      return SpawnRefused(
        AgentBusRefusal(
          AgentBusRefusal.rosterFullKind,
          'Spawn refused: this conversation tree already has $active child '
          'conversations that are not closed (at most $maxChildrenPerRoot). '
          'Close one with `agent_stop` or reuse one with `agent_send`.',
        ),
      );
    }
    final running = tree
        .where(
          (c) =>
              c.parentConversationId == parent.id &&
              c.subAgentState == SubAgentState.running,
        )
        .length;
    if (running >= maxRunningPerParent) {
      return const SpawnQueued();
    }
    return const SpawnNow();
  }

  /// How many children of [tree] count against [maxChildrenPerRoot].
  static int activeChildren(Iterable<Conversation> tree) => tree
      .where((c) => c.isChild && (c.subAgentState?.countsTowardCap ?? false))
      .length;

  /// The refusal for a text ([label]: what it is, `message`, `task`,
  /// `instructions`) longer than [maxMessageChars], or null when it fits.
  /// Checked before anything is recorded, so a refused text leaves nothing
  /// behind.
  AgentBusRefusal? checkSize(String text, {required String label}) {
    if (text.length <= maxMessageChars) {
      return null;
    }
    return AgentBusRefusal(
      AgentBusRefusal.tooLongKind,
      'The $label is ${text.length} characters; at most $maxMessageChars '
      'fit. Put the content in a file and send its path instead.',
    );
  }

  /// Decides whether the agent of [from] may send [body] of [kind] to the
  /// agent of [to] (replying to [replyTo] for an answer), given the tree's
  /// [messages] (oldest first) at [now]. [toLabel] is how the sender named
  /// the recipient (a title or `parent`). A broadcast is checked once per
  /// recipient.
  ///
  /// Returns null when the message may be recorded.
  AgentBusRefusal? checkMessage({
    required Conversation from,
    required Conversation to,
    required String toLabel,
    required AgentMessageKind kind,
    required String body,
    String? replyTo,
    required List<AgentMessage> messages,
    required DateTime now,
  }) {
    final size = checkSize(body, label: 'message');
    if (size != null) {
      return size;
    }
    if (to.subAgentState == SubAgentState.stopped) {
      return AgentBusRefusal(
        AgentBusRefusal.childClosedKind,
        'The child conversation "$toLabel" was closed and receives nothing.',
      );
    }
    if (kind == AgentMessageKind.answer) {
      final question = messages.where((m) => m.id == replyTo).firstOrNull;
      if (question == null ||
          question.kind != AgentMessageKind.question ||
          question.fromConversationId != to.id ||
          question.toConversationId != from.id) {
        return const AgentBusRefusal(
          AgentBusRefusal.badReplyKind,
          'An answer must reply to a question its recipient asked you.',
        );
      }
      if (question.isAnswered) {
        return const AgentBusRefusal(
          AgentBusRefusal.answeredKind,
          'That question already has its answer: a question takes one. Send '
          'anything more as a plain message.',
        );
      }
    }
    final windowStart = now.toUtc().subtract(pairWindow);
    final recent = messages
        .where(
          (m) =>
              m.fromConversationId == from.id &&
              m.toConversationId == to.id &&
              m.createdAt.isAfter(windowStart),
        )
        .length;
    if (recent >= maxPerPairWindow) {
      return AgentBusRefusal(
        AgentBusRefusal.rateLimitedKind,
        'Rate limited: $recent messages to "$toLabel" in the last '
        '${pairWindow.inSeconds} seconds (at most $maxPerPairWindow). Wait '
        'for an answer with `agent_wait` instead of repeating yourself.',
      );
    }
    if (kind == AgentMessageKind.question) {
      final cycle = waitCycle(
        fromConversationId: from.id,
        toConversationId: to.id,
        messages: messages,
      );
      if (cycle != null) {
        return const AgentBusRefusal(
          AgentBusRefusal.replyCycleKind,
          'Question refused: it would close a cycle of agents waiting on '
          'each other. Answer the question you hold first.',
        );
      }
    }
    return null;
  }

  /// The open questions of [messages] as wait edges: asker → asked
  /// (conversation ids), for every question no answer replies to yet.
  static Map<String, Set<String>> openWaits(List<AgentMessage> messages) {
    final answered = <String>{
      for (final m in messages)
        if (m.kind == AgentMessageKind.answer && m.replyTo != null) m.replyTo!,
      for (final m in messages)
        if (m.isAnswered) m.id,
    };
    final edges = <String, Set<String>>{};
    for (final m in messages) {
      if (m.kind == AgentMessageKind.question && !answered.contains(m.id)) {
        edges
            .putIfAbsent(m.fromConversationId, () => <String>{})
            .add(m.toConversationId);
      }
    }
    return edges;
  }

  /// The conversation ids of the cycle a new question [fromConversationId]
  /// → [toConversationId] would close, starting and ending with
  /// [fromConversationId], or null when it closes none.
  static List<String>? waitCycle({
    required String fromConversationId,
    required String toConversationId,
    required List<AgentMessage> messages,
  }) {
    final edges = openWaits(messages);
    final path = <String>[fromConversationId, toConversationId];
    final seen = <String>{toConversationId};
    List<String>? walk(String at) {
      if (at == fromConversationId) {
        return List.of(path);
      }
      for (final next in edges[at] ?? const <String>{}) {
        if (next != fromConversationId && !seen.add(next)) {
          continue;
        }
        path.add(next);
        final found = walk(next);
        if (found != null) {
          return found;
        }
        path.removeLast();
      }
      return null;
    }

    return walk(toConversationId);
  }
}
