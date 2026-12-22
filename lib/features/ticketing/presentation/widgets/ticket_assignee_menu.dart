import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_visuals.dart';
import 'package:control_center/features/ticketing/providers/ticket_assignee_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The body of an assignee picker: "Unassigned", then the workspace's
/// people (the current person first, as "You"). A ticket is assigned to a
/// person; work an AI does on it is started with "Start with AI".
class TicketAssigneeMenu extends ConsumerWidget {
  /// Creates a [TicketAssigneeMenu].
  const TicketAssigneeMenu({
    super.key,
    required this.workspaceId,
    required this.selectedUserId,
    required this.onPick,
    this.avatarSize = 18,
  });

  /// The workspace whose people are offered.
  final String workspaceId;

  /// The current assignee, or null when unassigned. Ignored when
  /// [onPick] edits several tickets at once; pass null then.
  final String? selectedUserId;

  /// Called with the picked person's user id, or null for "Unassigned".
  final ValueChanged<String?> onPick;

  /// The avatar size of each row.
  final double avatarSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final me = ref.watch(currentUserIdProvider);
    final people = ref.watch(ticketAssigneesProvider(workspaceId));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CcTile(
            key: const ValueKey('ticket-assignee-none'),
            leading: TicketAssigneeAvatar(name: null, size: avatarSize),
            title: l10n.unassigned,
            onTap: () => onPick(null),
          ),
          if (people.isNotEmpty) const CcDivider(),
          for (final person in people)
            CcTile(
              key: ValueKey('ticket-assignee-${person.userId}'),
              selected: person.userId == selectedUserId,
              leading: TicketAssigneeAvatar(
                name: ticketAssigneeOptionLabel(l10n, person, me: me),
                size: avatarSize,
              ),
              title: ticketAssigneeOptionLabel(l10n, person, me: me),
              trailing: person.userId == selectedUserId
                  ? const Icon(AppIcons.check, size: 16)
                  : null,
              onTap: () => onPick(person.userId),
            ),
        ],
      ),
    );
  }
}
