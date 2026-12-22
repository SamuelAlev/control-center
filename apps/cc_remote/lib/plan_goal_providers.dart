import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/goal_run_view.dart';
import 'package:cc_remote/conversation_progress_providers.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/work_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The plan [planId] the conversation of [scope] delivered, live; null when
/// it is gone. A subscription names the active workspace explicitly, so
/// changing workspaces tears the old stream down.
final phonePlanProvider = StreamProvider.autoDispose
    .family<PlanDocument?, ({ProgressScope scope, String planId})>((ref, key) {
      final client = ref.watch(rpcClientProvider).value;
      final active = ref.watch(activeWorkspaceIdProvider).value;
      if (client == null || active != key.scope.workspaceId) {
        return const Stream.empty();
      }
      return RpcPlanRepository(client).watchById(
        workspaceId: key.scope.workspaceId,
        conversationId: key.scope.conversationId,
        planId: key.planId,
      );
    });

final phoneWorkspaceGoalsProvider = StreamProvider.autoDispose
    .family<List<GoalRunView>, String>((ref, workspaceId) {
      final repo = ref.watch(phoneGoalRunsRepositoryProvider);
      final active = ref.watch(activeWorkspaceIdProvider).value;
      if (repo == null || active != workspaceId) return const Stream.empty();
      return repo.watchForWorkspace(workspaceId);
    });

/// One conversation's goals, over the conversation watch rather than the
/// workspace inventory. Each carries the server's per-viewer `canResume`.
final phoneConversationGoalsProvider = StreamProvider.autoDispose
    .family<List<GoalRunView>, ({String workspaceId, String conversationId})>((
      ref,
      key,
    ) {
      final repo = ref.watch(phoneGoalRunsRepositoryProvider);
      final active = ref.watch(activeWorkspaceIdProvider).value;
      if (repo == null || active != key.workspaceId) {
        return const Stream.empty();
      }
      return repo.watchForConversation(key.workspaceId, key.conversationId);
    });
