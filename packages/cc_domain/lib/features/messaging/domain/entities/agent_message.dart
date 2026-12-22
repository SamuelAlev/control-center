/// What an [AgentMessage] is.
enum AgentMessageKind {
  /// Plain information; no reply expected.
  message('message'),

  /// A question the sender waits on (`agent_send` with `expects_reply`).
  question('question'),

  /// The answer to a [question] (`reply_to` names it).
  answer('answer'),

  /// A progress note.
  progress('progress'),

  /// A child conversation's final answer, written to its parent when a run
  /// the bus started settles.
  report('report');

  const AgentMessageKind(this.wire);

  /// The stored/wire value.
  final String wire;

  /// Parses a stored/wire value; an unknown value reads as [message].
  static AgentMessageKind fromWire(String? value) =>
      AgentMessageKind.values.firstWhere(
        (k) => k.wire == value,
        orElse: () => AgentMessageKind.message,
      );
}

/// One message between the agents of two conversations of one tree
/// (`agent_messages`): a parent and one of its children.
///
/// People never write here: a person writes in a conversation's own feed.
/// A message is recorded before it is delivered; [deliveredAt] is set when
/// it reaches its recipient (pushed into a live run, consumed by an
/// `agent_wait`, or carried by the wake that started a run). Its [body] is
/// data: a model only ever sees it inside the wake-data envelope. A
/// broadcast is one row per recipient.
class AgentMessage {
  /// Creates an [AgentMessage]; every time is kept in UTC.
  ///
  /// Throws [ArgumentError] for an empty id, sender or recipient, a message
  /// to its own conversation, an empty body, a [replyTo] on a kind other
  /// than [AgentMessageKind.answer], an answer without one, or an
  /// [answeredBy]/[answeredAt] on a kind other than
  /// [AgentMessageKind.question].
  AgentMessage({
    required this.id,
    required this.workspaceId,
    required this.fromConversationId,
    required this.toConversationId,
    required this.kind,
    required this.body,
    this.replyTo,
    this.requestedByUserId,
    required DateTime createdAt,
    DateTime? deliveredAt,
    DateTime? answeredAt,
    this.answeredBy,
  }) : createdAt = createdAt.toUtc(),
       deliveredAt = deliveredAt?.toUtc(),
       answeredAt = answeredAt?.toUtc() {
    if (id.isEmpty) {
      throw ArgumentError('AgentMessage.id must not be empty');
    }
    if (workspaceId.isEmpty) {
      throw ArgumentError('AgentMessage.workspaceId must not be empty');
    }
    if (fromConversationId.isEmpty) {
      throw ArgumentError('AgentMessage.fromConversationId must not be empty');
    }
    if (toConversationId.isEmpty) {
      throw ArgumentError('AgentMessage.toConversationId must not be empty');
    }
    if (fromConversationId == toConversationId) {
      throw ArgumentError('An agent message cannot be sent to its sender');
    }
    if (body.trim().isEmpty) {
      throw ArgumentError('AgentMessage.body must not be empty');
    }
    final reply = replyTo;
    if (reply != null && reply.isEmpty) {
      throw ArgumentError('AgentMessage.replyTo must not be empty');
    }
    if (kind == AgentMessageKind.answer && reply == null) {
      throw ArgumentError('An answer must name the question it replies to');
    }
    if (kind != AgentMessageKind.answer && reply != null) {
      throw ArgumentError('Only an answer replies to a message');
    }
    final answer = answeredBy;
    if (answer != null &&
        (answer.isEmpty || kind != AgentMessageKind.question)) {
      throw ArgumentError('Only a question is answered, by a named answer');
    }
    if ((answer == null) != (this.answeredAt == null)) {
      throw ArgumentError('An answered question has both its answer and time');
    }
    final requester = requestedByUserId;
    if (requester != null && requester.isEmpty) {
      throw ArgumentError('AgentMessage.requestedByUserId must not be empty');
    }
  }

  /// Unique id; also the dedup key of the wake that delivers it.
  final String id;

  /// Owning workspace.
  final String workspaceId;

  /// The conversation whose agent sent it.
  final String fromConversationId;

  /// The conversation whose agent receives it.
  final String toConversationId;

  /// What it is.
  final AgentMessageKind kind;

  /// The text.
  final String body;

  /// The question an [AgentMessageKind.answer] replies to.
  final String? replyTo;

  /// The person the sender acts for, or null for a bot run.
  final String? requestedByUserId;

  /// When it was recorded.
  final DateTime createdAt;

  /// When it reached its recipient; null while undelivered.
  final DateTime? deliveredAt;

  /// When this question got its answer; null while it is open (and on every
  /// other kind).
  final DateTime? answeredAt;

  /// The answer that closed this question; null while it is open (and on
  /// every other kind). A question takes one answer: the first.
  final String? answeredBy;

  /// Whether the sender waits for an answer.
  bool get expectsReply => kind == AgentMessageKind.question;

  /// Whether it has reached its recipient.
  bool get isDelivered => deliveredAt != null;

  /// Whether this question has its answer.
  bool get isAnswered => answeredBy != null;

  /// A copy marked delivered at [at].
  AgentMessage delivered(DateTime at) => _copy(deliveredAt: at);

  /// This question closed by the answer [answerId] at [at]. Throws
  /// [ArgumentError] on a kind other than [AgentMessageKind.question].
  AgentMessage answered(String answerId, DateTime at) =>
      _copy(answeredBy: answerId, answeredAt: at);

  AgentMessage _copy({
    DateTime? deliveredAt,
    String? answeredBy,
    DateTime? answeredAt,
  }) => AgentMessage(
    id: id,
    workspaceId: workspaceId,
    fromConversationId: fromConversationId,
    toConversationId: toConversationId,
    kind: kind,
    body: body,
    replyTo: replyTo,
    requestedByUserId: requestedByUserId,
    createdAt: createdAt,
    deliveredAt: deliveredAt ?? this.deliveredAt,
    answeredAt: answeredAt ?? this.answeredAt,
    answeredBy: answeredBy ?? this.answeredBy,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AgentMessage &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          fromConversationId == other.fromConversationId &&
          toConversationId == other.toConversationId &&
          kind == other.kind &&
          body == other.body &&
          replyTo == other.replyTo &&
          requestedByUserId == other.requestedByUserId &&
          createdAt == other.createdAt &&
          deliveredAt == other.deliveredAt &&
          answeredAt == other.answeredAt &&
          answeredBy == other.answeredBy;

  @override
  int get hashCode => Object.hash(
    id,
    workspaceId,
    fromConversationId,
    toConversationId,
    kind,
    body,
    replyTo,
    requestedByUserId,
    createdAt,
    deliveredAt,
    answeredAt,
    answeredBy,
  );

  @override
  String toString() =>
      'AgentMessage($id, ${kind.wire} $fromConversationId -> '
      '$toConversationId)';
}
