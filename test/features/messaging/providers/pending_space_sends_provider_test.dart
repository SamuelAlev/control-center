import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/conversation_pane.dart';
import 'package:control_center/features/messaging/presentation/widgets/pending_space_sends_list.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/pending_space_sends_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/test_wrap.dart';

const _ws = 'ws-1';
const _spaceId = 'space-1';

Space _space(SpaceProvisioningStatus status) => Space(
  id: _spaceId,
  name: 'Space',
  workspaceId: _ws,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  provisioningStatus: status,
);

class _Sent {
  _Sent(this.content, this.conversationId);
  final String content;
  final String? conversationId;
}

class _FakeMessaging implements MessagingPort {
  final sent = <_Sent>[];
  Object? failWith;

  @override
  Future<void> sendAndDispatch(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    List<StructuredMention>? structuredMentions,
    List<EntityRef>? entityRefs,
    Map<String, dynamic>? metadata,
  }) async {
    final failure = failWith;
    if (failure != null) {
      throw failure;
    }
    sent.add(_Sent(content, conversationId));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ActiveWorkspace extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => _ws;
}

void main() {
  late StreamController<List<Space>> spaces;
  late _FakeMessaging messaging;
  late ProviderContainer container;

  setUp(() {
    spaces = StreamController<List<Space>>.broadcast();
    messaging = _FakeMessaging();
    container = ProviderContainer(
      overrides: [
        activeWorkspaceIdProvider.overrideWith(_ActiveWorkspace.new),
        workspaceSpacesProvider(_ws).overrideWith((ref) => spaces.stream),
        messagingServiceProvider.overrideWithValue(messaging),
      ],
    );
    // Teardowns run last-in first-out: the container lets go of the stream
    // before it closes, or the close waits on a listener that never leaves.
    addTearDown(spaces.close);
    addTearDown(container.dispose);
  });

  // What the running app always has: the root's permanent watch on the flush
  // sink (the only listener these tests give the queue unless one says
  // otherwise), and the space list on screen in the sidebar, so its latest
  // value is held. Called from inside each test rather than `setUp`, so the
  // stream is subscribed in the test's own zone.
  void startApp() {
    container
      ..listen(pendingSpaceSendsFlushProvider, (_, _) {})
      ..listen(workspaceSpacesProvider(_ws), (_, _) {});
  }

  Future<void> emit(SpaceProvisioningStatus status) async {
    spaces.add([_space(status)]);
    await pumpEventQueue();
  }

  void park(String content, {String conversationId = 'conv-1'}) => container
      .read(pendingSpaceSendsProvider(_spaceId).notifier)
      .enqueue(
        content: content,
        workspaceId: _ws,
        conversationId: conversationId,
      );

  List<PendingSpaceSend> parked() =>
      container.read(pendingSpaceSendsProvider(_spaceId));

  test('a message parked with nothing on screen watching the queue still '
      'sends when the space becomes ready', () async {
    startApp();
    // Only the composer's `ref.read` touches the queue: the pane that shows
    // it is hidden or gone. The queue used to listen for `ready` itself, and
    // Riverpod pauses a provider's listeners while nothing watches it.
    await emit(SpaceProvisioningStatus.provisioning);
    park('hello');
    await pumpEventQueue();
    expect(messaging.sent, isEmpty);

    await emit(SpaceProvisioningStatus.ready);

    expect(messaging.sent.map((s) => s.content), ['hello']);
    expect(parked(), isEmpty);
  });

  test('a parked message lands in the conversation it was typed in', () async {
    startApp();
    await emit(SpaceProvisioningStatus.provisioning);
    park('hello', conversationId: 'conv-7');

    await emit(SpaceProvisioningStatus.ready);

    expect(messaging.sent.single.conversationId, 'conv-7');
  });

  test('a space that became ready before the message was parked drains at '
      'once', () async {
    startApp();
    await emit(SpaceProvisioningStatus.ready);
    park('hello');
    await pumpEventQueue();

    expect(messaging.sent.map((s) => s.content), ['hello']);
  });

  test('a space the stream has not delivered is not ready', () async {
    startApp();
    park('hello');
    await pumpEventQueue();

    expect(messaging.sent, isEmpty);
    expect(parked(), hasLength(1));
  });

  test('a failed or stopped preparation holds the queue until a retry '
      'succeeds', () async {
    startApp();
    await emit(SpaceProvisioningStatus.provisioning);
    park('hello');
    await emit(SpaceProvisioningStatus.failed);
    expect(messaging.sent, isEmpty);

    await emit(SpaceProvisioningStatus.provisioning);
    await emit(SpaceProvisioningStatus.ready);

    expect(messaging.sent.map((s) => s.content), ['hello']);
  });

  test('a send that fails keeps its message parked with the reason, in '
      'order, and a retry sends it', () async {
    startApp();
    await emit(SpaceProvisioningStatus.provisioning);
    park('first');
    park('second');
    messaging.failWith = StateError('offline');

    await emit(SpaceProvisioningStatus.ready);

    expect(messaging.sent, isEmpty);
    expect(parked().map((p) => p.content), ['first', 'second']);
    expect(parked().first.failure, isStateError);
    expect(parked().last.failure, isNull);

    messaging.failWith = null;
    await container.read(pendingSpaceSendsProvider(_spaceId).notifier).flush();

    expect(messaging.sent.map((s) => s.content), ['first', 'second']);
    expect(parked(), isEmpty);
  });

  test('a removed message is never sent', () async {
    startApp();
    await emit(SpaceProvisioningStatus.provisioning);
    park('first');
    park('second');
    container
        .read(pendingSpaceSendsProvider(_spaceId).notifier)
        .remove(parked().first);

    await emit(SpaceProvisioningStatus.ready);

    expect(messaging.sent.map((s) => s.content), ['second']);
  });

  for (final direction in TextDirection.values) {
    testWidgets('the strip shows a parked message, then the failure and a '
        'working retry (${direction.name})', (tester) async {
      startApp();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: testWrap(
            const Column(
              children: [
                SpaceProvisioningBanner(spaceId: _spaceId),
                PendingSpaceSendsList(
                  spaceId: _spaceId,
                  conversationId: 'conv-1',
                ),
              ],
            ),
            textDirection: direction,
          ),
        ),
      );
      spaces.add([_space(SpaceProvisioningStatus.provisioning)]);
      await tester.pump();
      await tester.pump();

      park('hello there');
      park('for another conversation', conversationId: 'conv-2');
      await tester.pump();
      expect(find.text('hello there'), findsOneWidget);
      expect(find.text('for another conversation'), findsNothing);
      expect(find.text('Retry'), findsNothing);

      messaging.failWith = StateError('offline');
      spaces.add([_space(SpaceProvisioningStatus.ready)]);
      await tester.pump();
      await tester.pump();
      await tester.pump();
      expect(find.text('hello there'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      messaging.failWith = null;
      await tester.tap(find.text('Retry'));
      await tester.pump();
      await tester.pump();
      expect(messaging.sent.map((s) => s.content), [
        'hello there',
        'for another conversation',
      ]);
      expect(find.text('hello there'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
