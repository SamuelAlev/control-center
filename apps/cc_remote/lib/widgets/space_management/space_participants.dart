import 'package:cc_domain/cc_domain.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/widgets/space_management/space_controls.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The people of the space: workspace members picked as participants.
class SpaceParticipants extends ConsumerWidget {
  const SpaceParticipants({
    required this.workspaceId,
    required this.members,
    required this.participants,
    required this.selectedPeople,
    required this.selfId,
    required this.editing,
    required this.enabled,
    required this.onHuman,
    super.key,
  });

  final String workspaceId;
  final List<WorkspaceMemberDto> members;
  final List<SpaceParticipantDto> participants;
  final Set<String> selectedPeople;
  final String? selfId;
  final bool editing;
  final bool enabled;
  final ValueChanged<String> onHuman;

  bool _has(String userId) =>
      participants.any((participant) => participant.userId == userId);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final users = ref.watch(remoteUsersProvider).value ?? const {};
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final scopedMembers = members.where(
      (member) => member.workspaceId == workspaceId,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SpaceHeading(l10n.mobileSpacesMembers),
        if (scopedMembers.isEmpty)
          Text(
            l10n.mobileSpacesNoMembers,
            style: TextStyle(color: tokens.textSecondary),
          ),
        for (final member in scopedMembers)
          SpacePick(
            switch ((member.displayName, users[member.userId]?.handle)) {
              (final name?, _) when name.isNotEmpty => name,
              (_, final handle?) when handle.isNotEmpty => '@$handle',
              _ => l10n.teammate,
            },
            editing
                ? _has(member.userId)
                : member.userId == selfId ||
                      selectedPeople.contains(member.userId),
            enabled && member.userId != selfId
                ? () => onHuman(member.userId)
                : null,
            // Named by display name, a person is told apart by username.
            username: switch (users[member.userId]?.handle) {
              final handle?
                  when handle.isNotEmpty &&
                      (member.displayName?.isNotEmpty ?? false) =>
                handle,
              _ => null,
            },
          ),
      ],
    );
  }
}
