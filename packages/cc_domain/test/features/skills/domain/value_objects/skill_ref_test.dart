import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:test/test.dart';

void main() {
  group('SkillRef.tryParse', () {
    test('reads a workspace slug', () {
      final ref = SkillRef.tryParse('code-review')!;
      expect(ref.isWorkspace, isTrue);
      expect(ref.isRepo, isFalse);
      expect(ref.slug, 'code-review');
      expect(ref.repoId, isNull);
      expect(ref.format(), 'code-review');
    });

    test('reads a repository ref', () {
      final ref = SkillRef.tryParse('repo:r-1:release.notes_v2')!;
      expect(ref.isRepo, isTrue);
      expect(ref.repoId, 'r-1');
      expect(ref.slug, 'release.notes_v2');
      expect(ref.format(), 'repo:r-1:release.notes_v2');
      expect(ref.toString(), ref.format());
    });

    test('trims surrounding space', () {
      expect(SkillRef.tryParse('  testing ')?.slug, 'testing');
    });

    test('a bare "repo" is a workspace slug', () {
      expect(SkillRef.tryParse('repo')?.isWorkspace, isTrue);
    });

    for (final bad in [
      '',
      '   ',
      '../etc',
      'a..b',
      'a/b',
      '/abs',
      'a\\b',
      '.hidden',
      '-dash',
      'has space',
      'repo:',
      'repo:r1',
      'repo::slug',
      'repo:r1:',
      'repo:r1:a/b',
      'repo:../x:slug',
      'repo:r1:slug:extra',
      'other:r1:slug',
    ]) {
      test('refuses "$bad"', () {
        expect(SkillRef.tryParse(bad), isNull);
        expect(() => SkillRef.parse(bad), throwsFormatException);
      });
    }

    test('caps each part at maxPartLength', () {
      final longest = 'a' * SkillRef.maxPartLength;
      expect(SkillRef.tryParse(longest), isNotNull);
      expect(SkillRef.tryParse('${longest}a'), isNull);
      expect(SkillRef.tryParse('repo:${longest}a:slug'), isNull);
    });
  });

  group('SkillRef constructors', () {
    test('workspace and repo build the same value parse reads', () {
      expect(SkillRef.workspace('testing'), SkillRef.parse('testing'));
      expect(SkillRef.repo('r1', 'testing'), SkillRef.parse('repo:r1:testing'));
      expect(
        SkillRef.repo('r1', 'testing').hashCode,
        SkillRef.parse('repo:r1:testing').hashCode,
      );
      expect(
        SkillRef.workspace('testing'),
        isNot(SkillRef.repo('r1', 'testing')),
      );
    });

    test('refuse a part that is not a valid name', () {
      expect(() => SkillRef.workspace('../x'), throwsArgumentError);
      expect(() => SkillRef.repo('r/1', 'x'), throwsArgumentError);
      expect(() => SkillRef.repo('r1', 'a:b'), throwsArgumentError);
    });
  });
}
