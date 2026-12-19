import 'dart:io';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_stack_entry.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_stack_port.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_natives/cc_natives.dart' show DartFileSearch;
import 'package:cc_server_core/src/catalog/worktree_git_ops.dart';
import 'package:cc_server_core/src/repo_ide_data_service.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// The Source Control menu's git actions, against real repositories: a
/// worktree on `main` with a bare `origin` beside it.
void main() {
  late Directory tmp;
  late String wt;
  late String origin;
  late _Isolated isolated;
  late RepoIdeDataService svc;
  final asked = <({String? user, bool write})>[];

  Future<String> git(List<String> args, [String? root]) async {
    final r = await Process.run('git', args, workingDirectory: root ?? wt);
    if (r.exitCode != 0) {
      throw StateError('git ${args.join(' ')} failed: ${r.stderr}');
    }
    return (r.stdout as String).trim();
  }

  void write(String rel, String text, [String? root]) =>
      File(p.join(root ?? wt, rel))
        ..createSync(recursive: true)
        ..writeAsStringSync(text);

  String read(String rel) => File(p.join(wt, rel)).readAsStringSync();

  Future<void> commit(
    String rel,
    String text,
    String message, [
    String? root,
  ]) async {
    write(rel, text, root);
    await git(['add', '-A'], root);
    await git(['commit', '-q', '-m', message], root);
  }

  Future<void> identify(String root) async {
    await git(['config', 'core.autocrlf', 'false'], root);
    await git(['config', 'user.email', 'test@example.com'], root);
    await git(['config', 'user.name', 'Test'], root);
    await git(['config', 'commit.gpgsign', 'false'], root);
    // A machine that signs its tags makes every tag an annotated one, which
    // `git tag <name>` cannot write without a message.
    await git(['config', 'tag.gpgsign', 'false'], root);
  }

  /// A second clone that pushes [text] to `origin/main`.
  Future<void> pushFromElsewhere(String rel, String text) async {
    final other = p.join(tmp.path, 'other');
    if (!Directory(other).existsSync()) {
      // Checked out as committed: under Git for Windows' `core.autocrlf=true`
      // the clone's files get CRLF, and the `add -A` below would sweep every
      // one of them into the "remote" commit.
      await git([
        'clone',
        '-q',
        '-c',
        'core.autocrlf=false',
        origin,
        other,
      ], tmp.path);
      await identify(other);
    } else {
      await git(['pull', '-q', 'origin', 'main'], other);
    }
    await commit(rel, text, 'remote $rel', other);
    await git(['push', '-q', 'origin', 'HEAD:refs/heads/main'], other);
  }

  setUp(() async {
    asked.clear();
    tmp = Directory.systemTemp.createTempSync('repo_ide_git_actions_');
    wt = (Directory(p.join(tmp.path, 'wt'))..createSync()).path;
    origin = (Directory(p.join(tmp.path, 'origin.git'))..createSync()).path;
    await git(['init', '-q', '--bare'], origin);
    await git(['symbolic-ref', 'HEAD', 'refs/heads/main'], origin);
    await git(['init', '-q']);
    await git(['checkout', '-q', '-b', 'main']);
    await identify(wt);
    await commit('a.txt', 'one\n', 'init');
    await git(['remote', 'add', 'origin', origin]);
    await git(['push', '-q', '-u', 'origin', 'HEAD:refs/heads/main']);
    isolated = _Isolated()
      ..bySpace['ws:ch'] = [
        IsolatedRepo(
          id: 'wt-repo1',
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          backend: RepoIsolationBackend.rift,
          path: wt,
          branch: 'main',
          sourcePath: '/src/repo1',
          createdAt: DateTime(2025),
        ),
      ];
    svc = RepoIdeDataService(
      repoRepository: _Repos({
        'repo1': Repo(
          id: 'repo1',
          name: 'repo1',
          path: wt,
          remoteOwner: 'owner',
          remoteName: 'repo1',
          createdAt: DateTime(2025),
          updatedAt: DateTime(2025),
        ),
      }),
      workspaceRepository: _Workspaces()..linked['ws'] = {'repo1'},
      isolatedRepoRepository: isolated,
      fileSearch: DartFileSearch(),
      githubToken:
          ({
            required workspaceId,
            required owner,
            required repo,
            actingUserId,
            write = false,
          }) async {
            asked.add((user: actingUserId, write: write));
            return null;
          },
    );
  });

  tearDown(() {
    if (tmp.existsSync()) {
      tmp.deleteSync(recursive: true);
    }
  });

  test(
    'another workspace, or a space without the worktree, gets nothing',
    () async {
      expect(
        await svc.stashList(
          workspaceId: 'other',
          spaceId: 'ch',
          repoId: 'repo1',
        ),
        isNull,
      );
      expect(
        await svc.undoLastCommit(
          workspaceId: 'ws',
          spaceId: 'elsewhere',
          repoId: 'repo1',
        ),
        isNull,
      );
      expect(
        await svc.deleteBranch(
          workspaceId: 'other',
          spaceId: 'ch',
          repoId: 'repo1',
          branch: 'main',
          force: true,
        ),
        isNull,
      );
      expect(await git(['rev-parse', '--abbrev-ref', 'HEAD']), 'main');
    },
  );

  group('pull', () {
    test(
      'merges what arrived, on the acting person, without pushing',
      () async {
        await pushFromElsewhere('b.txt', 'remote\n');
        await commit('c.txt', 'local\n', 'local');

        final res = await svc.pullBranch(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          rebase: false,
          actingUserId: 'user-9',
        );

        expect(res!['pulled'], isTrue, reason: '$res');
        expect(res['pushed'], isFalse);
        expect(asked, [(user: 'user-9', write: false)]);
        expect(read('b.txt'), 'remote\n');
        // A merge commit: two parents.
        expect(
          (await git(['rev-list', '--parents', '-1', 'HEAD'])).split(' '),
          hasLength(3),
        );
        // Nothing was pushed: origin still lacks the local commit.
        expect(
          await git(['rev-list', '--count', 'origin/main..HEAD']),
          isNot('0'),
        );
        expect(
          await git(['ls-tree', '-r', '--name-only', 'main'], origin),
          isNot(contains('c.txt')),
        );
      },
    );

    test('rebase keeps history linear', () async {
      await pushFromElsewhere('b.txt', 'remote\n');
      await commit('c.txt', 'local\n', 'local');

      final res = await svc.pullBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        rebase: true,
      );

      expect(res!['pulled'], isTrue, reason: '$res');
      expect(
        (await git(['rev-list', '--parents', '-1', 'HEAD'])).split(' '),
        hasLength(2),
      );
      expect(await git(['log', '-1', '--format=%s']), 'local');
    });

    test('a conflict leaves the tree as it was', () async {
      await pushFromElsewhere('a.txt', 'theirs\n');
      await commit('a.txt', 'mine\n', 'mine');
      final head = await git(['rev-parse', 'HEAD']);

      final res = await svc.pullBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        rebase: false,
      );

      expect(res!['conflict'], isTrue, reason: '$res');
      expect(res['pulled'], isFalse);
      expect(await git(['rev-parse', 'HEAD']), head);
      expect(await git(['status', '--porcelain']), isEmpty);
    });

    test('a detached HEAD has nothing to pull', () async {
      await git(['checkout', '-q', '--detach']);
      isolated.bySpace['ws:ch'] = [
        isolated.bySpace['ws:ch']!.single.copyWith(branch: ''),
      ];
      final res = await svc.pullBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        rebase: false,
      );
      expect(res!['pulled'], isFalse);
      expect(res['error'], isNotNull);
    });
  });

  test(
    'fetch moves remote-tracking refs only; prune drops gone ones',
    () async {
      await git(['push', '-q', 'origin', 'HEAD:refs/heads/gone']);
      await git(['fetch', '-q', 'origin']);
      await git(['update-ref', '-d', 'refs/heads/gone'], origin);
      await pushFromElsewhere('b.txt', 'remote\n');
      final head = await git(['rev-parse', 'HEAD']);

      final res = await svc.fetchRemote(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        prune: true,
        actingUserId: 'user-9',
      );

      expect(res, {'ok': true});
      expect(asked, [(user: 'user-9', write: false)]);
      expect(await git(['rev-parse', 'HEAD']), head);
      expect(await git(['rev-list', '--count', 'HEAD..origin/main']), '1');
      expect(await git(['branch', '-r']), isNot(contains('origin/gone')));
    },
  );

  group('undo last commit', () {
    test('keeps the changes staged and hands back the message', () async {
      await commit('b.txt', 'two\n', 'second\n\nbody');
      final res = await svc.undoLastCommit(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
      );
      expect(res!['ok'], isTrue, reason: '$res');
      expect(res['message'], 'second\n\nbody');
      expect(await git(['log', '-1', '--format=%s']), 'init');
      expect(await git(['diff', '--cached', '--name-only']), 'b.txt');
    });

    test('the first commit has nothing below it', () async {
      final res = await svc.undoLastCommit(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
      );
      expect(res, {'ok': false, 'reason': WorktreeGitRefusal.nothingToUndo});
    });
  });

  group('merge and rebase', () {
    setUp(() async {
      await git(['checkout', '-q', '-b', 'feature']);
      await commit('f.txt', 'feature\n', 'feature');
      await git(['checkout', '-q', 'main']);
    });

    Future<Map<String, dynamic>?> integrate(
      String ref, {
      bool rebase = false,
    }) => svc.integrateRef(
      workspaceId: 'ws',
      spaceId: 'ch',
      repoId: 'repo1',
      ref: ref,
      rebase: rebase,
    );

    test('merge brings the branch in; again is up to date', () async {
      final res = await integrate('feature');
      expect(res, {'ok': true, 'upToDate': false});
      expect(read('f.txt'), 'feature\n');
      expect(await integrate('feature'), {'ok': true, 'upToDate': true});
    });

    test('rebase replays this branch on the other', () async {
      await commit('m.txt', 'main\n', 'on main');
      final res = await integrate('feature', rebase: true);
      expect(res, {'ok': true, 'upToDate': false});
      expect(await git(['log', '--format=%s']), 'on main\nfeature\ninit');
    });

    test('a conflict is aborted', () async {
      await git(['checkout', '-q', 'feature']);
      await commit('a.txt', 'feature\n', 'feature a');
      await git(['checkout', '-q', 'main']);
      await commit('a.txt', 'main\n', 'main a');
      final head = await git(['rev-parse', 'HEAD']);
      for (final rebase in [false, true]) {
        final res = await integrate('feature', rebase: rebase);
        expect(res, {'ok': false, 'reason': WorktreeGitRefusal.conflict});
        expect(await git(['rev-parse', 'HEAD']), head);
        expect(await git(['status', '--porcelain']), isEmpty);
      }
    });

    test('a dirty tree, an option and an unknown ref are refused', () async {
      expect(
        (await integrate('--abort'))!['reason'],
        WorktreeGitRefusal.invalidName,
      );
      expect(
        (await integrate('nope'))!['reason'],
        WorktreeGitRefusal.unknownRef,
      );
      write('a.txt', 'dirty\n');
      expect((await integrate('feature'))!['reason'], WorktreeGitRefusal.dirty);
      expect(read('a.txt'), 'dirty\n');
    });
  });

  group('branches', () {
    test('rename follows into the row and drops the upstream', () async {
      final res = await svc.renameBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        from: 'main',
        name: 'trunk',
      );
      expect(res, {'ok': true, 'branch': 'trunk'});
      expect(await git(['rev-parse', '--abbrev-ref', 'HEAD']), 'trunk');
      expect(isolated.bySpace['ws:ch']!.single.branch, 'trunk');
      final upstream = await Process.run('git', [
        'rev-parse',
        '--abbrev-ref',
        'trunk@{upstream}',
      ], workingDirectory: wt);
      expect(upstream.exitCode, isNot(0));
    });

    test('rename refuses a taken name, a bad one and a stale caller', () async {
      await git(['branch', 'taken']);
      Future<Object?> rename(String from, String name) async =>
          (await svc.renameBranch(
            workspaceId: 'ws',
            spaceId: 'ch',
            repoId: 'repo1',
            from: from,
            name: name,
          ))!['reason'];
      expect(await rename('main', 'taken'), WorktreeGitRefusal.exists);
      expect(await rename('main', '-D'), WorktreeGitRefusal.invalidName);
      expect(await rename('main', 'a..b'), WorktreeGitRefusal.invalidName);
      expect(await rename('other', 'fine'), WorktreeGitRefusal.unknownRef);
      expect(await git(['rev-parse', '--abbrev-ref', 'HEAD']), 'main');
    });

    test('a row that cannot be written undoes the rename', () async {
      isolated.failUpsert = true;
      final res = await svc.renameBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        from: 'main',
        name: 'trunk',
      );
      expect(res!['ok'], isFalse);
      expect(await git(['rev-parse', '--abbrev-ref', 'HEAD']), 'main');
    });

    test('delete: not the current one, unmerged only when forced', () async {
      await git(['checkout', '-q', '-b', 'feature']);
      await commit('f.txt', 'feature\n', 'feature');
      await git(['checkout', '-q', 'main']);
      Future<Map<String, dynamic>?> delete(
        String branch, {
        bool force = false,
      }) => svc.deleteBranch(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        branch: branch,
        force: force,
      );
      expect(
        (await delete('main', force: true))!['reason'],
        WorktreeGitRefusal.currentBranch,
      );
      expect((await delete('nope'))!['reason'], WorktreeGitRefusal.unknownRef);
      expect(
        (await delete('feature'))!['reason'],
        WorktreeGitRefusal.notMerged,
      );
      expect(await git(['branch', '--list', 'feature']), isNotEmpty);
      expect(await delete('feature', force: true), {'ok': true});
      expect(await git(['branch', '--list', 'feature']), isEmpty);
    });

    test(
      'delete on the remote: a branch and a tag, never the default',
      () async {
        await git(['fetch', '-q', 'origin']);
        await git(['remote', 'set-head', 'origin', 'main']);
        await git([
          'push',
          '-q',
          'origin',
          'HEAD:refs/heads/old',
          'HEAD:refs/tags/v1',
        ]);
        Future<Map<String, dynamic>?> delete(String name, {bool tag = false}) =>
            svc.deleteRemoteRef(
              workspaceId: 'ws',
              spaceId: 'ch',
              repoId: 'repo1',
              name: name,
              tag: tag,
              actingUserId: 'user-9',
            );
        expect(
          (await delete('main'))!['reason'],
          WorktreeGitRefusal.defaultBranch,
        );
        expect(
          asked,
          isEmpty,
          reason: 'refused before any credential is asked for',
        );
        expect(await delete('old'), {'ok': true});
        expect(asked, [(user: 'user-9', write: true)]);
        expect(await delete('v1', tag: true), {'ok': true});
        expect((await delete('old'))!['reason'], WorktreeGitRefusal.unknownRef);
        expect(
          await git(['for-each-ref', '--format=%(refname)'], origin),
          'refs/heads/main',
        );
      },
    );
  });

  test('tags: lightweight, annotated by the person, deleted', () async {
    Future<Map<String, dynamic>?> create(String name, [String? message]) =>
        svc.createTag(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          name: name,
          message: message,
        );
    expect(await create('v1'), {'ok': true});
    expect(await create('v2', 'second release'), {'ok': true});
    expect(await git(['cat-file', '-t', 'v1']), 'commit');
    expect(await git(['cat-file', '-t', 'v2']), 'tag');
    expect(
      await git(['tag', '-l', '--format=%(contents:subject)', 'v2']),
      'second release',
    );
    expect((await create('v1'))!['reason'], WorktreeGitRefusal.exists);
    expect((await create('-d'))!['reason'], WorktreeGitRefusal.invalidName);

    expect(
      await svc.deleteTag(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        name: 'v1',
      ),
      {'ok': true},
    );
    expect(
      (await svc.deleteTag(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        name: 'v1',
      ))!['reason'],
      WorktreeGitRefusal.unknownRef,
    );
    expect(await git(['tag', '-l']), 'v2');
  });

  group('stashes', () {
    Future<Map<String, dynamic>?> save({
      bool untracked = false,
      bool staged = false,
      String? message,
    }) => svc.stashSave(
      workspaceId: 'ws',
      spaceId: 'ch',
      repoId: 'repo1',
      includeUntracked: untracked,
      stagedOnly: staged,
      message: message,
    );
    Future<List<Map<String, Object?>>> list() async =>
        ((await svc.stashList(
                  workspaceId: 'ws',
                  spaceId: 'ch',
                  repoId: 'repo1',
                ))!['stashes']
                as List)
            .cast();
    Future<Map<String, dynamic>?> apply(int index, {bool pop = false}) =>
        svc.stashApply(
          workspaceId: 'ws',
          spaceId: 'ch',
          repoId: 'repo1',
          index: index,
          pop: pop,
        );

    test('a clean tree has nothing to stash', () async {
      expect(await save(), {
        'ok': false,
        'reason': WorktreeGitRefusal.nothingToStash,
      });
      expect(await list(), isEmpty);
    });

    test('save, list, apply and pop', () async {
      write('a.txt', 'edited\n');
      write('new.txt', 'new\n');
      expect(await save(message: 'wip one'), {'ok': true});
      // Tracked changes only: the new file stays.
      expect(read('a.txt'), 'one\n');
      expect(File(p.join(wt, 'new.txt')).existsSync(), isTrue);
      expect(await save(untracked: true), {'ok': true});
      expect(File(p.join(wt, 'new.txt')).existsSync(), isFalse);

      final stashes = await list();
      expect([for (final s in stashes) s['index']], [0, 1]);
      expect(stashes[1]['message'], contains('wip one'));
      expect(stashes[0]['committedAt'], greaterThan(0));

      expect(await apply(1), {'ok': true});
      expect(read('a.txt'), 'edited\n');
      expect(await list(), hasLength(2), reason: 'apply keeps the stash');
      expect(await apply(0, pop: true), {'ok': true});
      expect(read('new.txt'), 'new\n');
      expect(await list(), hasLength(1));
      expect((await apply(7))!['reason'], WorktreeGitRefusal.unknownRef);
    });

    test('staged only leaves the rest in the tree', () async {
      write('a.txt', 'staged\n');
      await git(['add', 'a.txt']);
      write('b.txt', 'untracked\n');
      expect(await save(staged: true), {'ok': true});
      expect(read('a.txt'), 'one\n');
      expect(read('b.txt'), 'untracked\n');
    });

    test(
      'a stash over uncommitted edits of the same file applies nothing',
      () async {
        write('a.txt', 'stashed\n');
        await save();
        write('a.txt', 'newer\n');
        expect(
          (await apply(0, pop: true))!['reason'],
          WorktreeGitRefusal.dirty,
        );
        expect(read('a.txt'), 'newer\n');
        expect(await list(), hasLength(1));
      },
    );

    test(
      'a conflicting pop keeps the stash and reports the conflict',
      () async {
        write('a.txt', 'stashed\n');
        await save();
        await commit('a.txt', 'committed\n', 'moved on');
        expect(
          (await apply(0, pop: true))!['reason'],
          WorktreeGitRefusal.conflict,
        );
        expect(read('a.txt'), contains('<<<<<<<'));
        expect(await list(), hasLength(1));
      },
    );

    test('drop one, then all', () async {
      for (final text in ['x\n', 'y\n', 'z\n']) {
        write('a.txt', text);
        await save();
      }
      Future<Map<String, dynamic>?> drop(int? index) => svc.stashDrop(
        workspaceId: 'ws',
        spaceId: 'ch',
        repoId: 'repo1',
        index: index,
      );
      expect(await drop(1), {'ok': true});
      expect(await list(), hasLength(2));
      expect((await drop(5))!['reason'], WorktreeGitRefusal.unknownRef);
      expect(await drop(null), {'ok': true});
      expect(await list(), isEmpty);
    });

    test('a linked git worktree shares its stashes and is refused', () async {
      final linked = p.join(tmp.path, 'linked');
      await git(['worktree', 'add', '-q', '-b', 'side', linked]);
      isolated.bySpace['ws:ch'] = [
        isolated.bySpace['ws:ch']!.single.copyWith(
          path: linked,
          branch: 'side',
        ),
      ];
      write('a.txt', 'source checkout edit\n');
      await git(['stash']);
      expect(
        await svc.stashList(workspaceId: 'ws', spaceId: 'ch', repoId: 'repo1'),
        {'ok': false, 'reason': WorktreeGitRefusal.sharedStash},
      );
      expect(
        (await apply(0, pop: true))!['reason'],
        WorktreeGitRefusal.sharedStash,
      );
      expect(await git(['stash', 'list']), isNotEmpty);
    });
  });

  test('the changes as a patch: tracked edits against HEAD', () async {
    write('a.txt', 'edited\n');
    await git(['add', 'a.txt']);
    write('a.txt', 'edited again\n');
    write('new.txt', 'untracked\n');
    final res = await svc.changesPatch(
      workspaceId: 'ws',
      spaceId: 'ch',
      repoId: 'repo1',
    );
    expect(res!['ok'], isTrue);
    final patch = res['patch'] as String;
    expect(patch, contains('diff --git a/a.txt b/a.txt'));
    expect(patch, contains('+edited again'));
    expect(patch, isNot(contains('new.txt')));
  });

  /// The same actions through the RPC ops, with the argument maps the
  /// client sends (`worktree_git_ops_provider.dart`) and the keys it reads.
  group('through the ops', () {
    late Map<String, RepoOp> ops;
    late _Stack stack;
    const base = {'workspace_id': 'ws', 'space_id': 'ch', 'repo_id': 'repo1'};

    Future<Map<String, dynamic>> call(
      String op, [
      Map<String, dynamic> args = const {},
    ]) async {
      final found = ops[op]!;
      final sent = {...base, ...args};
      expect(sent.keys, containsAll(found.requiredArgs), reason: op);
      return found.handler(
        RepoOpContext(
          args: sent,
          workspaceId: 'ws',
          deviceId: 'device',
          userId: 'ada',
        ),
      );
    }

    setUp(() {
      stack = _Stack();
      ops = {
        for (final op in buildWorktreeGitOps(
          requireSpace: (_) async {},
          ide: svc,
          stack: stack,
        ))
          op.name: op,
      };
    });

    test('the client names every op the pack declares, and no other', () {
      expect(ops.keys.toSet(), {
        'worktree.fetch',
        'worktree.pull',
        'worktree.undoLastCommit',
        'worktree.mergeBranch',
        'worktree.rebaseBranch',
        'worktree.renameBranch',
        'worktree.deleteBranch',
        'worktree.deleteRemoteBranch',
        'worktree.deleteRemoteTag',
        'worktree.createTag',
        'worktree.deleteTag',
        'worktree.stashList',
        'worktree.stashSave',
        'worktree.stashApply',
        'worktree.stashDrop',
        'worktree.changesPatch',
      });
    });

    test('a demo server has no such ops', () {
      expect(
        buildWorktreeGitOps(requireSpace: (_) async {}, ide: null, stack: null),
        isEmpty,
      );
    });

    test('a space without the worktree answers no_worktree', () async {
      for (final op in ops.keys) {
        final res = await ops[op]!.handler(
          const RepoOpContext(
            args: {
              'workspace_id': 'ws',
              'repo_id': 'repo1',
              'space_id': 'elsewhere',
              'ref': 'main',
              'from': 'main',
              'name': 'x',
              'branch': 'x',
              'index': 0,
            },
            workspaceId: 'ws',
            deviceId: 'device',
            userId: 'ada',
          ),
        );
        expect(res, {'ok': false, 'reason': 'no_worktree'}, reason: op);
      }
    });

    test('fetch and pull', () async {
      expect(await call('worktree.fetch', {'prune': true}), {'ok': true});
      await pushFromElsewhere('b.txt', 'remote\n');
      final pulled = await call('worktree.pull', {'rebase': false});
      expect(pulled['ok'], isTrue);
      expect(pulled['pulled'], isTrue);
      expect(pulled['dirty'], isFalse);
      expect(read('b.txt'), 'remote\n');
      final again = await call('worktree.pull', {'rebase': true});
      expect(again['ok'], isTrue);
      expect(again['pulled'], isFalse);
      // The acting person's token each time: read for a fetch, and a pull
      // pushes nothing, so read there too.
      expect(asked.map((a) => a.user).toSet(), {'ada'});
      expect(asked.any((a) => a.write), isFalse);
    });

    test('a pull that would conflict changes nothing and says so', () async {
      await pushFromElsewhere('a.txt', 'theirs\n');
      await commit('a.txt', 'mine\n', 'mine');
      final res = await call('worktree.pull', {'rebase': false});
      expect(res['ok'], isFalse);
      expect(res['reason'], 'conflict');
      expect(res['conflict'], isTrue);
      expect(read('a.txt'), 'mine\n');
      expect(await git(['status', '--porcelain']), isEmpty);
    });

    test('a pull over uncommitted changes is refused as dirty', () async {
      await pushFromElsewhere('b.txt', 'remote\n');
      write('a.txt', 'edited\n');
      final res = await call('worktree.pull', {'rebase': true});
      expect(res['ok'], isFalse);
      expect(res['reason'], 'dirty');
      expect(read('a.txt'), 'edited\n');
    });

    test('undo hands the message back', () async {
      await commit('a.txt', 'two\n', 'Second thoughts');
      expect(await call('worktree.undoLastCommit'), {
        'ok': true,
        'message': 'Second thoughts',
      });
    });

    test('merge, rebase and branch housekeeping', () async {
      await git(['checkout', '-q', '-b', 'side']);
      await commit('side.txt', 's\n', 'side');
      await git(['checkout', '-q', 'main']);
      final merged = await call('worktree.mergeBranch', {'ref': 'side'});
      expect(merged, {'ok': true, 'upToDate': false});
      expect(await call('worktree.rebaseBranch', {'ref': 'side'}), {
        'ok': true,
        'upToDate': true,
      });
      expect(
        await call('worktree.deleteBranch', {'branch': 'side', 'force': false}),
        {'ok': true},
      );
      final renamed = await call('worktree.renameBranch', {
        'from': 'main',
        'name': 'trunk',
      });
      expect(renamed['ok'], isTrue);
      expect(await git(['branch', '--show-current']), 'trunk');
    });

    test('a stack layer is not renamed or deleted, here or remotely', () async {
      stack.layers = ['main', 'side'];
      await git(['branch', 'side']);
      await git(['push', '-q', 'origin', 'side']);
      const refused = {'ok': false, 'reason': 'stack_layer'};
      expect(
        await call('worktree.renameBranch', {'from': 'main', 'name': 'x'}),
        refused,
      );
      expect(
        await call('worktree.deleteBranch', {'branch': 'side', 'force': true}),
        refused,
      );
      expect(
        await call('worktree.deleteRemoteBranch', {'name': 'side'}),
        refused,
      );
      expect(
        await call('worktree.deleteRemoteBranch', {'name': 'origin/side'}),
        refused,
      );
      expect(await git(['ls-remote', '--heads', origin, 'side']), isNotEmpty);
      expect(await git(['branch', '--list', 'side']), isNotEmpty);
    });

    test('remote deletes act as the caller with a write token', () async {
      await git(['branch', 'gone']);
      await git(['push', '-q', 'origin', 'gone']);
      await git(['tag', 'v1']);
      await git(['push', '-q', 'origin', 'v1']);
      expect(await call('worktree.deleteRemoteBranch', {'name': 'gone'}), {
        'ok': true,
      });
      expect(await call('worktree.deleteRemoteTag', {'name': 'v1'}), {
        'ok': true,
      });
      expect(await git(['ls-remote', origin, 'gone', 'v1']), isEmpty);
      expect(asked, [(user: 'ada', write: true), (user: 'ada', write: true)]);
      // A clone knows the remote's default branch; this fixture is told.
      await git(['remote', 'set-head', 'origin', 'main']);
      final main = await call('worktree.deleteRemoteBranch', {'name': 'main'});
      expect(main, {'ok': false, 'reason': 'default_branch'});
    });

    test('tags', () async {
      expect(await call('worktree.createTag', {'name': 'v1'}), {'ok': true});
      expect(
        await call('worktree.createTag', {'name': 'v2', 'message': 'Two'}),
        {'ok': true},
      );
      expect(await git(['cat-file', '-t', 'v1']), 'commit');
      expect(await git(['cat-file', '-t', 'v2']), 'tag');
      expect(await call('worktree.createTag', {'name': 'v1'}), {
        'ok': false,
        'reason': 'exists',
      });
      expect(await call('worktree.deleteTag', {'name': 'v1'}), {'ok': true});
    });

    test('stashes, with the rows the picker reads', () async {
      write('a.txt', 'wip\n');
      write('new.txt', 'new\n');
      expect(
        await call('worktree.stashSave', {
          'include_untracked': true,
          'staged_only': false,
        }),
        {'ok': true},
      );
      expect(File(p.join(wt, 'new.txt')).existsSync(), isFalse);
      final list = await call('worktree.stashList');
      expect(list['ok'], isTrue);
      final rows = (list['stashes'] as List).cast<Map<String, Object?>>();
      expect(rows, hasLength(1));
      expect(rows.single.keys.toSet(), {'index', 'committedAt', 'message'});
      expect(rows.single['index'], 0);
      expect(rows.single['committedAt'], greaterThan(0));
      expect(rows.single['message'], contains('main'));

      expect(await call('worktree.stashApply', {'index': 0, 'pop': false}), {
        'ok': true,
      });
      expect(read('a.txt'), 'wip\n');
      expect(await call('worktree.stashDrop', {'index': 0}), {'ok': true});
      await git(['stash', '-q']);
      // No index: all of them.
      expect(await call('worktree.stashDrop'), {'ok': true});
      expect(await git(['stash', 'list']), isEmpty);
      expect(await call('worktree.stashApply', {'index': 0, 'pop': true}), {
        'ok': false,
        'reason': 'unknown_ref',
      });
    });

    test('the changes as a patch', () async {
      expect(await call('worktree.changesPatch'), {'ok': true, 'patch': ''});
      write('a.txt', 'two\n');
      final res = await call('worktree.changesPatch');
      expect(res['ok'], isTrue);
      expect(res['patch'], contains('+two'));
    });
  });
}

class _Repos implements RepoRepository {
  _Repos(this._byId);
  final Map<String, Repo> _byId;

  @override
  Future<Repo?> getById(String workspaceId, String id) =>
      Future.value(_byId[id]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Workspaces implements WorkspaceRepository {
  final Map<String, Set<String>> linked = {};

  @override
  Future<bool> isRepoLinkedToWorkspace(String workspaceId, String repoId) =>
      Future.value(linked[workspaceId]?.contains(repoId) ?? false);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Isolated implements IsolatedRepoRepository {
  final Map<String, List<IsolatedRepo>> bySpace = {};
  bool failUpsert = false;

  @override
  Future<List<IsolatedRepo>> forSpace(String workspaceId, String spaceId) =>
      Future.value(bySpace['$workspaceId:$spaceId'] ?? const []);

  @override
  Future<void> upsert(IsolatedRepo repo) async {
    if (failUpsert) {
      throw StateError('no row');
    }
    bySpace['${repo.workspaceId}:${repo.spaceId}'] = [repo];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Stack implements SpaceStackPort {
  List<String> layers = const [];

  @override
  Future<SpaceStackView> list({
    required String workspaceId,
    required String spaceId,
  }) async => SpaceStackView(
    ok: true,
    entries: [
      for (final (i, branch) in layers.indexed)
        SpaceStackEntry(
          id: 'layer-$i',
          workspaceId: workspaceId,
          spaceId: spaceId,
          repoId: 'repo1',
          position: i,
          branch: branch,
          baseBranch: i == 0 ? 'base' : layers[i - 1],
          createdAt: DateTime(2025),
        ),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
