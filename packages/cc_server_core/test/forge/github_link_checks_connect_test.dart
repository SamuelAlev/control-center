import 'dart:io';

import 'package:cc_connect_core/cc_connect_core.dart';
import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/value_objects/forge_connection.dart'
    show ForgeCredentialSource;
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_server_core/src/connect/connect_client.dart';
import 'package:cc_server_core/src/connect/connect_settings.dart';
import 'package:cc_server_core/src/file_secrets_store.dart';
import 'package:cc_server_core/src/forge/forge_credentials.dart';
import 'package:cc_server_core/src/forge/github_lane_resolver.dart';
import 'package:cc_server_core/src/forge/github_link_checks.dart';
import 'package:cc_server_core/src/forge/github_minter.dart';
import 'package:cc_server_core/src/forge/github_rest.dart';
import 'package:cc_server_core/src/forge/repo_access_registry.dart';
import 'package:cc_server_core/src/identity/provider_app_settings.dart';
import 'package:cc_server_core/src/identity/provider_token.dart';
import 'package:cc_server_core/src/identity/user_credentials_store.dart';
import 'package:cc_server_core/src/identity/workspace_github_app_settings.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

const _ws = 'ws';

/// Connect whose signed config offers its shared GitHub App.
final class _ConfiguredConnect extends ConnectClient {
  _ConfiguredConnect(FileSecretsStore secrets)
    : super(
        settings: ConnectSettings(
          secrets: secrets,
          environment: const {'CC_CONNECT_URL': 'https://connect.example'},
        ),
      );

  @override
  Future<ConnectConfig?> usableConfig(ConnectTarget target) async =>
      ConnectConfig(
        epoch: 1,
        issuedAt: DateTime.utc(2026, 11, 8),
        github: const GitHubLaneConfig(
          appId: 1,
          clientId: 'Iv1test',
          appSlug: 'cc-test',
        ),
      );
}

/// GitHub answering each person's read of `acme/api` with [statusFor] their
/// bearer token.
final class _FakeGitHub extends GitHubRest {
  final statusFor = <String, int>{};

  @override
  Future<GitHubRestResponse> send(
    String method,
    String path, {
    Map<String, String>? query,
    String? bearer,
    ({String clientId, String clientSecret})? basic,
    Object? body,
  }) async {
    final status = statusFor[bearer] ?? 200;
    if (method != 'GET' || path != '/repos/acme/api' || status != 200) {
      return GitHubRestResponse(status == 200 ? 404 : status, const {
        'message': 'Not Found',
      });
    }
    return const GitHubRestResponse(200, {
      'id': 7,
      'name': 'api',
      'owner': {'id': 9, 'login': 'acme'},
      'private': true,
      'permissions': {'admin': false, 'push': true, 'pull': true},
    });
  }
}

/// Linking on Connect's shared App, which cannot say which repositories an
/// installation covers: what GitHub hides from the linker is the App's to
/// fix, never a refused link.
void main() {
  late Directory dir;
  late _FakeGitHub github;
  late ForgeCredentials credentials;
  late RepoAccessRegistry repoAccess;
  late List<GitHubInstallationView> installations;
  late bool connectDown;
  late GitHubLinkChecks checks;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('cc_link_checks_connect_');
    addTearDown(() => dir.deleteSync(recursive: true));
    final secrets = FileSecretsStore(dataDir: dir.path);
    final apps = ProviderAppSettings(secrets: secrets);
    final connect = _ConfiguredConnect(secrets);
    final workspace = Workspace(
      id: _ws,
      name: _ws,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
      ownerUserId: 'alice',
    );
    final lanes = GitHubLaneResolver(
      apps: apps,
      workspaceApps: WorkspaceGitHubAppSettings(
        secrets: secrets,
        install: apps,
      ),
      workspaceLookup: (id) async => id == _ws ? workspace : null,
      connect: connect,
    );
    github = _FakeGitHub();
    connectDown = false;
    credentials = ForgeCredentials(users: UserCredentialsStore(secrets));
    for (final person in ['alice', 'bob']) {
      await credentials.storeSignIn(
        ForgeHost.github,
        person,
        ProviderToken(
          accessToken: 'ghu_$person',
          refreshToken: 'ghr_$person',
          expiresAt: DateTime.now().toUtc().add(const Duration(hours: 8)),
          source: ForgeCredentialSource.oauth,
          accountLogin: person,
          accountId: person == 'alice' ? '1' : '2',
          appId: 'Iv1test',
        ),
      );
    }
    final db = createTestCacheDatabase(workspaceId: _ws);
    addTearDown(db.close);
    repoAccess = RepoAccessRegistry(cacheFor: (_) => db.cacheDao);
    installations = const [
      GitHubInstallationView(
        installationId: 42,
        accountId: 9,
        accountLogin: 'Acme',
        targetType: 'Organization',
        suspended: false,
      ),
    ];
    checks = GitHubLinkChecks(
      lanes: lanes,
      minter: GitHubMinter(
        credentials: credentials,
        lanes: lanes,
        connect: connect,
        rest: github,
        confirmRepo: (_, _, _, _, _) async {},
        now: DateTime.now,
      ),
      repoAccess: repoAccess,
      isSignedIn: (userId, {workspaceId}) async =>
          await credentials.personToken(
            ForgeHost.github,
            userId,
            workspaceId: workspaceId,
          ) !=
          null,
      // Alice answers for the workspace's automation.
      accountableHuman: (_) async => 'alice',
      installationsFor: (_, _) async => connectDown
          ? throw const ConnectException(ConnectErrorCode.providerUnavailable)
          : installations,
      installLink: (_) async =>
          Uri.parse('https://github.com/apps/cc-test/installations/new'),
      now: DateTime.now,
    );
  });

  Future<RepoAccessIssue?> recorded() => repoAccess.issueFor(
    _ws,
    forge: ForgeHost.github,
    owner: 'acme',
    name: 'api',
  );

  test('a repository hidden under an installed App is linked as "not '
      'selected", with the installation\'s page', () async {
    github.statusFor['ghu_alice'] = 404;
    final verdict = await checks.verifyLink(_ws, 'alice', 'acme', 'api');
    expect(verdict.forgeRepoId, isEmpty);
    expect(verdict.warnings.single.state, RepoAccessState.repoNotSelected);
    expect(
      verdict.warnings.single.installUrl,
      'https://github.com/organizations/Acme/settings/installations/42',
    );
    expect((await recorded())?.state, RepoAccessState.repoNotSelected);
  });

  test('a personal account\'s installation page has no organization '
      'segment', () async {
    github.statusFor['ghu_alice'] = 404;
    installations = const [
      GitHubInstallationView(
        installationId: 43,
        accountId: 9,
        accountLogin: 'acme',
        targetType: 'User',
        suspended: false,
      ),
    ];
    final verdict = await checks.verifyLink(_ws, 'alice', 'acme', 'api');
    expect(
      verdict.warnings.single.installUrl,
      'https://github.com/settings/installations/43',
    );
  });

  test('an owner without the App is linked as "not installed", with the '
      'install link', () async {
    github.statusFor['ghu_alice'] = 404;
    installations = const [];
    final verdict = await checks.verifyLink(_ws, 'alice', 'acme', 'api');
    expect(verdict.warnings.single.state, RepoAccessState.appNotInstalled);
    expect(
      verdict.warnings.single.installUrl,
      'https://github.com/apps/cc-test/installations/new',
    );
  });

  test('the daily sweep keeps "not selected" while the accountable person '
      'still cannot see the repository', () async {
    github.statusFor['ghu_alice'] = 404;
    await checks.verifyLink(_ws, 'alice', 'acme', 'api');
    expect(await checks.sweepLinks(_ws, [(owner: 'acme', repo: 'api')]), 1);
    expect((await recorded())?.state, RepoAccessState.repoNotSelected);
  });

  test('a repository the linker sees and the accountable person does not '
      'is that person\'s to fix, not the App\'s', () async {
    github.statusFor['ghu_alice'] = 404;
    final verdict = await checks.verifyLink(_ws, 'bob', 'acme', 'api');
    expect(verdict.forgeRepoId, '7');
    expect(verdict.warnings.single.state, RepoAccessState.ownerCannotSee);
    // Bob's read proved the App reaches it: the sweep never turns that
    // into a repository to select.
    await checks.sweepLinks(_ws, [(owner: 'acme', repo: 'api')]);
    expect((await recorded())?.state, RepoAccessState.ownerCannotSee);
  });

  test('a link is still refused when Connect cannot list the '
      'installations', () async {
    github.statusFor['ghu_alice'] = 404;
    connectDown = true;
    await expectLater(
      checks.verifyLink(_ws, 'alice', 'acme', 'api'),
      throwsA(isA<ValidationException>()),
    );
    expect(await recorded(), isNull);
  });
}
