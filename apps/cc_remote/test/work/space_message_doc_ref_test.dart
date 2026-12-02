@TestOn('browser')
library;

import 'package:cc_domain/cc_domain.dart' show MessageDto, UserDto;
import 'package:cc_remote/widgets/messaging/space_message_tile.dart';
import 'package:flutter_test/flutter_test.dart';

import 'work_test_host.dart';

MessageDto _mine(String content) => MessageDto(
  id: 'm1',
  content: content,
  senderId: 'u1',
  senderType: 'user',
  messageType: 'text',
  spaceId: 's1',
  conversationId: 'c1',
);

final _users = {'u1': UserDto(id: 'u1', handle: 'sam', displayName: 'Sam')};

void main() {
  WorkRpcHost? host;
  WorkRpcHost rpc() => host ??= WorkRpcHost();

  setUp(() => host = null);
  tearDown(() => host?.close());

  Future<void> pump(WidgetTester tester, String content) => pumpWork(
    tester,
    SpaceMessageTile(
      message: _mine(content),
      workspaceId: ws,
      myUserId: 'u1',
      users: _users,
    ),
    overrides: workOverrides(rpc()),
  );

  testWidgets('a document mention reads as its title, never the raw token', (
    tester,
  ) async {
    await pump(tester, 'see @[doc:d-1:API Spec] before merging');
    expect(find.textContaining('see API Spec before merging'), findsOneWidget);
    expect(find.textContaining('@[doc:'), findsNothing);
  });

  testWidgets('file and document mentions on one line both read as names', (
    tester,
  ) async {
    await pump(tester, 'compare @[file:shot.png] with @[doc:d-1:API Spec]');
    expect(
      find.textContaining('compare shot.png with API Spec'),
      findsOneWidget,
    );
    expect(find.textContaining('@['), findsNothing);
  });
}
