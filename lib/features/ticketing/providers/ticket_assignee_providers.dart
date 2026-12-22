import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A person a ticket can be assigned to.
typedef TicketAssignee = ({String userId, String name});

/// The people a ticket in a workspace can be assigned to: the workspace's
/// members, the current person first, then the rest by name. Empty while the
/// members load.
final ticketAssigneesProvider = Provider.autoDispose
    .family<List<TicketAssignee>, String>((ref, workspaceId) {
      final me = ref.watch(currentUserIdProvider);
      final members =
          ref.watch(workspaceMembersProvider(workspaceId)).value ?? const [];
      final people = [
        for (final m in members)
          (
            userId: m.userId,
            name: switch (m.displayName?.trim()) {
              final name? when name.isNotEmpty => name,
              _ => m.email ?? m.userId,
            },
          ),
      ];
      people.sort((a, b) {
        if (a.userId == me) {
          return -1;
        }
        if (b.userId == me) {
          return 1;
        }
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });
      return people;
    });

/// The name of each person in a workspace, by user id, for showing a
/// ticket's assignee.
final ticketAssigneeNamesProvider = Provider.autoDispose
    .family<Map<String, String>, String>(
      (ref, workspaceId) => {
        for (final person in ref.watch(ticketAssigneesProvider(workspaceId)))
          person.userId: person.name,
      },
    );

/// The name to show for [ticket]'s assignee: "You" for the current person
/// [me], the member's name from [names], else the stored id. Null when the
/// ticket is unassigned.
String? ticketAssigneeLabel(
  AppLocalizations l10n,
  Ticket ticket, {
  required String? me,
  required Map<String, String> names,
}) {
  final id = ticket.assignedUserId;
  if (id == null) {
    return null;
  }
  if (id == me) {
    return l10n.messageAuthorYou;
  }
  return names[id] ?? id;
}

/// [person]'s label in an assignee picker: "You" for the current person.
String ticketAssigneeOptionLabel(
  AppLocalizations l10n,
  TicketAssignee person, {
  required String? me,
}) => person.userId == me ? l10n.messageAuthorYou : person.name;
