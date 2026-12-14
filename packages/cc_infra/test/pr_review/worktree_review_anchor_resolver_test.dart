import 'dart:io';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_anchor_port.dart';
import 'package:cc_infra/src/pr_review/worktree_review_anchor_resolver.dart';
import 'package:test/test.dart';

void main() {
  late Directory root;
  late WorktreeReviewAnchorResolver resolver;

  setUp(() {
    root = Directory.systemTemp.createTempSync('cc_anchor_');
    File('${root.path}/lib/a.dart')
      ..createSync(recursive: true)
      ..writeAsStringSync('one\ntwo\nthree\nfour\nfive\n');
    File('${root.path}/a/real.dart')
      ..createSync(recursive: true)
      ..writeAsStringSync('x');
    resolver = WorktreeReviewAnchorResolver(
      isolatedRepos: _Repos({
        'space-1': [root.path],
      }),
    );
  });

  tearDown(() => root.deleteSync(recursive: true));

  Future<ReviewAnchorResolution> resolve(
    String path, {
    int? line,
    int? end,
    String space = 'space-1',
    String workspace = 'ws-1',
  }) => resolver.resolve(
    workspaceId: workspace,
    spaceId: space,
    filePath: path,
    lineNumber: line,
    lineEnd: end,
  );

  test('a correct anchor comes back unchanged', () async {
    final r = await resolve('lib/a.dart', line: 2, end: 4);
    expect(r, isA<ReviewAnchorResolved>());
    r as ReviewAnchorResolved;
    expect(r.filePath, 'lib/a.dart');
    expect((r.lineNumber, r.lineEnd), (2, 4));
    expect(r.adjusted, isFalse);
  });

  test('a diff prefix and an absolute sandbox path are normalised', () async {
    for (final spelled in [
      'b/lib/a.dart',
      './lib/a.dart',
      'repos/shop-ui/lib/a.dart',
      '/work/repos/shop-ui/lib/a.dart',
      '${root.path}/lib/a.dart',
    ]) {
      final r = await resolve(spelled, line: 1);
      expect(r, isA<ReviewAnchorResolved>(), reason: spelled);
      r as ReviewAnchorResolved;
      expect(r.filePath, 'lib/a.dart', reason: spelled);
      expect(r.adjusted, isTrue, reason: spelled);
    }
  });

  test('a real directory named like a diff prefix wins', () async {
    final r = await resolve('a/real.dart') as ReviewAnchorResolved;
    expect(r.filePath, 'a/real.dart');
    expect(r.adjusted, isFalse);
  });

  test('`path:line` in the path gives the line', () async {
    final r = await resolve('lib/a.dart:3') as ReviewAnchorResolved;
    expect(r.filePath, 'lib/a.dart');
    expect(r.lineNumber, 3);
  });

  test('lines past the end are moved inside the file', () async {
    final r =
        await resolve('lib/a.dart', line: 40, end: 60) as ReviewAnchorResolved;
    expect((r.lineNumber, r.lineEnd), (5, null));
    expect(r.adjusted, isTrue);
  });

  test('a file that is not there is not found', () async {
    expect(await resolve('lib/missing.dart'), isA<ReviewAnchorFileNotFound>());
    expect(await resolve('lib'), isA<ReviewAnchorFileNotFound>());
  });

  test('a path out of the worktree is not found', () async {
    final outside = File('${root.parent.path}/cc_anchor_outside.txt')
      ..writeAsStringSync('secret');
    addTearDown(outside.deleteSync);
    expect(
      await resolve('../cc_anchor_outside.txt'),
      isA<ReviewAnchorFileNotFound>(),
    );
  });

  test('a symlink is not followed, as a file or as a directory', () async {
    final outside = Directory.systemTemp.createTempSync('cc_anchor_out_');
    addTearDown(() => outside.deleteSync(recursive: true));
    File('${outside.path}/secret.txt').writeAsStringSync('secret');
    Link('${root.path}/link.txt').createSync('${outside.path}/secret.txt');
    Link('${root.path}/linkdir').createSync(outside.path);
    expect(await resolve('link.txt'), isA<ReviewAnchorFileNotFound>());
    expect(
      await resolve('linkdir/secret.txt'),
      isA<ReviewAnchorFileNotFound>(),
    );
  }, skip: Platform.isWindows ? 'symlinks need privileges on Windows' : false);

  test('a space with no worktree is not checked', () async {
    expect(
      await resolve('lib/a.dart', space: 'space-2'),
      isA<ReviewAnchorUnchecked>(),
    );
  });

  test('another workspace\'s worktree is never consulted', () async {
    expect(
      await resolve('lib/a.dart', workspace: 'ws-other'),
      isA<ReviewAnchorUnchecked>(),
    );
  });
}

class _Repos implements IsolatedRepoRepository {
  _Repos(this.bySpace);
  final Map<String, List<String>> bySpace;

  @override
  Future<List<IsolatedRepo>> forSpace(
    String workspaceId,
    String spaceId,
  ) async => workspaceId != 'ws-1'
      ? const []
      : [
          for (final path in bySpace[spaceId] ?? const <String>[])
            IsolatedRepo(
              id: 'iso-$spaceId',
              workspaceId: workspaceId,
              spaceId: spaceId,
              repoId: 'r1',
              path: path,
              branch: 'feat',
              backend: RepoIsolationBackend.gitWorktree,
              sourcePath: path,
              createdAt: DateTime.utc(2026),
            ),
        ];

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}
