import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_infra/cc_infra.dart'
    show SpaceMemoryAttachmentReaderService, SpaceMemoryService;
import 'package:cc_mcp/cc_mcp.dart'
    show
        AttachToSpaceMemoryTool,
        DetachFromSpaceMemoryTool,
        ReadSpaceMemoryTool,
        UpdateSpaceMemoryTool;
import 'package:cc_persistence/cc_persistence.dart'
    show DaoSpaceMemoryRepository, WorkspaceDatabaseManager;

/// A space gate as one person: throws an `AppException` when [userId] may
/// not do what the gate guards in [spaceId] of [workspaceId].
typedef SpaceGate =
    Future<void> Function(String workspaceId, String userId, String spaceId);

/// The memory of each space as the server wires it: one [service] behind a
/// person's `spaceMemory.*` ops, a run's four space memory tools and the
/// memory section of every run's prompt, so their gates cannot differ.
///
/// Reading needs the space read gate; changing needs `post` on the space as
/// well. A run that acts for nobody passes no person: the service lets
/// such a run read its own conversation's space (resolved from the run,
/// never an argument) and refuses it every change
/// (`space_memory_requires_person`).
final class ServerSpaceMemory {
  ServerSpaceMemory._(this.service, this._requireWrite);

  /// Builds the service over the memory tables, with the attachment reader
  /// over [tickets], [documents] and ReBAC, and the gates [requireSpaceRead]
  /// and [requireSpacePost].
  factory ServerSpaceMemory.build({
    required WorkspaceDatabaseManager dbs,
    required TicketRepository tickets,
    required DocumentRepository documents,
    required RebacEngine rebac,
    required RebacRepository tuples,
    required MessagingRepository spaces,
    required ConversationRepository conversations,
    required SpaceGate requireSpaceRead,
    required SpaceGate requireSpacePost,
  }) {
    Future<void> requireWrite(
      String workspaceId,
      String userId,
      String spaceId,
    ) async {
      await requireSpaceRead(workspaceId, userId, spaceId);
      await requireSpacePost(workspaceId, userId, spaceId);
    }

    final service = SpaceMemoryService(
      memories: DaoSpaceMemoryRepository(dbs),
      reader: SpaceMemoryAttachmentReaderService(
        tickets: tickets,
        documents: documents,
        rebac: rebac,
        tuples: tuples,
      ),
      spaces: spaces,
      conversations: conversations,
      access:
          ({
            required workspaceId,
            required spaceId,
            required userId,
            required write,
          }) async {
            if (userId == null) {
              return;
            }
            await (write ? requireWrite : requireSpaceRead)(
              workspaceId,
              userId,
              spaceId,
            );
          },
    );
    return ServerSpaceMemory._(service, requireWrite);
  }

  /// The one space memory service.
  final SpaceMemoryService service;

  final SpaceGate _requireWrite;

  /// Whether [userId] may change the memory of [spaceId]: the `can_edit` of
  /// every memory a person's op answers with.
  Future<bool> canEdit(
    String workspaceId,
    String userId,
    String spaceId,
  ) async {
    try {
      await _requireWrite(workspaceId, userId, spaceId);
      return true;
    } on AppException {
      return false;
    }
  }

  /// Registers the run's tools on [registry]: they read and change the
  /// memory of the run's own space, as the run's person.
  void registerTools(McpToolRegistry registry) => registry
    ..register(ReadSpaceMemoryTool(memory: service))
    ..register(UpdateSpaceMemoryTool(memory: service))
    ..register(AttachToSpaceMemoryTool(memory: service))
    ..register(DetachFromSpaceMemoryTool(memory: service));
}
