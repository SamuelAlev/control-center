import 'dart:io';

import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/cc_server_core.dart';
import 'package:test/test.dart';

import 'helpers/best_effort_delete.dart';
import 'helpers/native_staging.dart';
import 'helpers/test_database.dart';

/// End-to-end RPC smoke for the Spaces · Conversations · Threads surface:
/// a real server boots on a temp data dir, a paired client creates a
/// space, ensures its standing conversation, posts into it, opens a thread
/// anchored to that message and replies inside the thread — asserting the
/// thread carries the anchor, both streams stay independent, and the anchor
/// validation rejects nested and cross-space threads.
void main() {
  if (!hostHasServerNatives) {
    test(
      'native libraries are staged for server boot',
      () {
        fail(
          'Native libraries not found — run scripts/natives/build_natives.sh. '
          'They are REQUIRED; cc_server refuses to boot without them.',
        );
      },
      skip: skipServerBootWithoutNatives(
        reason: 'Native libraries are not built on CI runners',
      ),
    );
    return;
  }

  test('spaces, conversations and threads round-trip over RPC', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_server_threads_e2e');
    // The boot preflight refuses to start without the native libraries;
    // stage whatever this machine has into the data dir (see the helper).
    await stageServerNatives(tmp.path);
    addTearDown(() => deleteDirBestEffort(tmp));

    const deviceId = 'threads-test-device';
    final psk = RemoteControlCrypto.generatePsk();
    const workspaceId = 'ws-threads';

    final seed = openSeedDatabases(tmp.path);
    final seededOwnerId = await seedServerOwner(seed);
    await seed.global.workspaceRegistryDao.upsertWorkspace(
      WorkspacesTableCompanion(
        id: const Value(workspaceId),
        name: const Value('Threads'),
        ownerUserId: Value(seededOwnerId),
      ),
    );
    await seed.global.pairedDeviceDao.upsert(
      PairedDevicesTableCompanion(
        id: const Value(deviceId),
        landingWorkspaceId: const Value(workspaceId),
        label: const Value('threads e2e'),
        pskRef: const Value('file'),
        status: const Value(PairedDeviceStatus.active),
        userId: Value(seededOwnerId),
        expiresAt: Value(seededDeviceExpiry()),
      ),
    );
    await seed.close();
    await FileSecretsStore(dataDir: tmp.path).writePsk(deviceId, psk);

    final server = await runCcServer(
      args: ['--data-dir', tmp.path, '--port', '0'],
    );
    addTearDown(server.shutdown);

    final client = await connectRemoteRpc(
      uri: Uri.parse('ws://127.0.0.1:${server.rpc.boundPort}/rpc'),
      deviceId: deviceId,
      psk: psk,
    );
    addTearDown(client.close);
    await client.initialize();
    client.activeWorkspaceId = workspaceId;

    // 1. Create the space, then ensure its standing conversation — no
    // main-id aliasing: the returned id is a fresh uuid.
    final spaceData = await client.call('messaging.createSpace', {
      'name': 'Build',
    });
    final spaceId =
        (spaceData['space'] as Map<String, dynamic>)['id'] as String;
    final ensured = await client.call('conversation.ensure', {
      'space_id': spaceId,
    });
    final standing =
        (ensured['conversation'] as Map<String, dynamic>)['id'] as String;
    expect(standing, isNot(spaceId));

    // 2. Post a message into the standing conversation (stream A).
    final first = await client.call('messaging.sendMessage', {
      'space_id': spaceId,
      'conversation_id': standing,
      'content': 'anchor me',
    });
    final anchorMessageId = first['message_id'] as String;

    // 3. Open a thread anchored to that message (stream B).
    final threadData = await client.call('conversation.create', {
      'space_id': spaceId,
      'title': 'Thread it',
      'anchor_message_id': anchorMessageId,
    });
    final thread = threadData['conversation'] as Map<String, dynamic>;
    final threadId = thread['id'] as String;
    expect(thread['anchor_message_id'], anchorMessageId);

    // 4. Reply inside the thread; it must not leak into the parent stream.
    final reply = await client.call('messaging.sendMessage', {
      'space_id': spaceId,
      'conversation_id': threadId,
      'content': 'inside the thread',
    });
    final replyId = reply['message_id'] as String;

    final list = await client.call('conversation.list', {'space_id': spaceId});
    final conversations = (list['conversations'] as List)
        .cast<Map<String, dynamic>>();
    expect(conversations.length, 2);
    expect(
      conversations.firstWhere((c) => c['id'] == threadId)['anchor_message_id'],
      anchorMessageId,
    );

    final parentStream = await client.call('messaging.getMessages', {
      'space_id': spaceId,
      'conversation_id': standing,
    });
    final parentIds = (parentStream['messages'] as List)
        .cast<Map<String, dynamic>>()
        .map((m) => m['id'])
        .toList();
    expect(parentIds, contains(anchorMessageId));
    expect(parentIds, isNot(contains(replyId)));

    final threadStream = await client.call('messaging.getMessages', {
      'space_id': spaceId,
      'conversation_id': threadId,
    });
    final threadIds = (threadStream['messages'] as List)
        .cast<Map<String, dynamic>>()
        .map((m) => m['id'])
        .toList();
    expect(threadIds, [replyId]);

    // A conversation starts in chat and a thread in its parent's mode; the
    // mode is the conversation's own, so changing one leaves its sibling.
    expect(thread['mode'], 'chat');
    await client.call('conversation.setMode', {
      'conversation_id': standing,
      'mode': 'plan',
    });
    final planThread = await client.call('conversation.create', {
      'space_id': spaceId,
      'title': 'Under the plan',
      'anchor_message_id': anchorMessageId,
    });
    expect(
      (planThread['conversation'] as Map<String, dynamic>)['mode'],
      'plan',
    );
    final writable = await client.call('conversation.create', {
      'space_id': spaceId,
      'title': 'Fix it',
      'mode': 'chat',
    });
    expect((writable['conversation'] as Map<String, dynamic>)['mode'], 'chat');
    final modes = {
      for (final c
          in ((await client.call('conversation.list', {
                    'space_id': spaceId,
                  }))['conversations']
                  as List)
              .cast<Map<String, dynamic>>())
        c['id'] as String: c['mode'],
    };
    expect(modes[standing], 'plan');
    expect(modes[threadId], 'chat');
    // A name that is no mode is refused, never read as the writable default.
    expect(
      () => client.call('conversation.setMode', {
        'conversation_id': standing,
        'mode': 'reviw',
      }),
      throwsA(
        isA<RemoteRpcException>().having(
          (e) => e.message,
          'message',
          contains('Unknown mode'),
        ),
      ),
    );

    // 5. Threads never nest: anchoring to the thread's own message fails.
    expect(
      () => client.call('conversation.create', {
        'space_id': spaceId,
        'title': 'Nested',
        'anchor_message_id': replyId,
      }),
      throwsA(
        isA<RemoteRpcException>().having(
          (e) => e.message,
          'message',
          contains('Threads cannot nest.'),
        ),
      ),
    );

    // 6. Cross-space anchors are refused: a message from ANOTHER space of the
    // same workspace must not anchor a thread here.
    final otherData = await client.call('messaging.createSpace', {
      'name': 'Other',
    });
    final otherSpaceId =
        (otherData['space'] as Map<String, dynamic>)['id'] as String;
    final foreign = await client.call('messaging.sendMessage', {
      'space_id': otherSpaceId,
      'content': 'foreign message',
    });
    expect(
      () => client.call('conversation.create', {
        'space_id': spaceId,
        'title': 'Cross-space',
        'anchor_message_id': foreign['message_id'] as String,
      }),
      throwsA(
        isA<RemoteRpcException>().having(
          (e) => e.message,
          'message',
          contains('Anchor message not found in this space.'),
        ),
      ),
    );

    // 7. A conversation is reached only through its own space. The space
    // gate clears the space a caller names and the stores go by conversation
    // id, so naming `Other` with a conversation of `Build` must read and
    // write nothing of `Build`.
    final notHere = throwsA(
      isA<RemoteRpcException>().having(
        (e) => e.message,
        'message',
        contains('Conversation not found in this space'),
      ),
    );
    final across = {'space_id': otherSpaceId, 'conversation_id': standing};
    await expectLater(client.call('messaging.getMessages', across), notHere);
    await expectLater(
      client.call('messaging.sendMessage', {...across, 'content': 'injected'}),
      notHere,
    );
    await expectLater(
      client.call('messaging.forkConversation', across),
      notHere,
    );
    await expectLater(
      client.call('dispatch.sendUserMessage', {
        ...across,
        'content': 'injected',
      }),
      notHere,
    );
    await expectLater(
      client.call('dispatch.reviewFeedbackAgent', {
        ...across,
        'prompt': 'injected',
      }),
      notHere,
    );
    await expectLater(
      client.call('steering.enqueue', {...across, 'message': 'injected'}),
      notHere,
    );
    await expectLater(
      client.call('steering.delete', {
        ...across,
        'message_id': anchorMessageId,
      }),
      notHere,
    );
    await expectLater(
      client.call('steering.reorder', {
        ...across,
        'message_ids': const <String>[],
      }),
      notHere,
    );
    await expectLater(
      client.call('steering.deliver', {
        ...across,
        'message_id': anchorMessageId,
      }),
      notHere,
    );
    await expectLater(
      client.call('steering.forceSend', {
        ...across,
        'message_id': anchorMessageId,
      }),
      notHere,
    );
    // The space directory ops take a space id and join it into a host path:
    // only a space of this workspace, never free text.
    for (final op in ['fs.spaceDir', 'fs.ensureSpaceDir']) {
      await expectLater(
        client.call(op, {'conversation_id': '../../escaped'}),
        throwsA(isA<RemoteRpcException>()),
        reason: op,
      );
      final own = await client.call(op, {'conversation_id': spaceId});
      expect(own['path'], endsWith(spaceId), reason: op);
    }
    expect(Directory('${tmp.path}/escaped').existsSync(), isFalse);

    // Nothing landed in `Build`, and its own space still reads it.
    final untouched = await client.call('messaging.getMessages', {
      'space_id': spaceId,
      'conversation_id': standing,
    });
    expect([
      for (final m in untouched['messages'] as List)
        (m as Map<String, dynamic>)['content'],
    ], isNot(contains('injected')));

    // 8. Nothing is stored in an archived conversation or space, by the
    // direct store either (`messaging.sendMessage`).
    Matcher refusedAs(String kind) => throwsA(
      isA<RemoteRpcException>().having(
        (e) => (e.data as Map?)?['kind'],
        'data.kind',
        kind,
      ),
    );
    await client.call('conversation.archive', {'conversation_id': threadId});
    final intoThread = {'space_id': spaceId, 'conversation_id': threadId};
    await expectLater(
      client.call('messaging.sendMessage', {
        ...intoThread,
        'content': 'into the archive',
      }),
      refusedAs('conversation_archived'),
    );
    await expectLater(
      client.call('dispatch.sendUserMessage', {
        ...intoThread,
        'content': 'into the archive',
      }),
      refusedAs('conversation_archived'),
    );
    await expectLater(
      client.call('dispatch.reviewFeedbackAgent', {
        ...intoThread,
        'prompt': 'into the archive',
      }),
      refusedAs('conversation_archived'),
    );
    await client.call('messaging.archiveSpace', {'space_id': otherSpaceId});
    for (final (op, text) in [
      ('messaging.sendMessage', 'content'),
      ('dispatch.sendUserMessage', 'content'),
      ('dispatch.reviewFeedbackAgent', 'prompt'),
    ]) {
      await expectLater(
        client.call(op, {
          'space_id': otherSpaceId,
          text: 'into the archived space',
        }),
        refusedAs('space_archived'),
        reason: op,
      );
    }
    final archivedThread = await client.call('messaging.getMessages', {
      'space_id': spaceId,
      'conversation_id': threadId,
    });
    expect([
      for (final m in archivedThread['messages'] as List)
        (m as Map<String, dynamic>)['content'],
    ], isNot(contains('into the archive')));
  });
}
