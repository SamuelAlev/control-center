@TestOn('browser')
library;

import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_remote/conversation_feed.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _workspace = 'workspace/one';
const _space = 'space with / and ?';

class _RouteHost {
  _RouteHost() {
    final (server, channel) = InProcessRpcChannel.pair();
    this.server = server;
    client = RemoteRpcClient(channel);
    server.incoming.listen(_answer);
    client.start();
  }

  late final RemoteRpcChannelPort server;
  late final RemoteRpcClient client;
  final conversations = <String, Map<String, dynamic>>{};
  final messages = <String, Map<String, dynamic>>{};
  final calls = <({String op, Map<String, dynamic> args})>[];

  /// What `conversation.list` answers.
  final listed = <Map<String, dynamic>>[];

  /// The `data.kind` `conversation.ensure` is refused with, or null.
  String? ensureRefusal;

  void _answer(Map<String, dynamic> frame) {
    final id = frame['id'];
    if (id == null) return;
    final method = frame['method'];
    if (method != RpcMethods.repoCall) {
      unawaited(
        server.send({
          'jsonrpc': '2.0',
          'id': id,
          'result': {'capabilities': <String, dynamic>{}},
        }),
      );
      return;
    }
    final params = (frame['params'] as Map).cast<String, dynamic>();
    final op = params['op'] as String;
    final args = (params['args'] as Map).cast<String, dynamic>();
    calls.add((op: op, args: args));
    if (op == 'conversation.ensure' && ensureRefusal != null) {
      unawaited(
        server.send({
          'jsonrpc': '2.0',
          'id': id,
          'error': {
            'code': -32602,
            'message': 'refused',
            'data': {'kind': ensureRefusal},
          },
        }),
      );
      return;
    }
    final data = switch (op) {
      'conversation.getById' => {
        'conversation': conversations[args['conversation_id']],
      },
      'messaging.getMessageById' => {'message': messages[args['message_id']]},
      'conversation.list' => {'conversations': listed},
      'conversation.ensure' => {
        'conversation': _conversation('minted', archived: false),
      },
      _ => throw StateError('Unexpected route operation $op'),
    };
    unawaited(
      server.send({
        'jsonrpc': '2.0',
        'id': id,
        'result': {'op': op, 'data': data},
      }),
    );
  }

  Future<void> close() => server.close();
}

Map<String, dynamic> _conversation(
  String id, {
  String workspace = _workspace,
  String space = _space,
  bool archived = false,
  String? archivedAt,
}) => {
  'id': id,
  'workspace_id': workspace,
  'space_id': space,
  'title': 'Real conversation',
  'status': archived ? 'archived' : 'active',
  'archived_at': ?archivedAt,
  'created_at': '2026-12-01T10:00:00.000Z',
};

SpaceDto _spaceDto({required bool archived}) => SpaceDto(
  id: _space,
  name: 'Space',
  workspaceId: _workspace,
  provisioningStatus: 'ready',
  kind: 'chat',
  archivedAt: archived ? DateTime.utc(2026, 12, 3) : null,
);

Map<String, dynamic> _message(
  String id, {
  String? conversation = 'thread-9',
  String space = _space,
}) => {
  'id': id,
  'space_id': space,
  'conversation_id': ?conversation,
  'sender_id': 'owner',
  'sender_type': 'user',
  'content': 'Read me',
};

void main() {
  late _RouteHost host;
  late ProviderContainer container;
  var spaces = <SpaceDto>[];

  setUp(() async {
    spaces = [];
    host = _RouteHost();
    container = ProviderContainer(
      overrides: [
        rpcClientProvider.overrideWith((ref) => Stream.value(host.client)),
        activeWorkspaceIdProvider.overrideWith(
          (ref) => Stream.value(_workspace),
        ),
        spacesProvider.overrideWith((ref) => Stream.value(spaces)),
      ],
    );
    container.listen(rpcClientProvider, (_, _) {});
    container.listen(activeWorkspaceIdProvider, (_, _) {});
    await container.read(rpcClientProvider.future);
    await container.read(activeWorkspaceIdProvider.future);
  });
  tearDown(() async {
    container.dispose();
    await host.close();
  });

  test('space URL encodes all three identities without losing any', () {
    const conversationId = 'thread/# 9?';
    const messageId = 'message?& #42';
    final location = remoteSpaceLocation(
      workspaceId: _workspace,
      spaceId: _space,
      conversationId: conversationId,
      messageId: messageId,
    );
    final uri = Uri.parse(location);
    expect(uri.pathSegments.last, _space);
    expect(uri.path, startsWith('/spaces/'));
    expect(uri.queryParameters, {
      'workspace_id': _workspace,
      'conversation_id': conversationId,
      'message_id': messageId,
    });
    expect(location, isNot(contains('#')));
    final switched = Uri.parse(
      remoteWorkspaceLocation(location, 'other workspace'),
    );
    expect(switched.queryParameters['workspace_id'], 'other workspace');
    expect(switched.queryParameters['conversation_id'], conversationId);
    expect(switched.queryParameters['message_id'], messageId);
  });

  test(
    'explicit conversation and linked message open exactly the matching pair',
    () async {
      host.conversations['thread-9'] = _conversation('thread-9');
      host.messages['msg-1'] = _message('msg-1');
      const route = (
        spaceId: _space,
        conversationId: 'thread-9',
        messageId: 'msg-1',
      );
      final found = await container.read(
        remoteConversationProvider(route).future,
      );
      expect(found?.id, 'thread-9');
      expect(found?.workspaceId, _workspace);
      expect(host.calls.map((call) => call.op), [
        'messaging.getMessageById',
        'conversation.getById',
      ]);
      for (final call in host.calls) {
        expect(call.args['workspace_id'], _workspace);
      }
      expect(host.calls.last.args['conversation_id'], 'thread-9');
    },
  );

  test(
    'message-only URL finds the owning conversation, not the standing one',
    () async {
      host.messages['msg-1'] = _message('msg-1');
      host.conversations['thread-9'] = _conversation('thread-9');
      final found = await container.read(
        remoteConversationProvider((
          spaceId: _space,
          conversationId: null,
          messageId: 'msg-1',
        )).future,
      );
      expect(found?.id, 'thread-9');
      expect(host.calls.map((call) => call.op), [
        'messaging.getMessageById',
        'conversation.getById',
      ]);
    },
  );

  test(
    'conflicting, missing or foreign message identities never fall back',
    () async {
      host.conversations['thread-9'] = _conversation('thread-9');
      host.messages['msg-1'] = _message('msg-1');
      host.messages['other-space'] = _message(
        'other-space',
        space: 'elsewhere',
      );
      host.messages['no-conversation'] = _message(
        'no-conversation',
        conversation: null,
      );
      final routes = [
        (spaceId: _space, conversationId: 'wrong-thread', messageId: 'msg-1'),
        (spaceId: _space, conversationId: 'thread-9', messageId: 'missing'),
        (spaceId: _space, conversationId: null, messageId: 'other-space'),
        (spaceId: _space, conversationId: null, messageId: 'no-conversation'),
      ];
      for (final route in routes) {
        await expectLater(
          container.read(remoteConversationProvider(route).future),
          throwsA(isA<StateError>()),
        );
      }
      expect(
        host.calls.where(
          (call) =>
              call.op == 'conversation.list' ||
              call.op == 'conversation.ensure',
        ),
        isEmpty,
      );
    },
  );

  test(
    'absent, wrong-space and wrong-workspace conversations are rejected',
    () async {
      host.conversations['wrong-space'] = _conversation(
        'wrong-space',
        space: 'elsewhere',
      );
      host.conversations['wrong-workspace'] = _conversation(
        'wrong-workspace',
        workspace: 'another',
      );
      for (final id in ['missing', 'wrong-space', 'wrong-workspace']) {
        await expectLater(
          container.read(
            remoteConversationProvider((
              spaceId: _space,
              conversationId: id,
              messageId: null,
            )).future,
          ),
          throwsA(isA<StateError>()),
        );
      }
      expect(
        host.calls.where(
          (call) =>
              call.op == 'conversation.list' ||
              call.op == 'conversation.ensure',
        ),
        isEmpty,
      );
    },
  );

  group('a space link without a conversation', () {
    const route = (spaceId: _space, conversationId: null, messageId: null);
    Iterable<String> ops() => host.calls.map((call) => call.op);
    // Held as the screen holds it, so it lives through both round trips.
    Future<Conversation?> resolve() {
      container.listen(remoteConversationProvider(route), (_, _) {});
      return container.read(remoteConversationProvider(route).future);
    }

    test('an archived space opens its newest archived root without the '
        'mutating ensure', () async {
      spaces = [_spaceDto(archived: true)];
      host.listed.addAll([
        _conversation(
          'older',
          archived: true,
          archivedAt: '2026-12-02T10:00:00.000Z',
        ),
        _conversation(
          'newer',
          archived: true,
          archivedAt: '2026-12-03T10:00:00.000Z',
        ),
      ]);
      final found = await resolve();
      expect(found?.id, 'newer');
      expect(ops(), isNot(contains('conversation.ensure')));
    });

    test(
      'an open space whose roots are all archived asks for a new one',
      () async {
        spaces = [_spaceDto(archived: false)];
        host.listed.add(
          _conversation(
            'closed',
            archived: true,
            archivedAt: '2026-12-02T10:00:00.000Z',
          ),
        );
        final found = await resolve();
        expect(found?.id, 'minted');
        expect(ops(), contains('conversation.ensure'));
      },
    );

    test('an archived space that never had a conversation is refused '
        'space_archived without the mutating ensure', () async {
      spaces = [_spaceDto(archived: true)];
      await expectLater(resolve(), throwsA(isA<SpaceArchivedException>()));
      expect(ops(), isNot(contains('conversation.ensure')));
    });

    test('a refusal from ensure is the answer, not retried', () async {
      spaces = [_spaceDto(archived: false)];
      host.ensureRefusal = 'space_archived';
      await expectLater(
        resolve(),
        throwsA(
          isA<RemoteRpcException>().having(
            (e) => (e.data as Map)['kind'],
            'kind',
            'space_archived',
          ),
        ),
      );
    });
  });
}
