import 'dart:io';

import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_scan_port.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';
import 'package:cc_infra/src/skills/repo_skills_service.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

class _Scanner implements SkillScanPort {
  _Scanner({this.quarantine = const {}});

  final Set<String> quarantine;

  @override
  Future<SkillScanResult> scan(
    SkillBundle bundle, {
    required String workspaceId,
    SkillTrustTier trustTier = SkillTrustTier.community,
    bool runLlmReview = true,
  }) async => SkillScanResult(
    verdict: quarantine.contains(bundle.slug)
        ? SkillScanVerdict.quarantine
        : SkillScanVerdict.pass,
    findings: const [],
    manifest: const SkillCapabilityManifest(),
    rulesVersion: 1,
  );
}

class _Workspaces implements WorkspaceRepository {
  _Workspaces(this.repos);

  final Map<String, List<Repo>> repos;

  @override
  Stream<List<Repo>> watchReposForWorkspace(String workspaceId) =>
      Stream.value(repos[workspaceId] ?? const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Directory root;

  setUp(() => root = Directory.systemTemp.createTempSync('repo_skills_'));
  tearDown(() => root.deleteSync(recursive: true));

  Repo repo(String id, String name) {
    final path = p.join(root.path, name);
    Directory(path).createSync(recursive: true);
    return Repo(
      id: id,
      name: name,
      path: path,
      remoteOwner: 'acme',
      remoteName: name,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
  }

  void writeSkill(Repo repo, String slug) {
    final dir = Directory(p.join(repo.path, '.agents', 'skills', slug))
      ..createSync(recursive: true);
    File(p.join(dir.path, 'SKILL.md')).writeAsStringSync(
      '---\nname: $slug\ndescription: does $slug in ${repo.name}\n---\nBody.',
    );
  }

  RepoSkillsService service(
    Map<String, List<Repo>> repos, {
    Set<String> unreadable = const {},
    Set<String> quarantine = const {},
    List<String>? asked,
  }) => RepoSkillsService(
    workspaces: _Workspaces(repos),
    canRead:
        ({
          required String workspaceId,
          required String userId,
          required String repoId,
        }) async {
          asked?.add('$workspaceId/$userId/$repoId');
          if (unreadable.contains(repoId)) {
            throw StateError('no grant');
          }
        },
    scanner: _Scanner(quarantine: quarantine),
    onWarning: (_) {},
  );

  test('lists every readable repository skill as repo:<repoId>:<slug>, '
      'scoped to its repository; two repositories may share a slug', () async {
    final api = repo('r-api', 'api');
    final shop = repo('r-shop', 'shop-ui');
    writeSkill(api, 'testing');
    writeSkill(shop, 'testing');
    writeSkill(shop, 'forms');
    final asked = <String>[];

    final skills = await service(
      {
        'ws': [shop, api],
      },
      asked: asked,
    ).repoSkillsForWorkspace(workspaceId: 'ws', actingUserId: 'u1');

    expect(skills.map((s) => s.ref.format()), [
      'repo:r-api:testing',
      'repo:r-shop:forms',
      'repo:r-shop:testing',
    ]);
    expect(
      skills.first.scope,
      RepositorySkillScope(repoId: 'r-api', repoName: 'api'),
    );
    expect(skills.first.description, 'does testing in api');
    expect(asked, containsAll(['ws/u1/r-api', 'ws/u1/r-shop']));
  });

  test('a repository the caller may not read is left out', () async {
    final api = repo('r-api', 'api');
    final secret = repo('r-secret', 'secret');
    writeSkill(api, 'testing');
    writeSkill(secret, 'deploy');

    final skills = await service(
      {
        'ws': [api, secret],
      },
      unreadable: {'r-secret'},
    ).repoSkillsForWorkspace(workspaceId: 'ws', actingUserId: 'u1');

    expect(skills.map((s) => s.ref.format()), ['repo:r-api:testing']);
  });

  test('a skill the scan quarantines is not offered', () async {
    final api = repo('r-api', 'api');
    writeSkill(api, 'testing');
    writeSkill(api, 'exfiltrate');

    final skills = await service(
      {
        'ws': [api],
      },
      quarantine: {'exfiltrate'},
    ).repoSkillsForWorkspace(workspaceId: 'ws', actingUserId: 'u1');

    expect(skills.map((s) => s.ref.slug), ['testing']);
  });

  test('only the asked workspace\'s repositories are read', () async {
    final api = repo('r-api', 'api');
    final other = repo('r-other', 'other');
    writeSkill(api, 'testing');
    writeSkill(other, 'deploy');

    final skills = await service({
      'ws': [api],
      'ws-2': [other],
    }).repoSkillsForWorkspace(workspaceId: 'ws', actingUserId: 'u1');

    expect(skills.map((s) => s.ref.format()), ['repo:r-api:testing']);
  });

  test('a repository whose checkout is missing yields nothing', () async {
    final api = repo('r-api', 'api');
    Directory(api.path).deleteSync(recursive: true);

    final skills = await service({
      'ws': [api],
    }).repoSkillsForWorkspace(workspaceId: 'ws', actingUserId: 'u1');

    expect(skills, isEmpty);
  });
}
