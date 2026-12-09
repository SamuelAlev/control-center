import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/calendar_account_visibility.dart';
import 'package:test/test.dart';

import '../helpers/rebac_fixture.dart';

/// Which calendar accounts a member sees: the rule behind the account list
/// and behind what opening a month outside the stored window fetches.
void main() {
  late RebacFixture rebac;
  late DaoCalendarRepository calendars;

  CalendarAccount account(String id, String userId) => CalendarAccount(
    id: id,
    workspaceId: 'ws-1',
    userId: userId,
    providerId: 'google',
    accountEmail: '$id@example.com',
  );

  setUp(() async {
    rebac = await RebacFixture.open(members: _Members(), agents: _Agents());
    addTearDown(rebac.close);
    calendars = DaoCalendarRepository(rebac.dbs);
    await calendars.upsertAccount(account('acc-ada', 'ada'));
    await calendars.upsertAccount(account('acc-bob', 'bob'));
    await calendars.upsertAccount(account('acc-shared', ''));
  });

  Future<Set<String>> visibleTo(String userId) async =>
      visibleCalendarAccountIds(
        engine: rebac.engine,
        workspaceId: 'ws-1',
        userId: userId,
        accounts: await calendars.getAccounts('ws-1'),
      );

  test('a member sees their own account and the one nobody owns', () async {
    expect(await visibleTo('ada'), {'acc-ada', 'acc-shared'});
    expect(await visibleTo('bob'), {'acc-bob', 'acc-shared'});
  });

  test('a member with no account sees only the one nobody owns', () async {
    expect(await visibleTo('cy'), {'acc-shared'});
  });
}

class _Members implements WorkspaceMembershipRepository {
  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async =>
      WorkspaceMember(
        id: 'm-$userId',
        workspaceId: workspaceId,
        userId: userId,
        role: WorkspaceRole.member,
        joinedAt: DateTime.utc(2026),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Agents implements AgentRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
