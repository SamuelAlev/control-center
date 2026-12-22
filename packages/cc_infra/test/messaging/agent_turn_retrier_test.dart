import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart'
    show runRoleMetadataKey;
import 'package:cc_domain/features/messaging/domain/value_objects/message_page.dart';
import 'package:cc_infra/src/messaging/agent_turn_retrier.dart';
import 'package:test/test.dart';

const _ws = 'ws-1';
const _space = 'space-1';
const _conv = 'conv-1';

/// One workspace's messages, oldest first, paged the way the stored
/// conversation is: newest page first, older pages behind a cursor.
class _Repo implements MessagingRepository {
  final List<Message> messages = [];

  /// Every `(spaceId, conversationId)` a page was read for.
  final List<(String, String)> pageReads = [];

  @override
  Future<Message?> getMessageById(String workspaceId, String messageId) async =>
      workspaceId != _ws
      ? null
      : messages.where((m) => m.id == messageId).firstOrNull;

  @override
  Future<MessagePage> getMessagePage(
    String workspaceId,
    String spaceId,
    String conversationId, {
    int limit = defaultMessagePageSize,
    String? cursor,
  }) async {
    pageReads.add((spaceId, conversationId));
    final all = [
      for (final m in messages)
        if (m.spaceId == spaceId && m.conversationId == conversationId) m,
    ];
    final end = cursor == null ? all.length : int.parse(cursor);
    final start = end - limit < 0 ? 0 : end - limit;
    return MessagePage(
      messages: all.sublist(start, end),
      hasMore: start > 0,
      nextCursor: start > 0 ? '$start' : null,
    );
  }

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? content,
    Map<String, dynamic>? metadata,
    String? messageType,
    String? idempotencyKey,
  }) async {
    final index = messages.indexWhere((m) => m.id == messageId);
    messages[index] = messages[index].copyWith(
      content: content,
      metadata: metadata,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

Message _turn(
  String id, {
  RunRole role = RunRole.agent,
  String spaceId = _space,
  String conversationId = _conv,
  Map<String, dynamic>? metadata = const {'error': true},
}) => Message(
  id: id,
  spaceId: spaceId,
  conversationId: conversationId,
  senderId: conversationId,
  senderType: SenderType.agent,
  content: '',
  messageType: MessageType.agentTurn,
  metadata: role == RunRole.agent
      ? metadata
      : {...?metadata, runRoleMetadataKey: role.wire},
  createdAt: DateTime(2026),
);

Message _said(
  String id, {
  String content = 'hello',
  String conversationId = _conv,
  MessageType type = MessageType.text,
  Map<String, dynamic>? metadata,
}) => Message(
  id: id,
  spaceId: _space,
  conversationId: conversationId,
  senderId: 'user-1',
  senderType: SenderType.user,
  content: content,
  messageType: type,
  metadata: metadata,
  createdAt: DateTime(2026),
);

/// How a turn a person's message started, and that then failed, is recorded.
const _failedAnswer = {
  'error': true,
  'endReason': 'error',
  'wakeReason': 'user_message',
};

/// The same turn, stopped by a person.
const _stoppedAnswer = {
  'error': true,
  'endReason': 'stopped_by_user',
  'wakeReason': 'user_message',
};

void main() {
  late _Repo repo;
  late List<Map<String, Object?>> dispatched;

  /// The pictures each dispatch was handed, in order.
  late List<List<String>> images;

  /// Every person's message prepared for a run, with who it was prepared for.
  late List<(String, String?)> prepared;
  late AgentTurnRetrier retrier;

  /// What the next dispatch does before answering. Null answers at once.
  Future<void> Function()? beforeDispatch;

  /// Whether the dispatch is refused (answers null and starts nothing).
  var refuse = false;

  setUp(() {
    repo = _Repo();
    dispatched = [];
    images = [];
    prepared = [];
    beforeDispatch = null;
    refuse = false;
    retrier = AgentTurnRetrier(
      repo,
      ({
        required workspaceId,
        required spaceId,
        required runRole,
        required prompt,
        requestedByUserId,
        required conversationId,
        modelOverride,
        effortOverride,
        required wakeContext,
        promptImageRefs = const [],
        mentionedDocuments = const [],
      }) async {
        images.add(promptImageRefs);
        dispatched.add({
          'workspaceId': workspaceId,
          'spaceId': spaceId,
          'runRole': runRole,
          'prompt': prompt,
          'requestedByUserId': requestedByUserId,
          'conversationId': conversationId,
          'modelOverride': modelOverride,
          'effortOverride': effortOverride,
        });
        await beforeDispatch?.call();
        if (refuse) {
          return null;
        }
        // As the real dispatch does: the new run's turn is in the conversation
        // before the dispatch answers.
        final id = 'retry-${dispatched.length}';
        repo.messages.add(
          _turn(
            id,
            role: runRole,
            spaceId: spaceId,
            conversationId: conversationId,
            metadata: const {'streamComplete': false},
          ),
        );
        return id;
      },
      // As the messaging service prepares a person's message: its text, and
      // the pictures attached to it.
      ({required workspaceId, required message, requestedByUserId}) async {
        prepared.add((message.id, requestedByUserId));
        return (
          prompt: 'PREPARED(${message.content})',
          promptImageRefs: [
            for (final a
                in (message.metadata?['attachments'] as List?) ?? const [])
              (a as Map)['path'] as String,
          ],
          mentionedDocuments: const <Never>[],
        );
      },
    );
  });

  Future<void> press(
    String id, {
    String spaceId = _space,
    String? by = 'member-7',
    String? model,
    String? effort,
  }) => retrier.retry(
    workspaceId: _ws,
    spaceId: spaceId,
    failedMessageId: id,
    requestedByUserId: by,
    modelOverride: model,
    effortOverride: effort,
  );

  bool retried(String id) =>
      repo.messages.firstWhere((m) => m.id == id).metadata?['retried'] == true;

  test(
    'retries the failed turn where it failed, for whoever pressed',
    () async {
      repo.messages.add(
        _turn(
          'failed',
          metadata: const {'error': true, 'errorMessage': ' rate limited '},
        ),
      );

      await press('failed', model: 'openai/another-model', effort: 'high');

      expect(dispatched, hasLength(1));
      expect(dispatched.single, {
        'workspaceId': _ws,
        'spaceId': _space,
        'runRole': RunRole.agent,
        'prompt': contains('failed before finishing: rate limited.'),
        'requestedByUserId': 'member-7',
        'conversationId': _conv,
        'modelOverride': 'openai/another-model',
        'effortOverride': 'high',
      });
      expect(retried('failed'), isTrue);
    },
  );

  test('a retry with no override keeps the model and effort', () async {
    repo.messages.add(_turn('failed', metadata: _failedAnswer));

    await press('failed');

    expect(dispatched.single['modelOverride'], isNull);
    expect(dispatched.single['effortOverride'], isNull);
  });

  test("the checker's failed turn is retried as the checker", () async {
    repo.messages.add(
      _turn('failed', role: RunRole.checker, metadata: _failedAnswer),
    );

    await press('failed');

    expect(dispatched.single['runRole'], RunRole.checker);
  });

  test('a failed turn that records no run role is retried as the '
      "conversation's agent", () async {
    repo.messages.add(_turn('failed', metadata: _failedAnswer));

    await press('failed');

    expect(dispatched.single['runRole'], RunRole.agent);
  });

  group('what the retry is handed', () {
    test('the message the turn answered, with its pictures', () async {
      repo.messages
        ..add(
          _said(
            'ask',
            content: 'look at this',
            metadata: const {
              'attachments': [
                {'path': 'blob:sha256:abc'},
              ],
            },
          ),
        )
        ..add(_turn('failed', metadata: _failedAnswer));

      await press('failed');

      expect(prepared, [('ask', 'member-7')]);
      final prompt = dispatched.single['prompt']! as String;
      expect(prompt, startsWith('PREPARED(look at this)'));
      expect(prompt, contains('failed before finishing'));
      expect(images.single, ['blob:sha256:abc']);
    });

    test('a turn a person stopped is the message again, with no claim that '
        'anything failed', () async {
      repo.messages
        ..add(_said('ask', content: 'do the thing'))
        ..add(_turn('stopped', metadata: _stoppedAnswer));

      await press('stopped');

      expect(dispatched.single['prompt'], 'PREPARED(do the thing)');
    });

    test('a retry of a retry still answers the original message', () async {
      repo.messages
        ..add(_said('ask', content: 'do the thing'))
        ..add(
          _turn('first', metadata: const {..._stoppedAnswer, 'retried': true}),
        )
        ..add(_said('steer', content: 'faster', type: MessageType.steering))
        ..add(_turn('second', metadata: _stoppedAnswer));

      await press('second');

      expect(prepared.single.$1, 'ask');
    });

    test('the message is found past the page the turn is on', () async {
      repo.messages
        ..add(_said('ask', content: 'do the thing'))
        ..addAll([
          for (var i = 0; i < defaultMessagePageSize + 3; i++)
            _turn(
              'attempt-$i',
              metadata: const {..._stoppedAnswer, 'retried': true},
            ),
        ])
        ..add(_turn('newest', metadata: _stoppedAnswer));

      await press('newest');

      expect(prepared.single.$1, 'ask');
    });

    test('never a message of another conversation', () async {
      // The person's newest message in the space is in a sibling
      // conversation; the turn's own conversation has none.
      repo.messages
        ..add(_said('elsewhere', conversationId: 'conv-2'))
        ..add(_turn('failed', metadata: _failedAnswer));

      await press('failed');

      expect(prepared, isEmpty);
      expect(
        dispatched.single['prompt'],
        contains('Review the conversation above'),
      );
      expect(repo.pageReads, everyElement((_space, _conv)));
    });

    test(
      'a run no message started is not handed the message before it',
      () async {
        repo.messages
          ..add(_said('unrelated'))
          ..add(
            _turn(
              'scheduled',
              metadata: const {
                'error': true,
                'endReason': 'error',
                'wakeReason': 'schedule',
              },
            ),
          );

        await press('scheduled');

        expect(prepared, isEmpty);
        expect(images.single, isEmpty);
      },
    );

    test("a turn that answered the checker's turn is not handed an older "
        'message', () async {
      repo.messages
        ..add(_said('ask'))
        ..add(_turn('other', role: RunRole.checker, metadata: const {}))
        ..add(_turn('failed', metadata: _failedAnswer));

      await press('failed');

      expect(prepared, isEmpty);
    });

    test('a stopped turn with no message is asked to take the task up '
        'again', () async {
      repo.messages.add(
        _turn(
          'stopped',
          metadata: const {'error': true, 'endReason': 'stopped_by_user'},
        ),
      );

      await press('stopped');

      final prompt = dispatched.single['prompt']! as String;
      expect(prompt, contains('was stopped before finishing'));
      expect(prompt, isNot(contains('failed')));
    });
  });

  test('the retried mark keeps what the turn already recorded', () async {
    repo.messages.add(
      _turn(
        'failed',
        metadata: const {'error': true, 'errorFamily': 'rate_limit'},
      ),
    );

    await press('failed');

    expect(repo.messages.first.metadata, {
      'error': true,
      'errorFamily': 'rate_limit',
      'retried': true,
    });
  });

  test('pressing again while the retry is starting starts nothing', () async {
    repo.messages.add(_turn('failed'));
    final gate = Completer<void>();
    beforeDispatch = () => gate.future;

    final first = press('failed');
    await pumpEventQueue();
    // The same turn, pressed twice more before the first run exists.
    await press('failed');
    await press('failed', by: 'member-9');
    expect(dispatched, hasLength(1));

    gate.complete();
    await first;
    expect(dispatched, hasLength(1));
    expect(retried('failed'), isTrue);
  });

  test('pressing again once the retry exists starts nothing', () async {
    repo.messages.add(_turn('failed'));

    await press('failed');
    await press('failed');
    await press('failed');

    expect(dispatched, hasLength(1));
  });

  test('a turn retried once stays retried even without its retry', () async {
    // The mark alone is enough: the run that retried it was reverted.
    repo.messages.add(
      _turn('failed', metadata: const {'error': true, 'retried': true}),
    );

    await press('failed');

    expect(dispatched, isEmpty);
  });

  test('an older failure cannot be retried once the agent moved on', () async {
    repo.messages
      ..add(_turn('older'))
      ..add(_said('reply'))
      ..add(_turn('working', metadata: const {'streamComplete': false}));

    await press('older');

    expect(dispatched, isEmpty);
    expect(retried('older'), isFalse);
  });

  test(
    'of several failures in a row, only the newest can be retried',
    () async {
      repo.messages
        ..add(_turn('first'))
        ..add(_turn('second'))
        ..add(_turn('third'));

      await press('first');
      await press('second');
      expect(dispatched, isEmpty);

      await press('third');
      expect(dispatched, hasLength(1));
      expect(retried('third'), isTrue);
      expect(retried('first'), isFalse);
      expect(retried('second'), isFalse);
    },
  );

  test("the checker's turns do not stand in the way", () async {
    repo.messages
      ..add(_turn('failed'))
      ..add(_turn('other', role: RunRole.checker, metadata: const {}));

    await press('failed');

    expect(dispatched.single['runRole'], RunRole.agent);
  });

  test('a turn that did not fail is not retried', () async {
    repo.messages.add(_turn('fine', metadata: const {'streamComplete': true}));

    await press('fine');

    expect(dispatched, isEmpty);
    expect(retried('fine'), isFalse);
  });

  test('a message that is not an agent turn is not retried', () async {
    repo.messages.add(_said('words').copyWith(metadata: const {'error': true}));

    await press('words');

    expect(dispatched, isEmpty);
  });

  test('a message that is gone is not retried', () async {
    await press('never-existed');

    expect(dispatched, isEmpty);
  });

  test('a turn from another space is refused and left untouched', () async {
    repo.messages.add(_turn('theirs', spaceId: 'space-2'));

    // The caller was cleared for `space-1`; the turn lives in `space-2`.
    await expectLater(
      press('theirs'),
      throwsA(isA<WorkspaceMismatchException>()),
    );

    expect(dispatched, isEmpty);
    expect(repo.pageReads, isEmpty);
    expect(retried('theirs'), isFalse);
    // The refusal does not leave the turn stuck: its own space can retry it.
    await press('theirs', spaceId: 'space-2');
    expect(dispatched.single['spaceId'], 'space-2');
  });

  test('a turn in another workspace is not found', () async {
    repo.messages.add(_turn('failed'));

    await retrier.retry(
      workspaceId: 'ws-2',
      spaceId: _space,
      failedMessageId: 'failed',
    );

    expect(dispatched, isEmpty);
  });

  test('a refused dispatch leaves the turn retryable', () async {
    repo.messages.add(_turn('failed'));
    refuse = true;

    await press('failed');
    expect(dispatched, hasLength(1));
    expect(retried('failed'), isFalse);

    // The person handed the worktree back.
    refuse = false;
    await press('failed');
    expect(dispatched, hasLength(2));
    expect(retried('failed'), isTrue);
  });

  test('a dispatch that throws leaves the turn retryable', () async {
    repo.messages.add(_turn('failed'));
    beforeDispatch = () async => throw StateError('adapter down');

    await expectLater(press('failed'), throwsStateError);
    expect(retried('failed'), isFalse);

    beforeDispatch = null;
    await press('failed');
    expect(dispatched, hasLength(2));
    expect(retried('failed'), isTrue);
  });

  test('a failure many messages back is still its agent\'s newest', () async {
    repo.messages.add(_turn('failed'));
    // More than two pages of conversation without this agent.
    for (var i = 0; i < defaultMessagePageSize * 2 + 5; i++) {
      repo.messages.add(_said('said-$i'));
    }

    await press('failed');

    expect(dispatched, hasLength(1));
    expect(repo.pageReads, hasLength(3));
  });

  test('stops reading at the turn that replaced the failure', () async {
    repo.messages.add(_turn('failed'));
    for (var i = 0; i < defaultMessagePageSize * 2; i++) {
      repo.messages.add(_said('said-$i'));
    }
    repo.messages.add(_turn('newer', metadata: const {'streamComplete': true}));

    await press('failed');

    expect(dispatched, isEmpty);
    expect(repo.pageReads, hasLength(1));
  });

  test('judges the turn in its own conversation', () async {
    repo.messages
      ..add(_turn('failed', conversationId: 'conv-side'))
      // The agent's newer turn is in the standing conversation, not this one.
      ..add(_turn('elsewhere', metadata: const {'streamComplete': true}));

    await press('failed');

    expect(repo.pageReads.single, (_space, 'conv-side'));
    expect(dispatched.single['conversationId'], 'conv-side');
  });
}
