import 'dart:io';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/ports/repo_isolation_port.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_domain/core/domain/value_objects/space_workspace_request.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_infra/src/repos/repo_workspace_provisioner.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  late Directory root;
  late _FakeFilesystem fs;
  late _RecordingIsolation isolation;
  late _FakeRegistry registry;
  late _FakeWorkspaces workspaces;
  late RepoWorkspaceProvisioner provisioner;

  setUp(() {
    root = Directory.systemTemp.createTempSync('cc_provisioner_test');
    fs = _FakeFilesystem(root.path);
    isolation = _RecordingIsolation();
    registry = _FakeRegistry();
    workspaces = _FakeWorkspaces([
      Repo(
        id: 'repo-1',
        name: 'shop-ui',
        path: '/src/shop-ui',
        remoteOwner: 'acme',
        remoteName: 'shop-ui',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
    ]);
    provisioner = RepoWorkspaceProvisioner(
      filesystem: fs,
      isolation: isolation,
      registry: registry,
      workspaces: workspaces,
      githubToken: (_, _) async => null,
      branchTemplate: (_) async => '{type}/{key}',
    );
  });

  tearDown(() {
    if (root.existsSync()) {
      root.deleteSync(recursive: true);
    }
  });

  String orphanPath() =>
      p.join(root.path, 'spaces', 'sp-1', 'repos', 'shop-ui');

  test('an orphaned worktree directory is reaped before provisioning, so the '
      'first attempt succeeds', () async {
    // A copy on disk whose registry row is gone — a deleted space, a reaped
    // conversation, or a provision that was killed mid-run. Neither backend can
    // build over it: rift refuses with `already_exists` and `git worktree add`
    // with "already exists", so before the reap moved earlier this attempt was
    // guaranteed to fail and take the whole space to `failed` with it.
    Directory(orphanPath()).createSync(recursive: true);
    File(p.join(orphanPath(), 'leftover.txt')).writeAsStringSync('stale');

    await provisioner.ensureSpaceWorkspace(
      SpaceWorkspaceRequest(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        prHeadRef: 'refs/pull/42/head',
        prHeadRepoFullName: 'acme/shop-ui',
        prBranch: 'pr/42',
        repoAllowlist: const {'repo-1'},
      ),
    );

    expect(isolation.destroyed, [
      orphanPath(),
    ], reason: 'the orphan must be torn down, not provisioned over');
    expect(isolation.provisioned, hasLength(1));
    expect(isolation.order, [
      'destroy',
      'provision',
    ], reason: 'the reap has to happen BEFORE the backend is asked to create');
    expect(
      registry.upserts.single.path,
      orphanPath(),
      reason: 'a successful provision registers its worktree',
    );
  });

  test('a clean destination is provisioned without a teardown', () async {
    await provisioner.ensureSpaceWorkspace(
      SpaceWorkspaceRequest(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        prHeadRef: 'refs/pull/42/head',
        prHeadRepoFullName: 'acme/shop-ui',
        prBranch: 'pr/42',
        repoAllowlist: const {'repo-1'},
      ),
    );

    expect(isolation.destroyed, isEmpty);
    expect(isolation.provisioned, hasLength(1));
  });

  test('an existing registered worktree is reused, never reaped', () async {
    Directory(orphanPath()).createSync(recursive: true);
    registry.existing = IsolatedRepo(
      id: 'iso-1',
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      repoId: 'repo-1',
      path: orphanPath(),
      branch: 'pr/42',
      backend: RepoIsolationBackend.rift,
      sourcePath: '/src/shop-ui',
      createdAt: DateTime(2026),
    );

    await provisioner.ensureSpaceWorkspace(
      SpaceWorkspaceRequest(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        prHeadRef: 'refs/pull/42/head',
        prHeadRepoFullName: 'acme/shop-ui',
        prBranch: 'pr/42',
        repoAllowlist: const {'repo-1'},
      ),
    );

    expect(isolation.destroyed, isEmpty);
    expect(isolation.provisioned, isEmpty);
  });

  test(
    'a second repo in a PR space gets its own worktree, off the PR head',
    () async {
      // What an environment role adds: the space reviews shop-ui, and the
      // environment also needs api-server.
      workspaces.repos.add(
        Repo(
          id: 'repo-2',
          name: 'api-server',
          path: '/src/api-server',
          remoteOwner: 'acme',
          remoteName: 'api-server',
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      );

      await provisioner.ensureSpaceWorkspace(
        SpaceWorkspaceRequest(
          workspaceId: 'ws-1',
          spaceId: 'sp-1',
          prHeadRef: 'refs/pull/42/head',
          prHeadRepoFullName: 'acme/shop-ui',
          prBranch: 'pr/42',
          repoAllowlist: const {'repo-1', 'repo-2'},
        ),
      );

      final second = p.join(root.path, 'spaces', 'sp-1', 'repos', 'api-server');
      expect(isolation.provisioned, [orphanPath(), second]);
      expect(isolation.headRefs, ['refs/pull/42/head', null]);
      expect(isolation.branches.first, 'pr/42');
      expect(isolation.branches.last, isNot('pr/42'));
      expect(registry.upserts.map((row) => row.repoId), ['repo-1', 'repo-2']);
    },
  );

  test("a closed conversation's overlays go, every role's; another's, the "
      'shared worktrees and what a link points at stay', () async {
    final agents = p.join(root.path, 'spaces', 'sp-1', 'agents');
    final outside = Directory(p.join(root.path, 'outside'))..createSync();
    File(p.join(outside.path, 'keep.txt')).writeAsStringSync('keep');
    for (final name in const ['conv-1', 'conv-1_checker', 'conv-2']) {
      Directory(p.join(agents, name)).createSync(recursive: true);
      Link(p.join(agents, name, 'repos')).createSync(outside.path);
    }
    final repos = Directory(p.join(root.path, 'spaces', 'sp-1', 'repos', 'a'))
      ..createSync(recursive: true);

    await provisioner.removeConversationOverlays(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      conversationId: 'conv-1',
    );

    expect(Directory(p.join(agents, 'conv-1')).existsSync(), isFalse);
    expect(Directory(p.join(agents, 'conv-1_checker')).existsSync(), isFalse);
    expect(Directory(p.join(agents, 'conv-2')).existsSync(), isTrue);
    expect(repos.existsSync(), isTrue);
    expect(File(p.join(outside.path, 'keep.txt')).existsSync(), isTrue);
  });
}

/// Records the calls and mimics the on-disk effect of each: `provision`
/// materializes the destination, `destroy` removes it.
class _RecordingIsolation implements RepoIsolationPort {
  final List<String> provisioned = [];
  final List<String?> headRefs = [];
  final List<String> branches = [];
  final List<String> destroyed = [];
  final List<String> order = [];

  @override
  bool get isCowAvailable => true;

  @override
  Future<RepoIsolationResult> provision({
    required String sourcePath,
    required String destParentDir,
    required String name,
    required String branch,
    String baseRef = '',
    String? fetchUrl,
    String? fetchToken,
    String? headRef,
    bool pristine = false,
    CancellationToken? cancel,
    void Function(String line)? onOutput,
  }) async {
    final path = p.join(destParentDir, name);
    provisioned.add(path);
    headRefs.add(headRef);
    branches.add(branch);
    order.add('provision');
    Directory(path).createSync(recursive: true);
    return RepoIsolationResult(path: path, backend: RepoIsolationBackend.rift);
  }

  @override
  Future<void> destroy({
    required String path,
    required String sourcePath,
    required RepoIsolationBackend backend,
    String? branch,
    List<String> branches = const [],
  }) async {
    destroyed.add(path);
    order.add('destroy');
    final dir = Directory(path);
    if (dir.existsSync()) {
      dir.deleteSync(recursive: true);
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeFilesystem implements WorkspaceFilesystemPort {
  _FakeFilesystem(this.root);

  final String root;

  @override
  Future<String> spaceDir(String workspaceId, String spaceId) async =>
      p.join(root, 'spaces', spaceId);

  @override
  Future<String> ensureSpaceDir(String workspaceId, String spaceId) async {
    final dir = Directory(p.join(root, 'spaces', spaceId));
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return dir.path;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeRegistry implements IsolatedRepoRepository {
  IsolatedRepo? existing;
  final List<IsolatedRepo> upserts = [];

  @override
  Future<IsolatedRepo?> forUnitRepo(
    String workspaceId,
    String spaceId,
    String repoId,
  ) async => existing;

  @override
  Future<void> upsert(IsolatedRepo repo) async => upserts.add(repo);

  @override
  Future<void> deleteById(String workspaceId, String id) async =>
      existing = null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeWorkspaces implements WorkspaceRepository {
  _FakeWorkspaces(this.repos);

  final List<Repo> repos;

  @override
  Stream<List<Repo>> watchReposForWorkspace(String workspaceId) =>
      Stream.value(repos);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
