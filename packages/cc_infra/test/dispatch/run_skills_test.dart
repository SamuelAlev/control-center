import 'dart:io';

import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_infra/src/dispatch/run_skills.dart';
import 'package:cc_infra/src/harness/skill_selection.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../helpers/test_run_actor.dart';

/// The workspace's `skills/` under [root].
class _Fs implements WorkspaceFilesystemPort {
  _Fs(this.root);

  final String root;

  String get _skills => p.join(root, 'skills');

  @override
  Future<String> skillsDir(String workspaceId) async => _skills;

  @override
  Future<String> skillDir(String workspaceId, String slug) async =>
      p.join(_skills, slug);

  @override
  Future<List<String>> listSkillSlugs(String workspaceId) async => [
    for (final d in Directory(_skills).listSync())
      if (d is Directory) p.basename(d.path),
  ];

  @override
  Future<String?> readSkillFile(String workspaceId, String slug) async {
    final file = File(p.join(_skills, slug, 'SKILL.md'));
    return file.existsSync() ? file.readAsStringSync() : null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Directory tmp;
  late _Fs fs;

  void skill(String slug, String description) {
    final dir = Directory(p.join(tmp.path, 'skills', slug))
      ..createSync(recursive: true);
    File(
      p.join(dir.path, 'SKILL.md'),
    ).writeAsStringSync('---\nname: $slug\ndescription: "$description"\n---\n');
  }

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('run_skills_test');
    fs = _Fs(tmp.path);
    skill('review', 'Review a change');
    skill('lint', 'Run the linters');
    skill('evil', 'Quarantined');
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  test('offers every skill with no selection, and only the selected '
      'workspace skills with one', () async {
    final all = await RunSkills(fs).workspaceSkillsFor(testRunActor());
    expect([for (final s in all) s.slug], ['evil', 'lint', 'review']);
    expect(all.last.description, 'Review a change');
    expect(
      all.last.promptSkill.summary,
      'Review a change Read .agents/skills/review/SKILL.md.',
    );
    final picked = await RunSkills(
      fs,
    ).workspaceSkillsFor(testRunActor(skills: ['review', 'repo:r-1:lint']));
    expect([for (final s in picked) s.slug], ['review']);
  });

  test('the quarantine gate withholds a skill, and a failing gate refuses '
      'it', () async {
    final gated = RunSkills(
      fs,
      mayLink: (ws, slug) async {
        if (slug == 'lint') {
          throw StateError('lock unreadable');
        }
        return slug != 'evil';
      },
    );
    final offered = await gated.workspaceSkillsFor(testRunActor());
    expect([for (final s in offered) s.slug], ['review']);
  });

  test('links exactly the offered skills into the overlay', () async {
    final overlay = Directory(p.join(tmp.path, 'overlay'))..createSync();
    final linked = p.join(overlay.path, runSkillsDirName);
    Directory(p.join(linked, 'stale')).createSync(recursive: true);
    final skills = RunSkills(fs);
    await skills.linkInto(
      overlay.path,
      await skills.workspaceSkillsFor(testRunActor(skills: ['review', 'lint'])),
    );
    final names = [
      for (final e in Directory(linked).listSync(followLinks: false))
        p.basename(e.path),
    ]..sort();
    expect(names, ['lint', 'review']);
    expect(
      Link(p.join(linked, 'review')).targetSync(),
      p.join(tmp.path, 'skills', 'review'),
    );
  });

  test('a selection names its repository refs', () {
    expect(SkillSelection(null).refs, isNull);
    final selection = SkillSelection(['review', 'repo:r-1:lint']);
    expect(selection.repoIds, {'r-1'});
    expect([for (final r in selection.refs!) r.slug], ['review', 'lint']);
    expect(selection.picks({'r-1': '/repos/app'})!.map((pick) => pick.base), [
      null,
      '/repos/app',
    ]);
    expect(SkillSelection(['repo:r-2:lint']).picks({}), isEmpty);
  });
}
