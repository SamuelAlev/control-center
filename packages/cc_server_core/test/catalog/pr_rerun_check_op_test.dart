import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/ports/forge_credential_port.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_connection.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/catalog/pr_review_ops.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:test/test.dart';

Repo _repo(String id, String owner, String name, ForgeHost forge) => Repo(
  id: id,
  name: name,
  path: '/tmp/$id',
  remoteOwner: owner,
  remoteName: name,
  forge: forge,
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
);

// ws1 links widgets (GitHub) and labyrinth (GitLab); ws2 links foreign.
final _widgets = _repo('r-widgets', 'acme', 'widgets', ForgeHost.github);
final _labyrinth = _repo('r-labyrinth', 'acme', 'labyrinth', ForgeHost.gitlab);
final _foreign = _repo('r-foreign', 'rival', 'foreign', ForgeHost.github);

/// `pr_review.rerunCheck` through the real dispatcher: the write grant on
/// the repository the coordinates name (the dispatcher's shared gate), a
/// repository linked to the bound workspace, the person's own sign-in, a
/// forge that can re-run jobs, and only then the repository's own check
/// that the job belongs to the pull request.
void main() {
  late _Members members;
  late List<String> reruns;
  late List<String> forgeReads;
  late RepoOpDispatcher dispatcher;

  setUp(() {
    reruns = [];
    forgeReads = [];
    members = _Members()
      ..add('ws1', 'ada', WorkspaceRole.admin)
      ..add('ws1', 'gina', WorkspaceRole.member)
      ..add('ws1', 'rita', WorkspaceRole.member)
      ..add('ws1', 'nils', WorkspaceRole.member)
      ..add('ws2', 'mallory', WorkspaceRole.admin);
    members.grants[('ws1', 'gina')] = {
      _widgets.id: RepoGrantLevel.write,
      _labyrinth.id: RepoGrantLevel.write,
    };
    // Reads widgets, may not change it.
    members.grants[('ws1', 'rita')] = {_widgets.id: RepoGrantLevel.read};
    // May change widgets, but holds no GitHub sign-in of their own.
    members.grants[('ws1', 'nils')] = {_widgets.id: RepoGrantLevel.write};
    final signedIn = {'ada', 'gina', 'rita', 'mallory'};

    final ops = buildPrReviewOps(
      resolvePrReviewRepository:
          (workspaceId, owner, repo, {required userId}) async =>
              _RecordingReview(reruns, '$workspaceId $owner/$repo $userId'),
      requireRepoCoords: (args) =>
          (owner: args['owner'] as String, repo: args['repo'] as String),
      previewSwr:
          ({
            required String workspaceId,
            required String kind,
            required String key,
            required Future<Map<String, dynamic>?> Function() fetch,
          }) => fetch(),
      assertSpaceOwned: (_, _, _) async {},
      messagingRepository: _UnusedMessaging(),
      linkedRepos: (workspaceId) async => switch (workspaceId) {
        'ws1' => [_widgets, _labyrinth],
        'ws2' => [_foreign],
        _ => const [],
      },
      forgeConnections: _Connections(signedIn),
    );
    dispatcher = RepoOpDispatcher(
      registry: RepoOpRegistry(ops),
      mapException: mapAppExceptionToRpc,
      workspaceExists: (ws) async => ws == 'ws1' || ws == 'ws2',
      resolveRole: (ws, user) async =>
          (await members.getMember(ws, user))?.role,
      resolveRepoGrant: (ws, user, repoId) async =>
          (await members.getRepoGrants(ws, user))[repoId] ??
          RepoGrantLevel.none,
      requireForgeRead: (ws, user, repoId) async =>
          forgeReads.add('$ws $user $repoId'),
    );
  });

  Future<Map<String, dynamic>> rerun(
    String user, {
    String workspaceId = 'ws1',
    String owner = 'acme',
    String repo = 'widgets',
    Object? jobId = 101,
  }) => dispatcher.call(
    id: 1,
    params: {
      'op': 'pr_review.rerunCheck',
      'args': {
        'workspace_id': workspaceId,
        'owner': owner,
        'repo': repo,
        'pr_number': 7,
        'job_id': jobId,
      },
    },
    deviceId: 'dev-$user',
    userId: user,
    sessionCapability: SessionCapability.fullClient,
  );

  Map<String, dynamic>? error(Map<String, dynamic> res) =>
      (res['error'] as Map?)?.cast<String, dynamic>();

  Object? kindOf(Map<String, dynamic> res) =>
      (error(res)?['data'] as Map?)?['kind'];

  test('a member with the write grant and their own sign-in re-runs it, '
      'as themselves', () async {
    final res = await rerun('gina');
    expect(error(res), isNull, reason: '$res');
    expect(reruns, ['ws1 acme/widgets gina #7 job 101']);
    // The shared gate also asked the caller's own forge reach.
    expect(forgeReads, ['ws1 gina r-widgets']);
  });

  test('an admin passes the grant gate without a per-repo grant', () async {
    final res = await rerun('ada');
    expect(error(res), isNull, reason: '$res');
    expect(reruns, ['ws1 acme/widgets ada #7 job 101']);
  });

  test('a read grant is not enough: refused as repo_grant_required at the '
      'write level, before anything else', () async {
    final res = await rerun('rita');
    expect(error(res)?['code'], RpcErrorCodes.unauthorized);
    expect(kindOf(res), repoGrantRequiredKind);
    expect((error(res)?['data'] as Map)['level'], 'write');
    expect(reruns, isEmpty);
  });

  test('without their own sign-in the person is offered one, never '
      'another credential', () async {
    final res = await rerun('nils');
    expect(error(res)?['code'], RpcErrorCodes.unauthorized);
    expect(kindOf(res), 'needs_sign_in');
    expect((error(res)?['data'] as Map)['lane'], 'github');
    expect(reruns, isEmpty);
  });

  test('a repository not linked to the bound workspace is refused, even one '
      'linked to another workspace', () async {
    for (final (user, owner, repo) in [
      ('gina', 'acme', 'nowhere'),
      ('gina', 'rival', 'foreign'),
      ('ada', 'rival', 'foreign'),
    ]) {
      final res = await rerun(user, owner: owner, repo: repo);
      expect(
        error(res)?['code'],
        RpcErrorCodes.workspaceMismatch,
        reason: '$user $owner/$repo',
      );
    }
    expect(reruns, isEmpty);
  });

  test('another workspace\'s member cannot reach this one, and an unknown '
      'workspace is refused before membership', () async {
    final foreign = await rerun('mallory');
    expect(error(foreign), isNotNull);
    expect(reruns, isEmpty);

    final ghost = await rerun('ada', workspaceId: 'ws-ghost');
    expect(error(ghost), isNotNull);
    expect(reruns, isEmpty);
  });

  test('a forge without job re-runs is refused as unsupported, never a '
      'silent no-op', () async {
    final res = await rerun('gina', repo: 'labyrinth');
    expect(error(res)?['code'], RpcErrorCodes.validation);
    expect((error(res)?['data'] as Map)['unsupported_capability'], 'ciRerun');
    expect(reruns, isEmpty);
  });

  test('a job the repository does not recognize as a failed job of the PR '
      'is refused by kind', () async {
    final res = await rerun('gina', jobId: _RecordingReview.notAJob);
    expect(error(res)?['code'], RpcErrorCodes.validation);
    expect(kindOf(res), checkNotRerunnableKind);
  });

  test('a missing or malformed job id is refused', () async {
    expect(error(await rerun('gina', jobId: null)), isNotNull);
    expect(error(await rerun('gina', jobId: 'abc')), isNotNull);
    expect(reruns, isEmpty);
  });
}

class _RecordingReview extends EmptyPrReviewRepository {
  _RecordingReview(this.reruns, this.who);

  /// A job id this repository refuses the way `CachedPrReviewRepository`
  /// refuses a job that is not a failed job of the PR's head.
  static const notAJob = 999;

  final List<String> reruns;
  final String who;

  @override
  Future<void> rerunCheck({required int prNumber, required int jobId}) async {
    if (jobId == notAJob) {
      throw const ValidationException(
        'Not a failed job of this pull request.',
        code: checkNotRerunnableKind,
      );
    }
    reruns.add('$who #$prNumber job $jobId');
  }
}

class _Connections implements ForgeConnectionView {
  _Connections(this.signedIn);

  final Set<String> signedIn;

  @override
  Future<ForgeConnection> connection(
    ForgeHost forge, {
    String? userId,
    String? workspaceId,
  }) async => signedIn.contains(userId)
      ? ForgeConnection(
          forge: forge,
          status: ForgeConnectionStatus.connected,
          source: ForgeCredentialSource.oauth,
        )
      : ForgeConnection.disconnected(forge);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Members implements WorkspaceMembershipRepository {
  final _members = <(String, String), WorkspaceMember>{};
  final grants = <(String, String), Map<String, RepoGrantLevel>>{};

  void add(String workspaceId, String userId, WorkspaceRole role) =>
      _members[(workspaceId, userId)] = WorkspaceMember(
        id: '$workspaceId-$userId',
        workspaceId: workspaceId,
        userId: userId,
        role: role,
        joinedAt: DateTime(2025),
      );

  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async =>
      _members[(workspaceId, userId)];

  @override
  Future<Map<String, RepoGrantLevel>> getRepoGrants(
    String workspaceId,
    String userId,
  ) async => Map.of(grants[(workspaceId, userId)] ?? const {});

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedMessaging implements MessagingRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
