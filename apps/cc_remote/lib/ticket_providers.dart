import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart' show UserDto, WorkspaceMemberDto;
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/space_management_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The server-owned workspace ticket provider, never a device-wide preference.
/// A workspace with no configured provider uses the domain's local default.
final mobileTicketProvider = StreamProvider.family<TicketProvider, String>((
  ref,
  workspaceId,
) async* {
  final client = await ref.watch(rpcClientProvider.future);
  yield* RemoteWorkspaceSettingsRepository(client).watchAll(workspaceId).map((
    settings,
  ) {
    final raw = settings['ticketing_provider'];
    if (raw != null && !TicketProvider.values.any((p) => p.name == raw)) {
      throw StateError('Unsupported workspace ticket provider: $raw');
    }
    return TicketProvider.fromStorage(raw);
  });
});

/// A person a ticket can be assigned to: a member of the active workspace.
typedef TicketAssignee = ({String userId, String name});

/// The members of the active workspace a ticket can be assigned to, named by
/// their display name (else `@username`, else their id). Tickets are assigned
/// to people only.
final ticketAssigneesProvider = Provider<AsyncValue<List<TicketAssignee>>>((
  ref,
) {
  final workspaceId = ref.watch(activeWorkspaceIdProvider).value;
  if (workspaceId == null) return const AsyncData([]);
  final users = ref.watch(remoteUsersProvider).value ?? const {};
  return ref.watch(remoteSpaceMembersProvider(workspaceId)).whenData((members) {
    final out = [
      for (final member in members)
        if (member.workspaceId.isEmpty || member.workspaceId == workspaceId)
          (
            userId: member.userId,
            name: _personName(member, users[member.userId]),
          ),
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return out;
  });
});

/// Assignee display names of the active workspace keyed by user id.
final ticketAssigneeNamesProvider = Provider<Map<String, String>>((ref) {
  final assignees = ref.watch(ticketAssigneesProvider).value ?? const [];
  return {for (final a in assignees) a.userId: a.name};
});

String _personName(WorkspaceMemberDto member, UserDto? user) {
  final display = member.displayName?.trim();
  if (display != null && display.isNotEmpty) return display;
  if (user != null && user.displayName.trim().isNotEmpty) {
    return user.displayName.trim();
  }
  if (user != null && user.handle.isNotEmpty) return '@${user.handle}';
  return member.userId;
}
