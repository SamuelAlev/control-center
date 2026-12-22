import 'package:cc_domain/cc_domain.dart' show WorkspaceMemberDto;
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

/// The signed-in person in the ticketing widget tests.
const String kTicketTestMe = 'u-me';

/// A workspace member named [name] with the user id [userId].
WorkspaceMemberDto ticketTestMember(String userId, String name) =>
    WorkspaceMemberDto(
      id: 'm-$userId',
      workspaceId: 'ws1',
      userId: userId,
      role: 'member',
      displayName: name,
    );

/// The people a ticket can be assigned to in a test: the signed-in person
/// ([kTicketTestMe], "Sam") and [others].
List<Override> ticketPeopleOverrides({
  List<WorkspaceMemberDto> others = const [],
}) => [
  currentUserIdProvider.overrideWithValue(kTicketTestMe),
  workspaceMembersProvider.overrideWith(
    (ref, workspaceId) =>
        Stream.value([ticketTestMember(kTicketTestMe, 'Sam'), ...others]),
  ),
];
