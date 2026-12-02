import 'package:cc_domain/core/domain/ports/mode_resolver.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_persistence/database/daos/conversation_dao.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';

/// [ModeResolver] backed by the conversation DAO.
///
/// One primary-key lookup on `conversations` per dispatch, in the database
/// file of the workspace the dispatch belongs to. A dispatch attached to no
/// conversation (a CLI one-shot) resolves to [Mode.chat], and so does an id
/// that names no conversation of this workspace: a conversation of another
/// workspace, or a space id, simply is not in this table.
class DbModeResolver implements ModeResolver {
  /// Creates a new [DbModeResolver] over the per-workspace databases.
  DbModeResolver(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  ConversationDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).conversationDao;

  @override
  Future<Mode> resolveForConversation(
    String workspaceId,
    String? conversationId,
  ) async {
    if (conversationId == null || conversationId.isEmpty) {
      return Mode.chat;
    }
    final row = await _dao(workspaceId).getById(workspaceId, conversationId);
    if (row == null) {
      return Mode.chat;
    }
    return Mode.fromDbValue(row.mode);
  }
}
