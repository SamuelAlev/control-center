import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart'
    show
        RpcErrorCodes,
        RpcMethods,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:test/test.dart';

/// `RpcSpaceMemoryRepository` over an in-process JSON-RPC host: each op, its
/// args, the `{"memory": {...}}` decoding and the typed refusals.
void main() {
  late _Host host;
  late RemoteRpcClient client;
  late RpcSpaceMemoryRepository memories;

  setUp(() {
    final (server, clientChannel) = InProcessRpcChannel.pair();
    host = _Host(server);
    client = RemoteRpcClient(clientChannel)..start();
    memories = RpcSpaceMemoryRepository(client);
  });

  tearDown(() async => client.close());

  final memoryWire = {
    'memory': {
      'space_id': 'sp-1',
      'content': 'We ship on Fridays.',
      'revision': 4,
      'can_edit': true,
      'updated_by': 'user:u-1',
      'updated_at': '2026-12-01T09:00:00.000Z',
      'attachments': [
        {
          'kind': 'ticket',
          'ref_id': 't-1',
          'title': 'Fix login',
          'state': 'inProgress',
          'added_by': 'agent:c-1/main',
          'added_at': '2026-12-01T09:05:00.000Z',
          'readable': true,
          'availability': 'readable',
        },
        {
          'kind': 'document',
          'ref_id': 'd-1',
          'title': null,
          'state': null,
          'added_by': 'user:u-1',
          'added_at': '2026-12-01T09:06:00.000Z',
          'readable': false,
          'availability': 'not_readable',
        },
        {
          'kind': 'document',
          'ref_id': 'd-2',
          'title': null,
          'state': null,
          'added_by': 'user:u-1',
          'added_at': '2026-12-01T09:07:00.000Z',
          'readable': false,
          'availability': 'missing',
        },
        // A kind this build does not know is dropped.
        {
          'kind': 'canvas',
          'ref_id': 'x',
          'added_by': 'user:u-1',
          'added_at': '2026-12-01T09:08:00.000Z',
        },
      ],
    },
  };

  test('get sends the workspace and space and decodes the memory', () async {
    host.callResults['spaceMemory.get'] = memoryWire;
    final snapshot = await memories.get(workspaceId: 'ws-1', spaceId: 'sp-1');
    expect(snapshot.canEdit, isTrue);
    final view = snapshot.view;
    expect(host.calls.single.op, 'spaceMemory.get');
    expect(host.calls.single.args, {
      'workspace_id': 'ws-1',
      'space_id': 'sp-1',
    });
    final memory = view.memory;
    expect(memory.workspaceId, 'ws-1');
    expect(memory.spaceId, 'sp-1');
    expect(memory.content, 'We ship on Fridays.');
    expect(memory.revision, 4);
    expect(memory.updatedBy, 'user:u-1');
    expect(memory.updatedAt, DateTime.utc(2026, 12, 1, 9));
    expect(
      [for (final a in view.attachments) a.availability],
      [
        SpaceMemoryAttachmentAvailability.readable,
        SpaceMemoryAttachmentAvailability.notReadable,
        SpaceMemoryAttachmentAvailability.missing,
      ],
    );
    final ticket = view.attachments.first;
    expect(ticket.attachment.kind, SpaceMemoryAttachmentKind.ticket);
    expect(ticket.attachment.refId, 't-1');
    expect(ticket.attachment.addedBy, 'agent:c-1/main');
    expect(ticket.title, 'Fix login');
    expect(ticket.state, 'inProgress');
  });

  test('an empty memory decodes at revision 0', () async {
    host.callResults['spaceMemory.get'] = {
      'memory': {
        'space_id': 'sp-1',
        'content': '',
        'revision': 0,
        'updated_by': null,
        'updated_at': null,
        'attachments': <Object>[],
      },
    };
    final snapshot = await memories.get(workspaceId: 'ws-1', spaceId: 'sp-1');
    // A memory without `can_edit` is read-only.
    expect(snapshot.canEdit, isFalse);
    expect(
      snapshot.view.memory,
      SpaceMemory.empty(workspaceId: 'ws-1', spaceId: 'sp-1'),
    );
  });

  test('save, attach and detach send their args', () async {
    host.callResults['spaceMemory.save'] = memoryWire;
    host.callResults['spaceMemory.attach'] = memoryWire;
    host.callResults['spaceMemory.detach'] = memoryWire;
    await memories.save(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      content: 'New.',
      revision: 4,
    );
    await memories.attach(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      kind: SpaceMemoryAttachmentKind.document,
      refId: 'd-1',
    );
    await memories.detach(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      kind: SpaceMemoryAttachmentKind.ticket,
      refId: 't-1',
    );
    expect(
      [for (final c in host.calls) c.op],
      ['spaceMemory.save', 'spaceMemory.attach', 'spaceMemory.detach'],
    );
    expect(
      [for (final c in host.calls) c.args],
      [
        {
          'workspace_id': 'ws-1',
          'space_id': 'sp-1',
          'content': 'New.',
          'revision': 4,
        },
        {
          'workspace_id': 'ws-1',
          'space_id': 'sp-1',
          'kind': 'document',
          'ref_id': 'd-1',
        },
        {
          'workspace_id': 'ws-1',
          'space_id': 'sp-1',
          'kind': 'ticket',
          'ref_id': 't-1',
        },
      ],
    );
  });

  test('a stale save is a typed conflict with the current revision', () async {
    host.errors['spaceMemory.save'] = {
      'code': RpcErrorCodes.conflict,
      'message': 'The space memory changed since it was read.',
      'data': {'kind': 'space_memory_conflict', 'current_revision': 6},
    };
    await expectLater(
      memories.save(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        content: 'x',
        revision: 4,
      ),
      throwsA(
        isA<SpaceMemoryConflictException>().having(
          (e) => e.currentRevision,
          'currentRevision',
          6,
        ),
      ),
    );
  });

  test('the limits are typed refusals; other errors stay raw', () async {
    host.errors['spaceMemory.attach'] = {
      'code': RpcErrorCodes.invalidParams,
      'message': 'Full.',
      'data': {'kind': 'space_memory_attachments_full'},
    };
    await expectLater(
      memories.attach(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        kind: SpaceMemoryAttachmentKind.ticket,
        refId: 't-9',
      ),
      throwsA(
        isA<SpaceMemoryRefusedException>().having(
          (e) => e.code,
          'code',
          SpaceMemoryRefusedException.attachmentsFullKind,
        ),
      ),
    );
    host.errors['spaceMemory.get'] = {
      'code': RpcErrorCodes.notFound,
      'message': 'Space not found.',
    };
    await expectLater(
      memories.get(workspaceId: 'ws-1', spaceId: 'sp-1'),
      throwsA(isA<RemoteRpcException>()),
    );
  });

  test('watch subscribes to the space and decodes each snapshot', () async {
    host.snapshots['spaceMemory.watch'] = memoryWire;
    final view = await memories
        .watch(workspaceId: 'ws-1', spaceId: 'sp-1')
        .first;
    expect(host.subs.single.query, 'spaceMemory.watch');
    expect(host.subs.single.args, {'workspace_id': 'ws-1', 'space_id': 'sp-1'});
    expect(view.view.memory.revision, 4);
    expect(view.view.attachments, hasLength(3));
  });
}

typedef _Call = ({String op, Map<String, dynamic> args});

class _Host {
  _Host(this.channel) {
    channel.incoming.listen(_onFrame);
  }

  final RemoteRpcChannelPort channel;
  final List<_Call> calls = [];
  final List<({String query, Map<String, dynamic> args})> subs = [];
  final Map<String, Map<String, dynamic>> callResults = {};
  final Map<String, Map<String, dynamic>> errors = {};
  final Map<String, Map<String, dynamic>> snapshots = {};

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (frame['method'] as String?) {
      case 'initialize':
        _reply(id, {'capabilities': <String, dynamic>{}});
      case RpcMethods.subscribe:
        final query = params['query'] as String;
        subs.add((query: query, args: args));
        final subscriptionId = 's${subs.length}';
        _reply(id, {'subscriptionId': subscriptionId, 'rev': 0});
        final snapshot = snapshots[query];
        if (snapshot != null) {
          channel.send({
            'jsonrpc': '2.0',
            'method': RpcMethods.subSnapshot,
            'params': {
              'subscriptionId': subscriptionId,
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
        calls.add((op: op, args: args));
        final error = errors[op];
        if (error != null) {
          channel.send({'jsonrpc': '2.0', 'id': id, 'error': error});
          return;
        }
        _reply(id, {
          'op': op,
          'data': callResults[op] ?? const <String, dynamic>{},
        });
      default:
        _reply(id, const <String, dynamic>{});
    }
  }

  void _reply(Object? id, Map<String, dynamic> result) =>
      channel.send({'jsonrpc': '2.0', 'id': id, 'result': result});
}
