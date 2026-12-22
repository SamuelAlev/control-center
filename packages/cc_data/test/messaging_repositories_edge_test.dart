import 'dart:typed_data';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:test/test.dart';

/// The workspace that owns every space/message these tests address. A
/// workspace id selects the database file server-side, so it is part of the
/// wire shape of every workspace-scoped op — the assertions pin it.
const _ws = 'ws1';

/// Edge-case coverage for [RemoteMessagingRepository] and
/// [RpcMessagingRepository] — the branches the broad
/// `remote_repositories_test.dart` host stub doesn't drive: searchInSpace,
/// getMessageById non-Map -> null, spaceExists default false, the message
/// write arg shapes, watchTopLevelMessagesWindow hasMore, watchThread,
/// watchThreadSummaries/watchSpaceActivity typed mapping, the in-memory
/// getTopLevelMessagePage pagination and the revert default fallbacks.
///
/// Ids are uuids but a uuid is not an access boundary: every op names the
/// workspace that scopes the lookup and these tests assert it reaches the
/// wire. The two cross-workspace dashboard watches (`watchSpaces`,
/// `watchSpaceActivity`) are the documented exception — they omit the arg so
/// the client's ambient active workspace applies.
void main() {
  late _Host host;
  late RemoteRpcClient client;

  setUp(() {
    final (server, clientChannel) = InProcessRpcChannel.pair();
    host = _Host(server);
    client = RemoteRpcClient(clientChannel)..start();
  });

  tearDown(() async => client.close());

  group('RemoteMessagingRepository', () {
    test('listSpaces skips non-Map rows + tolerates missing key', () async {
      host.callResults['messaging.listSpaces'] = {
        'spaces': ['junk'],
      };
      expect(await RemoteMessagingRepository(client).listSpaces(_ws), isEmpty);
      expect(host.lastCall('messaging.listSpaces')!.args['workspace_id'], _ws);

      host.callResults.remove('messaging.listSpaces');
      expect(await RemoteMessagingRepository(client).listSpaces(_ws), isEmpty);
    });

    test(
      'getMessages forwards the workspace + space_id, skips non-Maps',
      () async {
        host.callResults['messaging.getMessages'] = {
          'messages': ['bad'],
        };
        expect(
          await RemoteMessagingRepository(client).getMessages(_ws, 'c1'),
          isEmpty,
        );
        final args = host.lastCall('messaging.getMessages')!.args;
        expect(args['workspace_id'], _ws);
        expect(args['space_id'], 'c1');
      },
    );

    test(
      'searchInSpace forwards workspace + space_id + query + limit',
      () async {
        host.callResults['messaging.searchInSpace'] = {
          'messages': [
            {
              'id': 'm1',
              'space_id': 'c1',
              'sender_id': 'a',
              'sender_type': 'agent',
              'content': 'hit',
            },
          ],
        };
        final list = await RemoteMessagingRepository(
          client,
        ).searchInSpace(_ws, 'c1', 'q', limit: 7);
        expect(list.single.id, 'm1');
        final args = host.lastCall('messaging.searchInSpace')!.args;
        expect(args['workspace_id'], _ws);
        expect(args['space_id'], 'c1');
        expect(args['query'], 'q');
        expect(args['limit'], 7);
      },
    );

    test('getMessageById returns null when message is not a Map', () async {
      host.callResults['messaging.getMessageById'] = {'message': 'nope'};
      expect(
        await RemoteMessagingRepository(client).getMessageById(_ws, 'm1'),
        isNull,
      );
      final args = host.lastCall('messaging.getMessageById')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['message_id'], 'm1');
    });

    test('spaceExists defaults to false when key absent', () async {
      expect(
        await RemoteMessagingRepository(client).spaceExists(_ws, 'c1'),
        isFalse,
      );
    });

    test('spaceExists maps an explicit exists flag', () async {
      host.callResults['messaging.spaceExists'] = {'exists': true};
      expect(
        await RemoteMessagingRepository(client).spaceExists(_ws, 'c1'),
        isTrue,
      );
      final args = host.lastCall('messaging.spaceExists')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['space_id'], 'c1');
    });

    test(
      'getParticipants forwards workspace + space_id, decodes the list',
      () async {
        host.callResults['messaging.getParticipants'] = {
          'participants': [
            {'id': 'p1', 'space_id': 'c1', 'user_id': 'u1'},
          ],
        };
        final list = await RemoteMessagingRepository(
          client,
        ).getParticipants(_ws, 'c1');
        expect(list.single.id, 'p1');
        final args = host.lastCall('messaging.getParticipants')!.args;
        expect(args['workspace_id'], _ws);
        expect(args['space_id'], 'c1');
      },
    );

    test('sendMessage forwards all optional fields + returns the id', () async {
      host.callResults['messaging.sendMessage'] = {'message_id': 'm-new'};
      final id = await RemoteMessagingRepository(client).sendMessage(
        workspaceId: _ws,
        spaceId: 'c1',
        content: 'hi',
        senderId: 'a1',
        senderType: 'agent',
        messageType: 'notice',
        metadata: {'k': 'v'},
        id: 'm-1',
      );
      expect(id, 'm-new');
      final args = host.lastCall('messaging.sendMessage')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['sender_id'], 'a1');
      expect(args['sender_type'], 'agent');
      expect(args['message_type'], 'notice');
    });

    test('updateMessage forwards content/metadata + idempotencyKey', () async {
      await RemoteMessagingRepository(client).updateMessage(
        _ws,
        'm1',
        content: 'edit',
        metadata: {'k': 'v'},
        idempotencyKey: 'k-1',
      );
      final call = host.lastCall('messaging.updateMessage')!;
      expect(call.args['workspace_id'], _ws);
      expect(call.args['content'], 'edit');
      expect(call.args['message_id'], 'm1');
      expect(call.idempotencyKey, 'k-1');
    });

    test('addParticipant forwards its args', () async {
      final repo = RemoteMessagingRepository(client);
      await repo.addParticipant(_ws, 'c1', 'u1');
      final args = host.lastCall('messaging.addParticipant')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['space_id'], 'c1');
      expect(args['user_id'], 'u1');
    });

    test(
      'revertConversationTo forwards inclusive + decodes affected ids',
      () async {
        host.callResults['messaging.revertConversationTo'] = {
          'affected_message_ids': ['m1', 'm2'],
          'filesystem_restored': true,
        };
        final result = await RemoteMessagingRepository(
          client,
        ).revertConversationTo(_ws, 'c1', 'm0', inclusive: true);
        expect(result.affected, ['m1', 'm2']);
        expect(result.filesystemRestored, isTrue);
        final args = host.lastCall('messaging.revertConversationTo')!.args;
        expect(args['workspace_id'], _ws);
        expect(args['inclusive'], true);
      },
    );

    test(
      'revertConversationTo defaults filesystem_restored to false',
      () async {
        final result = await RemoteMessagingRepository(
          client,
        ).revertConversationTo(_ws, 'c1', 'm0');
        expect(result.affected, isEmpty);
        expect(result.filesystemRestored, isFalse);
      },
    );

    test('unrevertConversation decodes the restored ids', () async {
      host.callResults['messaging.unrevertConversation'] = {
        'affected_message_ids': ['m1'],
      };
      final ids = await RemoteMessagingRepository(
        client,
      ).unrevertConversation(_ws, 'c1');
      expect(ids, ['m1']);
      final args = host.lastCall('messaging.unrevertConversation')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['space_id'], 'c1');
    });

    test('watchMessagesWindow maps the window + hasMore', () async {
      host.snapshotFor('messaging.watchMessagesWindow', {
        'messages': [
          {
            'id': 'm1',
            'space_id': 'c1',
            'sender_id': 'a',
            'sender_type': 'user',
            'content': 'x',
          },
        ],
        'has_more': true,
      });
      final w = await RemoteMessagingRepository(
        client,
      ).watchMessagesWindow(_ws, 'c1', 'c1', limit: 5).first;
      expect(w.messages.single.id, 'm1');
      expect(w.hasMore, isTrue);
      final args = host.lastSubscribe!.args;
      expect(args['workspace_id'], _ws);
      expect(args['space_id'], 'c1');
      expect(args['limit'], 5);
    });

    test(
      'watchMessagesRange sends the anchor + counts, maps both edges',
      () async {
        host.snapshotFor('messaging.watchMessagesRange', {
          'messages': [
            {
              'id': 'm1',
              'space_id': 'c1',
              'sender_id': 'a',
              'sender_type': 'user',
              'content': 'x',
              'revision': 2,
            },
          ],
          'has_older': true,
          'has_newer': false,
        });
        final r = await RpcMessagingRepository(client)
            .watchMessagesRange(
              _ws,
              'c1',
              'conv-1',
              anchorId: 'm1',
              before: 30,
              after: 10,
            )
            .first;
        expect(r.messages.single.id, 'm1');
        expect(r.messages.single.revision, 2);
        expect(r.hasOlder, isTrue);
        expect(r.hasNewer, isFalse);
        expect(host.lastSubscribe!.args, {
          'workspace_id': _ws,
          'space_id': 'c1',
          'conversation_id': 'conv-1',
          'anchor_id': 'm1',
          'before': 30,
          'after': 10,
        });
      },
    );

    test('getConversationOutline decodes the compact entries', () async {
      host.callResults['messaging.getConversationOutline'] = {
        'entries': [
          ['m1', 1000, 'u1', 'user', 'text', 5, null, null, 0, 1],
          'junk',
        ],
      };
      final outline = await RpcMessagingRepository(
        client,
      ).getConversationOutline(_ws, 'c1', 'conv-1');
      expect(outline.single.id, 'm1');
      expect(outline.single.revision, 1);
      final args = host.lastCall('messaging.getConversationOutline')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['space_id'], 'c1');
      expect(args['conversation_id'], 'conv-1');
    });

    test('watchSpaceActivity skips non-Map rows', () async {
      host.snapshotFor('messaging.watchSpaceActivity', {
        'spaces': [
          42,
          {'id': 'c1'},
        ],
      });
      final list = await RemoteMessagingRepository(
        client,
      ).watchSpaceActivity().first;
      expect(list.length, 1);
      expect(list.first['id'], 'c1');
      // The cross-workspace dashboard view: with no workspace named the arg is
      // absent, so the client's ambient active workspace applies.
      expect(host.lastSubscribe!.args.containsKey('workspace_id'), isFalse);
    });

    test('retrySpaceProvisioning forwards the space_id', () async {
      await RemoteMessagingRepository(client).retrySpaceProvisioning(_ws, 'c1');
      final args = host.lastCall('messaging.retrySpaceProvisioning')!.args;
      expect(args['workspace_id'], _ws);
      expect(args['space_id'], 'c1');
    });
  });

  group('RpcMessagingRepository derived reads', () {
    test('getMessageById maps a found DTO', () async {
      host.callResults['messaging.getMessageById'] = {
        'message': {
          'id': 'm1',
          'space_id': 'c1',
          'sender_id': 'a',
          'sender_type': 'user',
          'content': 'x',
        },
      };
      expect(
        (await RpcMessagingRepository(client).getMessageById(_ws, 'm1'))?.id,
        'm1',
      );
    });

    test('getSpaceById throws UnsupportedError', () async {
      expect(
        () => RpcMessagingRepository(client).getSpaceById(_ws, 'c1'),
        throwsUnsupportedError,
      );
    });

    test('getMessages maps a list with fallback spaceId', () async {
      host.callResults['messaging.getMessages'] = {
        'messages': [
          {'id': 'm1', 'sender_id': 'a', 'sender_type': 'user', 'content': 'x'},
        ],
      };
      final list = await RpcMessagingRepository(client).getMessages(_ws, 'c1');
      expect(list.single.spaceId, 'c1');
    });

    test('searchInSpace maps results', () async {
      host.callResults['messaging.searchInSpace'] = {
        'messages': [
          {
            'id': 'm1',
            'space_id': 'c1',
            'sender_id': 'a',
            'sender_type': 'user',
            'content': 'x',
          },
        ],
      };
      final list = await RpcMessagingRepository(
        client,
      ).searchInSpace(_ws, 'c1', 'q');
      expect(list.single.id, 'm1');
    });

    test('spaceExists forwards', () async {
      host.callResults['messaging.spaceExists'] = {'exists': true};
      expect(
        await RpcMessagingRepository(client).spaceExists(_ws, 'c1'),
        isTrue,
      );
    });

    test('getParticipants maps the list', () async {
      host.callResults['messaging.getParticipants'] = {
        'participants': [
          {'id': 'p1', 'space_id': 'c1', 'user_id': 'u1'},
        ],
      };
      final list = await RpcMessagingRepository(
        client,
      ).getParticipants(_ws, 'c1');
      expect(list.single.id, 'p1');
      expect(list.single.userId, 'u1');
    });

    test('watchSpaceActivity maps typed activity', () async {
      host.snapshotFor('messaging.watchSpaceActivity', {
        'spaces': [
          {
            'space_id': 'c1',
            'unread_count': 2,
            'last_message_at': '2026-01-01T00:00:00.000',
          },
        ],
      });
      final list = await RpcMessagingRepository(
        client,
      ).watchSpaceActivity(_ws).first;
      expect(list.single.spaceId, 'c1');
      expect(list.single.lastAgentMessageByConversation, isEmpty);
      // The typed activity watch is workspace-keyed: it pins the caller's id
      // rather than following the client's ambient active workspace.
      expect(host.lastSubscribe!.args['workspace_id'], _ws);
    });

    test('watchSpaceActivity maps per-conversation agent positions', () async {
      final position = {'at': '2026-01-02T00:00:00.000Z', 'seq': 41};
      host.snapshotFor('messaging.watchSpaceActivity', {
        'spaces': [
          {
            'space_id': 'c1',
            'conversations': [
              {'conversation_id': 'conv-a', 'last_agent_message': position},
              {'conversation_id': 'conv-b'},
            ],
          },
        ],
      });
      final list = await RpcMessagingRepository(
        client,
      ).watchSpaceActivity(_ws).first;
      final activity = list.single;
      expect(activity.lastAgentMessageByConversation.keys, ['conv-a']);
      final newest = FeedPosition(at: DateTime.utc(2026, 1, 2), seq: 41);
      expect(activity.lastAgentMessageByConversation['conv-a'], newest);
      // A read cursor in the same second but before the message leaves it
      // unread; one at the message itself does not.
      expect(
        activity.conversationUnread(
          'conv-a',
          FeedPosition(at: DateTime.utc(2026, 1, 2), seq: 40),
        ),
        isTrue,
      );
      expect(activity.conversationUnread('conv-a', newest), isFalse);
    });

    test('getMessagePage delegates the window to the server', () async {
      // This used to pull the WHOLE conversation over `messaging.getMessages`
      // and slice it here — with `includeSegments: true`, the heaviest wire
      // shape — so a 2,000-message thread shipped every message and every
      // transcript payload to render one screenful. The paging is a server
      // cursor op now, and the cursor is opaque: the client must pass back
      // exactly what it was handed, because the tie-breaker inside it is the
      // row's SQLite rowid, which a client cannot compute.
      host.callResults['messaging.getMessagePage'] = {
        'messages': [
          {
            'id': 'm2',
            'space_id': 'c1',
            'sender_id': 'a',
            'sender_type': 'user',
            'content': 'c2',
            'created_at': '2026-01-03T00:00:00.000',
          },
        ],
        'has_more': true,
        'next_cursor': 'opaque-cursor-1',
      };
      final repo = RpcMessagingRepository(client);

      final page = await repo.getMessagePage(_ws, 'c1', 'c1', limit: 1);
      expect(page.messages.single.id, 'm2');
      expect(page.hasMore, isTrue);
      expect(page.nextCursor, 'opaque-cursor-1');
      expect(host.lastCall('messaging.getMessagePage')?.args, {
        'workspace_id': _ws,
        'space_id': 'c1',
        'conversation_id': 'c1',
        'limit': 1,
      });

      await repo.getMessagePage(
        _ws,
        'c1',
        'c1',
        limit: 1,
        cursor: page.nextCursor,
      );
      expect(
        host.lastCall('messaging.getMessagePage')?.args['cursor'],
        'opaque-cursor-1',
      );

      expect(
        host.calls.where((c) => c.op == 'messaging.getMessages'),
        isEmpty,
        reason: 'paging must not fall back to the full-conversation pull',
      );
    });

    test('getMessagePage reports the end of history', () async {
      host.callResults['messaging.getMessagePage'] = {
        'messages': [
          {
            'id': 'm0',
            'space_id': 'c1',
            'sender_id': 'a',
            'sender_type': 'user',
            'content': 'c0',
            'created_at': '2026-01-01T00:00:00.000',
          },
        ],
        'has_more': false,
      };
      final repo = RpcMessagingRepository(client);
      final page = await repo.getMessagePage(_ws, 'c1', 'c1', limit: 1);
      expect(page.messages.single.id, 'm0');
      expect(page.hasMore, isFalse);
      expect(page.nextCursor, isNull);
    });
  });

  group('conversation mode', () {
    Map<String, dynamic> row(String id, String title, {String? mode}) => {
      'id': id,
      'workspace_id': _ws,
      'space_id': 'c1',
      'title': title,
      'status': 'active',
      'mode': ?mode,
    };

    test('a conversation reads its mode off the wire, chat when the row '
        'names none', () async {
      host.callResults['conversation.list'] = {
        'conversations': [
          row('k1', 'Engineer review', mode: 'review'),
          row('k2', 'Fix: api.ts'),
        ],
      };
      final rows = await RpcConversationRepository(
        client,
      ).listForSpace(workspaceId: _ws, spaceId: 'c1');
      expect(rows.map((c) => c.mode), [Mode.review, Mode.chat]);
    });

    test('create and setMode send the mode', () async {
      host.callResults['conversation.create'] = {
        'conversation': row('k3', 'Plan', mode: 'plan'),
      };
      final repo = RpcConversationRepository(client);
      final created = await repo.create(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'Plan',
        mode: Mode.plan,
        runSettings: null,
        instructions: null,
        skills: null,
      );
      expect(created.mode, Mode.plan);
      expect(host.lastCall('conversation.create')!.args['mode'], 'plan');

      await repo.setMode(
        workspaceId: _ws,
        conversationId: 'k3',
        mode: Mode.chat,
      );
      expect(host.lastCall('conversation.setMode')!.args, {
        'workspace_id': _ws,
        'conversation_id': 'k3',
        'mode': 'chat',
      });
    });

    test('a stream reused by title is set to the caller\'s mode, and left '
        'alone when it already has it', () async {
      host.callResults['messaging.spaceExists'] = {'exists': true};
      host.callResults['conversation.list'] = {
        'conversations': [row('k1', 'Engineer review')],
      };
      final port = RpcMessagingPort(client);

      final reused = await port.createConversation(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'engineer review',
        mode: Mode.review,
        reuseExisting: true,
      );
      expect(reused, 'k1');
      expect(host.lastCall('conversation.setMode')!.args, {
        'workspace_id': _ws,
        'conversation_id': 'k1',
        'mode': 'review',
      });
      expect(host.calls.where((c) => c.op == 'conversation.create'), isEmpty);

      host.calls.clear();
      await port.createConversation(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'Engineer review',
        mode: Mode.chat,
        reuseExisting: true,
      );
      expect(host.calls.where((c) => c.op == 'conversation.setMode'), isEmpty);
    });
  });

  group('conversation run settings', () {
    final opus = RunSettings(
      adapterId: 'claude-code',
      modelId: 'opus',
      effort: 'high',
    );

    Map<String, dynamic> row(
      String id, {
      Map<String, dynamic>? runSettings,
      Object? instructions,
      Object? skills,
    }) => {
      'id': id,
      'workspace_id': _ws,
      'space_id': 'c1',
      'title': 'Review',
      'status': 'active',
      'run_settings': runSettings,
      'instructions': instructions,
      'skills': skills,
    };

    test('a conversation reads its run settings, instructions and skills '
        'off the wire', () async {
      host.callResults['conversation.getById'] = {
        'conversation': row(
          'k1',
          runSettings: opus.toJson(),
          instructions: 'Review only.',
          skills: ['tdd', 'repo:r1:lint'],
        ),
      };
      final c = await RpcConversationRepository(
        client,
      ).getById(workspaceId: _ws, conversationId: 'k1');
      expect(c!.runSettings, opus);
      expect(c.instructions, 'Review only.');
      expect(c.skills, ['tdd', 'repo:r1:lint']);
    });

    test('absent, half-written or blank values read as null; an empty skill '
        'list stays empty', () async {
      host.callResults['conversation.getById'] = {
        'conversation': row(
          'k1',
          runSettings: {'adapter_id': 'claude-code'},
          instructions: '   ',
          skills: const <String>[],
        ),
      };
      final c = await RpcConversationRepository(
        client,
      ).getById(workspaceId: _ws, conversationId: 'k1');
      expect(c!.runSettings, isNull);
      expect(c.instructions, isNull);
      expect(c.skills, isEmpty);
    });

    test('create sends the run settings, and null explicitly, and never '
        'instructions or skills', () async {
      host.callResults['conversation.create'] = {
        'conversation': row('k2'),
        'workspace_default_set': true,
      };
      final repo = RpcConversationRepository(client);
      final created = await repo.createReportingDefault(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'Review',
        mode: Mode.chat,
        runSettings: opus,
      );
      expect(created.conversation.id, 'k2');
      expect(created.workspaceDefaultSet, isTrue);
      final args = host.lastCall('conversation.create')!.args;
      expect(args['run_settings'], opus.toJson());
      expect(args.containsKey('instructions'), isFalse);
      expect(args.containsKey('skills'), isFalse);

      host.callResults['conversation.create'] = {'conversation': row('k2')};
      await repo.create(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'Review',
        mode: Mode.chat,
        runSettings: null,
        instructions: null,
        skills: null,
      );
      final cleared = host.lastCall('conversation.create')!.args;
      expect(cleared.containsKey('run_settings'), isTrue);
      expect(cleared['run_settings'], isNull);
      expect(cleared.containsKey('instructions'), isFalse);
      expect(cleared.containsKey('skills'), isFalse);
    });

    test(
      'create refuses instructions or skills: only a pipeline sets them',
      () {
        final repo = RpcConversationRepository(client);
        expect(
          () => repo.create(
            workspaceId: _ws,
            spaceId: 'c1',
            title: 'Review',
            mode: Mode.chat,
            runSettings: null,
            instructions: 'Review only.',
            skills: null,
          ),
          throwsUnsupportedError,
        );
      },
    );

    test('setRunSettings sends the settings, and null explicitly to fall back '
        'to the workspace default', () async {
      final repo = RpcConversationRepository(client);
      await repo.setRunSettings(
        workspaceId: _ws,
        conversationId: 'k1',
        runSettings: opus,
      );
      expect(host.lastCall('conversation.setRunSettings')!.args, {
        'workspace_id': _ws,
        'conversation_id': 'k1',
        'run_settings': opus.toJson(),
      });

      await repo.setRunSettings(
        workspaceId: _ws,
        conversationId: 'k1',
        runSettings: null,
      );
      expect(host.lastCall('conversation.setRunSettings')!.args, {
        'workspace_id': _ws,
        'conversation_id': 'k1',
        'run_settings': null,
      });
    });

    test(
      'a pick reports whether it also became the workspace default',
      () async {
        final repo = RpcConversationRepository(client);
        host.callResults['conversation.setRunSettings'] = {
          'ok': true,
          'workspace_default_set': true,
        };
        expect(
          await repo.setRunSettingsReportingDefault(
            workspaceId: _ws,
            conversationId: 'k1',
            runSettings: opus,
          ),
          isTrue,
        );
        host.callResults['conversation.setRunSettings'] = {
          'ok': true,
          'workspace_default_set': false,
        };
        expect(
          await repo.setRunSettingsReportingDefault(
            workspaceId: _ws,
            conversationId: 'k1',
            runSettings: opus,
          ),
          isFalse,
        );
      },
    );

    test('setAgentDefinition is host-side only', () {
      expect(
        () => RpcConversationRepository(client).setAgentDefinition(
          workspaceId: _ws,
          conversationId: 'k1',
          instructions: 'x',
          skills: null,
        ),
        throwsUnsupportedError,
      );
    });

    test('a stream reused by title takes the caller\'s run settings, and is '
        'left alone when it already has them', () async {
      host.callResults['messaging.spaceExists'] = {'exists': true};
      host.callResults['conversation.list'] = {
        'conversations': [row('k1')],
      };
      final port = RpcMessagingPort(client);

      final reused = await port.createConversation(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'review',
        mode: Mode.chat,
        runSettings: opus,
        reuseExisting: true,
      );
      expect(reused, 'k1');
      expect(
        host.lastCall('conversation.setRunSettings')!.args['run_settings'],
        opus.toJson(),
      );

      host.calls.clear();
      await port.createConversation(
        workspaceId: _ws,
        spaceId: 'c1',
        title: 'review',
        mode: Mode.chat,
        reuseExisting: true,
      );
      expect(
        host.calls.where((c) => c.op == 'conversation.setRunSettings'),
        isEmpty,
      );
    });

    test('a reuse that would change the instructions is refused', () async {
      host.callResults['messaging.spaceExists'] = {'exists': true};
      host.callResults['conversation.list'] = {
        'conversations': [row('k1')],
      };
      expect(
        () => RpcMessagingPort(client).createConversation(
          workspaceId: _ws,
          spaceId: 'c1',
          title: 'review',
          mode: Mode.chat,
          instructions: 'Review only.',
          reuseExisting: true,
        ),
        throwsUnsupportedError,
      );
    });
  });

  group('RpcMessagingRepository mutations + host-only guards', () {
    test('sendMessage/updateMessage/addParticipant delegate', () async {
      host.callResults['messaging.sendMessage'] = {'message_id': 'm1'};
      final repo = RpcMessagingRepository(client);

      await repo.sendMessage(
        workspaceId: _ws,
        spaceId: 'c1',
        content: 'hi',
        senderId: 'a1',
        senderType: 'agent',
      );
      expect(host.lastCall('messaging.sendMessage')!.args['workspace_id'], _ws);

      await repo.updateMessage(_ws, 'm1', content: 'edit');
      expect(
        host.lastCall('messaging.updateMessage')!.args['workspace_id'],
        _ws,
      );

      await repo.addParticipant(_ws, 'c1', 'a1');
      expect(
        host.lastCall('messaging.addParticipant')!.args['workspace_id'],
        _ws,
      );
    });

    test('revertConversationTo maps affected; unrevert forwards', () async {
      host.callResults['messaging.revertConversationTo'] = {
        'affected_message_ids': ['m1'],
      };
      host.callResults['messaging.unrevertConversation'] = {
        'affected_message_ids': ['m1'],
      };
      final repo = RpcMessagingRepository(client);

      final affected = await repo.revertConversationTo(
        _ws,
        'c1',
        'm0',
        inclusive: true,
      );
      expect(affected, ['m1']);

      final restored = await repo.unrevertConversation(_ws, 'c1');
      expect(restored, ['m1']);
    });

    test('host-only lifecycle ops throw UnsupportedError', () async {
      final repo = RpcMessagingRepository(client);
      expect(() => repo.createSpace(_ws, 'n'), throwsUnsupportedError);
      expect(() => repo.deleteSpace(_ws, 'c1'), throwsUnsupportedError);
      expect(
        () => repo.updateSpaceName(_ws, 'c1', 'n'),
        throwsUnsupportedError,
      );
      expect(() => repo.clearSpaceMessages(_ws, 'c1'), throwsUnsupportedError);
      expect(
        () => repo.removeParticipant(_ws, 'c1', 'u1'),
        throwsUnsupportedError,
      );
      expect(
        () => repo.markCompacted(_ws, const ['m1']),
        throwsUnsupportedError,
      );
      expect(
        () => repo.updateMessageEmbedding(_ws, 'm1', Uint8List(0)),
        throwsUnsupportedError,
      );
      expect(
        () => repo.getConversationEmbeddings(_ws, 'c1'),
        throwsUnsupportedError,
      );
    });
  });

  group('RpcNotificationFeedRepository read positions', () {
    test('items carry their sequence and marks their positions', () async {
      host.snapshotFor('notifications.watch', {
        'items': [
          {
            'id': 'n2',
            'workspace_id': _ws,
            'method': 'notifications/pr_merged',
            'params': const <String, dynamic>{},
            'created_at': '2026-01-02T00:00:00.000Z',
            'seq': 12,
          },
        ],
      });
      host.snapshotFor('notifications.watchReadMark', {
        'mark': {
          'workspace_id': _ws,
          'user_id': 'u1',
          'last_seen': {'at': '2026-01-02T00:00:00.000Z', 'seq': 11},
          'cleared': {'at': '2026-01-01T00:00:00.000Z', 'seq': 3},
        },
      });
      final repo = RpcNotificationFeedRepository(client);

      final item = (await repo.watchFeed(_ws).first).items.single;
      expect(item.seq, 12);
      final mark = (await repo.watchReadMark(_ws, 'u1').first)!;
      expect(
        mark.lastSeen,
        FeedPosition(at: DateTime.utc(2026, 1, 2), seq: 11),
      );
      expect(mark.cleared, FeedPosition(at: DateTime.utc(2026), seq: 3));
      // Same second as the last-seen mark, recorded after it: still unread.
      expect(mark.hasSeen(item), isFalse);
      expect(mark.hides(item), isFalse);
    });
  });
}

/// Records a `repo/call` invocation (with optional idempotency key).
class _Call {
  const _Call({required this.op, required this.args, this.idempotencyKey});
  final String op;
  final Map<String, dynamic> args;
  final String? idempotencyKey;
}

/// A recorded `sub/subscribe`.
class _Sub {
  const _Sub({required this.query, required this.args});
  final String query;
  final Map<String, dynamic> args;
}

class _Host {
  _Host(this.space) {
    space.incoming.listen(_onFrame);
  }

  final RemoteRpcChannelPort space;
  final List<_Call> calls = [];
  final List<_Sub> subs = [];
  final Map<String, Map<String, dynamic>> callResults = {};
  final Map<String, Map<String, dynamic>> snapshots = {};

  _Call? lastCall(String op) => calls.lastWhere(
    (c) => c.op == op,
    orElse: () => const _Call(op: '', args: {}),
  );
  _Sub? get lastSubscribe => subs.isEmpty ? null : subs.last;

  void snapshotFor(String query, Map<String, dynamic> data) =>
      snapshots[query] = data;

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    final method = frame['method'] as String?;
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (method) {
      case 'initialize':
        _reply(id, {'capabilities': <String, dynamic>{}});
      case RpcMethods.subscribe:
        final query = params['query'] as String;
        final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
        subs.add(_Sub(query: query, args: args));
        _reply(id, {'subscriptionId': 's1', 'rev': 0});
        final snapshot = snapshots[query];
        if (snapshot != null) {
          space.send({
            'jsonrpc': '2.0',
            'method': RpcMethods.subSnapshot,
            'params': {
              'subscriptionId': 's1',
              'rev': 1,
              'full': true,
              'data': snapshot,
            },
          });
        }
      case RpcMethods.unsubscribe:
        _reply(id, {'ok': true});
      case RpcMethods.repoCall:
        final op = params['op'] as String;
        final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
        final idem =
            (params['idempotency_key'] as String?) ??
            (params['idempotencyKey'] as String?);
        calls.add(_Call(op: op, args: args, idempotencyKey: idem));
        _reply(id, {
          'op': op,
          'data': callResults[op] ?? const <String, dynamic>{},
        });
      default:
        _reply(id, const <String, dynamic>{});
    }
  }

  void _reply(dynamic id, Map<String, dynamic> result) =>
      space.send({'jsonrpc': '2.0', 'id': id, 'result': result});
}
