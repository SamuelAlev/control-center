import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        RpcErrorCodes,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException,
        ValidationException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/catalog/space_memory_ops.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:test/test.dart';

import '../helpers/space_memory_fixture.dart';

/// `spaceMemory.get/watch/save/attach/detach` over the real memory tables and
/// the server's ReBAC engine: the space must be one of the call's workspace,
/// the space gates run as the person at the call, every memory says whether
/// that person may change it, and each attachment shows only what they may
/// read of its target.
void main() {
  late SpaceMemoryFixture fixture;
  late Set<String> unreadable;
  late Set<String> readOnly;
  late List<RepoOp> ops;
  late WatchQuery watchQuery;

  setUp(() async {
    unreadable = {};
    readOnly = {};
    fixture = await SpaceMemoryFixture.open(
      access:
          ({
            required workspaceId,
            required spaceId,
            required userId,
            required write,
          }) async {
            if (unreadable.contains(userId) ||
                (write && readOnly.contains(userId))) {
              throw const AuthException('Permission denied for this space');
            }
          },
    );
    final pack = buildSpaceMemoryOps(
      memory: fixture.service,
      canEdit: (workspaceId, userId, spaceId) async =>
          !unreadable.contains(userId) && !readOnly.contains(userId),
    );
    ops = pack.ops;
    watchQuery = pack.watches.single;
  });

  tearDown(() => fixture.close());

  Future<Map<String, Object?>> call(
    String name,
    Map<String, Object?> args, {
    String workspaceId = 'ws-1',
    String userId = 'u-1',
  }) async {
    final result = await ops
        .firstWhere((o) => o.name == name)
        .handler(
          RepoOpContext(
            args: {'space_id': 'space-1', ...args},
            workspaceId: workspaceId,
            deviceId: 'device-1',
            userId: userId,
          ),
        );
    return Map<String, Object?>.from(result['memory'] as Map);
  }

  Stream<Map<String, dynamic>> watch({String userId = 'u-1'}) =>
      watchQuery.handler(
        WatchQueryContext(
          args: {'space_id': 'space-1'},
          workspaceId: 'ws-1',
          deviceId: 'device-1',
          userId: userId,
        ),
      );

  List<Map<String, Object?>> attachmentsOf(Map<String, Object?> memory) => [
    for (final a in memory['attachments']! as List)
      Map<String, Object?>.from(a as Map),
  ];

  test('every op is a member op of the spaceMemory domain', () {
    expect(ops.map((o) => o.name), [
      'spaceMemory.get',
      'spaceMemory.save',
      'spaceMemory.attach',
      'spaceMemory.detach',
    ]);
    expect(watchQuery.name, 'spaceMemory.watch');
    expect(
      ops.firstWhere((o) => o.name == 'spaceMemory.get').kind.name,
      'read',
    );
  });

  group('reading', () {
    test('an unwritten memory is empty at revision 0, with can_edit', () async {
      final memory = await call('spaceMemory.get', {});
      expect(memory['space_id'], 'space-1');
      expect(memory['content'], '');
      expect(memory['revision'], 0);
      expect(memory['can_edit'], isTrue);
      expect(memory['updated_by'], isNull);
      expect(memory['attachments'], isEmpty);
    });

    test('can_edit is false for someone without the write gate', () async {
      readOnly.add('u-2');
      final memory = await call('spaceMemory.get', {}, userId: 'u-2');
      expect(memory['can_edit'], isFalse);
      await expectLater(
        call('spaceMemory.save', {
          'content': 'x',
          'revision': 0,
        }, userId: 'u-2'),
        throwsA(isA<AuthException>()),
      );
    });

    test('someone without the read gate reads nothing', () async {
      unreadable.add('u-2');
      await expectLater(
        call('spaceMemory.get', {}, userId: 'u-2'),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        watch(userId: 'u-2').first,
        throwsA(isA<AuthException>()),
      );
    });

    test('a space of another workspace is not found', () async {
      // space-1 is ws-1's; asked for in ws-2 it does not exist.
      await expectLater(
        call('spaceMemory.get', {}, workspaceId: 'ws-2'),
        throwsA(isA<NotFoundException>()),
      );
      await expectLater(
        call('spaceMemory.save', {
          'space_id': 'space-9',
          'content': 'x',
          'revision': 0,
        }),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('saving', () {
    test('saves over the revision read, as the person', () async {
      final first = await call('spaceMemory.save', {
        'content': 'Ship on Fridays.',
        'revision': 0,
      });
      expect(first['content'], 'Ship on Fridays.');
      expect(first['revision'], 1);
      expect(first['updated_by'], 'user:u-1');
      expect(first['updated_at'], isA<String>());
      expect(first['can_edit'], isTrue);

      final second = await call('spaceMemory.save', {
        'content': 'Ship on Thursdays.',
        'revision': 1,
      });
      expect(second['revision'], 2);
    });

    test('a stale revision is a conflict naming the current one', () async {
      await call('spaceMemory.save', {'content': 'A', 'revision': 0});
      await call('spaceMemory.save', {'content': 'B', 'revision': 1});
      Object? error;
      try {
        await call('spaceMemory.save', {'content': 'Mine', 'revision': 1});
      } on Object catch (e) {
        error = e;
      }
      expect(error, isA<SpaceMemoryConflictException>());
      final mapped = mapAppExceptionToRpc(error!)!;
      expect(mapped.code, RpcErrorCodes.conflict);
      expect(mapped.data, {
        'kind': 'space_memory_conflict',
        'current_revision': 2,
      });
      expect((await call('spaceMemory.get', {}))['content'], 'B');
    });

    test('a text over the limit is refused with its kind', () async {
      Object? error;
      try {
        await call('spaceMemory.save', {
          'content': 'x' * (SpaceMemoryLimits.maxContentChars + 1),
          'revision': 0,
        });
      } on Object catch (e) {
        error = e;
      }
      expect(error, isA<SpaceMemoryRefusedException>());
      final mapped = mapAppExceptionToRpc(error!)!;
      expect(mapped.code, RpcErrorCodes.validation);
      expect(mapped.data, {'kind': 'space_memory_too_long'});
      expect((await call('spaceMemory.get', {}))['revision'], 0);
    });

    test('a malformed save is refused before anything is written', () async {
      await expectLater(
        call('spaceMemory.save', {'content': 'x', 'revision': '0'}),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        call('spaceMemory.save', {'content': 7, 'revision': 0}),
        throwsA(isA<ValidationException>()),
      );
      expect((await call('spaceMemory.get', {}))['revision'], 0);
    });
  });

  group('attachments', () {
    test('each person sees an attachment only as they may read it', () async {
      await call('spaceMemory.attach', {'kind': 'ticket', 'ref_id': 't-1'});
      await call('spaceMemory.attach', {
        'kind': 'document',
        'ref_id': 'd-private',
      });
      final mine = attachmentsOf(await call('spaceMemory.get', {}));
      expect(mine.map((a) => (a['ref_id'], a['availability'], a['title'])), [
        ('t-1', 'readable', 'Fix login'),
        ('d-private', 'readable', 'Private plan'),
      ]);
      expect(mine.first['state'], 'inProgress');
      expect(mine.first['added_by'], 'user:u-1');

      final theirs = attachmentsOf(
        await call('spaceMemory.get', {}, userId: 'u-2'),
      );
      final private = theirs.firstWhere((a) => a['ref_id'] == 'd-private');
      expect(private['availability'], 'not_readable');
      expect(private['readable'], isFalse);
      expect(private['title'], isNull);
      expect(private['state'], isNull);
    });

    test('an attachment someone may not read reaches them only if they can '
        'edit the memory (to remove it)', () async {
      await call('spaceMemory.attach', {'kind': 'ticket', 'ref_id': 't-1'});
      await call('spaceMemory.attach', {
        'kind': 'document',
        'ref_id': 'd-private',
      });
      readOnly.add('u-2');
      final theirs = attachmentsOf(
        await call('spaceMemory.get', {}, userId: 'u-2'),
      );
      expect(theirs.map((a) => a['ref_id']), ['t-1']);
    });

    test('a target the person may not read cannot be attached', () async {
      await expectLater(
        call('spaceMemory.attach', {
          'kind': 'document',
          'ref_id': 'd-private',
        }, userId: 'u-2'),
        throwsA(isA<NotFoundException>()),
      );
      await expectLater(
        call('spaceMemory.attach', {'kind': 'document', 'ref_id': 'd-gone'}),
        throwsA(isA<NotFoundException>()),
      );
      expect(attachmentsOf(await call('spaceMemory.get', {})), isEmpty);
    });

    test('detach removes the attachment, and a bad kind is refused', () async {
      await call('spaceMemory.attach', {
        'kind': 'document',
        'ref_id': 'd-shared',
      });
      final after = await call('spaceMemory.detach', {
        'kind': 'document',
        'ref_id': 'd-shared',
      });
      expect(after['attachments'], isEmpty);
      await expectLater(
        call('spaceMemory.attach', {'kind': 'pdf', 'ref_id': 'd-shared'}),
        throwsA(isA<ValidationException>()),
      );
    });

    test('a full memory refuses one more with its kind', () async {
      for (var n = 0; n < SpaceMemoryLimits.maxAttachments; n++) {
        await call('spaceMemory.attach', {'kind': 'ticket', 'ref_id': 't-$n'});
      }
      Object? error;
      try {
        await call('spaceMemory.attach', {'kind': 'ticket', 'ref_id': 't-99'});
      } on Object catch (e) {
        error = e;
      }
      expect(error, isA<SpaceMemoryRefusedException>());
      final mapped = mapAppExceptionToRpc(error!)!;
      expect(mapped.code, RpcErrorCodes.validation);
      expect(mapped.data, {'kind': 'space_memory_attachments_full'});
      expect(
        attachmentsOf(await call('spaceMemory.get', {})),
        hasLength(SpaceMemoryLimits.maxAttachments),
      );
    });
  });

  group('watch', () {
    test('emits after a save and after an attachment-only change', () async {
      final frames = <Map<String, Object?>>[];
      final sub = watch().listen(
        (frame) =>
            frames.add(Map<String, Object?>.from(frame['memory'] as Map)),
      );
      addTearDown(sub.cancel);
      // Waits until the latest frame meets [test], or fails after 5 s.
      Future<void> frameWhere(bool Function(Map<String, Object?>) test) async {
        final deadline = DateTime.now().add(const Duration(seconds: 5));
        while (frames.isEmpty || !test(frames.last)) {
          if (DateTime.now().isAfter(deadline)) {
            fail('no frame matched; last: ${frames.lastOrNull}');
          }
          await Future<void>.delayed(const Duration(milliseconds: 10));
        }
      }

      await frameWhere((m) => m['revision'] == 0);
      expect(frames.last['can_edit'], isTrue);

      await call('spaceMemory.save', {'content': 'Notes', 'revision': 0});
      await frameWhere((m) => m['content'] == 'Notes');

      // An attachment changes no revision and no text, and still emits.
      await call('spaceMemory.attach', {'kind': 'ticket', 'ref_id': 't-1'});
      await frameWhere((m) => attachmentsOf(m).length == 1);
      expect(frames.last['revision'], 1);
      expect(attachmentsOf(frames.last).single['ref_id'], 't-1');

      await call('spaceMemory.detach', {'kind': 'ticket', 'ref_id': 't-1'});
      await frameWhere((m) => attachmentsOf(m).isEmpty);
      expect(frames.last['content'], 'Notes');
    });

    test('ends for someone who lost read on the space, instead of sending '
        'the next change', () async {
      final frames = <Object?>[];
      Object? error;
      final sub = watch(userId: 'u-2').listen(
        frames.add,
        onError: (Object e) => error = e,
        cancelOnError: true,
      );
      addTearDown(sub.cancel);
      final deadline = DateTime.now().add(const Duration(seconds: 5));
      while (frames.isEmpty) {
        if (DateTime.now().isAfter(deadline)) {
          fail('no first frame');
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      unreadable.add('u-2');
      await call('spaceMemory.save', {'content': 'Secret', 'revision': 0});
      while (error == null) {
        if (DateTime.now().isAfter(deadline)) {
          fail('the watch went on: $frames');
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(error, isA<AuthException>());
      expect(frames, hasLength(1));
    });
  });
}
