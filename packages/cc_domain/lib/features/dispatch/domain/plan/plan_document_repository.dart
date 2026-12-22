import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';

/// Stores the plans Plan mode delivers (`plan_documents`), one row per plan
/// revision id, scoped to its workspace.
abstract interface class PlanDocumentRepository {
  /// Inserts or replaces [doc].
  Future<void> upsert(PlanDocument doc);

  /// The plan [id] of [workspaceId], or null.
  Future<PlanDocument?> getById(String workspaceId, String id);

  /// The newest plan of [conversationId], or null.
  Future<PlanDocument?> latestForConversation(
    String workspaceId,
    String conversationId,
  );

  /// Watches the plan [id] of [workspaceId] (null once it is gone).
  Stream<PlanDocument?> watchById(String workspaceId, String id);

  /// Moves the plan [id] from a status in [from] to [to] in one conditional
  /// write. Returns whether it moved: false when the plan is gone or its
  /// status is not in [from] (someone decided it first).
  Future<bool> setStatus(
    String workspaceId,
    String id, {
    required Set<PlanDocumentStatus> from,
    required PlanDocumentStatus to,
  });
}
