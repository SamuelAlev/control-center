import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:control_center/di/providers.dart'
    show workspaceBudgetRepositoryProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The live budget of a workspace: its monthly limit, this month's spend and
/// whether the limit blocks now (`budget.watchForWorkspace`).
final workspaceBudgetProvider = StreamProvider.autoDispose
    .family<WorkspaceBudget, String>(
      (ref, workspaceId) => ref
          .watch(workspaceBudgetRepositoryProvider)
          .watch(workspaceId: workspaceId),
    );

/// Sets [workspaceId]'s monthly limit, or removes it with a null
/// [limitMicros]; [hardStop] is sent only when given. Throws when the
/// server refuses.
Future<WorkspaceBudget> setWorkspaceBudget(
  WidgetRef ref,
  String workspaceId, {
  required int? limitMicros,
  bool? hardStop,
}) => ref
    .read(workspaceBudgetRepositoryProvider)
    .set(
      workspaceId: workspaceId,
      limitMicros: limitMicros,
      hardStop: hardStop,
    );
