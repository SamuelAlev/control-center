import 'dart:io';

import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:cc_infra/src/workspaces/workspace_filesystem_service.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// Exercises [WorkspaceFilesystemService] against a temp-dir-rooted [CcPaths].
/// Pins every directory layout (workspaces, spaces, agents, skills,
/// pr_clones), the file CRUD, the skill-link reconciliation, the logo
/// persistence helpers and the path-sanitization for clone dir names.
void main() {
  late Directory tempRoot;
  late CcPaths paths;
  late WorkspaceFilesystemService fs;

  setUp(() async {
    tempRoot = await Directory.systemTemp.createTemp('workspace_fs_test_');
    paths = CcPaths(tempRoot.path);
    fs = WorkspaceFilesystemService(paths);
  });

  tearDown(() async {
    if (tempRoot.existsSync()) {
      await tempRoot.delete(recursive: true);
    }
  });

  group('directory layout', () {
    test('workspaceDir nests under the root', () async {
      final dir = await fs.workspaceDir('ws-1');
      expect(dir, p.join(tempRoot.path, 'ws-1'));
    });

    test('spacesDir nests under the workspace', () async {
      final dir = await fs.spacesDir('ws-1');
      expect(dir, p.join(tempRoot.path, 'ws-1', 'spaces'));
    });

    test('spaceDir nests under spaces', () async {
      final dir = await fs.spaceDir('ws-1', 'c-1');
      expect(dir, p.join(tempRoot.path, 'ws-1', 'spaces', 'c-1'));
    });

    test('ensureSpaceDir creates the directory', () async {
      final path = await fs.ensureSpaceDir('ws-1', 'c-1');
      expect(Directory(path).existsSync(), isTrue);
    });

    test('ensureSpaceDir is idempotent', () async {
      await fs.ensureSpaceDir('ws-1', 'c-1');
      await fs.ensureSpaceDir('ws-1', 'c-1'); // no throw
      expect(
        Directory(p.join(tempRoot.path, 'ws-1', 'spaces', 'c-1')).existsSync(),
        isTrue,
      );
    });

    test('skillsDir nests under the workspace', () async {
      expect(
        await fs.skillsDir('ws-1'),
        p.join(tempRoot.path, 'ws-1', 'skills'),
      );
    });

    test('skillFilePath ends with SKILL.md', () async {
      expect(
        await fs.skillFilePath('ws-1', 'git'),
        p.join(tempRoot.path, 'ws-1', 'skills', 'git', 'SKILL.md'),
      );
    });
  });

  group('workspace dirs', () {
    test('ensureWorkspaceDirs creates the workspace and its skills', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      expect(Directory(p.join(tempRoot.path, 'ws-1')).existsSync(), isTrue);
      expect(
        Directory(p.join(tempRoot.path, 'ws-1', 'skills')).existsSync(),
        isTrue,
      );
      expect(
        Directory(p.join(tempRoot.path, 'ws-1', 'agents')).existsSync(),
        isFalse,
      );
    });

    test('ensureWorkspaceDirs is idempotent', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      await fs.ensureWorkspaceDirs('ws-1');
    });
  });

  group('skill file CRUD', () {
    test('writeSkillFile creates the dir and writes SKILL.md', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      await fs.writeSkillFile('ws-1', 'git', 'skill body');
      final f = File(
        p.join(tempRoot.path, 'ws-1', 'skills', 'git', 'SKILL.md'),
      );
      expect(f.existsSync(), isTrue);
      expect(f.readAsStringSync(), 'skill body');
    });

    test('readSkillFile returns null when missing', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      expect(await fs.readSkillFile('ws-1', 'git'), isNull);
    });

    test('readSkillFile returns the content after a write', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      await fs.writeSkillFile('ws-1', 'git', 'skill body');
      expect(await fs.readSkillFile('ws-1', 'git'), 'skill body');
    });

    test('deleteSkillDir removes the skill directory', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      await fs.writeSkillFile('ws-1', 'git', 'skill body');
      await fs.deleteSkillDir('ws-1', 'git');
      expect(
        Directory(p.join(tempRoot.path, 'ws-1', 'skills', 'git')).existsSync(),
        isFalse,
      );
    });

    test('listSkillSlugs only returns dirs that contain SKILL.md', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      await fs.writeSkillFile('ws-1', 'git', 'a');
      // A directory without SKILL.md is ignored.
      Directory(
        p.join(tempRoot.path, 'ws-1', 'skills', 'empty'),
      ).createSync(recursive: true);
      expect(await fs.listSkillSlugs('ws-1'), ['git']);
    });

    test('listSkillSlugs returns empty when skills dir is missing', () async {
      expect(await fs.listSkillSlugs('ws-1'), isEmpty);
    });
  });

  group('prCloneDir sanitization', () {
    test('joins owner__repo under pr_clones', () async {
      final dir = await fs.prCloneDir('ws-1', 'acme', 'mono-repo');
      expect(
        dir,
        p.join(tempRoot.path, 'ws-1', 'pr_clones', 'acme__mono-repo'),
      );
    });

    test('replaces unsafe characters with underscore', () async {
      final dir = await fs.prCloneDir('ws-1', 'ac/me', 're..po');
      // '/' is unsafe → '_', '.' is kept.
      expect(p.basename(dir), 'ac_me__re..po');
    });
  });

  group('persistLogo', () {
    test('returns null when sourcePath is empty', () async {
      expect(await fs.persistLogo('ws-1', ''), isNull);
    });

    test('returns null when the source file does not exist', () async {
      expect(
        await fs.persistLogo('ws-1', p.join(tempRoot.path, 'nope.png')),
        isNull,
      );
    });

    test('copies the source into the workspace as logo.<ext>', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      final src = File(p.join(tempRoot.path, 'src.PNG'))
        ..writeAsBytesSync([1, 2, 3]);
      final dest = await fs.persistLogo('ws-1', src.path);
      expect(dest, isNotNull);
      expect(dest!, endsWith('.png')); // lowercased extension
      expect(File(dest).existsSync(), isTrue);
      expect(File(dest).readAsBytesSync(), [1, 2, 3]);
    });

    test('uses the bare name "logo" when there is no extension', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      final src = File(p.join(tempRoot.path, 'logo'))..writeAsBytesSync([9]);
      final dest = await fs.persistLogo('ws-1', src.path);
      expect(p.basename(dest!), 'logo');
    });
  });

  group('persistLogoBytes', () {
    test('returns null for empty bytes', () async {
      expect(await fs.persistLogoBytes('ws-1', const [], 'png'), isNull);
    });

    test(
      'writes logo.<ext> into the workspace using the extension verbatim',
      () async {
        await fs.ensureWorkspaceDirs('ws-1');
        // The extension is used verbatim (the caller is expected to include the
        // leading dot); lowercased.
        final dest = await fs.persistLogoBytes('ws-1', [4, 5, 6], '.PNG');
        expect(dest, isNotNull);
        expect(p.basename(dest!), 'logo.png');
        expect(File(dest).readAsBytesSync(), [4, 5, 6]);
      },
    );

    test('uses the bare name "logo" when the extension is empty', () async {
      await fs.ensureWorkspaceDirs('ws-1');
      final dest = await fs.persistLogoBytes('ws-1', [1], '');
      expect(p.basename(dest!), 'logo');
    });
  });

  group('generic helpers', () {
    test('ensureDir creates a nested directory', () async {
      final path = p.join(tempRoot.path, 'a', 'b', 'c');
      await fs.ensureDir(path);
      expect(Directory(path).existsSync(), isTrue);
    });

    test('ensureDir is idempotent', () async {
      final path = p.join(tempRoot.path, 'a');
      await fs.ensureDir(path);
      await fs.ensureDir(path);
    });

    test('writeString creates parent dirs then writes', () async {
      final path = p.join(tempRoot.path, 'x', 'y', 'file.txt');
      await fs.writeString(path, 'hello');
      expect(File(path).readAsStringSync(), 'hello');
    });

    test('writeString overwrites existing content', () async {
      final path = p.join(tempRoot.path, 'file.txt');
      await fs.writeString(path, 'first');
      await fs.writeString(path, 'second');
      expect(File(path).readAsStringSync(), 'second');
    });
  });
}
