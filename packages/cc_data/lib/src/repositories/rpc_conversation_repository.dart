import 'package:cc_data/src/wire_decode.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/conversation_title_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/thread_summary.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// A [ConversationRepository] and [ConversationTitlePort] backed by the RPC
/// client (`conversation.*` ops + the `conversation.watchForSpace` and
/// `conversation.watchTitleGenerating` subscriptions).
///
/// Every call names its `workspace_id`: the host is stateless and binds no
/// session workspace and the client's ambient active workspace follows the
/// route — so it is the wrong scope for a keyed caller and absent entirely
/// before a workspace is open.
class RpcConversationRepository
    implements ConversationRepository, ConversationTitlePort {
  /// Creates an [RpcConversationRepository] over [_client].
  RpcConversationRepository(this._client);

  final RemoteRpcClient _client;

  static Conversation _fromWire(Map<String, dynamic> m) {
    final ws = m['workspace_id'] as String?;
    return Conversation(
      id: m['id'] as String? ?? '',
      workspaceId: (ws == null || ws.isEmpty) ? null : ws,
      spaceId: m['space_id'] as String? ?? '',
      title: m['title'] as String? ?? '',
      status: ConversationStatus.fromWire(m['status'] as String?),
      mode: Mode.fromDbValue(m['mode'] as String?),
      anchorMessageId: m['anchor_message_id'] as String?,
      createdByPrincipalId: m['created_by_principal_id'] as String?,
      archivedAt: DateTime.tryParse(m['archived_at'] as String? ?? ''),
      runSettings: runSettingsFromWire(m['run_settings']),
      instructions: _nonEmpty(m['instructions']),
      skills: stringListOrNull(m['skills']),
      parentConversationId: _nonEmpty(m['parent_conversation_id']),
      spawnDepth: (m['spawn_depth'] as num?)?.toInt() ?? 0,
      subAgentState: SubAgentState.tryParse(m['sub_agent_state'] as String?),
      task: _nonEmpty(m['task']),
      readOnly: m['read_only'] == true,
      createdAt:
          DateTime.tryParse(m['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt:
          DateTime.tryParse(m['updated_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  static String? _nonEmpty(Object? raw) =>
      raw is String && raw.trim().isNotEmpty ? raw : null;

  static List<Conversation> _list(Map<String, dynamic> data) => decodeRows(
    ((data['conversations'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((c) => c.cast<String, dynamic>()),
    _fromWire,
    what: 'conversation',
  );

  @override
  Future<Conversation> ensure({
    required String workspaceId,
    required String spaceId,
  }) async {
    final data = await _client.call('conversation.ensure', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
    });
    return _fromWire((data['conversation'] as Map).cast<String, dynamic>());
  }

  /// A conversation's instructions and skills come only from a pipeline
  /// step's Agent nodes, which the server writes; a client sets neither, so
  /// either one given is refused with [UnsupportedError].
  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
    String? anchorMessageId,
    String? createdByPrincipalId,
  }) async {
    if (instructions != null || skills != null) {
      throw UnsupportedError(
        'conversation instructions and skills are set host-side only',
      );
    }
    final created = await createReportingDefault(
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      runSettings: runSettings,
      anchorMessageId: anchorMessageId,
    );
    return created.conversation;
  }

  /// `conversation.create`, answering whether [runSettings] also became the
  /// workspace's default (`workspace_default_set`: the first settings given
  /// to a root conversation of a workspace with none). Refused with
  /// `run_settings_unavailable` before anything is created when the
  /// workspace cannot run [runSettings].
  Future<({Conversation conversation, bool workspaceDefaultSet})>
  createReportingDefault({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    String? anchorMessageId,
  }) async {
    final data = await _client.call('conversation.create', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      'title': title,
      'mode': mode.toDbValue(),
      'run_settings': runSettings?.toJson(),
      'anchor_message_id': ?anchorMessageId,
    });
    return (
      conversation: _fromWire(
        (data['conversation'] as Map).cast<String, dynamic>(),
      ),
      workspaceDefaultSet: data['workspace_default_set'] == true,
    );
  }

  /// Sends `run_settings: null` explicitly when [runSettings] is null: the
  /// server reads that as "use the workspace default from the next run".
  @override
  Future<void> setRunSettings({
    required String workspaceId,
    required String conversationId,
    required RunSettings? runSettings,
  }) => setRunSettingsReportingDefault(
    workspaceId: workspaceId,
    conversationId: conversationId,
    runSettings: runSettings,
  );

  /// [setRunSettings], answering whether [runSettings] also became the
  /// workspace's default (`workspace_default_set`): the server does that
  /// for the first model picked on a root conversation of a workspace with
  /// no default, and never replaces one.
  Future<bool> setRunSettingsReportingDefault({
    required String workspaceId,
    required String conversationId,
    required RunSettings? runSettings,
  }) async {
    final data = await _client.call('conversation.setRunSettings', {
      'workspace_id': workspaceId,
      'conversation_id': conversationId,
      'run_settings': runSettings?.toJson(),
    });
    return data['workspace_default_set'] == true;
  }

  /// A conversation's instructions and skill selection come only from a
  /// pipeline step's Agent nodes, which the server resolves; no op sets them.
  @override
  Future<void> setAgentDefinition({
    required String workspaceId,
    required String conversationId,
    required String? instructions,
    required List<String>? skills,
  }) => throw UnsupportedError(
    'conversation instructions and skills are set host-side only',
  );

  @override
  Future<void> setMode({
    required String workspaceId,
    required String conversationId,
    required Mode mode,
  }) => _client.call('conversation.setMode', {
    'workspace_id': workspaceId,
    'conversation_id': conversationId,
    'mode': mode.toDbValue(),
  });

  @override
  Future<void> rename({
    required String workspaceId,
    required String conversationId,
    required String title,
  }) => _client.call('conversation.rename', {
    'workspace_id': workspaceId,
    'conversation_id': conversationId,
    'title': title,
  });

  /// [requestedByUserId] is not sent: the server takes it from the
  /// connection.
  @override
  Future<ConversationTitleSuggestion> suggestTitle({
    required String workspaceId,
    required String conversationId,
    String? requestedByUserId,
  }) async {
    final data = await _client.call('conversation.suggestTitle', {
      'workspace_id': workspaceId,
      'conversation_id': conversationId,
    });
    return ConversationTitleSuggestion(
      title: data['title'] as String?,
      unavailable: data['unavailable'] == true,
      empty: data['empty'] == true,
    );
  }

  @override
  Stream<Set<String>> watchGenerating({
    required String workspaceId,
    required String spaceId,
  }) => _client
      .subscribe('conversation.watchTitleGenerating', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
      })
      .map(
        (data) => {
          ...((data['conversation_ids'] as List?) ?? const [])
              .whereType<String>(),
        },
      );

  @override
  Future<void> setStatus({
    required String workspaceId,
    required String conversationId,
    required ConversationStatus status,
  }) => _client.call('conversation.archive', {
    'workspace_id': workspaceId,
    'conversation_id': conversationId,
    'reopen': status == ConversationStatus.active,
  });

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async {
    final data = await _client.call('conversation.getById', {
      'workspace_id': workspaceId,
      'conversation_id': conversationId,
    });
    final wire = data['conversation'];
    return wire is Map ? _fromWire(wire.cast<String, dynamic>()) : null;
  }

  @override
  Future<List<Conversation>> listForSpace({
    required String workspaceId,
    required String spaceId,
    bool rootsOnly = false,
  }) async {
    final data = await _client.call('conversation.list', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      if (rootsOnly) 'roots_only': true,
    });
    return _list(data);
  }

  /// Read from the parent's space list (`conversation.list`).
  @override
  Future<List<Conversation>> childrenOf({
    required String workspaceId,
    required String parentConversationId,
  }) async {
    final parent = await getById(
      workspaceId: workspaceId,
      conversationId: parentConversationId,
    );
    if (parent == null) {
      return const [];
    }
    final all = await listForSpace(
      workspaceId: workspaceId,
      spaceId: parent.spaceId,
    );
    return [
      for (final c in all)
        if (c.parentConversationId == parentConversationId) c,
    ]..sort(_oldestFirst);
  }

  /// Read from the root's space list (`conversation.list`).
  @override
  Future<List<Conversation>> treeOf({
    required String workspaceId,
    required String rootConversationId,
  }) async {
    final root = await getById(
      workspaceId: workspaceId,
      conversationId: rootConversationId,
    );
    if (root == null || root.isChild) {
      return const [];
    }
    final all = await listForSpace(
      workspaceId: workspaceId,
      spaceId: root.spaceId,
    );
    final byParent = <String, List<Conversation>>{};
    for (final c in all) {
      final parent = c.parentConversationId;
      if (parent != null) {
        (byParent[parent] ??= []).add(c);
      }
    }
    final descendants = <Conversation>[];
    var level = [root];
    while (level.isNotEmpty) {
      level = [for (final c in level) ...?byParent[c.id]];
      descendants.addAll(level);
    }
    return [root, ...descendants..sort(_oldestFirst)];
  }

  /// Walks up with `conversation.getById`.
  @override
  Future<Conversation?> rootOf({
    required String workspaceId,
    required String conversationId,
  }) async {
    var current = await getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    for (
      var hops = 0;
      current != null && hops <= Conversation.maxSpawnDepth;
      hops++
    ) {
      final parent = current.parentConversationId;
      if (parent == null) {
        return current;
      }
      current = await getById(workspaceId: workspaceId, conversationId: parent);
    }
    return null;
  }

  static int _oldestFirst(Conversation a, Conversation b) =>
      a.createdAt.compareTo(b.createdAt);

  /// Child conversations are created by the server's agent bus only.
  @override
  Future<Conversation> insertChildWithinCap({
    required Conversation child,
    required String rootConversationId,
    required int maxChildren,
  }) => throw UnsupportedError('child conversations are created host-side');

  /// A child's state is written by the server's agent bus only.
  @override
  Future<bool> setSubAgentState({
    required String workspaceId,
    required String conversationId,
    required Set<SubAgentState> from,
    required SubAgentState to,
  }) => throw UnsupportedError('child state is written host-side');

  /// Boot recovery is the server's.
  @override
  Future<List<Conversation>> listChildrenForWorkspace({
    required String workspaceId,
  }) => throw UnsupportedError('boot recovery is host-side');

  /// Boot recovery is the server's.
  @override
  Future<int> settleRunningChildrenAtBoot({required String workspaceId}) =>
      throw UnsupportedError('boot recovery is host-side');

  /// A client archives a root with [setStatus]; the server carries its tree.
  @override
  Future<List<String>> archiveTree({
    required String workspaceId,
    required String rootConversationId,
  }) => throw UnsupportedError('archive a root with setStatus');

  /// A client reopens a root with [setStatus]; the server carries its tree.
  @override
  Future<List<String>> reopenTree({
    required String workspaceId,
    required String rootConversationId,
  }) => throw UnsupportedError('reopen a root with setStatus');

  @override
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  }) => _client
      .subscribe('conversation.watchForSpace', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
      })
      .map(_list);

  @override
  Stream<List<ThreadSummary>> watchThreadSummaries({
    required String workspaceId,
    required String spaceId,
  }) => _client
      .subscribe('conversation.watchThreadSummaries', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
      })
      .map(
        (data) => decodeRows(
          ((data['threads'] as List?) ?? const [])
              .whereType<Map<Object?, Object?>>()
              .map((t) => t.cast<String, dynamic>()),
          _threadFromWire,
          what: 'thread summary',
        ),
      );

  static ThreadSummary _threadFromWire(Map<String, dynamic> m) => ThreadSummary(
    threadId: m['thread_id'] as String? ?? '',
    anchorMessageId: m['anchor_message_id'] as String? ?? '',
    title: m['title'] as String? ?? '',
    replyCount: (m['reply_count'] as num?)?.toInt() ?? 0,
    lastReplyAt: DateTime.tryParse(m['last_reply_at'] as String? ?? ''),
    participantIds: ((m['participant_ids'] as List?) ?? const [])
        .whereType<String>()
        .toList(growable: false),
  );
}
