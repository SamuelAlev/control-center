import 'dart:convert';

import 'package:cc_data/src/run_refusals.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// A Plan-mode conversation's plans over the RPC client: the live plan a
/// conversation's plan bubble and plan tab show (`messaging.planById`), and
/// the person's decision on it (`messaging.approvePlan`,
/// `messaging.rejectPlan`). Refining a plan is a reply in the conversation
/// (`dispatch.refinePlan`).
///
/// Every call names the workspace, the conversation the plan was delivered
/// in and the plan: the server checks the space and that the plan belongs
/// to that conversation.
class RpcPlanRepository {
  /// Creates the repository over [_client].
  RpcPlanRepository(this._client);

  final RemoteRpcClient _client;

  /// The plan [planId] of [conversationId], live; null when it is gone.
  Stream<PlanDocument?> watchById({
    required String workspaceId,
    required String conversationId,
    required String planId,
  }) => _client
      .subscribe('messaging.planById', {
        'workspace_id': workspaceId,
        'conversation_id': conversationId,
        'plan_id': planId,
      })
      .map((data) => planFromWire(data['plan']));

  /// Approves the proposed plan [planId]: the conversation leaves Plan mode
  /// and its own agent starts carrying the plan out. Returns that run's id,
  /// or null when the run could not start (a system row in the conversation
  /// says why).
  Future<String?> approve({
    required String workspaceId,
    required String conversationId,
    required String planId,
  }) async {
    final data = await _client.callForRun('messaging.approvePlan', {
      'workspace_id': workspaceId,
      'conversation_id': conversationId,
      'plan_id': planId,
    });
    return data['run_id'] as String?;
  }

  /// Rejects the proposed plan [planId], with the person's [reason] when
  /// they gave one. No run starts.
  Future<void> reject({
    required String workspaceId,
    required String conversationId,
    required String planId,
    String? reason,
  }) => _client.call('messaging.rejectPlan', {
    'workspace_id': workspaceId,
    'conversation_id': conversationId,
    'plan_id': planId,
    if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim(),
  });

  /// Decodes one plan on the wire (`plan_json` holds the body), or null for
  /// anything that is not a plan map.
  static PlanDocument? planFromWire(Object? raw) {
    if (raw is! Map) {
      return null;
    }
    final w = raw.cast<String, dynamic>();
    return PlanDocument.fromBody(
      id: w['id'] as String,
      workspaceId: w['workspace_id'] as String? ?? '',
      conversationId: w['conversation_id'] as String? ?? '',
      body: _decodeBody(w['plan_json'] as String? ?? '{}'),
      status: PlanDocumentStatus.fromName(w['status'] as String?),
      revision: (w['revision'] as num?)?.toInt() ?? 1,
      createdAt:
          DateTime.tryParse(w['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt:
          DateTime.tryParse(w['updated_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  static Map<String, dynamic> _decodeBody(String raw) {
    try {
      final map = jsonDecode(raw);
      return map is Map<String, dynamic> ? map : const {};
    } on FormatException {
      return const {};
    }
  }
}
