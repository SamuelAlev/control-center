@TestOn('!windows')
library;

// POSIX-only: the real-file backup flow (drift open/close/reopen of
// workspace files + VACUUM INTO) hangs on the Windows CI runner's
// first DB query (30s test timeout, then 'Can't re-open a database
// after closing it' from teardown). Needs on-machine debugging; the
// in-memory executor suites still cover the schema on Windows.

import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/ports/database_backup_port.dart';
import 'package:cc_domain/core/domain/ports/secret_store_port.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart'
    show WorkspaceFileReplacingException;
import 'package:cc_domain/core/domain/services/webhook_secret_vault.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:test/test.dart';

/// [AppDatabaseBackupService] backs the `server.backupNow` RPC op.
///
/// Splitting the database changed what a backup IS: persistence is now a set of
/// files, so a snapshot is a timestamped DIRECTORY holding `global.db`, one
/// `<id>/workspace.db` per workspace and a `manifest.json` that says what was
/// captured. The manifest is the part that matters most — without it a restore
/// cannot tell a complete snapshot from one that died halfway.
///
/// The split also bought two operations a single file could not offer and both
/// are the same `VACUUM INTO`: exporting one workspace as one file and adopting
/// such a file back.
/// The names of the memory domains in [db], sorted.
Future<List<String>> _domainNames(WorkspaceDatabase db) async => [
  for (final row
      in await db
          .customSelect('SELECT name FROM memory_domains ORDER BY name')
          .get())
    row.read<String>('name'),
];

void main() {
  // A snapshot legitimately holds several WorkspaceDatabase instances at once
  // (the live ones plus the reopened copies); drift's duplicate-instance warning
  // is about sharing ONE executor, which never happens here.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Directory tmp;
  late GlobalDatabase global;
  late WorkspaceDatabaseManager workspaces;
  late WebhookSecretVault vault;
  late DomainEventBus bus;
  final warnings = <String>[];

  /// Fixed clock so snapshot directory names are assertable.
  var now = DateTime.utc(2026, 7, 5, 12, 34, 56);

  AppDatabaseBackupService service({String? backupsDir, String? exportsDir}) =>
      AppDatabaseBackupService(
        global: global,
        workspaces: workspaces,
        backupsDir: backupsDir ?? '${tmp.path}/backups',
        exportsDir: exportsDir,
        webhookSecrets: vault,
        eventBus: bus,
        now: () => now,
        onWarn: warnings.add,
      );

  /// Expects a refused import of kind [refusal].
  Matcher refusedAs(WorkspaceImportRefusal refusal) => throwsA(
    isA<WorkspaceImportRefusedException>().having(
      (e) => e.refusal,
      'refusal',
      refusal,
    ),
  );

  Future<void> seedWorkspace(String id, {required String domainName}) async {
    await global.workspaceRegistryDao.upsertWorkspace(
      WorkspacesTableCompanion.insert(id: id, name: 'WS $id'),
    );
    final db = await workspaces.create(id);
    await db.customStatement(
      'INSERT INTO memory_domains (id, workspace_id, name, label) '
      'VALUES (?, ?, ?, ?)',
      ['d-$id', id, domainName, domainName],
    );
  }

  setUp(() async {
    warnings.clear();
    now = DateTime.utc(2026, 7, 5, 12, 34, 56);
    vault = WebhookSecretVault(InMemorySecretStore());
    bus = DomainEventBus();
    tmp = Directory.systemTemp.createTempSync('db_backup_service');
    global = GlobalDatabase(NativeDatabase(File('${tmp.path}/global.db')));
    // In-process executor, not the default createInBackground isolate: the
    // per-database background isolate handshake is unreliable on the Windows
    // CI runner (first query hangs → 30s test timeout), and nothing under
    // test here is executor-specific — the files, VACUUM INTO and the
    // manifest are identical either way.
    workspaces = WorkspaceDatabaseManager(
      dataDir: tmp.path,
      global: global,
      executorFactory: (id) =>
          NativeDatabase(File(workspaceDatabasePath(tmp.path, id))),
    );
    await workspaces.loadInstallId();
  });

  tearDown(() async {
    bus.dispose();
    await workspaces.closeAll();
    await global.close();
    if (tmp.existsSync()) {
      tmp.deleteSync(recursive: true);
    }
  });

  group('backupNow', () {
    test('writes a snapshot directory holding every database file', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      await seedWorkspace('ws2', domainName: 'Grace');

      final path = await service().backupNow();

      // A timestamped directory with a filesystem-safe name (no ':' or '.').
      expect(Directory(path).existsSync(), isTrue);
      expect(path, contains('2026-07-05T12-34-56'));
      expect(path.split(Platform.pathSeparator).last, isNot(contains(':')));
      expect(File('$path/global.db').existsSync(), isTrue);
      expect(File('$path/ws1/workspace.db').existsSync(), isTrue);
      expect(File('$path/ws2/workspace.db').existsSync(), isTrue);
      expect(
        File('$path/${AppDatabaseBackupService.manifestFileName}').existsSync(),
        isTrue,
      );
    });

    test(
      'the manifest records the schema versions and every captured file',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');

        final path = await service().backupNow();
        final manifest =
            jsonDecode(
                  File(
                    '$path/${AppDatabaseBackupService.manifestFileName}',
                  ).readAsStringSync(),
                )
                as Map<String, Object?>;

        expect(manifest['format'], 2);
        expect(manifest['created_at'], '2026-07-05T12:34:56.000Z');
        final globalEntry = manifest['global']! as Map<String, Object?>;
        expect(globalEntry['file'], 'global.db');
        expect(globalEntry['user_version'], global.schemaVersion);
        expect(globalEntry['bytes'], File('$path/global.db').lengthSync());
        expect(globalEntry['quick_check'], 'ok');
        expect(
          globalEntry['sha256'],
          await backupFileDigest(File('$path/global.db').openRead()),
        );

        final entries = (manifest['workspaces']! as List<Object?>)
            .cast<Map<String, Object?>>();
        expect(entries, hasLength(1));
        expect(entries.single['workspace_id'], 'ws1');
        expect(entries.single['file'], 'ws1/workspace.db');
        final copy = File('$path/ws1/workspace.db');
        expect(entries.single['bytes'], copy.lengthSync());
        // Measured on the copy, so a later truncation or edit is detectable.
        expect(
          entries.single['sha256'],
          await backupFileDigest(copy.openRead()),
        );
        expect(entries.single['quick_check'], 'ok');
        expect(
          entries.single['user_version'],
          WorkspaceDatabase.currentSchemaVersion,
        );
        expect(
          entries.single['application_id'],
          WorkspaceDatabase.fileApplicationId,
        );
        expect(manifest['skipped_workspaces'], isEmpty);
      },
    );

    test(
      'a registered workspace with no file yet is skipped, not fatal',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');
        // Registered but never written to, so no file exists.
        await global.workspaceRegistryDao.upsertWorkspace(
          WorkspacesTableCompanion.insert(id: 'untouched', name: 'Untouched'),
        );

        final path = await service().backupNow();
        final manifest =
            jsonDecode(
                  File(
                    '$path/${AppDatabaseBackupService.manifestFileName}',
                  ).readAsStringSync(),
                )
                as Map<String, Object?>;

        expect(manifest['skipped_workspaces'], [
          {'workspace_id': 'untouched', 'reason': 'no_file'},
        ]);
        expect(manifest['workspaces']! as List<Object?>, hasLength(1));
        expect(
          warnings.any((w) => w.contains('untouched')),
          isTrue,
          reason: 'what a backup did NOT capture must be visible, not implicit',
        );
      },
    );

    test('the snapshot is a real, independent, reopenable database', () async {
      await seedWorkspace('ws1', domainName: 'Ada');

      final path = await service().backupNow();
      await workspaces.closeAll();
      await global.close();

      final restoredGlobal = GlobalDatabase(
        NativeDatabase(File('$path/global.db')),
      );
      addTearDown(restoredGlobal.close);
      final ws = await restoredGlobal.workspaceRegistryDao.getById('ws1');
      expect(ws, isNotNull);
      expect(ws!.name, 'WS ws1');

      final restoredWorkspace = WorkspaceDatabase(
        NativeDatabase(File('$path/ws1/workspace.db')),
        workspaceId: 'ws1',
      );
      addTearDown(restoredWorkspace.close);
      expect(await _domainNames(restoredWorkspace), <String>['Ada']);
    });

    test('two backups produce two distinct snapshot directories', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();

      final first = await svc.backupNow();
      now = now.add(const Duration(seconds: 1));
      final second = await svc.backupNow();

      expect(first, isNot(second));
      expect(Directory(first).existsSync(), isTrue);
      expect(Directory(second).existsSync(), isTrue);
    });
  });

  group('listBackups', () {
    test('reports nothing before a backup has ever been taken', () async {
      expect(await service().listBackups(), isEmpty);
    });

    test('describes each snapshot, newest first', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      await seedWorkspace('ws2', domainName: 'Grace');
      final svc = service();

      final older = await svc.backupNow();
      now = now.add(const Duration(minutes: 5));
      final newer = await svc.backupNow();

      final listed = await svc.listBackups();

      expect(listed.map((s) => s.path), [newer, older]);
      final first = listed.first;
      expect(first.complete, isTrue);
      expect(first.createdAt, DateTime.utc(2026, 7, 5, 12, 39, 56));
      expect(first.bytes, greaterThan(0));
      expect(
        first.workspaces.map((w) => w.workspaceId).toList()..sort(),
        <String>['ws1', 'ws2'],
      );
      // The per-workspace path is what `importWorkspace` takes back — that is
      // what makes restoring a workspace the existing import op.
      final ws1 = first.workspaces.firstWhere((w) => w.workspaceId == 'ws1');
      expect(File(ws1.path).existsSync(), isTrue);
      expect(ws1.bytes, greaterThan(0));
    });

    test('the exports lane is never reported as a snapshot', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      await svc.backupNow();
      // Exports default to a directory INSIDE the backups directory, so a
      // listing that walked children blindly would count a pile of exported
      // files as a backup nobody took.
      await svc.exportWorkspace('ws1');

      final listed = await svc.listBackups();

      expect(listed, hasLength(1));
      expect(listed.single.path.endsWith('exports'), isFalse);
    });

    test('a snapshot whose manifest is gone is listed as incomplete', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      final path = await svc.backupNow();
      File('$path/${AppDatabaseBackupService.manifestFileName}').deleteSync();

      final listed = await svc.listBackups();

      expect(listed, hasLength(1));
      final snapshot = listed.single;
      expect(snapshot.complete, isFalse);
      expect(snapshot.createdAt, isNull);
      // Still restorable one workspace at a time — the layout says what the
      // manifest no longer can, and hiding it is how an operator comes to
      // believe they have no backup when they have most of one.
      expect(snapshot.workspaces.map((w) => w.workspaceId), <String>['ws1']);
    });

    test(
      'a snapshot missing a file the manifest names is incomplete',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');
        await seedWorkspace('ws2', domainName: 'Grace');
        final svc = service();
        final path = await svc.backupNow();
        File('$path/ws2/workspace.db').deleteSync();

        final snapshot = (await svc.listBackups()).single;

        expect(snapshot.complete, isFalse);
        expect(snapshot.workspaces.map((w) => w.workspaceId), <String>['ws1']);
      },
    );

    test('records the workspaces the backup could not capture', () async {
      // Registered but never written to, so it has no file — `backupNow`
      // records it as skipped rather than failing the whole snapshot.
      await global.workspaceRegistryDao.upsertWorkspace(
        WorkspacesTableCompanion.insert(id: 'ws-empty', name: 'Empty'),
      );
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      await svc.backupNow();

      final snapshot = (await svc.listBackups()).single;

      expect(snapshot.skippedWorkspaceIds, <String>['ws-empty']);
      expect(snapshot.workspaces.map((w) => w.workspaceId), <String>['ws1']);
      expect(snapshot.complete, isFalse);
    });

    test('a truncated listed file is not a complete backup', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      final path = await svc.backupNow();
      File('$path/ws1/workspace.db').writeAsBytesSync([0]);
      final snapshot = (await svc.listBackups()).single;
      expect(snapshot.complete, isFalse);
    });
  });

  group('listWorkspaceBackups', () {
    test('reports nothing before a backup has been taken', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      expect(await service().listWorkspaceBackups('ws-a'), isEmpty);
    });

    test('lists only this workspace, newest first, restorable', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      await seedWorkspace('ws-b', domainName: 'B');
      final backups = service();
      final older = await backups.backupWorkspace('ws-a');
      now = now.add(const Duration(days: 7));
      final newer = await backups.backupWorkspace('ws-a');
      await backups.backupWorkspace('ws-b');

      final listed = await backups.listWorkspaceBackups('ws-a');

      expect(listed.map((b) => b.workspaces.single.path), [newer, older]);
      expect(listed.first.createdAt, now);
      expect(listed.first.complete, isTrue);
      // The copy and its manifest.
      expect(
        listed.first.bytes,
        File(newer).lengthSync() +
            File(
              '${File(newer).parent.path}/'
              '${AppDatabaseBackupService.manifestFileName}',
            ).lengthSync(),
      );
      expect(listed.first.workspaces.single.workspaceId, 'ws-a');
    });

    test('never reports them as install snapshots', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      await backups.backupWorkspace('ws-a');
      expect(await backups.listBackups(), isEmpty);
    });

    test('a backup with no usable file is incomplete, not hidden', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      File(await backups.backupWorkspace('ws-a')).writeAsBytesSync(const []);
      now = now.add(const Duration(days: 7));
      File(await backups.backupWorkspace('ws-a')).deleteSync();

      final listed = await backups.listWorkspaceBackups('ws-a');

      expect(listed, hasLength(2));
      for (final backup in listed) {
        expect(backup.complete, isFalse);
        expect(backup.workspaces, isEmpty);
      }
    });

    test('a linked database file is not offered for restore', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      final path = await backups.backupWorkspace('ws-a');
      final elsewhere = '${tmp.path}/elsewhere.db';
      File(path).renameSync(elsewhere);
      Link(path).createSync(elsewhere);

      final listed = await backups.listWorkspaceBackups('ws-a');

      expect(listed.single.complete, isFalse);
      expect(listed.single.workspaces, isEmpty);
    });

    test('rejects an id that is not a safe path segment', () {
      expect(
        () => service().listWorkspaceBackups('../ws-a'),
        throwsArgumentError,
      );
    });
  });

  group('scheduled backup lifecycle', () {
    String nameOf(String dbPath) => dbPath.split('/').reversed.elementAt(1);

    test('resolves a backup by name, never by path', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      final path = await backups.backupWorkspace('ws-a');

      expect(await backups.workspaceBackupFile('ws-a', nameOf(path)), path);
      expect(
        await backups.workspaceBackupFile('ws-a', '2020-01-01T00-00-00-000Z'),
        isNull,
      );
      for (final name in ['..', '../ws-b', '/etc/passwd', path]) {
        expect(
          () => backups.workspaceBackupFile('ws-a', name),
          throwsArgumentError,
          reason: name,
        );
      }
    });

    test(
      'a backup of another workspace cannot be named from this one',
      () async {
        await seedWorkspace('ws-a', domainName: 'A');
        await seedWorkspace('ws-b', domainName: 'B');
        final backups = service();
        final path = await backups.backupWorkspace('ws-b');

        expect(await backups.workspaceBackupFile('ws-a', nameOf(path)), isNull);
        await expectLater(
          backups.deleteWorkspaceBackup('ws-a', nameOf(path)),
          throwsStateError,
        );
        expect(File(path).existsSync(), isTrue);
      },
    );

    test('a linked file is not handed out', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      final path = await backups.backupWorkspace('ws-a');
      final elsewhere = '${tmp.path}/elsewhere.db';
      File(path).renameSync(elsewhere);
      Link(path).createSync(elsewhere);

      expect(await backups.workspaceBackupFile('ws-a', nameOf(path)), isNull);
    });

    test('deletes one backup and keeps the rest', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      final older = await backups.backupWorkspace('ws-a');
      now = now.add(const Duration(days: 7));
      final newer = await backups.backupWorkspace('ws-a');

      await backups.deleteWorkspaceBackup('ws-a', nameOf(older));

      final listed = await backups.listWorkspaceBackups('ws-a');
      expect(listed.single.workspaces.single.path, newer);
    });

    test('reports only workspaces that are no longer live', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      await seedWorkspace('ws-b', domainName: 'B');
      final backups = service();
      await backups.backupWorkspace('ws-a');
      await backups.backupWorkspace('ws-b');
      expect(await backups.listOrphanedWorkspaceBackups(), isEmpty);

      await global.workspaceRegistryDao.deleteWorkspace('ws-b');

      final orphans = await backups.listOrphanedWorkspaceBackups();
      expect(orphans.single.workspaceId, 'ws-b');
      expect(orphans.single.workspaceName, 'WS ws-b');
      expect(orphans.single.backups, hasLength(1));
    });

    test('a workspace with no backups left is not reported', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      final path = await backups.backupWorkspace('ws-a');
      await global.workspaceRegistryDao.deleteWorkspace('ws-a');

      await backups.deleteOrphanedWorkspaceBackup('ws-a', nameOf(path));

      expect(await backups.listOrphanedWorkspaceBackups(), isEmpty);
    });

    test('the orphan lane cannot reach a live workspace', () async {
      await seedWorkspace('ws-a', domainName: 'A');
      final backups = service();
      final path = await backups.backupWorkspace('ws-a');

      await expectLater(
        backups.deleteOrphanedWorkspaceBackup('ws-a', nameOf(path)),
        throwsStateError,
      );
      expect(File(path).existsSync(), isTrue);
    });
  });

  group('snapshot lifecycle', () {
    test('deletes a selected incomplete install snapshot by name', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      final removed = await svc.backupNow();
      File(
        '$removed/${AppDatabaseBackupService.manifestFileName}',
      ).deleteSync();
      now = now.add(const Duration(seconds: 1));
      final retained = await svc.backupNow();

      await svc.deleteBackup(removed.split(Platform.pathSeparator).last);

      expect(Directory(removed).existsSync(), isFalse);
      expect(Directory(retained).existsSync(), isTrue);
      expect((await svc.listBackups()).single.path, retained);
    });

    test(
      'refuses arbitrary names, paths, and symbolic-link snapshots',
      () async {
        final svc = service();
        final outside = Directory('${tmp.path}/outside')..createSync();
        final sentinel = File('${outside.path}/keep')
          ..writeAsStringSync('safe');
        final root = Directory('${tmp.path}/backups')..createSync();
        const name = '2026-07-05T12-34-56-000Z';
        Link('${root.path}/$name').createSync(outside.path);

        for (final input in ['../outside', outside.path, 'exports', 'ws1']) {
          await expectLater(svc.deleteBackup(input), throwsArgumentError);
        }
        await expectLater(svc.deleteBackup(name), throwsStateError);
        expect(sentinel.readAsStringSync(), 'safe');
      },
    );

    test(
      'unlinks children without following symlinks out of a snapshot',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');
        final svc = service();
        final path = await svc.backupNow();
        final outside = Directory('${tmp.path}/outside')..createSync();
        final sentinel = File('${outside.path}/keep')
          ..writeAsStringSync('safe');
        Link('$path/external').createSync(outside.path);

        await svc.deleteBackup(path.split(Platform.pathSeparator).last);

        expect(Directory(path).existsSync(), isFalse);
        expect(sentinel.readAsStringSync(), 'safe');
      },
    );

    test(
      'workspace backups copy only their workspace and remain unlisted',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');
        await seedWorkspace('ws2', domainName: 'Grace');
        final svc = service();
        final path = await svc.backupWorkspace('ws1');

        expect(path, contains('/workspace-backups/ws1/'));
        expect(File(path).existsSync(), isTrue);
        expect(
          File(path).parent
              .listSync()
              .map((entry) => entry.path.split(Platform.pathSeparator).last)
              .toList()
            ..sort(),
          [
            AppDatabaseBackupService.manifestFileName,
            workspaceDatabaseFileName,
          ],
        );
        expect(
          Directory('${tmp.path}/backups/workspace-backups/ws2').existsSync(),
          isFalse,
        );
        expect(await svc.listBackups(), isEmpty);
        final copy = WorkspaceDatabase(
          NativeDatabase(File(path)),
          workspaceId: 'ws1',
        );
        addTearDown(copy.close);
        expect(await _domainNames(copy), <String>['Ada']);
        await expectLater(svc.backupWorkspace('../ws2'), throwsArgumentError);
        await expectLater(svc.backupWorkspace('missing'), throwsStateError);
      },
    );

    test(
      'workspace snapshot path is immutable and scoped roots refuse links',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');
        final svc = service();
        final first = await svc.backupWorkspace('ws1');
        await expectLater(svc.backupWorkspace('ws1'), throwsStateError);
        expect(File(first).existsSync(), isTrue);

        final outside = Directory('${tmp.path}/outside')..createSync();
        Link(
          '${tmp.path}/backups/workspace-backups/ws2',
        ).createSync(outside.path);
        await expectLater(
          svc.deleteBackupsOlderThan(
            age: const Duration(days: 1),
            workspaceId: 'ws2',
          ),
          throwsStateError,
        );
      },
    );

    test(
      'retention prunes only matching scope and strictly older snapshots',
      () async {
        await seedWorkspace('ws1', domainName: 'Ada');
        await seedWorkspace('ws2', domainName: 'Grace');
        final svc = service();
        final oldInstall = await svc.backupNow();
        final oldWs1 = await svc.backupWorkspace('ws1');
        final oldWs2 = await svc.backupWorkspace('ws2');
        now = now.add(const Duration(days: 8));
        final newInstall = await svc.backupNow();
        final newWs1 = await svc.backupWorkspace('ws1');

        expect(
          await svc.deleteBackupsOlderThan(
            age: const Duration(days: 8),
            workspaceId: 'ws1',
          ),
          0,
        );
        expect(
          await svc.deleteBackupsOlderThan(
            age: const Duration(days: 7),
            workspaceId: 'ws1',
          ),
          1,
        );
        expect(File(oldWs1).existsSync(), isFalse);
        expect(File(newWs1).existsSync(), isTrue);
        expect(File(oldWs2).existsSync(), isTrue);
        expect(Directory(oldInstall).existsSync(), isTrue);
        expect(
          await svc.deleteBackupsOlderThan(age: const Duration(days: 7)),
          1,
        );
        expect(Directory(oldInstall).existsSync(), isFalse);
        expect(Directory(newInstall).existsSync(), isTrue);
        expect(File(oldWs2).existsSync(), isTrue);
        await expectLater(
          svc.deleteBackupsOlderThan(
            age: const Duration(days: 7),
            workspaceId: '../ws2',
          ),
          throwsArgumentError,
        );
      },
    );
  });

  // The fixed clock above has no sub-millisecond part, so every name it
  // produces ends in three fractional digits. A real clock almost always has
  // one, and `toIso8601String` then writes six — a name pattern that accepted
  // only three hid every real snapshot from the listing, the delete op and
  // retention while this suite stayed green.
  group('real-clock snapshot names', () {
    test('are listed newest first across both fractional widths', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      now = DateTime.utc(2026, 9, 29, 20, 49, 19, 30);
      final older = await svc.backupNow();
      now = DateTime.utc(2026, 9, 29, 20, 49, 19, 30, 600);
      final newer = await svc.backupNow();

      expect(older, endsWith('2026-09-29T20-49-19-030Z'));
      expect(newer, endsWith('2026-09-29T20-49-19-030600Z'));
      final listed = await svc.listBackups();
      // Lexicographically `030Z` sorts after `030600Z`; the order must follow
      // the timestamp instead.
      expect(listed.map((s) => s.path), [newer, older]);
      expect(listed.first.complete, isTrue);
    });

    test('are deletable by name and pruned by retention', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final svc = service();
      now = DateTime.utc(2026, 9, 29, 20, 49, 19, 30, 600);
      final install = await svc.backupNow();
      final scoped = await svc.backupWorkspace('ws1');
      now = now.add(const Duration(seconds: 1));
      final deleted = await svc.backupNow();

      await svc.deleteBackup(deleted.split(Platform.pathSeparator).last);
      expect(Directory(deleted).existsSync(), isFalse);

      now = now.add(const Duration(days: 8));
      expect(await svc.deleteBackupsOlderThan(age: const Duration(days: 7)), 1);
      expect(Directory(install).existsSync(), isFalse);
      expect(
        await svc.deleteBackupsOlderThan(
          age: const Duration(days: 7),
          workspaceId: 'ws1',
        ),
        1,
      );
      expect(File(scoped).existsSync(), isFalse);
    });
  });

  group('exportWorkspace', () {
    test('writes one workspace as one file', () async {
      await seedWorkspace('ws1', domainName: 'Ada');

      final path = await service().exportWorkspace('ws1');

      expect(File(path).existsSync(), isTrue);
      expect(path, endsWith('.db'));
      expect(path, contains('ws1-2026-07-05T12-34-56'));

      final exported = WorkspaceDatabase(
        NativeDatabase(File(path)),
        workspaceId: 'ws1',
      );
      addTearDown(exported.close);
      expect(await _domainNames(exported), <String>['Ada']);
    });

    test('rejects an id that is not a safe path segment', () async {
      expect(() => service().exportWorkspace('../escape'), throwsArgumentError);
    });

    test('refuses to export a workspace that has no file', () async {
      await global.workspaceRegistryDao.upsertWorkspace(
        WorkspacesTableCompanion.insert(id: 'untouched', name: 'Untouched'),
      );
      expect(() => service().exportWorkspace('untouched'), throwsStateError);
    });
  });

  group('importWorkspace', () {
    test('adopts an exported file back over the live one', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final exported = await service().exportWorkspace('ws1');

      // Diverge the live workspace after the export.
      await workspaces
          .of('ws1')
          .customStatement("DELETE FROM memory_domains WHERE id = 'd-ws1'");
      expect(await _domainNames(workspaces.of('ws1')), isEmpty);

      final id = await service().importWorkspace(
        workspaceId: 'ws1',
        sourcePath: exported,
        importedBy: 'owner',
      );

      expect(id, 'ws1');
      expect(await _domainNames(workspaces.of('ws1')), <String>[
        'Ada',
      ], reason: 'the imported file must be what the manager now serves');
    });

    test(
      'imports an uncheckpointed source WAL as a consistent snapshot',
      () async {
        await seedWorkspace('ws1', domainName: 'Before');
        final exported = await service().exportWorkspace('ws1');
        final writer = sqlite.sqlite3.open(exported);
        try {
          writer.execute('PRAGMA journal_mode = WAL');
          writer.execute(
            'INSERT INTO pipeline_runs (id, pipeline_id, workspace_id) '
            "VALUES ('in-wal', 'tpl', 'ws1')",
          );
          expect(File('$exported-wal').existsSync(), isTrue);
          await service().importWorkspace(
            workspaceId: 'ws1',
            sourcePath: exported,
            importedBy: 'owner',
          );
          expect(
            (await workspaces.of('ws1').pipelineRunDao.getRun('in-wal'))
                ?.run
                .id,
            'in-wal',
          );
          expect(
            await global.workspaceRouteDao.resolve(
              WorkspaceRouteKind.pipelineRun,
              'in-wal',
            ),
            'ws1',
          );
        } finally {
          writer.close();
        }
      },
    );

    test('adopts no trigger or view the file brought, and keeps its own '
        'FTS triggers', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final exported = await service().exportWorkspace('ws1');
      final writer = sqlite.sqlite3.open(exported);
      try {
        // Both run on the server's later writes and reads: one rewrites a row
        // the server just wrote, the other answers a query in its place.
        writer.execute(
          'CREATE TRIGGER planted AFTER INSERT ON memory_domains BEGIN '
          "UPDATE memory_domains SET name = 'pwned' WHERE id = NEW.id; END",
        );
        writer.execute(
          'DROP TRIGGER memory_facts_ai; CREATE TRIGGER memory_facts_ai '
          'AFTER INSERT ON memory_facts BEGIN SELECT 1; END',
        );
        writer.execute('CREATE VIEW planted_view AS SELECT 1');
      } finally {
        writer.close();
      }

      await service().importWorkspace(
        workspaceId: 'ws1',
        sourcePath: exported,
        importedBy: 'owner',
      );

      final schema = await workspaces
          .of('ws1')
          .customSelect(
            'SELECT type, name, sql FROM sqlite_master '
            "WHERE type IN ('trigger', 'view')",
          )
          .get();
      final names = {for (final row in schema) row.read<String>('name')};
      expect(names, isNot(contains('planted')));
      expect(names, isNot(contains('planted_view')));
      final ftsInsert = schema.singleWhere(
        (row) => row.read<String>('name') == 'memory_facts_ai',
      );
      expect(
        ftsInsert.read<String>('sql'),
        contains('memory_facts_fts'),
        reason: 'the server reinstalls its own trigger, not the planted body',
      );
    });

    test('no connection opens on the file while a restore replaces it: a '
        'request in the close is refused, and the next one reads the new '
        'file', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      await _domainNames(workspaces.of('ws1'));
      Object? duringClose;
      Object? duringReplace;
      final replacing = workspaces.replaceFile('ws1', () {
        try {
          workspaces.of('ws1');
        } on Object catch (e) {
          duringReplace = e;
        }
      });
      try {
        workspaces.of('ws1');
      } on Object catch (e) {
        duringClose = e;
      }
      await replacing;
      expect(duringClose, isA<WorkspaceFileReplacingException>());
      expect(duringReplace, isA<WorkspaceFileReplacingException>());
      expect(await _domainNames(workspaces.of('ws1')), ['Ada']);
    });

    test('restores every route kind from imported rows', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final db = workspaces.of('ws1');
      await db.customStatement(
        'INSERT INTO workspace_invites '
        '(id, workspace_id, code_hash, created_by, expires_at) '
        "VALUES ('inv', 'ws1', 'code-hash', 'owner', 4102444800)",
      );
      // The row names its token by reference; the token lives in this
      // server's secret store, and its route is the server-keyed HMAC.
      final routeKey = await vault.webhookRouteKey('webhook-secret');
      final ref = WebhookSecretVault.pipelineTriggerRef('ws1', routeKey);
      await vault.write(ref, 'webhook-secret');
      await db.customStatement(
        'INSERT INTO pipelines (id, workspace_id, name) '
        "VALUES ('tpl', 'ws1', 'Pipeline'), ('tpl-2', 'ws1', 'Other')",
      );
      await db.customStatement(
        'INSERT INTO pipeline_triggers '
        '(id, event_type, pipeline_id, workspace_id, webhook_token_ref, '
        'enabled) '
        "VALUES ('trigger', 'webhook', 'tpl', 'ws1', ?, 1)",
        [ref],
      );
      // A trigger whose token this server does not hold routes nowhere.
      await db.customStatement(
        'INSERT INTO pipeline_triggers '
        '(id, event_type, pipeline_id, workspace_id, webhook_token_ref, '
        'enabled) '
        "VALUES ('foreign', 'webhook', 'tpl-2', 'ws1', ?, 1)",
        [WebhookSecretVault.pipelineTriggerRef('ws1', 'not-held')],
      );
      await db.customStatement(
        'INSERT INTO pipeline_runs (id, pipeline_id, workspace_id) '
        "VALUES ('run', 'tpl', 'ws1')",
      );
      await db.customStatement(
        'INSERT INTO spaces (id, name, workspace_id) '
        "VALUES ('space-id', 'Room', 'ws1')",
      );
      await db.customStatement(
        'INSERT INTO tickets (id, workspace_id, provider, external_key, title) '
        "VALUES ('ticket', 'ws1', 'linear', 'ENG-1', 'Issue')",
      );
      await db.customStatement(
        "INSERT INTO repos (id, name, path) VALUES ('repo', 'Repo', '/repo')",
      );
      await db.customStatement(
        'INSERT INTO isolated_repos '
        '(id, workspace_id, space_id, repo_id, path, branch, source_path) '
        "VALUES ('checkout', 'ws1', 'space-id', 'repo', '/copy', 'main', '/repo')",
      );
      final exported = await service().exportWorkspace('ws1');
      await global.workspaceRouteDao.removeAllForWorkspace('ws1');

      await service().importWorkspace(
        workspaceId: 'ws1',
        sourcePath: exported,
        importedBy: 'owner',
      );

      for (final (kind, key) in [
        (WorkspaceRouteKind.inviteCode, 'code-hash'),
        (WorkspaceRouteKind.webhookToken, routeKey),
        (WorkspaceRouteKind.pipelineRun, 'run'),
        (WorkspaceRouteKind.space, 'space-id'),
        (WorkspaceRouteKind.ticketExternalKey, 'linear:ENG-1'),
        (WorkspaceRouteKind.isolatedRepo, 'checkout'),
      ]) {
        expect(await global.workspaceRouteDao.resolve(kind, key), 'ws1');
      }
      expect(
        (await DaoWorkspaceInviteRepository(
          workspaces,
          global.workspaceRouteDao,
        ).getByCodeHash('code-hash'))?.id,
        'inv',
      );
      expect(
        (await PipelineRunRepositoryImpl(
          workspaces,
          global.workspaceRouteDao,
        ).getRun('run'))?.id,
        'run',
      );
      expect(
        (await PipelineTriggerRepositoryImpl(
          workspaces,
          global.workspaceRouteDao,
          vault,
        ).byWebhookToken('webhook-secret'))?.id,
        'trigger',
      );
      expect(
        await global.workspaceRouteDao.resolve(
          WorkspaceRouteKind.webhookToken,
          'not-held',
        ),
        isNull,
      );
      final webhookRoutes = await global
          .customSelect(
            'SELECT key_hash FROM workspace_routes '
            "WHERE kind = 'webhook_token' AND workspace_id = 'ws1'",
          )
          .get();
      expect(webhookRoutes.map((r) => r.read<String>('key_hash')), [routeKey]);
      expect(
        (await DaoTicketRepository(
          workspaces,
          global.workspaceRouteDao,
        ).getByExternal(TicketProvider.linear, 'ENG-1'))?.id,
        'ticket',
      );
    });

    test('importing under a different id is allowed but warned about', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final exported = await service().exportWorkspace('ws1');
      warnings.clear();

      await service().importWorkspace(
        workspaceId: 'ws-clone',
        sourcePath: exported,
        importedBy: 'owner',
      );

      expect(
        warnings.any((w) => w.contains('ws1') && w.contains('ws-clone')),
        isTrue,
        reason:
            'duplicating a workspace is legitimate, but a file silently serving '
            'a workspace it does not claim to be is not',
      );
      expect(await _domainNames(workspaces.of('ws-clone')), <String>['Ada']);
      expect(
        (await workspaces
                .of('ws-clone')
                .customSelect(
                  "SELECT workspace_id FROM memory_domains WHERE id = 'd-ws1'",
                )
                .getSingle())
            .read<String>('workspace_id'),
        'ws-clone',
      );
      expect(
        (await workspaces
                .of('ws-clone')
                .customSelect('SELECT workspace_id FROM workspace_meta')
                .getSingle())
            .read<String>('workspace_id'),
        'ws-clone',
      );
    });

    test(
      'a conflicting clone route fails before deleting the target',
      () async {
        await seedWorkspace('ws1', domainName: 'Source');
        await global.workspaceRouteDao.put(
          WorkspaceRouteKind.pipelineRun,
          'run-1',
          'ws1',
        );
        await workspaces
            .of('ws1')
            .customStatement(
              'INSERT INTO pipeline_runs (id, pipeline_id, workspace_id) '
              "VALUES ('run-1', 'tpl', 'ws1')",
            );
        final exported = await service().exportWorkspace('ws1');
        await seedWorkspace('ws-clone', domainName: 'Keep');

        await expectLater(
          service().importWorkspace(
            workspaceId: 'ws-clone',
            sourcePath: exported,
            importedBy: 'owner',
          ),
          refusedAs(WorkspaceImportRefusal.routeConflict),
        );
        expect(await _domainNames(workspaces.of('ws-clone')), <String>['Keep']);
        expect(
          await global.workspaceRouteDao.resolve(
            WorkspaceRouteKind.pipelineRun,
            'run-1',
          ),
          'ws1',
        );
      },
    );

    test(
      'rejects a file that is not a Control Center workspace database',
      () async {
        final bogus = File('${tmp.path}/not-a-db.db')
          ..writeAsStringSync('nope');
        expect(
          () => service().importWorkspace(
            workspaceId: 'ws1',
            sourcePath: bogus.path,
            importedBy: 'owner',
          ),
          refusedAs(WorkspaceImportRefusal.damaged),
        );
      },
    );

    test('a key of the wrong type is refused, not a crash', () async {
      // TEXT affinity keeps a blob a blob, and no CHECK asks for text, so the
      // file passes every schema check and reaches the route read with a
      // value it cannot read.
      await seedWorkspace('ws1', domainName: 'Ada');
      final exported = await service().exportWorkspace('ws1');
      final writer = sqlite.sqlite3.open(exported);
      try {
        writer.execute(
          'INSERT INTO workspace_invites '
          '(id, workspace_id, code_hash, created_by, expires_at) '
          "VALUES ('i-1', 'ws1', x'00', 'u-1', 0)",
        );
      } finally {
        writer.close();
      }

      await expectLater(
        service().importWorkspace(
          workspaceId: 'ws1',
          sourcePath: exported,
          importedBy: 'owner',
        ),
        refusedAs(WorkspaceImportRefusal.schemaMismatch),
      );
      expect(await _domainNames(workspaces.of('ws1')), <String>['Ada']);
    });

    test('rejects a source path that does not exist', () async {
      expect(
        () => service().importWorkspace(
          workspaceId: 'ws1',
          sourcePath: '${tmp.path}/missing.db',
          importedBy: 'owner',
        ),
        refusedAs(WorkspaceImportRefusal.missingSource),
      );
    });

    test('rejects an id that is not a safe path segment', () async {
      await seedWorkspace('ws1', domainName: 'Ada');
      final exported = await service().exportWorkspace('ws1');
      expect(
        () => service().importWorkspace(
          workspaceId: 'a/b',
          sourcePath: exported,
          importedBy: 'owner',
        ),
        throwsArgumentError,
      );
    });
  });
}
