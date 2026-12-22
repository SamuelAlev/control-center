import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Names one plan: the workspace, the conversation it was delivered in and
/// the plan's id.
typedef PlanKey = ({String workspaceId, String conversationId, String planId});

/// The plan [PlanKey] names, live (`messaging.planById`): its status moves
/// from proposed to approved, rejected or superseded without a new message
/// in the feed. Null when the plan is gone.
final planDocumentProvider = StreamProvider.autoDispose
    .family<PlanDocument?, PlanKey>(
      (ref, key) => ref
          .watch(planRepositoryProvider)
          .watchById(
            workspaceId: key.workspaceId,
            conversationId: key.conversationId,
            planId: key.planId,
          ),
    );
