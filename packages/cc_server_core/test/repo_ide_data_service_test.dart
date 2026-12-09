import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart' show NeedsSignInException;
import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/ports/session_diff_port.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_domain/features/dispatch/domain/ports/commit_signing_port.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_commit_identity.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
// ignore: implementation_imports
import 'package:cc_infra/src/dispatch/pushed_commit_inspector.dart';
// ignore: implementation_imports
import 'package:cc_infra/src/git/ssh_commit_signature.dart';
// The pure-Dart engine is now injected explicitly: `fileSearch` is a required
// parameter so a missing `libfff_c` can never silently degrade in production.
import 'package:cc_natives/cc_natives.dart'
    show DartFileSearch, RigWorktreeGuard, RigWorktreeTampered;
import 'package:cc_server_core/src/commit_resigner.dart';
import 'package:cc_server_core/src/repo_ide_data_service.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// A git hook that refuses the push. Unix needs the executable bit; Git for
/// Windows runs a shebang hook without one.
Future<void> _installHook(String path, String body) async {
  final hook = File(path);
  hook.parent.createSync(recursive: true);
  hook.writeAsStringSync(body);
  if (!Platform.isWindows) {
    final chmod = await Process.run('chmod', ['755', hook.path]);
    if (chmod.exitCode != 0) {
      throw StateError('chmod $path: ${chmod.stderr}');
    }
  }
}

void main() {
  late Directory tmp;

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('repo_ide_data_test_');
  });

  tearDown(() {
    if (tmp.existsSync()) {
      tmp.deleteSync(recursive: true);
    }
  });

  Repo repo(String id, String path) => Repo(
    id: id,
    name: id,
    path: path,
    remoteOwner: 'owner',
    remoteName: id,
    createdAt: DateTime(2025),
    updatedAt: DateTime(2025),
  );

  String makeRepoDir(String name, Map<String, String> files) {
    final root = Directory(p.join(tmp.path, name))..createSync(recursive: true);
    files.forEach((rel, contents) {
      final f = File(p.join(root.path, rel))..createSync(recursive: true);
      f.writeAsStringSync(contents);
    });
    return root.path;
  }

  group('change reads', () {
    test(
      'concurrent identical reads share one capture, scoped per workspace',
      () async {
        final ws = _FakeWorkspaceRepo()
          ..linked['ws'] = {'a'}
          ..linked['other'] = {'a'};
        final diff = _GatedDiff();
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
          workspaceRepository: ws,
          isolatedRepoRepository: _FakeIsolatedRepoRepo(),
          fileSearch: DartFileSearch(),
          diff: diff,
        );

        final first = svc.repoChanges('ws', 'a');
        final second = svc.repoChanges('ws', 'a');
        final foreign = svc.repoChanges('other', 'a');
        await pumpEventQueue();
        expect(diff.calls, 2, reason: 'one capture per workspace');

        diff.release();
        await Future.wait([first, second, foreign]);

        final third = svc.repoChanges('ws', 'a');
        await pumpEventQueue();
        expect(diff.calls, 3, reason: 'a finished read is not reused');
        diff.release();
        await third;
      },
    );

    test(
      'a read after a mutation never joins a capture from before it',
      () async {
        final ws = _FakeWorkspaceRepo()..linked['ws'] = {'a'};
        final diff = _GatedDiff();
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
          workspaceRepository: ws,
          isolatedRepoRepository: _FakeIsolatedRepoRepo(),
          fileSearch: DartFileSearch(),
          diff: diff,
        );

        final before = svc.repoChanges('ws', 'a');
        await pumpEventQueue();
        // No worktree for the space: the stage is a no-op, but it is still a
        // mutation boundary.
        await svc.stageFiles('ws', 'space', 'a', const []);
        final after = svc.repoChanges('ws', 'a');
        await pumpEventQueue();
        expect(diff.calls, 2);

        diff.release();
        await Future.wait([before, after]);
      },
    );
  });

  group('searchFiles', () {
    test(
      'lists a workspace\'s linked repos, tagging each hit with its repoId',
      () async {
        final rootA = makeRepoDir('a', {
          'lib/main.dart': '//',
          'README.md': '#',
        });
        final rootB = makeRepoDir('b', {'src/util.ts': '//'});
        final ws = _FakeWorkspaceRepo()
          ..reposByWorkspace['ws'] = [repo('a', rootA), repo('b', rootB)];
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo(),
          workspaceRepository: ws,
          isolatedRepoRepository: _FakeIsolatedRepoRepo(),
          fileSearch: DartFileSearch(),
        );

        final hits = await svc.searchFiles('ws', '');

        final byRepo = <String, Set<String>>{};
        for (final h in hits) {
          byRepo
              .putIfAbsent(h['repoId'] as String, () => {})
              .add(h['relativePath'] as String);
        }
        expect(
          byRepo['a'],
          containsAll(<String>['lib/main.dart', 'README.md']),
        );
        expect(byRepo['b'], contains('src/util.ts'));
        // No hit is left without a resolved repo.
        expect(hits.every((h) => (h['repoId'] as String).isNotEmpty), isTrue);
      },
    );

    test('a non-empty query returns a scored subset', () async {
      final root = makeRepoDir('a', {
        'lib/widget.dart': '//',
        'lib/service.dart': '//',
        'docs/guide.md': '#',
      });
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchFiles('ws', 'widget');

      final paths = hits.map((h) => h['relativePath'] as String).toList();
      expect(paths, contains('lib/widget.dart'));
      expect(paths, isNot(contains('docs/guide.md')));
    });

    test(
      'pages with offset: consecutive pages are disjoint and exhaustive',
      () async {
        final root = makeRepoDir('a', {
          for (var i = 0; i < 6; i++) 'lib/file_$i.dart': '//',
        });
        final ws = _FakeWorkspaceRepo()
          ..reposByWorkspace['ws'] = [repo('a', root)];
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo(),
          workspaceRepository: ws,
          isolatedRepoRepository: _FakeIsolatedRepoRepo(),
          fileSearch: DartFileSearch(),
        );

        final page0 = await svc.searchFiles('ws', 'file_', offset: 0, limit: 4);
        final page1 = await svc.searchFiles('ws', 'file_', offset: 4, limit: 4);

        expect(page0, hasLength(4));
        // Only the remainder — the offset skipped the first page's ranks.
        expect(page1, hasLength(2));
        final paths = [
          for (final h in [...page0, ...page1]) h['relativePath'] as String,
        ];
        expect(paths.toSet(), hasLength(paths.length));
        expect(
          paths.toSet(),
          equals({for (var i = 0; i < 6; i++) 'lib/file_$i.dart'}),
        );
      },
    );

    test('an empty query is bounded to one page, not the full tree', () async {
      final root = makeRepoDir('a', {
        for (var i = 0; i < 5; i++) 'lib/file_$i.dart': '//',
      });
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      // The unbounded full-tree mode is gone: an empty query is a page like
      // any other, so a legacy caller can no longer pull a whole monorepo in
      // one frame.
      final page = await svc.searchFiles('ws', '', limit: 2);
      expect(page, hasLength(2));
    });

    test(
      'is workspace-scoped: another workspace sees none of these repos',
      () async {
        final root = makeRepoDir('a', {'lib/main.dart': '//'});
        final ws = _FakeWorkspaceRepo()
          ..reposByWorkspace['ws'] = [repo('a', root)];
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo(),
          workspaceRepository: ws,
          isolatedRepoRepository: _FakeIsolatedRepoRepo(),
          fileSearch: DartFileSearch(),
        );

        expect(await svc.searchFiles('other-ws', ''), isEmpty);
      },
    );
  });

  group('listDirectory', () {
    RepoIdeDataService svcWith(String root) => RepoIdeDataService(
      repoRepository: _FakeRepoRepo({'a': repo('a', root)}),
      workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
      isolatedRepoRepository: _FakeIsolatedRepoRepo(),
      fileSearch: DartFileSearch(),
    );

    List<(String, bool)> entriesOf(Map<String, dynamic> page) => [
      for (final e
          in (page['entries'] as List).whereType<Map<Object?, Object?>>())
        (e['relativePath'] as String, e['isDirectory'] as bool),
    ];

    test('lists one level of the repo root, marking directories', () async {
      final root = makeRepoDir('a', {'lib/main.dart': '//', 'README.md': '#'});
      final svc = svcWith(root);

      final page = await svc.listDirectory('ws', 'a');
      final entries = entriesOf(page);

      expect(entries, contains(('README.md', false)));
      expect(entries, contains(('lib', true)));
      // One level deep — the file inside lib/ is NOT in the root listing.
      expect(
        entries,
        isNot(contains(predicate((e) => '$e'.contains('main.dart')))),
      );
      expect(page['has_more'], isFalse);
    });

    test('lists a subdirectory with repo-relative paths', () async {
      final root = makeRepoDir('a', {
        'lib/deep/widget.dart': '//',
        'lib/util.dart': '//',
      });
      final svc = svcWith(root);

      final page = await svc.listDirectory('ws', 'a', path: 'lib');
      final entries = entriesOf(page);

      expect(
        entries,
        containsAll(<(String, bool)>[
          ('lib/util.dart', false),
          ('lib/deep', true),
        ]),
      );
    });

    test('hides .git unconditionally', () async {
      final root = makeRepoDir('a', {'README.md': '#'});
      await _gitInit(root);
      final svc = svcWith(root);

      final entries = entriesOf(await svc.listDirectory('ws', 'a'));
      expect(entries.where((e) => e.$1 == '.git'), isEmpty);
    });

    test('honors .gitignore — ignored children are hidden', () async {
      final root = makeRepoDir('a', {
        '.gitignore': 'ignored/\n*.log\n',
        'lib/main.dart': '//',
        'ignored/secret.txt': 'x',
        'debug.log': 'x',
      });
      await _gitInit(root);
      final svc = svcWith(root);

      final entries = entriesOf(await svc.listDirectory('ws', 'a'));

      // What git ignores, the tree hides (parity with the fff-ranked list).
      expect(entries.where((e) => e.$1.contains('ignored')), isEmpty);
      expect(entries.where((e) => e.$1 == 'debug.log'), isEmpty);
      // Everything else survives — including the .gitignore itself.
      expect(
        entries,
        containsAll(<(String, bool)>[('.gitignore', false), ('lib', true)]),
      );
    });

    test(
      'a directory whose ignored output overflows the pipes still lists',
      () async {
        // Enough ignored paths that git's stdout and stdin pipes both fill:
        // reading stdout only after stdin closed deadlocked here.
        final files = <String, String>{
          '.gitignore': '*.ignored\n',
          'big/keep.txt': 'k',
        };
        final pad = 'x' * 60;
        for (var i = 0; i < 6000; i++) {
          files['big/$pad-${i.toString().padLeft(5, '0')}.ignored'] = '';
        }
        final root = makeRepoDir('a', files);
        await _gitInit(root);
        final svc = svcWith(root);

        final page = await svc
            .listDirectory('ws', 'a', path: 'big')
            .timeout(const Duration(seconds: 30));

        expect(entriesOf(page), [('big/keep.txt', false)]);
      },
    );

    test('cursor pages are ordered, disjoint and exhaustive', () async {
      final root = makeRepoDir('a', {
        for (var i = 0; i < 6; i++) 'f0$i.txt': 'x',
      });
      final svc = svcWith(root);

      final page1 = await svc.listDirectory('ws', 'a', limit: 4);
      // `has_more`, snake — the key the client's decoder actually reads, and
      // the one every other paged op on this transport uses. Asserted as
      // `hasMore` here, it agreed with a server nothing could page through:
      // the flag never reached the tree, so every directory stopped at its
      // first page with no sign that it had.
      expect(page1['has_more'], isTrue);
      final first = entriesOf(page1);
      expect(first, hasLength(4));
      // Path-ordered.
      expect([
        for (final e in first) e.$1,
      ], equals(['f00.txt', 'f01.txt', 'f02.txt', 'f03.txt']));

      final page2 = await svc.listDirectory(
        'ws',
        'a',
        cursor: first.last.$1,
        limit: 4,
      );
      expect(page2['has_more'], isFalse);
      final second = entriesOf(page2);
      expect([for (final e in second) e.$1], equals(['f04.txt', 'f05.txt']));

      // Union = the whole directory, each entry exactly once.
      final union = [
        ...[for (final e in first) e.$1],
        ...[for (final e in second) e.$1],
      ];
      expect(union.toSet(), hasLength(6));
    });

    test('rejects traversal outside the repo root', () async {
      final other = makeRepoDir('other', {'secret.txt': 'x'});
      final root = makeRepoDir('a', {'README.md': '#'});
      final svc = svcWith(root);

      for (final escape in ['../other', '../../etc']) {
        final page = await svc.listDirectory('ws', 'a', path: escape);
        expect(page['entries'] as List, isEmpty, reason: 'path: $escape');
        expect(page['has_more'], isFalse, reason: 'path: $escape');
      }
      // Sanity: the sibling directory exists but is unreachable through the
      // service.
      expect(File(p.join(other, 'secret.txt')).existsSync(), isTrue);
    });

    test('a file (not a directory) path lists nothing', () async {
      final root = makeRepoDir('a', {'README.md': '#'});
      final svc = svcWith(root);

      final page = await svc.listDirectory('ws', 'a', path: 'README.md');
      expect(page['entries'] as List, isEmpty);
      expect(page['has_more'], isFalse);
    });

    test('is workspace-scoped: a foreign repo is simply not found', () async {
      final root = makeRepoDir('a', {'README.md': '#'});
      // Workspace 'other-ws' has NOT linked repo 'a'.
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['other-ws'] = {},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final page = await svc.listDirectory('other-ws', 'a');
      expect(page['entries'] as List, isEmpty);
      expect(page['has_more'], isFalse);
    });
  });

  group('readFile', () {
    test('reads a linked repo\'s text file', () async {
      final root = makeRepoDir('a', {'lib/main.dart': 'void main() {}'});
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final res = await svc.readFile('ws', 'a', 'lib/main.dart');

      expect(res.content, 'void main() {}');
      expect(res.binary, isFalse);
    });

    test('flags a file with a NUL byte as binary (no content)', () async {
      final root = Directory(p.join(tmp.path, 'a'))..createSync();
      File(p.join(root.path, 'blob.bin')).writeAsBytesSync([1, 2, 0, 3, 4]);
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root.path)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final res = await svc.readFile('ws', 'a', 'blob.bin');

      expect(res.binary, isTrue);
      expect(res.content, isEmpty);
    });

    test('a file over the size cap answers as binary, unread', () async {
      final root = Directory(p.join(tmp.path, 'a'))..createSync();
      // Plain text, one byte over the cap: only its size keeps it unread.
      const size = 16 * 1024 * 1024 + 1;
      File(
        p.join(root.path, 'dump.log'),
      ).writeAsBytesSync(Uint8List(size)..fillRange(0, size, 0x61));
      File(p.join(root.path, 'small.txt')).writeAsStringSync('ok');
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root.path)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final res = await svc.readFile('ws', 'a', 'dump.log');

      expect(res.binary, isTrue);
      expect(res.content, isEmpty);
      expect((await svc.readFile('ws', 'a', 'small.txt')).content, 'ok');
    });

    test('answers a named pipe as empty without blocking on it', () async {
      final root = Directory(p.join(tmp.path, 'a'))..createSync();
      final fifo = p.join(root.path, 'pipe');
      final made = await Process.run('mkfifo', [fifo]);
      expect(made.exitCode, 0, reason: '${made.stderr}');
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root.path)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final ({String content, bool binary}) res;
      try {
        res = await svc
            .readFile('ws', 'a', 'pipe')
            .timeout(const Duration(seconds: 10));
      } on TimeoutException {
        // Release the blocked reader so the test process can exit.
        await Process.run('sh', ['-c', ': > "\$1"', 'sh', fifo]);
        rethrow;
      }

      expect(res.content, isEmpty);
      expect(res.binary, isFalse);
    }, skip: Platform.isWindows ? 'no named pipes in the tree' : false);

    test('rejects path traversal outside the repo root', () async {
      final root = makeRepoDir('a', {'ok.txt': 'ok'});
      // A secret sitting next to (outside) the repo root.
      File(p.join(tmp.path, 'secret.txt')).writeAsStringSync('TOP SECRET');
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final res = await svc.readFile('ws', 'a', '../secret.txt');

      expect(res.content, isEmpty);
      expect(res.binary, isFalse);
    });

    test('returns empty for a repo not linked to the workspace', () async {
      final root = makeRepoDir('a', {'lib/main.dart': 'x'});
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', root)}),
        // 'a' is NOT in ws's linked set.
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final res = await svc.readFile('ws', 'a', 'lib/main.dart');

      expect(res.content, isEmpty);
    });
  });

  group('repoChanges', () {
    test('diffs the linked repo\'s checkout against HEAD', () async {
      final diff = _FakeSessionDiff({
        '/repos/a': [_prFile('lib/main.dart')],
      });
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
        diff: diff,
      );

      final files = await svc.repoChanges('ws', 'a');

      expect(files.single.filename, 'lib/main.dart');
      expect(diff.calls, [('/repos/a', 'HEAD')]);
    });

    test(
      'never touches the checkout of a repo from another workspace',
      () async {
        final diff = _FakeSessionDiff({
          '/repos/a': [_prFile('x')],
        });
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
          // 'a' linked to ws, but caller asks as 'intruder'.
          workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
          isolatedRepoRepository: _FakeIsolatedRepoRepo(),
          fileSearch: DartFileSearch(),
          diff: diff,
        );

        final files = await svc.repoChanges('intruder', 'a');

        expect(files, isEmpty);
        expect(diff.calls, isEmpty, reason: 'must not diff a foreign checkout');
      },
    );

    // The IDE Source Control panel is per-conversation: with a spaceId, the
    // diff must run against the conversation's isolated CoW worktree (the tree
    // agents/code-server edit), NOT the original linked-repo checkout. This is
    // the regression test for "Source shows the original repo, not the CoW
    // worktree".
    test('with a spaceId, diffs the conversation\'s CoW worktree', () async {
      final diff = _FakeSessionDiff({
        // Both the linked checkout and the worktree report a change, but with
        // DIFFERENT files — so the assertion can tell which one was diffed.
        '/repos/a': [_prFile('linked-only.txt')],
        '/wt/a': [_prFile('worktree-only.txt')],
      });
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('a', '/wt/a')];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
        diff: diff,
      );

      final files = await svc.repoChanges('ws', 'a', spaceId: 'ch');

      // The worktree's change — NOT the linked checkout's.
      expect(files.single.filename, 'worktree-only.txt');
      expect(diff.calls.single, ('/wt/a', 'HEAD'));
    });

    // With a spaceId, an unprovisioned worktree must NOT fall back to the
    // linked checkout: that would surface the ORIGINAL repo's changes (which
    // the conversation's write ops never touch), so the diff would silently
    // disagree with what a commit would stage. The client gates on the
    // space's provisioning status and shows a "preparing" state instead.
    test(
      'with a spaceId and no worktree, returns empty (no fallback)',
      () async {
        final diff = _FakeSessionDiff({
          '/repos/a': [_prFile('linked-only.txt')],
        });
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
          workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
          isolatedRepoRepository: _FakeIsolatedRepoRepo(), // no worktree for ch
          fileSearch: DartFileSearch(),
          diff: diff,
        );

        final files = await svc.repoChanges('ws', 'a', spaceId: 'ch');

        expect(files, isEmpty);
        expect(
          diff.calls,
          isEmpty,
          reason: 'must not diff the original checkout for a channel',
        );
      },
    );

    // The no-space case (the IDE panel with no open conversation) still
    // diffs the linked checkout directly.
    test('with no spaceId, diffs the linked checkout', () async {
      final diff = _FakeSessionDiff({
        '/repos/a': [_prFile('linked-only.txt')],
      });
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'a': repo('a', '/repos/a')}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'a'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
        diff: diff,
      );

      final files = await svc.repoChanges('ws', 'a');

      expect(files.single.filename, 'linked-only.txt');
      expect(diff.calls.single, ('/repos/a', 'HEAD'));
    });
  });

  group('conversationChanges', () {
    test(
      'aggregates diffs across the conversation\'s isolated worktrees',
      () async {
        final diff = _FakeSessionDiff({
          '/wt/a': [_prFile('a.dart')],
          '/wt/b': [_prFile('b.dart')],
        });
        final isolated = _FakeIsolatedRepoRepo()
          ..bySpace['ws:ch'] = [
            _worktree('a', '/wt/a'),
            _worktree('b', '/wt/b'),
          ];
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo(),
          workspaceRepository: _FakeWorkspaceRepo(),
          isolatedRepoRepository: isolated,
          fileSearch: DartFileSearch(),
          diff: diff,
        );

        final files = await svc.conversationChanges('ws', 'ch');

        expect(files.map((f) => f.filename), containsAll(['a.dart', 'b.dart']));
      },
    );

    test('sees no worktrees for a different workspace', () async {
      final diff = _FakeSessionDiff({
        '/wt/a': [_prFile('a.dart')],
      });
      final isolated = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('a', '/wt/a')];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo(),
        isolatedRepoRepository: isolated,
        fileSearch: DartFileSearch(),
        diff: diff,
      );

      expect(await svc.conversationChanges('other', 'ch'), isEmpty);
    });
  });

  group('searchContent', () {
    Future<void> git(List<String> args, String dir) async {
      final r = await Process.run('git', args, workingDirectory: dir);
      if (r.exitCode != 0 && !args.contains('grep')) {
        throw StateError('git ${args.join(' ')} failed: ${r.stderr}');
      }
    }

    Future<String> gitRepo(String name, Map<String, String> files) async {
      final root = makeRepoDir(name, files);
      await git(['init', '-q'], root);
      await git(['config', 'core.autocrlf', 'false'], root);
      await git(['config', 'user.email', 'test@example.com'], root);
      await git(['config', 'user.name', 'Test'], root);
      await git(['config', 'commit.gpgsign', 'false'], root);
      await git(['add', '-A'], root);
      await git(['commit', '-q', '-m', 'init'], root);
      return root;
    }

    test('a match past the line cap stays in the returned text', () async {
      final late = '${'word ' * 120}(deps)\n';
      final early = 'needle ${'x' * 500}\n';
      final root = await gitRepo('a', {'late.dart': late, 'early.dart': early});
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final lateHits = await svc.searchContent('ws', '(deps)');
      final lateText =
          ((lateHits.single['matches'] as List).single as Map)['text']
              as String;
      expect(lateText, contains('(deps)'));
      expect(lateText.length, lessThanOrEqualTo(400));
      expect(lateText, isNot(startsWith('word word word word word')));

      final earlyHits = await svc.searchContent('ws', 'needle');
      final earlyText =
          ((earlyHits.single['matches'] as List).single as Map)['text']
              as String;
      expect(earlyText, startsWith('needle'));
      expect(earlyText.length, 400);
    });

    test('groups literal matches per file with line numbers', () async {
      final root = await gitRepo('a', {
        'lib/service.dart': 'class Service {}\n// needle here\nfinal x = 1;\n',
        'docs/guide.md': 'no match in this file\n',
        'lib/util.dart': 'final needle = true;\n',
      });
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchContent('ws', 'needle');

      final byPath = {for (final h in hits) h['relativePath'] as String: h};
      expect(byPath.keys, containsAll(['lib/service.dart', 'lib/util.dart']));
      expect(byPath.keys, isNot(contains('docs/guide.md')));
      final serviceMatches = (byPath['lib/service.dart']!['matches'] as List)
          .cast<Map<Object?, Object?>>();
      expect(serviceMatches.single['line'], 2);
      expect(serviceMatches.single['text'], contains('needle'));
      expect(hits.every((h) => h['repoId'] == 'a'), isTrue);
    });

    test('is case-insensitive and includes untracked files', () async {
      final root = await gitRepo('a', {'tracked.dart': 'final Needle = 1;\n'});
      // Untracked (added after the commit, never staged).
      File(p.join(root, 'fresh.dart')).writeAsStringSync('var NEEDLE = 2;\n');
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final paths = (await svc.searchContent(
        'ws',
        'needle',
      )).map((h) => h['relativePath'] as String).toSet();

      expect(paths, containsAll(['tracked.dart', 'fresh.dart']));
    });

    test('empty query and foreign workspace both yield nothing', () async {
      final root = await gitRepo('a', {'a.dart': 'needle\n'});
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      expect(await svc.searchContent('ws', '   '), isEmpty);
      expect(await svc.searchContent('other-ws', 'needle'), isEmpty);
    });
  });

  group('searchContentWithOptions', () {
    Future<String> gitRepo(String name, Map<String, String> files) async {
      final root = makeRepoDir(name, files);
      await _gitInit(root);
      return root;
    }

    test('case-sensitive matches only the exact case', () async {
      final root = await gitRepo('a', {
        'a.dart': 'final Needle = 1;\nvar needle = 2;\n',
      });
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final sensitive = await svc.searchContentWithOptions(
        'ws',
        'Needle',
        options: const {'case_sensitive': true},
      );
      final insensitive = await svc.searchContentWithOptions(
        'ws',
        'needle',
        options: const {},
      );

      // Case-sensitive finds only the line with the matching case.
      expect(sensitive.length, 1);
      // Default (legacy) finds both regardless of case.
      expect(insensitive.length, 1);
      final lines = (insensitive.single['matches'] as List)
          .cast<Map<Object?, Object?>>()
          .map((m) => m['line'] as int)
          .toSet();
      expect(lines, containsAll([1, 2]));
    });

    test('regex matches a pattern', () async {
      final root = await gitRepo('a', {
        'a.dart': 'final foo123 = 1;\nfinal bar = 2;\n',
      });
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchContentWithOptions(
        'ws',
        r'foo[0-9]+',
        options: const {'regex': true},
      );

      expect(hits.length, 1);
      expect(hits.single['relativePath'], 'a.dart');
    });

    test('exclude glob filters files out', () async {
      final root = await gitRepo('a', {
        'lib/keep.dart': 'needle\n',
        'lib/skip.dart': 'needle\n',
      });
      final ws = _FakeWorkspaceRepo()
        ..reposByWorkspace['ws'] = [repo('a', root)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: ws,
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchContentWithOptions(
        'ws',
        'needle',
        options: const {'exclude': '*skip.dart'},
      );

      final paths = hits.map((h) => h['relativePath'] as String).toSet();
      expect(paths, contains('lib/keep.dart'));
      expect(paths, isNot(contains('lib/skip.dart')));
    });
  });

  group('searchContentInWorktree', () {
    Future<String> gitRepo(String name, Map<String, String> files) async {
      final root = makeRepoDir(name, files);
      await _gitInit(root);
      return root;
    }

    test('greps the conversation worktree (tracked + untracked)', () async {
      final wt = await gitRepo('wt', {
        'lib/service.dart': 'class Service {}\n// needle here\n',
      });
      // An untracked file added after the commit must still match.
      File(p.join(wt, 'fresh.dart')).writeAsStringSync('var needle = 1;\n');
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchContentInWorktree(
        'ws',
        'ch',
        'repo1',
        'needle',
      );

      final paths = hits.map((h) => h['relativePath'] as String).toSet();
      expect(paths, containsAll(['lib/service.dart', 'fresh.dart']));
      // Every group is attributed to the searched repo.
      expect(hits.every((h) => h['repoId'] == 'repo1'), isTrue);
    });

    test('a foreign/unprovisioned space yields nothing (no leak)', () async {
      final wt = await gitRepo('wt', {'a.dart': 'needle\n'});
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      // Wrong workspace, wrong space, or wrong repo → no worktree → empty.
      expect(
        await svc.searchContentInWorktree('other', 'ch', 'repo1', 'needle'),
        isEmpty,
      );
      expect(
        await svc.searchContentInWorktree('ws', 'other-ch', 'repo1', 'needle'),
        isEmpty,
      );
      expect(
        await svc.searchContentInWorktree('ws', 'ch', 'repo2', 'needle'),
        isEmpty,
      );
    });

    test('an empty query yields nothing', () async {
      final wt = await gitRepo('wt', {'a.dart': 'needle\n'});
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      expect(
        await svc.searchContentInWorktree('ws', 'ch', 'repo1', '   '),
        isEmpty,
      );
    });

    test('paths greps only those files', () async {
      final wt = await gitRepo('wt', {
        'lib/in_pr.dart': 'needle in the PR\n',
        'lib/outside.dart': 'needle in the rest of the tree\n',
      });
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchContentInWorktree(
        'ws',
        'ch',
        'repo1',
        'needle',
        options: const SearchContentOptions(paths: ['lib/in_pr.dart']),
      );

      final paths = hits.map((h) => h['relativePath'] as String).toSet();
      expect(paths, {'lib/in_pr.dart'});
    });

    test('a missing path does not fail or widen to the whole tree', () async {
      final wt = await gitRepo('wt', {
        'lib/alive.dart': 'needle\n',
        'lib/other.dart': 'needle\n',
      });
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final mixed = await svc.searchContentInWorktree(
        'ws',
        'ch',
        'repo1',
        'needle',
        options: const SearchContentOptions(
          paths: ['lib/alive.dart', 'lib/deleted.dart'],
        ),
      );
      expect(mixed.map((h) => h['relativePath'] as String).toSet(), {
        'lib/alive.dart',
      });

      final missingOnly = await svc.searchContentInWorktree(
        'ws',
        'ch',
        'repo1',
        'needle',
        options: const SearchContentOptions(paths: ['lib/deleted.dart']),
      );
      expect(missingOnly, isEmpty);
    });

    test('paths on the wire are parsed as a JSON list', () async {
      final wt = await gitRepo('wt', {
        'lib/in_pr.dart': 'needle\n',
        'lib/outside.dart': 'needle\n',
      });
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final hits = await svc.searchWorktreeContentWithOptions(
        'ws',
        'ch',
        'repo1',
        'needle',
        options: const {
          'paths': ['lib/in_pr.dart'],
        },
      );
      expect(hits.map((h) => h['relativePath'] as String).toSet(), {
        'lib/in_pr.dart',
      });
    });
  });

  group('searchFilesInWorktree', () {
    Future<String> gitRepo(String name, Map<String, String> files) async {
      final root = makeRepoDir(name, files);
      await _gitInit(root);
      return root;
    }

    test(
      'finds files in the conversation worktree (tracked + untracked)',
      () async {
        final wt = await gitRepo('wt', {
          'lib/service.dart': 'class Service {}\n',
        });
        // An untracked file created in the worktree must still list.
        File(
          p.join(wt, 'lib', 'fresh_service.dart'),
        ).writeAsStringSync('var x = 1;\n');
        final iso = _FakeIsolatedRepoRepo()
          ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
        final svc = RepoIdeDataService(
          repoRepository: _FakeRepoRepo(),
          workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
          isolatedRepoRepository: iso,
          fileSearch: DartFileSearch(),
        );

        final hits = await svc.searchFilesInWorktree(
          'ws',
          'ch',
          'repo1',
          'service',
        );

        final paths = hits.map((h) => h['relativePath'] as String).toSet();
        expect(
          paths,
          containsAll(['lib/service.dart', 'lib/fresh_service.dart']),
        );
        // Every hit is attributed to the searched repo.
        expect(hits.every((h) => h['repoId'] == 'repo1'), isTrue);
      },
    );

    test('a foreign/unprovisioned space yields nothing (no leak)', () async {
      final wt = await gitRepo('wt', {'a.dart': 'x\n'});
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      // Wrong workspace, wrong space, or wrong repo → no worktree → empty.
      expect(
        await svc.searchFilesInWorktree('other', 'ch', 'repo1', 'a'),
        isEmpty,
      );
      expect(
        await svc.searchFilesInWorktree('ws', 'other-ch', 'repo1', 'a'),
        isEmpty,
      );
      expect(
        await svc.searchFilesInWorktree('ws', 'ch', 'repo2', 'a'),
        isEmpty,
      );
    });
  });

  // The IDE Explorer inside a conversation: the tree, the fuzzy finder, the
  // grep and the quick view all read that conversation's ISOLATED CoW
  // worktrees. Reading the shared linked checkout instead would list files the
  // conversation never wrote (and hide the ones it did).
  group('space-scoped Explorer reads', () {
    List<String> pathsOf(Map<String, dynamic> page) => [
      for (final e
          in (page['entries'] as List).whereType<Map<Object?, Object?>>())
        e['relativePath'] as String,
    ];

    RepoIdeDataService svcWith({
      required Map<String, Repo> linkedRepos,
      required Map<String, String> worktreesByRepoId,
    }) => RepoIdeDataService(
      repoRepository: _FakeRepoRepo(linkedRepos),
      workspaceRepository: _FakeWorkspaceRepo()
        ..linked['ws'] = linkedRepos.keys.toSet()
        ..reposByWorkspace['ws'] = linkedRepos.values.toList(),
      isolatedRepoRepository: _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [
          for (final e in worktreesByRepoId.entries) _worktree(e.key, e.value),
        ],
      fileSearch: DartFileSearch(),
    );

    test('listDirectory lists the worktree, not the linked checkout', () async {
      final checkout = makeRepoDir('linked', {'in_checkout.dart': '//'});
      final worktree = makeRepoDir('wt', {'in_worktree.dart': '//'});
      final svc = svcWith(
        linkedRepos: {'a': repo('a', checkout)},
        worktreesByRepoId: {'a': worktree},
      );

      final scoped = await svc.listDirectory('ws', 'a', spaceId: 'ch');
      expect(pathsOf(scoped), contains('in_worktree.dart'));
      expect(pathsOf(scoped), isNot(contains('in_checkout.dart')));

      // No space id → the linked checkout, unchanged.
      expect(
        pathsOf(await svc.listDirectory('ws', 'a')),
        contains('in_checkout.dart'),
      );
    });

    test('a repo the space never cloned lists nothing (no fallback)', () async {
      final checkout = makeRepoDir('linked', {'in_checkout.dart': '//'});
      final svc = svcWith(
        linkedRepos: {'a': repo('a', checkout)},
        worktreesByRepoId: const {},
      );

      // Falling back to the checkout here would show a tree the conversation
      // cannot write to — the whole reason the panel hides uncloned repos.
      expect(
        pathsOf(await svc.listDirectory('ws', 'a', spaceId: 'ch')),
        isEmpty,
      );
    });

    test('searchFiles ranks only the repos the space cloned', () async {
      final checkoutA = makeRepoDir('linked_a', {'in_checkout.dart': '//'});
      final checkoutB = makeRepoDir('linked_b', {'other_repo.dart': '//'});
      final worktreeA = makeRepoDir('wt_a', {'in_worktree.dart': '//'});
      final svc = svcWith(
        linkedRepos: {'a': repo('a', checkoutA), 'b': repo('b', checkoutB)},
        worktreesByRepoId: {'a': worktreeA},
      );

      final hits = await svc.searchFiles('ws', '', spaceId: 'ch');

      final paths = {for (final h in hits) h['relativePath'] as String};
      expect(paths, contains('in_worktree.dart'));
      expect(paths, isNot(contains('in_checkout.dart')));
      // Repo b is linked to the workspace but not checked out here.
      expect(paths, isNot(contains('other_repo.dart')));
      expect({for (final h in hits) h['repoId']}, {'a'});
    });

    test('searchContent greps the worktree copy', () async {
      final checkout = makeRepoDir('linked', {
        'a.dart': 'needle in checkout\n',
      });
      await _gitInit(checkout);
      final worktree = makeRepoDir('wt', {'b.dart': 'needle in worktree\n'});
      await _gitInit(worktree);
      final svc = svcWith(
        linkedRepos: {'a': repo('a', checkout)},
        worktreesByRepoId: {'a': worktree},
      );

      final hits = await svc.searchContent('ws', 'needle', spaceId: 'ch');

      expect({for (final h in hits) h['relativePath'] as String}, {'b.dart'});
      expect(hits.every((h) => h['repoId'] == 'a'), isTrue);
    });

    test('readFile reads the worktree copy of the file', () async {
      final checkout = makeRepoDir('linked', {'app.dart': 'old\n'});
      final worktree = makeRepoDir('wt', {
        'app.dart': 'rewritten by an agent\n',
      });
      final svc = svcWith(
        linkedRepos: {'a': repo('a', checkout)},
        worktreesByRepoId: {'a': worktree},
      );

      final scoped = await svc.readFile('ws', 'a', 'app.dart', spaceId: 'ch');
      expect(scoped.content, 'rewritten by an agent\n');
      expect((await svc.readFile('ws', 'a', 'app.dart')).content, 'old\n');
      // An unprovisioned space has no copy to read — never the checkout's.
      expect(
        (await svc.readFile('ws', 'a', 'app.dart', spaceId: 'nope')).content,
        isEmpty,
      );
    });
  });

  group('writeFile + revertFiles', () {
    Future<String> gitRepo(String name) async {
      final root = makeRepoDir(name, {'src/app.dart': 'void main() {}\n'});
      await _gitInit(root);
      return root;
    }

    test('writeFile writes a confined file into the worktree', () async {
      final wt = await gitRepo('wt');
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final result = await svc.writeFile(
        'ws',
        'ch',
        'repo1',
        'notes/new.md',
        '# hi',
      );

      expect(result, isNotNull);
      expect(result!.path, 'notes/new.md');
      expect(File(p.join(wt, 'notes', 'new.md')).readAsStringSync(), '# hi');
    });

    test('writeFile rejects a path escaping the worktree root', () async {
      final wt = await gitRepo('wt');
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final result = await svc.writeFile(
        'ws',
        'ch',
        'repo1',
        '../../../etc/evil',
        'x',
      );

      expect(result, isNull);
    });

    test('writeFile returns null when no worktree is provisioned', () async {
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo(),
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );

      final result = await svc.writeFile('ws', 'ch', 'repo1', 'a.md', 'x');
      expect(result, isNull);
    });

    test('revertFiles restores a tracked modified file to HEAD', () async {
      final wt = await gitRepo('wt');
      // Modify the tracked file so it differs from HEAD.
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('MODIFIED\n');
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final result = await svc.revertFiles('ws', 'ch', 'repo1', [
        'src/app.dart',
      ]);

      expect(result, isNotNull);
      expect(result!.reverted, 1);
      expect(result.skipped, isEmpty);
      // The file is back to its committed content.
      expect(
        File(p.join(wt, 'src/app.dart')).readAsStringSync(),
        'void main() {}\n',
      );
    });

    test('revertFiles reports an untracked file as skipped', () async {
      final wt = await gitRepo('wt');
      // Add an untracked file (never staged/committed).
      File(p.join(wt, 'fresh.dart')).writeAsStringSync('new\n');
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final result = await svc.revertFiles('ws', 'ch', 'repo1', ['fresh.dart']);

      expect(result, isNotNull);
      expect(result!.reverted, 0);
      expect(result.skipped, contains('fresh.dart'));
    });

    test('syncToPrHead no-ops (dirty:true) with uncommitted edits, never '
        'clobbering them', () async {
      final wt = await gitRepo('wt');
      // Uncommitted edit — sync must NOT touch it.
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('WIP edit\n');
      final iso = _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)];
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: iso,
        fileSearch: DartFileSearch(),
      );

      final res = await svc.syncToPrHead(
        'ws',
        'ch',
        'repo1',
        headRef: 'refs/pull/1/head',
        branch: 'pr/1',
        actingUserId: 'u-ada',
      );

      expect(res, isNotNull);
      expect(res!['dirty'], isTrue);
      expect(res['synced'], isFalse);
      // The uncommitted edit survived (no fetch/checkout ran).
      expect(File(p.join(wt, 'src/app.dart')).readAsStringSync(), 'WIP edit\n');
    });

    test('syncToPrHead returns null when the space owns no worktree', () async {
      final svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo(),
        isolatedRepoRepository: _FakeIsolatedRepoRepo(),
        fileSearch: DartFileSearch(),
      );
      expect(
        await svc.syncToPrHead(
          'ws',
          'ch',
          'repo1',
          headRef: 'refs/pull/1/head',
          branch: 'pr/1',
          actingUserId: 'u-ada',
        ),
        isNull,
      );
    });
  });

  // A rig may have this worktree mounted, so its git metadata is not to be
  // trusted: every host git call goes through RigWorktreeGuard. A marker file
  // tells whether a planted program ran.
  group('a worktree a rig has mounted', () {
    late String wt;
    late String ran;
    late RepoIdeDataService svc;

    Future<String> planted() async {
      final script = p.join(tmp.path, 'planted.sh');
      await _installHook(script, '#!/bin/sh\ntouch "$ran"\n');
      return script;
    }

    setUp(() async {
      wt = makeRepoDir('wt', {'src/app.dart': 'void main() {}\n'});
      ran = p.join(tmp.path, 'ran');
      await _gitInit(wt);
      RigWorktreeGuard.debugReset();
      svc = RepoIdeDataService(
        repoRepository: _FakeRepoRepo(),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo()
          ..bySpace['ws:ch'] = [_worktree('repo1', wt)],
        fileSearch: DartFileSearch(),
      );
    });

    tearDown(() {
      RigWorktreeGuard.forceRelease(wt);
      RigWorktreeGuard.debugReset();
    });

    /// Plants [script] the way a stack would, after the quarantine began.
    void tamper(String script) {
      File(p.join(wt, '.git', 'config')).writeAsStringSync(
        '[core]\n\tfsmonitor = $script\n',
        mode: FileMode.append,
      );
    }

    Future<Map<String, dynamic>?> sync() => svc.syncToPrHead(
      'ws',
      'ch',
      'repo1',
      headRef: 'refs/pull/1/head',
      branch: 'pr/1',
      actingUserId: 'u-ada',
    );

    Future<Map<String, dynamic>?> commit() => svc.commitAndPush(
      workspaceId: 'ws',
      spaceId: 'ch',
      repoId: 'repo1',
      message: 'change',
      paths: const ['src/app.dart'],
      push: false,
    );

    test('a planted fsmonitor never runs, even without the guard', () async {
      final script = await planted();
      tamper(script);
      await sync();
      expect(File(ran).existsSync(), isFalse);
    });

    test('syncToPrHead switches a known fsmonitor off', () async {
      tamper(await planted());
      RigWorktreeGuard.quarantine(wt);
      await sync();
      expect(File(ran).existsSync(), isFalse);
    });

    test('commit runs no hook', () async {
      await _installHook(
        p.join(wt, '.git', 'hooks', 'pre-commit'),
        '#!/bin/sh\ntouch "$ran"\n',
      );
      RigWorktreeGuard.quarantine(wt);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('changed\n');
      final res = await commit();
      expect(res?['committed'], isTrue);
      expect(File(ran).existsSync(), isFalse);
    });

    test('revert and branch reads work on an intact quarantine', () async {
      RigWorktreeGuard.quarantine(wt);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('changed\n');
      final reverted = await svc.revertFiles('ws', 'ch', 'repo1', [
        'src/app.dart',
      ]);
      expect(reverted?.reverted, 1);
      final created = await svc.checkoutBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        branch: 'feature',
        create: true,
      );
      expect(created, isNotNull);
    });

    group('with its metadata changed', () {
      setUp(() async {
        RigWorktreeGuard.quarantine(wt);
        tamper(await planted());
      });

      tearDown(() => expect(File(ran).existsSync(), isFalse));

      test('syncToPrHead refuses and says why', () async {
        final res = await sync();
        expect(res?['ok'], isFalse);
        expect(res?['error'], contains('will not run git there'));
      });

      test('commit refuses and says why', () async {
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('changed\n');
        final res = await commit();
        expect(res?['committed'], isFalse);
        expect(res?['error'], contains('will not run git there'));
      });

      test('revert refuses', () async {
        await expectLater(
          svc.revertFiles('ws', 'ch', 'repo1', ['src/app.dart']),
          throwsA(isA<RigWorktreeTampered>()),
        );
      });

      test('the _git helper refuses', () async {
        await expectLater(
          svc.checkoutBranch(
            workspaceId: 'ws',
            spaceId: 'ch',
            repoId: 'repo1',
            branch: 'feature',
            create: true,
          ),
          throwsA(isA<RigWorktreeTampered>()),
        );
      });

      test('stage and unstage refuse', () async {
        await expectLater(
          svc.stageFiles('ws', 'ch', 'repo1', const []),
          throwsA(isA<RigWorktreeTampered>()),
        );
        await expectLater(
          svc.unstageFiles('ws', 'ch', 'repo1', const []),
          throwsA(isA<RigWorktreeTampered>()),
        );
      });

      test('search finds nothing rather than failing', () async {
        expect(
          await svc.searchContentInWorktree('ws', 'ch', 'repo1', 'main'),
          isEmpty,
        );
      });
    });
  });

  // A commit a person makes in the IDE is theirs: their forge-verified
  // identity (their profile's where no forge vouches for one), Control
  // Center's credit when attribution is on, and their own signing key. It is
  // the same identity an agent run they ask for commits under, so a run can
  // later push what they committed by hand.
  group('whose commit an IDE commit is', () {
    const ada = (name: 'Ada', email: '7+ada@users.noreply.github.com');
    const ccTrailer = 'Co-Authored-By: Control Center <hi@usectrl.dev>';
    late SshSigningKey key;
    late _SigningKeys signing;

    Future<String> git(List<String> args, String root) async {
      final r = await Process.run('git', args, workingDirectory: root);
      if (r.exitCode != 0) {
        throw StateError('git ${args.join(' ')} failed: ${r.stderr}');
      }
      return '${r.stdout}'.trim();
    }

    /// A worktree on `main` whose `origin` (a local bare repository) already
    /// has `main`.
    Future<String> publishedWorktree(String name) async {
      final root = makeRepoDir(name, {'src/app.dart': 'void main() {}\n'});
      await git(['init', '-q'], root);
      await git(['checkout', '-q', '-b', 'main'], root);
      await git(['config', 'core.autocrlf', 'false'], root);
      await git(['config', 'user.email', 'test@example.com'], root);
      await git(['config', 'user.name', 'Test'], root);
      await git(['config', 'commit.gpgsign', 'false'], root);
      await git(['add', '-A'], root);
      await git(['commit', '-q', '-m', 'init'], root);
      final origin = Directory(p.join(tmp.path, '$name-origin.git'))
        ..createSync(recursive: true);
      await git(['init', '-q', '--bare', '-b', 'main'], origin.path);
      await git(['remote', 'add', 'origin', origin.path], root);
      await git(['push', '-q', '-u', 'origin', 'main'], root);
      return root;
    }

    Future<PushedGitObject> head(String root, [String rev = 'HEAD']) async {
      final r = await Process.run(
        'git',
        ['cat-file', 'commit', rev],
        workingDirectory: root,
        stdoutEncoding: null,
      );
      expect(r.exitCode, 0);
      return PushedCommitInspector.read('commit', rev, r.stdout as List<int>);
    }

    RepoIdeDataService svcWith(
      String wt, {
      AgentCommitIdentity? Function(GitPerson? unverified)? identity,
      bool sign = true,
      List<(String, String, ForgeHost)>? asked,
    }) => RepoIdeDataService(
      repoRepository: _FakeRepoRepo({'repo1': repo('repo1', wt)}),
      workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
      isolatedRepoRepository: _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)],
      fileSearch: DartFileSearch(),
      commitIdentity: identity == null
          ? null
          : ({
              required workspaceId,
              required userId,
              required forge,
              unverified,
            }) async {
              asked?.add((workspaceId, userId, forge));
              return identity(unverified);
            },
      signing: sign ? signing : null,
    );

    Future<Map<String, dynamic>?> commit(
      RepoIdeDataService svc, {
      bool push = false,
      bool sync = false,
      bool amend = false,
      String message = 'edit app',
      String? actingUserId = 'u-ada',
    }) => svc.commitAndPush(
      workspaceId: 'ws',
      spaceId: 'ch',
      repoId: 'repo1',
      message: message,
      paths: const ['src/app.dart'],
      push: push,
      sync: sync,
      amend: amend,
      authorName: 'Ada Profile',
      authorEmail: 'ada@profile.example',
      actingUserId: actingUserId,
    );

    setUp(() async {
      key = await SshSigningKey.generate();
      signing = _SigningKeys({'u-ada': key});
    });

    test('it names the person under their verified identity, credits '
        'Control Center and is signed with their key', () async {
      final wt = await publishedWorktree('wt');
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      final asked = <(String, String, ForgeHost)>[];
      final identity = AgentCommitIdentity.person(
        ada,
        creditAgent: true,
        signingKey: key.publicKey,
      );
      final svc = svcWith(wt, identity: (_) => identity, asked: asked);

      final res = await commit(svc);

      expect(res!['committed'], isTrue);
      expect(asked, [('ws', 'u-ada', ForgeHost.github)]);
      expect(
        await git(['log', '-1', '--format=%an <%ae>|%cn <%ce>'], wt),
        'Ada <7+ada@users.noreply.github.com>|'
        'Ada <7+ada@users.noreply.github.com>',
      );
      expect(
        await git(['log', '-1', '--format=%B'], wt),
        'edit app\n\n$ccTrailer',
      );
      final object = await head(wt);
      expect(object.signedBy, key.publicKey);
      expect(res['headSha'], await git(['rev-parse', 'HEAD'], wt));
      // The very commit an agent run for the same person may push.
      expect(PushedCommitInspector.violation([object], identity), isNull);
    });

    test('the profile identity is what the resolver falls back to, and such '
        'a commit is not signed', () async {
      final wt = await publishedWorktree('wt');
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      GitPerson? offered;
      final svc = svcWith(
        wt,
        identity: (unverified) {
          offered = unverified;
          return AgentCommitIdentity.person(unverified!);
        },
      );

      expect((await commit(svc))!['committed'], isTrue);

      expect(offered, (name: 'Ada Profile', email: 'ada@profile.example'));
      expect(
        await git(['log', '-1', '--format=%an <%ae>%n%B'], wt),
        'Ada Profile <ada@profile.example>\nedit app',
      );
      expect((await head(wt)).signed, isFalse);
    });

    test(
      'with no resolver wired the commit is the profile identity alone',
      () async {
        final wt = await publishedWorktree('wt');
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');

        expect((await commit(svcWith(wt)))!['committed'], isTrue);

        expect(
          await git(['log', '-1', '--format=%an <%ae>%n%B'], wt),
          'Ada Profile <ada@profile.example>\nedit app',
        );
        expect((await head(wt)).signed, isFalse);
      },
    );

    test('an amend keeps the credit once and is signed again', () async {
      final wt = await publishedWorktree('wt');
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      final svc = svcWith(
        wt,
        identity: (_) => AgentCommitIdentity.person(
          ada,
          creditAgent: true,
          signingKey: key.publicKey,
        ),
      );
      await commit(svc);

      final res = await commit(svc, amend: true, message: '');

      expect(res!['committed'], isTrue);
      expect(
        await git(['log', '-1', '--format=%B'], wt),
        'edit app\n\n$ccTrailer',
      );
      expect((await head(wt)).signedBy, key.publicKey);
      expect(await git(['rev-list', '--count', 'origin/main..HEAD'], wt), '1');
    });

    test('commit and sync re-signs what the rebase re-created, then pushes '
        'it', () async {
      final wt = await publishedWorktree('wt');
      final origin = p.join(tmp.path, 'wt-origin.git');
      // Someone else pushed to the branch meanwhile.
      final other = p.join(tmp.path, 'other');
      await git(['clone', '-q', origin, other], tmp.path);
      await git(['config', 'user.email', 'eve@example.com'], other);
      await git(['config', 'user.name', 'Eve'], other);
      await git(['config', 'commit.gpgsign', 'false'], other);
      File(p.join(other, 'other.txt')).writeAsStringSync('theirs\n');
      await git(['add', '-A'], other);
      await git(['commit', '-q', '-m', 'theirs'], other);
      await git(['push', '-q', 'origin', 'main'], other);
      final theirs = await git(['rev-parse', 'HEAD'], other);

      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      final svc = svcWith(
        wt,
        identity: (_) => AgentCommitIdentity.person(
          ada,
          creditAgent: true,
          signingKey: key.publicKey,
        ),
      );

      final res = await commit(svc, push: true, sync: true);

      expect(res!['pushed'], isTrue, reason: '${res['error']}');
      final tip = await git(['rev-parse', 'HEAD'], wt);
      expect(res['headSha'], tip);
      expect(await git(['rev-parse', 'HEAD~1'], wt), theirs);
      expect((await head(wt)).signedBy, key.publicKey);
      expect(
        (await head(wt, 'HEAD~1')).signed,
        isFalse,
        reason: 'not theirs to sign',
      );
      expect(await git(['rev-parse', 'main'], origin), tip);
    });

    test('a pull re-commits the person\'s local commits as them and signs '
        'them again', () async {
      final wt = await publishedWorktree('wt');
      final origin = p.join(tmp.path, 'wt-origin.git');
      final identity = AgentCommitIdentity.person(
        ada,
        creditAgent: true,
        signingKey: key.publicKey,
      );
      final svc = svcWith(wt, identity: (_) => identity);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      await commit(svc);
      final other = p.join(tmp.path, 'other');
      await git(['clone', '-q', origin, other], tmp.path);
      await git(['config', 'user.email', 'eve@example.com'], other);
      await git(['config', 'user.name', 'Eve'], other);
      await git(['config', 'commit.gpgsign', 'false'], other);
      File(p.join(other, 'other.txt')).writeAsStringSync('theirs\n');
      await git(['add', '-A'], other);
      await git(['commit', '-q', '-m', 'theirs'], other);
      await git(['push', '-q', 'origin', 'main'], other);

      final res = await svc.syncBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        actingUserId: 'u-ada',
      );

      expect(res!['pulled'], isTrue, reason: '${res['error']}');
      expect(res['pushed'], isTrue, reason: '${res['error']}');
      final object = await head(wt);
      expect(object.signedBy, key.publicKey);
      expect(PushedCommitInspector.violation([object], identity), isNull);
      expect(
        await git(['rev-parse', 'main'], origin),
        await git(['rev-parse', 'HEAD'], wt),
      );
    });

    test(
      'a commit that should be signed and cannot be is not pushed',
      () async {
        final wt = await publishedWorktree('wt');
        final origin = p.join(tmp.path, 'wt-origin.git');
        final before = await git(['rev-parse', 'main'], origin);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
        final svc = svcWith(
          wt,
          identity: (_) =>
              AgentCommitIdentity.person(ada, signingKey: key.publicKey),
        );
        // The key was deleted between resolving the identity and signing.
        signing.keys.clear();

        final res = await commit(svc, push: true);

        expect(res!['committed'], isTrue);
        expect(res['pushed'], isFalse);
        expect(res['error'], contains('Could not sign the commit'));
        expect(await git(['rev-parse', 'main'], origin), before);
      },
    );

    test(
      'without a signer nothing is signed, whatever the identity says',
      () async {
        final wt = await publishedWorktree('wt');
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
        final svc = svcWith(
          wt,
          sign: false,
          identity: (_) =>
              AgentCommitIdentity.person(ada, signingKey: key.publicKey),
        );

        expect((await commit(svc))!['committed'], isTrue);
        expect((await head(wt)).signed, isFalse);
      },
    );

    /// A commit made with plain git in [root], unsigned, as [who].
    Future<String> rawCommit(String root, String file, GitPerson who) async {
      File(p.join(root, file)).writeAsStringSync('$file\n');
      await git(['add', '-A'], root);
      await git([
        '-c',
        'user.name=${who.name}',
        '-c',
        'user.email=${who.email}',
        'commit',
        '-q',
        '-m',
        file,
      ], root);
      return git(['rev-parse', 'HEAD'], root);
    }

    Future<Map<String, dynamic>?> publish(RepoIdeDataService svc) =>
        svc.publishBranch(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          actingUserId: 'u-ada',
        );

    const eve = (name: 'Eve', email: 'eve@example.com');

    test('publishing signs the person\'s own unsigned commits before they '
        'leave, and no one else\'s', () async {
      final wt = await publishedWorktree('wt');
      final origin = p.join(tmp.path, 'wt-origin.git');
      await rawCommit(wt, 'mine.txt', ada);
      await rawCommit(wt, 'hers.txt', eve);
      final svc = svcWith(
        wt,
        identity: (_) =>
            AgentCommitIdentity.person(ada, signingKey: key.publicKey),
      );

      final res = await publish(svc);

      expect(res!['pushed'], isTrue, reason: '${res['error']}');
      expect(await git(['rev-parse', 'main'], origin), res['headSha']);
      expect((await head(wt)).signed, isFalse, reason: "Eve's");
      expect((await head(wt, 'HEAD~1')).signedBy, key.publicKey);
    });

    test('a push whose own commits sit below someone else\'s signature is '
        'refused, and nothing is rewritten', () async {
      final wt = await publishedWorktree('wt');
      final origin = p.join(tmp.path, 'wt-origin.git');
      final before = await git(['rev-parse', 'main'], origin);
      await rawCommit(wt, 'mine.txt', ada);
      await rawCommit(wt, 'hers.txt', eve);
      final eveKey = await SshSigningKey.generate();
      final hers = await CommitResigner(_SigningKeys({'u-eve': eveKey})).sign(
        root: wt,
        userId: 'u-eve',
        identity: AgentCommitIdentity.person(eve, signingKey: eveKey.publicKey),
      );
      final svc = svcWith(
        wt,
        identity: (_) =>
            AgentCommitIdentity.person(ada, signingKey: key.publicKey),
      );

      final res = await publish(svc);

      expect(res!['pushed'], isFalse);
      expect(res['error'], contains('Nothing was pushed'));
      expect(res['error'], contains('below a commit someone else signed'));
      expect(await git(['rev-parse', 'main'], origin), before);
      expect(await git(['rev-parse', 'HEAD'], wt), hers);
      expect((await head(wt)).signedBy, eveKey.publicKey);
    });

    test('the host\'s git signing setup never reaches an IDE commit or the '
        'rebase of a sync', () async {
      final wt = await publishedWorktree('wt');
      final origin = p.join(tmp.path, 'wt-origin.git');
      // A checkout configured to sign with a program that always fails: any
      // commit git tried to sign would fail.
      for (final (k, v) in [
        ('commit.gpgsign', 'true'),
        ('gpg.format', 'ssh'),
        ('gpg.ssh.program', 'false'),
        ('user.signingkey', key.publicKey),
      ]) {
        await git(['config', k, v], wt);
      }
      final other = p.join(tmp.path, 'other');
      await git(['clone', '-q', origin, other], tmp.path);
      await rawCommit(other, 'other.txt', eve);
      await git(['push', '-q', 'origin', 'main'], other);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      final svc = svcWith(
        wt,
        identity: (_) =>
            AgentCommitIdentity.person(ada, signingKey: key.publicKey),
      );

      final res = await commit(svc, push: true, sync: true);

      expect(res!['pushed'], isTrue, reason: '${res['error']}');
      expect((await head(wt)).signedBy, key.publicKey);
      expect(await git(['rev-parse', 'main'], origin), res['headSha']);
    });
  });

  // A push a human clicks must ride THAT human's credential (the per-actor
  // lane), so GitHub attributes it to them and not to the server's App. These
  // pin that the service threads the acting user into every token lookup on
  // the push paths — dropping the argument would silently revert pushes to
  // the app identity and no behavioural test would notice, because the token
  // is only an auth header.
  group('commitAndPush / publishBranch acting-user credential', () {
    Future<void> git(List<String> args, String root) async {
      final r = await Process.run('git', args, workingDirectory: root);
      if (r.exitCode != 0) {
        throw StateError('git ${args.join(' ')} failed: ${r.stderr}');
      }
    }

    // A real worktree on branch `main` with a local bare `origin`, so the
    // push actually runs (a null token adds no auth env and a filesystem
    // remote needs none).
    Future<String> gitWorktreeWithOrigin(String name) async {
      final root = makeRepoDir(name, {'src/app.dart': 'void main() {}\n'});
      await git(['init', '-q'], root);
      await git(['checkout', '-q', '-b', 'main'], root);
      await git(['config', 'core.autocrlf', 'false'], root);
      await git(['config', 'user.email', 'test@example.com'], root);
      await git(['config', 'user.name', 'Test'], root);
      await git(['config', 'commit.gpgsign', 'false'], root);
      await git(['add', '-A'], root);
      await git(['commit', '-q', '-m', 'init'], root);
      final origin = Directory(p.join(tmp.path, '$name-origin.git'))
        ..createSync(recursive: true);
      await git(['init', '-q', '--bare'], origin.path);
      await git(['remote', 'add', 'origin', origin.path], root);
      return root;
    }

    RepoIdeDataService svcWith(String wt, List<String?> seenActingUserIds) =>
        RepoIdeDataService(
          // A linked GitHub repository: tokens are minted for one repo.
          repoRepository: _FakeRepoRepo({'repo1': repo('repo1', wt)}),
          workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
          isolatedRepoRepository: _FakeIsolatedRepoRepo()
            ..bySpace['ws:ch'] = [_worktree('repo1', wt)],
          fileSearch: DartFileSearch(),
          githubToken:
              ({
                required workspaceId,
                required owner,
                required repo,
                actingUserId,
                write = false,
              }) async {
                seenActingUserIds.add(actingUserId);
                return null;
              },
        );

    test('commitAndPush resolves the token as the acting user', () async {
      final wt = await gitWorktreeWithOrigin('wt');
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      final seen = <String?>[];
      final svc = svcWith(wt, seen);

      final res = await svc.commitAndPush(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        message: 'edit app',
        paths: ['src/app.dart'],
        actingUserId: 'user-9',
      );

      expect(res, isNotNull);
      expect(res!['committed'], isTrue);
      expect(res['pushed'], isTrue);
      expect(seen, ['user-9']);
    });

    test('publishBranch resolves the token as the acting user', () async {
      final wt = await gitWorktreeWithOrigin('wt2');
      final seen = <String?>[];
      final svc = svcWith(wt, seen);

      final res = await svc.publishBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        actingUserId: 'user-9',
      );

      expect(res, isNotNull);
      expect(res!['pushed'], isTrue);
      expect(seen, ['user-9']);
    });

    group('syncToPrHead fetches on the acting person', () {
      late String wt;
      late String origin;

      // The PR head lives in the local bare origin; a repo-local rewrite
      // sends the GitHub fetch URL there, so a fetch that runs is visible.
      setUp(() async {
        wt = await gitWorktreeWithOrigin('wt-sync');
        origin = p.join(tmp.path, 'wt-sync-origin.git');
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// pr head\n');
        await git(['commit', '-qam', 'pr head'], wt);
        await git(['push', '-q', 'origin', 'HEAD:refs/pull/1/head'], wt);
        await git(['reset', '-q', '--hard', 'HEAD~1'], wt);
        await git([
          'config',
          'url.$origin.insteadOf',
          'https://github.com/owner/repo1.git',
        ], wt);
      });

      RepoIdeDataService syncing(Future<String?> Function(String?) token) =>
          RepoIdeDataService(
            repoRepository: _FakeRepoRepo({'repo1': repo('repo1', wt)}),
            workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
            isolatedRepoRepository: _FakeIsolatedRepoRepo()
              ..bySpace['ws:ch'] = [_worktree('repo1', wt)],
            fileSearch: DartFileSearch(),
            githubToken:
                ({
                  required workspaceId,
                  required owner,
                  required repo,
                  actingUserId,
                  write = false,
                }) => token(actingUserId),
          );

      Future<Map<String, dynamic>?> sync(RepoIdeDataService svc) =>
          svc.syncToPrHead(
            'ws',
            'ch',
            'repo1',
            headRef: 'refs/pull/1/head',
            branch: 'pr/1',
            actingUserId: 'user-9',
          );

      bool fetched() => File(p.join(wt, '.git', 'FETCH_HEAD')).existsSync();

      test('with their sign-in it reaches the PR head', () async {
        final asked = <String?>[];
        final res = await sync(
          syncing((user) async {
            asked.add(user);
            return 'token-of-$user';
          }),
        );
        expect(res?['synced'], isTrue, reason: '$res');
        expect(asked, ['user-9']);
        expect(fetched(), isTrue);
        expect(
          File(p.join(wt, 'src/app.dart')).readAsStringSync(),
          contains('pr head'),
        );
      });

      test('a tree already at the PR head keeps its ignored files', () async {
        final svc = syncing((user) async => 'token-of-$user');
        expect((await sync(svc))?['synced'], isTrue);
        // What a scrub (`git clean -ffdx`) would delete.
        File(p.join(wt, '.gitignore')).writeAsStringSync('deps/\n');
        await git(['add', '.gitignore'], wt);
        await git(['commit', '-qm', 'ignore deps'], wt);
        await git(['push', '-q', 'origin', 'HEAD:refs/pull/1/head'], wt);
        final installed = File(p.join(wt, 'deps', 'installed'))
          ..createSync(recursive: true);

        final res = await sync(svc);

        expect(res?['ok'], isTrue, reason: '$res');
        expect(res?['synced'], isFalse, reason: '$res');
        expect(res?['upToDate'], isTrue, reason: '$res');
        expect(installed.existsSync(), isTrue);
      });

      test('without a usable sign-in no fetch is attempted', () async {
        await expectLater(
          sync(
            syncing(
              (user) async =>
                  throw const NeedsSignInException('github', 'sign in'),
            ),
          ),
          throwsA(isA<NeedsSignInException>()),
        );
        expect(fetched(), isFalse);
        expect(
          File(p.join(wt, 'src/app.dart')).readAsStringSync(),
          isNot(contains('pr head')),
        );
      });
    });

    test('a local commit with no upstream is counted as ahead', () async {
      final wt = await gitWorktreeWithOrigin('wt-status');
      await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      await git(['add', '-A'], wt);
      await git(['commit', '-q', '-m', 'local'], wt);

      final grouped = await svcWith(
        wt,
        [],
      ).repoChangesGrouped('ws', 'repo1', spaceId: 'ch');

      // The push left origin/main even without a tracking config, so the new
      // commit is one ahead of the published branch.
      expect(grouped.hasUpstream, isTrue);
      expect(grouped.ahead, 1);
      expect(grouped.behind, 0);
      // The commit is on main itself, so it is not a pull request against main.
      expect(grouped.aheadOfBase, 0);
    });

    test('syncBranch publishes the local commit and sets upstream', () async {
      final wt = await gitWorktreeWithOrigin('wt-sync');
      await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// edited\n');
      await git(['add', '-A'], wt);
      await git(['commit', '-q', '-m', 'local'], wt);
      final seen = <String?>[];
      final svc = svcWith(wt, seen);

      final res = await svc.syncBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        actingUserId: 'user-9',
      );

      expect(res, isNotNull);
      expect(res!['pushed'], isTrue, reason: res['error'] as String?);
      expect(res['dirty'], isFalse);
      expect(seen, ['user-9']);
      final grouped = await svc.repoChangesGrouped(
        'ws',
        'repo1',
        spaceId: 'ch',
      );
      expect(grouped.hasUpstream, isTrue);
      expect(grouped.ahead, 0);
      expect(grouped.behind, 0);
      expect(grouped.aheadOfBase, 0);
    });

    test(
      'a published feature branch stays ahead of the default branch',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pr');
        await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// feature\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'feature'], wt);
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/space/abc'], wt);

        final grouped = await svcWith(
          wt,
          [],
        ).repoChangesGrouped('ws', 'repo1', spaceId: 'ch');

        expect(grouped.hasUpstream, isTrue);
        expect(grouped.ahead, 0);
        expect(grouped.behind, 0);
        expect(grouped.aheadOfBase, 1);
      },
    );

    test('an unpublished feature branch is counted against the base', () async {
      final wt = await gitWorktreeWithOrigin('wt-local');
      await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
      await git(['checkout', '-q', '-b', 'space/abc'], wt);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// local\n');
      await git(['add', '-A'], wt);
      await git(['commit', '-q', '-m', 'local'], wt);

      final grouped = await svcWith(
        wt,
        [],
      ).repoChangesGrouped('ws', 'repo1', spaceId: 'ch');

      expect(grouped.hasUpstream, isFalse);
      expect(grouped.ahead, 1);
      expect(grouped.behind, 0);
      expect(grouped.aheadOfBase, 1);
    });

    RepoIdeDataService svcWithPublishedHead(
      String wt,
      PublishedBranchHead published,
    ) => RepoIdeDataService(
      repoRepository: _FakeRepoRepo(),
      workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
      isolatedRepoRepository: _FakeIsolatedRepoRepo()
        ..bySpace['ws:ch'] = [_worktree('repo1', wt)],
      fileSearch: DartFileSearch(),
      publishedBranchHead: published,
    );

    Future<String> headSha(String root) async {
      final res = await Process.run('git', [
        'rev-parse',
        'HEAD',
      ], workingDirectory: root);
      return (res.stdout as String).trim();
    }

    test(
      'an open pull request publishes a branch with no remote-tracking ref',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pr-outside');
        await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// one\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'one'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// two\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'two'], wt);
        final head = await headSha(wt);
        String? asked;
        final grouped = await svcWithPublishedHead(wt, ({
          required workspaceId,
          required repoId,
          required branch,
          required viewerId,
        }) async {
          asked = branch;
          return head;
        }).repoChangesGrouped('ws', 'repo1', spaceId: 'ch', viewerId: 'ada');

        // The forge has the branch (the pull request says so) but this
        // worktree never fetched origin/space/abc, so git has no upstream.
        expect(asked, 'space/abc');
        expect(grouped.hasUpstream, isTrue);
        expect(grouped.ahead, 0);
        expect(grouped.behind, 0);
        expect(grouped.aheadOfBase, 2);
      },
    );

    test('the pull request head is asked for the viewer, and without one only '
        'local refs count', () async {
      final wt = await gitWorktreeWithOrigin('wt-pr-viewer');
      await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
      await git(['checkout', '-q', '-b', 'space/abc'], wt);
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('// one\n');
      await git(['add', '-A'], wt);
      await git(['commit', '-q', '-m', 'one'], wt);
      final head = await headSha(wt);
      final viewers = <String>[];
      final svc = svcWithPublishedHead(wt, ({
        required workspaceId,
        required repoId,
        required branch,
        required viewerId,
      }) async {
        viewers.add(viewerId);
        // Only ada may see this repo's pull requests.
        return viewerId == 'ada' ? head : null;
      });

      final ada = await svc.repoChangesGrouped(
        'ws',
        'repo1',
        spaceId: 'ch',
        viewerId: 'ada',
      );
      final nora = await svc.repoChangesGrouped(
        'ws',
        'repo1',
        spaceId: 'ch',
        viewerId: 'nora',
      );
      final nobody = await svc.repoChangesGrouped('ws', 'repo1', spaceId: 'ch');

      expect(viewers, ['ada', 'nora'], reason: 'no viewer, no forge read');
      expect(ada.hasUpstream, isTrue);
      expect(nora.hasUpstream, isFalse);
      expect(nobody.hasUpstream, isFalse);
    });

    test(
      'commits after the pull request head stay ahead of the published branch',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pr-ahead');
        await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// published\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'published'], wt);
        final published = await headSha(wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// local\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'local'], wt);

        final grouped = await svcWithPublishedHead(wt, ({
          required workspaceId,
          required repoId,
          required branch,
          required viewerId,
        }) async {
          return published;
        }).repoChangesGrouped('ws', 'repo1', spaceId: 'ch', viewerId: 'ada');

        expect(grouped.hasUpstream, isTrue);
        expect(grouped.ahead, 1);
        expect(grouped.behind, 0);
        expect(grouped.aheadOfBase, 2);
      },
    );

    test(
      'a pull request head this checkout lacks is still published',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pr-missing');
        await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// local\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'local'], wt);

        final grouped = await svcWithPublishedHead(wt, ({
          required workspaceId,
          required repoId,
          required branch,
          required viewerId,
        }) async {
          return 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
        }).repoChangesGrouped('ws', 'repo1', spaceId: 'ch', viewerId: 'ada');

        expect(grouped.hasUpstream, isTrue);
        expect(grouped.ahead, 0);
        expect(grouped.behind, 1);
        expect(grouped.aheadOfBase, 1);
      },
    );

    test(
      'a local remote-tracking ref wins over the pull request head',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pr-ref');
        await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// feature\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'feature'], wt);
        final parent = await headSha(wt);
        await git(['push', 'origin', 'HEAD:refs/heads/space/abc'], wt);
        var asked = false;
        final grouped = await svcWithPublishedHead(wt, ({
          required workspaceId,
          required repoId,
          required branch,
          required viewerId,
        }) async {
          asked = true;
          return parent;
        }).repoChangesGrouped('ws', 'repo1', spaceId: 'ch', viewerId: 'ada');

        expect(asked, isFalse);
        expect(grouped.hasUpstream, isTrue);
        expect(grouped.ahead, 0);
        expect(grouped.behind, 0);
      },
    );

    test(
      'a push without tracking does not count published commits as ahead',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pushed');
        await git(['push', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// one\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'one'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('// two\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'two'], wt);
        await git(['push', 'origin', 'HEAD:refs/heads/space/abc'], wt);

        final grouped = await svcWith(
          wt,
          [],
        ).repoChangesGrouped('ws', 'repo1', spaceId: 'ch');

        expect(grouped.hasUpstream, isTrue);
        expect(grouped.ahead, 0);
        expect(grouped.behind, 0);
        expect(grouped.aheadOfBase, 2);
      },
    );

    test('syncBranch rebases commits that arrived upstream', () async {
      final wt = await gitWorktreeWithOrigin('wt-pull');
      await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
      final origin = p.join(tmp.path, 'wt-pull-origin.git');
      final other = p.join(tmp.path, 'wt-pull-other');
      // A bare `git init` still points HEAD at master. Point it at the branch
      // we pushed so the clone checks that out.
      await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
      await git(['clone', '-q', origin, other], tmp.path);
      await git(['config', 'user.email', 'test@example.com'], other);
      await git(['config', 'user.name', 'Test'], other);
      await git(['config', 'commit.gpgsign', 'false'], other);
      File(p.join(other, 'src/app.dart')).writeAsStringSync('// remote\n');
      await git(['add', '-A'], other);
      await git(['commit', '-q', '-m', 'remote'], other);
      await git(['push', 'origin', 'HEAD:refs/heads/main'], other);

      final res = await svcWith(
        wt,
        [],
      ).syncBranch(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');

      expect(res, isNotNull);
      expect(res!['pulled'], isTrue, reason: res['error'] as String?);
      expect(res['pushed'], isFalse);
      final head = await Process.run('git', [
        'rev-parse',
        'HEAD',
      ], workingDirectory: wt);
      final remote = await Process.run('git', [
        'rev-parse',
        'origin/main',
      ], workingDirectory: wt);
      expect((head.stdout as String).trim(), (remote.stdout as String).trim());
    });

    group('background fetch', () {
      RepoIdeDataService autoFetching(
        String wt, {
        Map<String, String> tokens = const {},
        List<String?>? asked,
      }) => RepoIdeDataService(
        repoRepository: _FakeRepoRepo({'repo1': repo('repo1', wt)}),
        workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
        isolatedRepoRepository: _FakeIsolatedRepoRepo()
          ..bySpace['ws:ch'] = [_worktree('repo1', wt)],
        fileSearch: DartFileSearch(),
        autoFetchInterval: const Duration(minutes: 3),
        githubToken:
            ({
              required workspaceId,
              required owner,
              required repo,
              actingUserId,
              write = false,
            }) async {
              asked?.add(actingUserId);
              return tokens[actingUserId];
            },
      );

      /// Pushes one commit to [name]'s origin `main` from a second clone.
      Future<void> pushFromElsewhere(String name, String content) async {
        final origin = p.join(tmp.path, '$name-origin.git');
        final other = p.join(tmp.path, '$name-other');
        if (!Directory(other).existsSync()) {
          await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
          await git(['clone', '-q', origin, other], tmp.path);
          await git(['config', 'user.email', 'test@example.com'], other);
          await git(['config', 'user.name', 'Test'], other);
          await git(['config', 'commit.gpgsign', 'false'], other);
        }
        File(p.join(other, 'src/app.dart')).writeAsStringSync(content);
        await git(['add', '-A'], other);
        await git(['commit', '-q', '-m', content.trim()], other);
        await git(['push', 'origin', 'HEAD:refs/heads/main'], other);
      }

      test('commits pushed elsewhere reach behind on a later poll', () async {
        final wt = await gitWorktreeWithOrigin('wt-autofetch');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        await pushFromElsewhere('wt-autofetch', '// remote\n');
        final svc = autoFetching(wt);

        // The poll itself never waits on the network.
        final first = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        expect(first.behind, 0);
        await svc.autoFetchesSettled();

        final second = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        expect(second.hasUpstream, isTrue);
        expect(second.ahead, 0);
        expect(second.behind, 1);
      });

      test('a space branch tracking main fetches main', () async {
        final wt = await gitWorktreeWithOrigin('wt-autofetch-track');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        await git(['checkout', '-q', '-b', 'space/abc', '--track', 'main'], wt);
        await git(['config', 'branch.space/abc.remote', 'origin'], wt);
        await git(['config', 'branch.space/abc.merge', 'refs/heads/main'], wt);
        await pushFromElsewhere('wt-autofetch-track', '// remote\n');
        final svc = autoFetching(wt);

        await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        await svc.autoFetchesSettled();

        final grouped = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        expect(grouped.behind, 1);
      });

      test('fetches at most once per interval', () async {
        final wt = await gitWorktreeWithOrigin('wt-autofetch-throttle');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        await pushFromElsewhere('wt-autofetch-throttle', '// one\n');
        final svc = autoFetching(wt);
        await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        await svc.autoFetchesSettled();

        await pushFromElsewhere('wt-autofetch-throttle', '// two\n');
        await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        await svc.autoFetchesSettled();

        final grouped = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        expect(grouped.behind, 1);
      });

      test('a poll nobody is named on fetches nothing', () async {
        final wt = await gitWorktreeWithOrigin('wt-autofetch-anon');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        await pushFromElsewhere('wt-autofetch-anon', '// remote\n');
        final svc = autoFetching(wt);
        await svc.repoChangesGrouped('ws', 'repo1', spaceId: 'ch');
        await svc.autoFetchesSettled();
        final grouped = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        expect(grouped.behind, 0);
      });

      test('a GitHub remote is fetched on the viewer\'s own sign-in, and not '
          'at all without one', () async {
        final wt = await gitWorktreeWithOrigin('wt-autofetch-gh');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        await pushFromElsewhere('wt-autofetch-gh', '// remote\n');
        // The remote is GitHub by its URL; git reaches the local origin.
        const url = 'https://github.com/owner/repo1.git';
        final origin = p.join(tmp.path, 'wt-autofetch-gh-origin.git');
        await git(['remote', 'set-url', 'origin', url], wt);
        await git(['config', 'url.$origin.insteadOf', url], wt);

        final asked = <String?>[];
        final unsigned = autoFetching(wt, asked: asked);
        await unsigned.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-mo',
        );
        await unsigned.autoFetchesSettled();
        expect(asked, ['u-mo']);
        expect(
          (await unsigned.repoChangesGrouped(
            'ws',
            'repo1',
            spaceId: 'ch',
            viewerId: 'u-mo',
          )).behind,
          0,
        );

        final signedIn = autoFetching(
          wt,
          tokens: {'u-ada': 'tok-ada'},
          asked: asked..clear(),
        );
        await signedIn.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
          viewerId: 'u-ada',
        );
        await signedIn.autoFetchesSettled();
        expect(asked, ['u-ada']);
        expect(
          (await signedIn.repoChangesGrouped(
            'ws',
            'repo1',
            spaceId: 'ch',
            viewerId: 'u-ada',
          )).behind,
          1,
        );
      });
    });

    test(
      'syncBranch reports a conflict and does not start the rebase',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-conflict');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        final origin = p.join(tmp.path, 'wt-conflict-origin.git');
        final other = p.join(tmp.path, 'wt-conflict-other');
        await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
        await git(['clone', '-q', origin, other], tmp.path);
        await git(['config', 'user.email', 'test@example.com'], other);
        await git(['config', 'user.name', 'Test'], other);
        await git(['config', 'commit.gpgsign', 'false'], other);
        File(p.join(other, 'src/app.dart')).writeAsStringSync('remote\n');
        await git(['add', '-A'], other);
        await git(['commit', '-q', '-m', 'remote'], other);
        await git(['push', 'origin', 'HEAD:refs/heads/main'], other);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('local\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'local'], wt);
        final before = await headSha(wt);

        final res = await svcWith(
          wt,
          [],
        ).syncBranch(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');

        expect(res, isNotNull);
        expect(res!['conflict'], isTrue, reason: '${res['error']}');
        expect(res['pulled'], isFalse);
        final head = await Process.run('git', [
          'rev-parse',
          'HEAD',
        ], workingDirectory: wt);
        expect((head.stdout as String).trim(), before);
        final status = await Process.run('git', [
          'status',
          '--porcelain',
        ], workingDirectory: wt);
        expect((status.stdout as String).trim(), isEmpty);
      },
    );

    test(
      'syncBranch reports a conflict when incoming commits touch dirty files',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-dirty-conflict');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        final origin = p.join(tmp.path, 'wt-dirty-conflict-origin.git');
        final other = p.join(tmp.path, 'wt-dirty-conflict-other');
        await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
        await git(['clone', '-q', origin, other], tmp.path);
        await git(['config', 'user.email', 'test@example.com'], other);
        await git(['config', 'user.name', 'Test'], other);
        await git(['config', 'commit.gpgsign', 'false'], other);
        File(p.join(other, 'src/app.dart')).writeAsStringSync('remote\n');
        await git(['add', '-A'], other);
        await git(['commit', '-q', '-m', 'remote'], other);
        await git(['push', 'origin', 'HEAD:refs/heads/main'], other);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('dirty\n');

        final res = await svcWith(
          wt,
          [],
        ).syncBranch(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');

        expect(res!['conflict'], isTrue);
        expect(File(p.join(wt, 'src/app.dart')).readAsStringSync(), 'dirty\n');
      },
    );

    test(
      'syncBranch refuses a dirty tree that does not overlap incoming commits',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-dirty-aside');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        final origin = p.join(tmp.path, 'wt-dirty-aside-origin.git');
        final other = p.join(tmp.path, 'wt-dirty-aside-other');
        await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
        await git(['clone', '-q', origin, other], tmp.path);
        await git(['config', 'user.email', 'test@example.com'], other);
        await git(['config', 'user.name', 'Test'], other);
        await git(['config', 'commit.gpgsign', 'false'], other);
        File(p.join(other, 'src/app.dart')).writeAsStringSync('remote\n');
        await git(['add', '-A'], other);
        await git(['commit', '-q', '-m', 'remote'], other);
        await git(['push', 'origin', 'HEAD:refs/heads/main'], other);
        File(p.join(wt, 'notes.txt')).writeAsStringSync('aside\n');

        final res = await svcWith(
          wt,
          [],
        ).syncBranch(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');

        expect(res!['dirty'], isTrue);
        expect(res['conflict'], isNot(true));
        expect(File(p.join(wt, 'notes.txt')).readAsStringSync(), 'aside\n');
      },
    );

    test(
      'syncBranch publishes past a pre-push hook in the worktree: server git '
      'runs no repository hook',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pre-push');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        final origin = p.join(tmp.path, 'wt-pre-push-origin.git');
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('local\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'local'], wt);
        final local = await headSha(wt);
        await _installHook(
          p.join(wt, '.git', 'hooks', 'pre-push'),
          '#!/bin/sh\necho "branch is protected"\nexit 1\n',
        );

        final res = await svcWith(
          wt,
          [],
        ).syncBranch(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');

        expect(res!['pushed'], isTrue, reason: '$res');
        final remote = await Process.run('git', [
          'rev-parse',
          'refs/heads/main',
        ], workingDirectory: origin);
        expect((remote.stdout as String).trim(), local);
      },
    );

    test(
      'syncBranch keeps a finished pull when the remote rejects the push',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-pre-receive');
        await git(['push', '-u', 'origin', 'HEAD:refs/heads/main'], wt);
        final origin = p.join(tmp.path, 'wt-pre-receive-origin.git');
        final other = p.join(tmp.path, 'wt-pre-receive-other');
        await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
        await git(['clone', '-q', origin, other], tmp.path);
        await git(['config', 'user.email', 'test@example.com'], other);
        await git(['config', 'user.name', 'Test'], other);
        await git(['config', 'commit.gpgsign', 'false'], other);
        File(p.join(other, 'src/app.dart')).writeAsStringSync('remote\n');
        await git(['add', '-A'], other);
        await git(['commit', '-q', '-m', 'remote'], other);
        await git(['push', 'origin', 'HEAD:refs/heads/main'], other);
        final remoteHead = await headSha(other);
        File(p.join(wt, 'notes.txt')).writeAsStringSync('local\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'local'], wt);
        await _installHook(
          p.join(origin, 'hooks', 'pre-receive'),
          '#!/bin/sh\necho "GH006: Protected branch update failed" >&2\nexit 1\n',
        );

        final res = await svcWith(
          wt,
          [],
        ).syncBranch(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');

        expect(res!['pulled'], isTrue);
        expect(res['pushed'], isFalse);
        expect(res['pushRefused'], isTrue);
        expect('${res['error']}', contains('Protected branch update failed'));
        final remote = await Process.run('git', [
          'rev-parse',
          'refs/heads/main',
        ], workingDirectory: origin);
        expect((remote.stdout as String).trim(), remoteHead);
        final status = await Process.run('git', [
          'status',
          '--porcelain',
        ], workingDirectory: wt);
        expect((status.stdout as String).trim(), isEmpty);
      },
    );

    RepoIdeDataService svcFor(String wt, _FakeIsolatedRepoRepo isolated) =>
        RepoIdeDataService(
          repoRepository: _FakeRepoRepo(),
          workspaceRepository: _FakeWorkspaceRepo()..linked['ws'] = {'repo1'},
          isolatedRepoRepository: isolated,
          fileSearch: DartFileSearch(),
        );

    _FakeIsolatedRepoRepo isolatedFor(String wt) =>
        _FakeIsolatedRepoRepo()..bySpace['ws:ch'] = [_worktree('repo1', wt)];

    test('listBranches returns local branches and the current one', () async {
      final wt = await gitWorktreeWithOrigin('wt-list');
      await git(['checkout', '-q', '-b', 'feature'], wt);
      final listed = await svcFor(
        wt,
        isolatedFor(wt),
      ).listBranches(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1');
      final refs = (listed!['refs'] as List).cast<Map<String, Object?>>();
      final names = [for (final r in refs) r['name']];
      expect(names, containsAll(['main', 'feature']));
      expect(listed['current'], 'feature');
      expect(
        refs.singleWhere((r) => r['name'] == 'feature')['current'],
        isTrue,
      );
    });

    test('checkout records the branch the next push would publish', () async {
      final wt = await gitWorktreeWithOrigin('wt-co');
      await git(['checkout', '-q', '-b', 'feature'], wt);
      await git(['checkout', '-q', 'main'], wt);
      final isolated = isolatedFor(wt);
      final res = await svcFor(wt, isolated).checkoutBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        branch: 'feature',
      );
      expect(res!['ok'], isTrue, reason: '${res['error']}');
      expect(res['branch'], 'feature');
      expect(isolated.bySpace['ws:ch']!.single.branch, 'feature');
    });

    test(
      'the changes read records a branch switched outside the server',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-agent-switch');
        final isolated = isolatedFor(wt);
        final svc = svcFor(wt, isolated);
        // An agent or a terminal, not the checkout op.
        await git(['checkout', '-q', '-b', 'fix/agent'], wt);

        final grouped = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
        );

        expect(grouped.branch, 'fix/agent');
        expect(isolated.bySpace['ws:ch']!.single.branch, 'fix/agent');

        await git(['checkout', '-q', '--detach'], wt);
        final detached = await svc.repoChangesGrouped(
          'ws',
          'repo1',
          spaceId: 'ch',
        );
        expect(detached.branch, '');
        expect(isolated.bySpace['ws:ch']!.single.branch, '');
      },
    );

    test(
      'checkout refuses a dirty tree that the other branch would overwrite',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-dirty');
        await git(['checkout', '-q', '-b', 'other'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('other\n');
        await git(['add', '-A'], wt);
        await git(['commit', '-q', '-m', 'other'], wt);
        await git(['checkout', '-q', 'main'], wt);
        File(p.join(wt, 'src/app.dart')).writeAsStringSync('dirty\n');
        final res = await svcFor(wt, isolatedFor(wt)).checkoutBranch(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          branch: 'other',
        );
        expect(res!['ok'], isFalse);
        expect(res['dirty'], isTrue);
        final head = await Process.run('git', [
          'rev-parse',
          '--abbrev-ref',
          'HEAD',
        ], workingDirectory: wt);
        expect((head.stdout as String).trim(), 'main');
      },
    );

    test('creating a branch at HEAD keeps uncommitted work', () async {
      final wt = await gitWorktreeWithOrigin('wt-wip');
      File(p.join(wt, 'src/app.dart')).writeAsStringSync('wip\n');
      final isolated = isolatedFor(wt);
      final res = await svcFor(wt, isolated).checkoutBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        branch: 'wip',
        create: true,
      );
      expect(res!['ok'], isTrue, reason: '${res['error']}');
      expect(res['branch'], 'wip');
      expect(isolated.bySpace['ws:ch']!.single.branch, 'wip');
      expect(File(p.join(wt, 'src/app.dart')).readAsStringSync(), 'wip\n');
    });

    test(
      'checkout of a remote-only branch creates a tracking branch',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-remote');
        await git(['checkout', '-q', '-b', 'feature'], wt);
        await git(['push', 'origin', 'feature'], wt);
        await git(['checkout', '-q', 'main'], wt);
        await git(['branch', '-D', 'feature'], wt);
        final res = await svcFor(wt, isolatedFor(wt)).checkoutBranch(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          branch: 'feature',
        );
        expect(res!['ok'], isTrue, reason: '${res['error']}');
        expect(res['branch'], 'feature');
      },
    );

    test('checkout rejects a branch name that is not a ref', () async {
      final wt = await gitWorktreeWithOrigin('wt-bad');
      final res = await svcFor(wt, isolatedFor(wt)).checkoutBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        branch: '../main',
      );
      expect(res!['ok'], isFalse);
      final head = await Process.run('git', [
        'rev-parse',
        '--abbrev-ref',
        'HEAD',
      ], workingDirectory: wt);
      expect((head.stdout as String).trim(), 'main');
    });

    test(
      'detach stores an empty branch so a later push cannot invent HEAD',
      () async {
        final wt = await gitWorktreeWithOrigin('wt-detach');
        final isolated = isolatedFor(wt);
        final res = await svcFor(wt, isolated).checkoutBranch(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          detach: true,
          startPoint: 'main',
        );
        expect(res!['ok'], isTrue, reason: '${res['error']}');
        expect(res['detached'], isTrue);
        expect(res['branch'], '');
        expect(isolated.bySpace['ws:ch']!.single.branch, '');
      },
    );
  });
}

Future<void> _gitInit(String root) async {
  Future<void> git(List<String> args) async {
    final r = await Process.run('git', args, workingDirectory: root);
    if (r.exitCode != 0) {
      throw StateError('git ${args.join(' ')} failed: ${r.stderr}');
    }
  }

  await git(['init', '-q']);
  // Byte-faithful restores: the Windows runner's global
  // core.autocrlf=true rewrites LF as CRLF on checkout-index, so the
  // round-trip assertions would compare platform-mangled content.
  await git(['config', 'core.autocrlf', 'false']);
  await git(['config', 'user.email', 'test@example.com']);
  await git(['config', 'user.name', 'Test']);
  // Never inherit the developer's global signing config: with gpg signing on
  // (e.g. 1Password op-ssh-sign), fixture commits hang on the signing prompt.
  await git(['config', 'commit.gpgsign', 'false']);
  await git(['add', '-A']);
  await git(['commit', '-q', '-m', 'init']);
}

PrFile _prFile(String name) => PrFile(
  filename: name,
  status: PrFileStatus.modified,
  additions: 1,
  deletions: 0,
  patch: '',
);

IsolatedRepo _worktree(String repoId, String path) => IsolatedRepo(
  id: 'wt-$repoId',
  workspaceId: 'ws',
  spaceId: 'ch',
  repoId: repoId,
  backend: RepoIsolationBackend.gitWorktree,
  path: path,
  branch: 'main',
  sourcePath: '/src/$repoId',
  createdAt: DateTime(2025),
);

/// Signs with the keys it was given, as the server's key store does.
class _SigningKeys implements CommitSigningPort {
  _SigningKeys(this.keys);

  final Map<String, SshSigningKey> keys;

  @override
  Future<String?> publicKeyOf(String userId) async => keys[userId]?.publicKey;

  @override
  Future<String> sign(String userId, String publicKey, List<int> commit) async {
    final key = keys[userId];
    if (key == null || key.publicKey != publicKey) {
      throw const CommitSigningUnavailable('you have no signing key.');
    }
    return key.sign(commit);
  }
}

class _FakeRepoRepo implements RepoRepository {
  _FakeRepoRepo([this._byId = const {}]);
  final Map<String, Repo> _byId;

  @override
  Future<Repo?> getById(String workspaceId, String id) =>
      Future.value(_byId[id]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeWorkspaceRepo implements WorkspaceRepository {
  final Map<String, List<Repo>> reposByWorkspace = {};
  final Map<String, Set<String>> linked = {};

  @override
  Stream<List<Repo>> watchReposForWorkspace(String workspaceId) =>
      Stream.value(reposByWorkspace[workspaceId] ?? const []);

  @override
  Future<bool> isRepoLinkedToWorkspace(String workspaceId, String repoId) =>
      Future.value(linked[workspaceId]?.contains(repoId) ?? false);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeIsolatedRepoRepo implements IsolatedRepoRepository {
  final Map<String, List<IsolatedRepo>> bySpace = {};

  @override
  Future<List<IsolatedRepo>> forSpace(String workspaceId, String spaceId) =>
      Future.value(bySpace['$workspaceId:$spaceId'] ?? const []);

  @override
  Future<void> upsert(IsolatedRepo repo) async {
    final key = '${repo.workspaceId}:${repo.spaceId}';
    final list = bySpace.putIfAbsent(key, () => []);
    final i = list.indexWhere((r) => r.repoId == repo.repoId);
    if (i >= 0) {
      list[i] = repo;
    } else {
      list.add(repo);
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSessionDiff implements SessionDiffPort {
  _FakeSessionDiff(this._byPath);
  final Map<String, List<PrFile>> _byPath;
  final List<(String, String)> calls = [];

  @override
  Future<List<PrFile>> changedFiles(
    String worktreePath,
    String baseRef, {
    String? headRef,
  }) async {
    calls.add((worktreePath, baseRef));
    return _byPath[worktreePath] ?? const [];
  }

  @override
  Future<({List<PrFile> staged, List<PrFile> unstaged})> groupedChanges(
    String worktreePath,
  ) async {
    calls.add((worktreePath, 'grouped'));
    return (
      staged: const <PrFile>[],
      unstaged: _byPath[worktreePath] ?? const [],
    );
  }
}

/// A diff port whose captures stay pending until [release], counting how many
/// were started.
class _GatedDiff implements SessionDiffPort {
  int calls = 0;
  final List<Completer<List<PrFile>>> _pending = [];

  void release() {
    for (final c in _pending) {
      c.complete(const []);
    }
    _pending.clear();
  }

  @override
  Future<List<PrFile>> changedFiles(
    String worktreePath,
    String baseRef, {
    String? headRef,
  }) {
    calls++;
    final c = Completer<List<PrFile>>();
    _pending.add(c);
    return c.future;
  }

  @override
  Future<({List<PrFile> staged, List<PrFile> unstaged})> groupedChanges(
    String worktreePath,
  ) async => (staged: const <PrFile>[], unstaged: const <PrFile>[]);
}
