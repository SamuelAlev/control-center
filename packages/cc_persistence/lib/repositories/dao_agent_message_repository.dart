import 'package:cc_domain/cc_domain.dart' show WorkspaceMismatchException;
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/repositories/agent_message_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_persistence/database/daos/agent_message_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:drift/drift.dart';

/// Drift-backed [AgentMessageRepository] over each workspace's
/// `agent_messages` table.
///
/// Resolves `_dbs.of(workspaceId).agentMessageDao` per call: the bus lives in
/// its workspace's own database file. Times are stored as epoch
/// milliseconds, so the pair rate limit and `since` reads keep sub-second
/// order. A stored row the entity refuses (a hand edit) is left out of every
/// read.
class DaoAgentMessageRepository implements AgentMessageRepository {
  /// Creates the repository over the per-workspace databases.
  DaoAgentMessageRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  AgentMessageDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).agentMessageDao;

  /// The message kinds the turn ceiling counts.
  static final List<String> _ceilingKinds = [
    for (final kind in AgentMessageKind.values)
      if (AgentBusLimits.countsTowardCeilingKind(kind)) kind.wire,
  ];

  @override
  Future<void> insert(AgentMessage message) {
    final dao = _dao(message.workspaceId);
    return dao.transaction(() async {
      await _requireConversations(dao, message);
      await dao.insertIfAbsent(_companion(message));
    });
  }

  Future<void> _requireConversations(
    AgentMessageDao dao,
    AgentMessage message,
  ) async {
    if (!await dao.sameWorkspaceAndSpace(message.workspaceId, [
      message.fromConversationId,
      message.toConversationId,
    ])) {
      throw WorkspaceMismatchException(
        'Agent message ${message.id}: conversations '
        '${message.fromConversationId} and ${message.toConversationId} are '
        'not both in one space of workspace ${message.workspaceId}',
      );
    }
  }

  static AgentMessagesTableCompanion _companion(AgentMessage message) =>
      AgentMessagesTableCompanion.insert(
        id: message.id,
        workspaceId: message.workspaceId,
        fromConversationId: message.fromConversationId,
        toConversationId: message.toConversationId,
        kind: message.kind.wire,
        body: message.body,
        replyTo: Value(message.replyTo),
        requestedByUserId: Value(message.requestedByUserId),
        createdAtMs: message.createdAt.millisecondsSinceEpoch,
        deliveredAtMs: Value(message.deliveredAt?.millisecondsSinceEpoch),
        answeredAtMs: Value(message.answeredAt?.millisecondsSinceEpoch),
        answeredBy: Value(message.answeredBy),
      );

  @override
  Future<bool> insertAnswer(AgentMessage answer) {
    final dao = _dao(answer.workspaceId);
    return dao.transaction(() async {
      await _requireConversations(dao, answer);
      // The question went the other way: from the answer's recipient to its
      // sender.
      if (await dao.closeQuestion(
            questionId: answer.replyTo!,
            askerConversationId: answer.toConversationId,
            answererConversationId: answer.fromConversationId,
            answerId: answer.id,
            atMs: answer.createdAt.millisecondsSinceEpoch,
          ) !=
          1) {
        return false;
      }
      await dao.insertIfAbsent(_companion(answer));
      return true;
    });
  }

  @override
  Future<AgentMessage?> getById({
    required String workspaceId,
    required String conversationId,
    required String id,
  }) async {
    final row = await _dao(workspaceId).getMessage(conversationId, id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<List<AgentMessage>> listForConversations({
    required String workspaceId,
    required List<String> conversationIds,
    DateTime? since,
  }) async => _list(
    await _dao(workspaceId).listForConversations(
      conversationIds,
      sinceMs: since?.millisecondsSinceEpoch,
    ),
  );

  @override
  Stream<List<AgentMessage>> watchForConversation({
    required String workspaceId,
    required String conversationId,
  }) => _dao(workspaceId).watchForConversation(conversationId).map(_list);

  @override
  Future<List<AgentMessage>> undeliveredFor({
    required String workspaceId,
    required String toConversationId,
    String? fromConversationId,
  }) async => _list(
    await _dao(
      workspaceId,
    ).undeliveredFor(toConversationId, fromConversationId: fromConversationId),
  );

  @override
  Future<int> unreadCount({
    required String workspaceId,
    required String toConversationId,
    String? fromConversationId,
  }) => _dao(
    workspaceId,
  ).unreadCount(toConversationId, fromConversationId: fromConversationId);

  @override
  Future<void> markDelivered({
    required String workspaceId,
    required List<String> ids,
    required DateTime at,
  }) async {
    await _dao(workspaceId).markDelivered(ids, at.millisecondsSinceEpoch);
  }

  @override
  Future<int> pairCountSince({
    required String workspaceId,
    required String fromConversationId,
    required String toConversationId,
    required DateTime since,
  }) => _dao(workspaceId).pairCountSince(
    fromConversationId,
    toConversationId,
    since.millisecondsSinceEpoch,
  );

  @override
  Future<int> countForRootSince({
    required String workspaceId,
    required String rootConversationId,
    DateTime? since,
  }) => _dao(workspaceId).countForRootSince(
    rootConversationId,
    kinds: _ceilingKinds,
    sinceMs: since?.millisecondsSinceEpoch,
  );

  static List<AgentMessage> _list(List<AgentMessagesTableData> rows) => [
    for (final row in rows) ?_toDomain(row),
  ];

  static DateTime? _time(int? ms) =>
      ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);

  static AgentMessage? _toDomain(AgentMessagesTableData row) {
    try {
      return AgentMessage(
        id: row.id,
        workspaceId: row.workspaceId,
        fromConversationId: row.fromConversationId,
        toConversationId: row.toConversationId,
        kind: AgentMessageKind.fromWire(row.kind),
        body: row.body,
        replyTo: row.replyTo,
        requestedByUserId: row.requestedByUserId,
        createdAt: _time(row.createdAtMs)!,
        deliveredAt: _time(row.deliveredAtMs),
        answeredAt: _time(row.answeredAtMs),
        answeredBy: row.answeredBy,
      );
    } on ArgumentError {
      return null;
    }
  }
}
