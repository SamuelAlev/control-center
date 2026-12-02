import 'package:cc_domain/cc_domain.dart'
    show RpcErrorCodes, UserDto, WorkspaceMemberDto;
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/remove_member_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../helpers/fake_rpc_client.dart';
import '../../../../../../helpers/test_wrap.dart';

void main() {
  WorkspaceMemberDto member(String userId, String role) => WorkspaceMemberDto(
    id: 'm-$userId',
    workspaceId: 'ws-1',
    userId: userId,
    role: role,
  );
  UserDto user(String id, String name) =>
      UserDto(id: id, handle: id, displayName: name);

  /// The `members.remove` calls the dialog made.
  late List<Map<String, dynamic>> removals;

  /// How many documents the server says only the member owns; each call
  /// takes the next answer (the last one repeats).
  late List<int> impact;
  late bool refuseOnce;

  FakeRpcHost host() {
    final host = FakeRpcHost();
    host.onCall = (op, args) {
      if (op == 'members.removalImpact') {
        final count = impact.length > 1 ? impact.removeAt(0) : impact.first;
        return {'documents': count};
      }
      if (op == 'members.remove') {
        removals.add(Map.of(args));
        if (refuseOnce) {
          refuseOnce = false;
          throw RemoteRpcException(
            RpcErrorCodes.validation,
            'needs an owner',
            const {'kind': 'documents_need_owner'},
          );
        }
        return {'ok': true};
      }
      throw StateError('unexpected op $op');
    };
    return host;
  }

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          rpcClientProvider.overrideWithValue(host().client()),
          currentUserIdProvider.overrideWithValue('u-admin'),
          workspaceMembersProvider('ws-1').overrideWith(
            (ref) => Stream.value([
              member('u-admin', 'admin'),
              member('u-leaving', 'member'),
              member('u-zoe', 'member'),
              member('u-viewer', 'viewer'),
              member('u-guest', 'guest'),
            ]),
          ),
          usersByIdProvider.overrideWith(
            (ref) => Stream.value({
              'u-admin': user('u-admin', 'Ada Admin'),
              'u-leaving': user('u-leaving', 'Riley Chen'),
              'u-zoe': user('u-zoe', 'Zoe Park'),
              'u-viewer': user('u-viewer', 'Vic Viewer'),
              'u-guest': user('u-guest', 'Gus Guest'),
            }),
          ),
        ],
        child: testWrapWithToastOverlay(
          Builder(
            builder: (context) => CcButton(
              onPressed: () => showRemoveMemberDialog(
                context,
                workspaceId: 'ws-1',
                userId: 'u-leaving',
                memberName: 'Riley Chen',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  setUp(() {
    removals = [];
    impact = [0];
    refuseOnce = false;
  });

  testWidgets('a member who owns nothing alone is removed without a new '
      'owner being asked for', (tester) async {
    await open(tester);

    expect(find.byType(CcSelect<String>), findsNothing);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(removals, hasLength(1));
    expect(removals.single['user_id'], 'u-leaving');
    expect(removals.single.containsKey('document_owner_id'), isFalse);
    expect(find.byType(RemoveMemberDialog), findsNothing);
  });

  testWidgets('a member who alone owns documents is removed only with a new '
      'owner, the person removing them unless another is picked', (
    tester,
  ) async {
    impact = [3];
    await open(tester);

    expect(
      find.text(
        'Riley Chen is the only owner of 3 documents. Choose who takes them '
        'over.',
      ),
      findsOneWidget,
    );
    final select = tester.widget<CcSelect<String>>(
      find.byType(CcSelect<String>),
    );
    expect(select.value, 'u-admin');
    // The leaving member, viewers and guests cannot take documents over.
    expect(
      [for (final o in select.options) o.label],
      ['Ada Admin', 'Zoe Park'],
    );

    select.onChanged('u-zoe');
    await tester.pump();
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(removals.single['document_owner_id'], 'u-zoe');
    expect(find.byType(RemoveMemberDialog), findsNothing);
  });

  testWidgets('a document that became theirs alone after the dialog opened '
      'is asked about instead of failing', (tester) async {
    impact = [0, 1];
    refuseOnce = true;
    await open(tester);

    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    // Refused: the dialog stays and now asks.
    expect(find.byType(RemoveMemberDialog), findsOneWidget);
    expect(
      find.text(
        'Riley Chen is the only owner of 1 document. Choose who takes it '
        'over.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(removals, hasLength(2));
    expect(removals.last['document_owner_id'], 'u-admin');
    expect(find.byType(RemoveMemberDialog), findsNothing);
  });
}
