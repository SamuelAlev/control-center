import 'dart:io';

import 'package:cc_domain/core/domain/ports/git_command_port.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_infra/src/git/process_git_command_adapter.dart';
import 'package:cc_infra/src/repos/rift_repo_isolation_adapter.dart';
import 'package:cc_natives/cc_natives.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// A pristine provision leaves exactly the checked-out tree, and gets there
/// without `git clean` unlinking the copied dependency directories one file at
/// a time while the space waits.
void main() {
  late Directory root;
  late Map<String, String> env;

  setUp(() {
    root = Directory.systemTemp.createTempSync('cc_rift_scrub');
    final home = File(p.join(root.path, 'gitconfig'))
      ..writeAsStringSync('[user]\n\tname = T\n\temail = t@example.com\n');
    env = {'GIT_CONFIG_GLOBAL': home.path};
  });
  tearDown(() {
    if (root.existsSync()) {
      root.deleteSync(recursive: true);
    }
  });

  Future<void> git(String workdir, List<String> args) async {
    final result = await Process.run(
      'git',
      args,
      workingDirectory: workdir,
      environment: env,
    );
    expect(result.exitCode, 0, reason: '${result.stderr}');
  }

  void write(String path, String content) => File(path)
    ..createSync(recursive: true)
    ..writeAsStringSync(content);

  test(
    'removes copied untracked and ignored content, keeps the tree',
    () async {
      final source = Directory(p.join(root.path, 'shop-ui'))..createSync();
      await git(source.path, ['init', '-b', 'main']);
      write(p.join(source.path, '.gitignore'), 'node_modules/\n.env\n');
      write(p.join(source.path, 'src', 'app.ts'), 'export {};\n');
      await git(source.path, ['add', '.']);
      await git(source.path, ['commit', '-m', 'seed']);
      // What a working checkout accumulates and a CoW copy inherits.
      write(p.join(source.path, 'node_modules', 'dep', 'index.js'), '1\n');
      write(
        p.join(source.path, 'src', 'node_modules', 'dep', 'index.js'),
        '1\n',
      );
      write(p.join(source.path, 'coverage', 'report.html'), '<html>\n');
      write(p.join(source.path, '.env'), 'SECRET=1\n');
      write(p.join(source.path, 'src', 'notes.bak'), 'scratch\n');

      final recorder = _RecordingGit(const ProcessGitCommandAdapter());
      final result =
          await RiftRepoIsolationAdapter(
            rift: _CopyingRift(),
            git: recorder,
            missingRiftIsExpected: false,
          ).provision(
            sourcePath: source.path,
            destParentDir: p.join(root.path, 'dest'),
            name: 'shop-ui',
            branch: 'space/one',
            baseRef: 'main',
            pristine: true,
          );

      final copy = result.path;
      final left = Directory(copy)
          .listSync(recursive: true)
          .map((entity) => p.relative(entity.path, from: copy))
          .where((path) => !p.split(path).contains('.git'))
          .toSet();
      expect(left, {'.gitignore', 'src', p.join('src', 'app.ts')});

      // The directories were gone before `git clean` ran, so it had only loose
      // files to remove.
      expect(
        recorder.untrackedDirectoriesAtClean,
        isEmpty,
        reason: 'git clean was left to unlink whole directories',
      );

      // What was set aside is deleted, not kept.
      final gitDir = Directory(p.join(copy, '.git'));
      bool setAsideRemains() => gitDir.listSync().any(
        (entity) => p.basename(entity.path).startsWith('cc-scrub-'),
      );
      for (var i = 0; i < 200 && setAsideRemains(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(setAsideRemains(), isFalse);

      // The source checkout is untouched.
      expect(
        File(
          p.join(source.path, 'node_modules', 'dep', 'index.js'),
        ).existsSync(),
        isTrue,
      );
      expect(File(p.join(source.path, '.env')).existsSync(), isTrue);
    },
  );
}

/// A rift that copies the source directory, as the real one does.
class _CopyingRift implements RiftClient {
  @override
  bool get isAvailable => true;

  @override
  Future<void> init({required String at}) async {}

  @override
  Future<String> create({
    required String from,
    required String into,
    String? name,
    bool copyAll = true,
    bool hooks = false,
  }) async {
    final path = p.join(into, name ?? 'copy');
    for (final entity in Directory(from).listSync(recursive: true)) {
      final target = p.join(path, p.relative(entity.path, from: from));
      if (entity is Directory) {
        Directory(target).createSync(recursive: true);
      } else if (entity is File) {
        Directory(p.dirname(target)).createSync(recursive: true);
        entity.copySync(target);
      }
    }
    return path;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Real git, noting which untracked directories still stood when `git clean`
/// was asked to run.
class _RecordingGit implements GitCommandPort {
  _RecordingGit(this._inner);

  final GitCommandPort _inner;
  List<String>? untrackedDirectoriesAtClean;

  @override
  Future<GitResult> run(
    List<String> args, {
    required String workdir,
    Map<String, String>? env,
    void Function(String line)? onProgress,
    CancellationToken? cancel,
  }) async {
    if (args.contains('clean')) {
      final listed = await _inner.run(
        ['ls-files', '--others', '--directory', '-z'],
        workdir: workdir,
        env: env,
      );
      untrackedDirectoriesAtClean = [
        for (final entry in listed.stdout.split('\x00'))
          if (entry.endsWith('/')) entry,
      ];
    }
    return _inner.run(
      args,
      workdir: workdir,
      env: env,
      onProgress: onProgress,
      cancel: cancel,
    );
  }

  @override
  Stream<String> runStreaming(
    List<String> args, {
    required String workdir,
    Map<String, String>? env,
  }) => _inner.runStreaming(args, workdir: workdir, env: env);
}
