import 'package:cc_persistence/cc_persistence.dart';
import 'package:drift/drift.dart' hide Column, isNull, isNotNull;
import 'package:sqlite3/sqlite3.dart' show SqliteException;
import 'package:test/test.dart';

import 'helpers/test_database.dart';

void main() {
  late CacheDatabase db;

  setUp(() {
    db = createTestCacheDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  group('CacheDao - put and read', () {
    test('put and read a cache entry', () async {
      await db.cacheDao.put('ws-1', 'prDetail', '42', '{"title":"PR 42"}');

      final result = await db.cacheDao.read('ws-1', 'prDetail', '42');
      expect(result, '{"title":"PR 42"}');
    });

    test('read returns null for nonexistent entry', () async {
      final result = await db.cacheDao.read('ws-1', 'prDetail', '99');
      expect(result, isNull);
    });

    test('put overwrites existing entry with same key', () async {
      await db.cacheDao.put('ws-1', 'prDetail', '42', 'v1');
      await db.cacheDao.put('ws-1', 'prDetail', '42', 'v2');

      final result = await db.cacheDao.read('ws-1', 'prDetail', '42');
      expect(result, 'v2');
    });

    test('a kind nobody declared is refused', () async {
      // Durable state written into the cache would be pruned by nobody (the
      // sweep only knows declared kinds) or by a guess: it gets a table.
      await expectLater(
        db.cacheDao.put('ws-1', 'takeover', 'sp-1', '{}'),
        throwsA(isA<SqliteException>()),
      );
      expect(await db.cacheDao.read('ws-1', 'takeover', 'sp-1'), isNull);
    });

    test('different workspaceId are isolated', () async {
      await db.cacheDao.put('ws-1', 'prDetail', '42', 'ws1-data');
      await db.cacheDao.put('ws-2', 'prDetail', '42', 'ws2-data');

      expect(await db.cacheDao.read('ws-1', 'prDetail', '42'), 'ws1-data');
      expect(await db.cacheDao.read('ws-2', 'prDetail', '42'), 'ws2-data');
    });

    test('different kind are isolated', () async {
      await db.cacheDao.put('ws-1', 'prDetail', '42', 'detail');
      await db.cacheDao.put('ws-1', 'prFiles', '42', 'files');

      expect(await db.cacheDao.read('ws-1', 'prDetail', '42'), 'detail');
      expect(await db.cacheDao.read('ws-1', 'prFiles', '42'), 'files');
    });

    test('different key are isolated', () async {
      await db.cacheDao.put('ws-1', 'prDetail', '42', 'data42');
      await db.cacheDao.put('ws-1', 'prDetail', '99', 'data99');

      expect(await db.cacheDao.read('ws-1', 'prDetail', '42'), 'data42');
      expect(await db.cacheDao.read('ws-1', 'prDetail', '99'), 'data99');
    });
  });

  group('CacheDao - watch', () {
    test('watch emits null when no entry exists', () async {
      final stream = db.cacheDao.watch('ws-1', 'prDiff', 'key');
      final first = await stream.first;
      expect(first, isNull);
    });

    test('watch emits payload after put', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'hello');
      final stream = db.cacheDao.watch('ws-1', 'prDiff', 'key');
      final first = await stream.first;
      expect(first, 'hello');
    });

    test('watch emits updated payload after overwrite', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'v1');
      final sub = db.cacheDao.watch('ws-1', 'prDiff', 'key');
      expect(await sub.first, 'v1');

      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'v2');
      expect(await sub.first, 'v2');
    });
  });

  group('CacheDao - deleteEntry', () {
    test('deletes a single entry', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'data');
      await db.cacheDao.deleteEntry('ws-1', 'prDiff', 'key');

      final result = await db.cacheDao.read('ws-1', 'prDiff', 'key');
      expect(result, isNull);
    });

    test('deleteEntry is no-op when entry does not exist', () async {
      await db.cacheDao.deleteEntry('ws-1', 'prDiff', 'nonexistent');
      // Should not throw
    });

    test('deleteEntry does not affect other entries', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key1', 'data1');
      await db.cacheDao.put('ws-1', 'prDiff', 'key2', 'data2');

      await db.cacheDao.deleteEntry('ws-1', 'prDiff', 'key1');

      expect(await db.cacheDao.read('ws-1', 'prDiff', 'key1'), isNull);
      expect(await db.cacheDao.read('ws-1', 'prDiff', 'key2'), 'data2');
    });
  });

  group('CacheDao - deleteKind', () {
    test('deletes all entries for a kind', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key1', 'd1');
      await db.cacheDao.put('ws-1', 'prDiff', 'key2', 'd2');
      await db.cacheDao.put('ws-1', 'prFiles', 'key1', 'd3');

      await db.cacheDao.deleteKind('ws-1', 'prDiff');

      expect(await db.cacheDao.read('ws-1', 'prDiff', 'key1'), isNull);
      expect(await db.cacheDao.read('ws-1', 'prDiff', 'key2'), isNull);
      expect(await db.cacheDao.read('ws-1', 'prFiles', 'key1'), 'd3');
    });

    test('deleteKind does not affect other workspaces', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'ws1');
      await db.cacheDao.put('ws-2', 'prDiff', 'key', 'ws2');

      await db.cacheDao.deleteKind('ws-1', 'prDiff');

      expect(await db.cacheDao.read('ws-1', 'prDiff', 'key'), isNull);
      expect(await db.cacheDao.read('ws-2', 'prDiff', 'key'), 'ws2');
    });

    test('deleteKind is no-op when no entries exist', () async {
      await db.cacheDao.deleteKind('ws-1', 'nonexistent');
      // Should not throw
    });
  });

  group('CacheDao - deleteKindWithPrefix', () {
    test('deletes entries whose key starts with prefix', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'pr-42-detail', 'detail');
      await db.cacheDao.put('ws-1', 'prDiff', 'pr-42-files', 'files');
      await db.cacheDao.put('ws-1', 'prDiff', 'pr-99-detail', 'prFiles');

      await db.cacheDao.deleteKindWithPrefix('ws-1', 'prDiff', 'pr-42');

      expect(await db.cacheDao.read('ws-1', 'prDiff', 'pr-42-detail'), isNull);
      expect(await db.cacheDao.read('ws-1', 'prDiff', 'pr-42-files'), isNull);
      expect(
        await db.cacheDao.read('ws-1', 'prDiff', 'pr-99-detail'),
        'prFiles',
      );
    });

    test('deleteKindWithPrefix does not match partial prefixes', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'pr-4', 'data');

      await db.cacheDao.deleteKindWithPrefix('ws-1', 'prDiff', 'pr-42');

      expect(await db.cacheDao.read('ws-1', 'prDiff', 'pr-4'), 'data');
    });

    test('deleteKindWithPrefix is limited to workspace and kind', () async {
      await db.cacheDao.put('ws-1', 'prCommits', 'pr-42-x', 'data');
      await db.cacheDao.put('ws-2', 'prCommits', 'pr-42-x', 'prFiles');

      await db.cacheDao.deleteKindWithPrefix('ws-1', 'prCommits', 'pr-42');

      expect(await db.cacheDao.read('ws-1', 'prCommits', 'pr-42-x'), isNull);
      expect(await db.cacheDao.read('ws-2', 'prCommits', 'pr-42-x'), 'prFiles');
    });

    test('deleteKindWithPrefix is no-op when no entries match', () async {
      await db.cacheDao.deleteKindWithPrefix('ws-1', 'prDiff', 'nonexistent');
      // Should not throw
    });
  });

  group('CacheDao - empty and special values', () {
    test('put and read empty payload', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'key', '');
      final result = await db.cacheDao.read('ws-1', 'prDiff', 'key');
      expect(result, '');
    });

    test('put and read payload with special characters', () async {
      const payload = '{"key": "value with / slashes and \\ backslashes"}';
      await db.cacheDao.put('ws-1', 'prDiff', 'key', payload);
      final result = await db.cacheDao.read('ws-1', 'prDiff', 'key');
      expect(result, payload);
    });

    test('put and read payload with newlines', () async {
      const payload = 'line1\nline2\nline3';
      await db.cacheDao.put('ws-1', 'prDiff', 'key', payload);
      final result = await db.cacheDao.read('ws-1', 'prDiff', 'key');
      expect(result, payload);
    });

    test('put and read long payload', () async {
      final payload = 'x' * 10000;
      await db.cacheDao.put('ws-1', 'prDiff', 'key', payload);
      final result = await db.cacheDao.read('ws-1', 'prDiff', 'key');
      expect(result, payload);
    });
  });

  group('CacheDao composite key', () {
    test(
      'primary key constraint prevents duplicates with same composite key',
      () async {
        await db.cacheDao.put('ws-1', 'prDiff', 'key', 'first');
        await db.cacheDao.put('ws-1', 'prDiff', 'key', 'second');

        final count =
            await (db.select(db.cachesTable)..where(
                  (t) =>
                      t.workspaceId.equals('ws-1') &
                      t.kind.equals('prDiff') &
                      t.key.equals('key'),
                ))
                .get();
        // Since we use insertOnConflictUpdate, there should be one row
        expect(count, hasLength(1));
      },
    );

    test('updatedAt and a new revision are set on every put', () async {
      final before = DateTime.now();
      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'data');
      final first =
          await (db.select(db.cachesTable)..where(
                (t) =>
                    t.workspaceId.equals('ws-1') &
                    t.kind.equals('prDiff') &
                    t.key.equals('key'),
              ))
              .getSingleOrNull();
      expect(first, isNotNull);
      expect(first!.revision, greaterThan(0));
      expect(
        first.updatedAt.isAfter(before.subtract(const Duration(seconds: 1))),
        isTrue,
      );

      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'data-2');
      final second =
          await (db.select(db.cachesTable)..where(
                (t) =>
                    t.workspaceId.equals('ws-1') &
                    t.kind.equals('prDiff') &
                    t.key.equals('key'),
              ))
              .getSingle();
      expect(second.revision, greaterThan(first.revision));
    });

    test('a row deleted and written again never repeats a revision', () async {
      Future<int> revision() async =>
          (await (db.select(
            db.cachesTable,
          )..where((t) => t.key.equals('key'))).getSingle()).revision;

      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'one');
      final first = await revision();
      await db.cacheDao.deleteEntry('ws-1', 'prDiff', 'key');
      await db.cacheDao.put('ws-1', 'prDiff', 'key', 'two');
      expect(await revision(), greaterThan(first));
    });

    test('watch emits the payload written after a delete in the same turn', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'watched', 'stale');
      final emissions = <String?>[];
      final sub = db.cacheDao
          .watch('ws-1', 'prDiff', 'watched')
          .listen(emissions.add);
      await pumpEventQueue();
      expect(emissions, ['stale']);

      // Invalidate, then refetch: both writes are queued before the watched
      // query runs again, so it never sees the row absent.
      final cleared = db.cacheDao.deleteEntry('ws-1', 'prDiff', 'watched');
      final refilled = db.cacheDao.put('ws-1', 'prDiff', 'watched', 'fresh');
      await Future.wait([cleared, refilled]);
      await pumpEventQueue();
      expect(emissions.last, 'fresh');
      await sub.cancel();
    });

    test('watch ignores unrelated key writes when revision is unchanged', () async {
      await db.cacheDao.put('ws-1', 'prDiff', 'watched', 'initial');
      final emissions = <String?>[];
      final sub = db.cacheDao
          .watch('ws-1', 'prDiff', 'watched')
          .listen(emissions.add);
      await pumpEventQueue();
      expect(emissions, ['initial']);

      // Writing an unrelated key invalidates the table in Drift, but the
      // revision column for `watched` did not change, so watch must not re-emit.
      await db.cacheDao.put('ws-1', 'prDiff', 'other', 'noise');
      await pumpEventQueue();
      expect(emissions, ['initial']);

      await db.cacheDao.put('ws-1', 'prDiff', 'watched', 'updated');
      await pumpEventQueue();
      expect(emissions, ['initial', 'updated']);
      await sub.cancel();
    });
  });
}
