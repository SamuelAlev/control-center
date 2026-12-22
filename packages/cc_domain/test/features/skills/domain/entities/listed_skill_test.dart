import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:test/test.dart';

void main() {
  group('ListedSkill', () {
    test('a workspace skill round-trips through JSON', () {
      final skill = ListedSkill(
        ref: SkillRef.workspace('testing'),
        name: 'Testing',
        description: 'Writes tests.',
        scope: const WorkspaceSkillScope(),
      );
      final json = skill.toJson();
      expect(json, {
        'ref': 'testing',
        'name': 'Testing',
        'description': 'Writes tests.',
        'scope': {'kind': 'workspace'},
      });
      final rebuilt = ListedSkill.fromJson(json);
      expect(rebuilt.ref, skill.ref);
      expect(rebuilt.scope, const WorkspaceSkillScope());
    });

    test('a repository skill round-trips through JSON', () {
      final skill = ListedSkill(
        ref: SkillRef.repo('r1', 'release'),
        name: 'Release',
        description: '',
        scope: RepositorySkillScope(repoId: 'r1', repoName: 'acme/app'),
      );
      final rebuilt = ListedSkill.fromJson(skill.toJson());
      expect(rebuilt.ref.format(), 'repo:r1:release');
      expect(
        rebuilt.scope,
        RepositorySkillScope(repoId: 'r1', repoName: 'acme/app'),
      );
    });

    test('the ref must agree with the scope', () {
      expect(
        () => ListedSkill(
          ref: SkillRef.workspace('x'),
          name: 'x',
          description: '',
          scope: RepositorySkillScope(repoId: 'r1', repoName: 'r'),
        ),
        throwsArgumentError,
      );
      expect(
        () => ListedSkill(
          ref: SkillRef.repo('r2', 'x'),
          name: 'x',
          description: '',
          scope: RepositorySkillScope(repoId: 'r1', repoName: 'r'),
        ),
        throwsArgumentError,
      );
      expect(
        () => ListedSkill(
          ref: SkillRef.repo('r1', 'x'),
          name: 'x',
          description: '',
          scope: const WorkspaceSkillScope(),
        ),
        throwsArgumentError,
      );
    });

    test('an unknown or incomplete scope is refused', () {
      expect(
        () => SkillScope.fromJson({'kind': 'galaxy'}),
        throwsFormatException,
      );
      expect(
        () => SkillScope.fromJson({'kind': 'repository'}),
        throwsFormatException,
      );
    });
  });
}
