import 'dart:io';

import 'package:cc_domain/core/domain/services/slugify.dart';
import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:cc_infra/src/workspaces/workspace_filesystem_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _TestableService extends WorkspaceFilesystemService {
  _TestableService(this.baseDir) : super(CcPaths(baseDir.path));

  final Directory baseDir;

  @override
  Future<String> workspaceDir(String workspaceId) async {
    return p.join(baseDir.path, workspaceId);
  }
}

void main() {
  late Directory tempDir;
  late _TestableService service;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('wsfs_test_');
    service = _TestableService(tempDir);
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('slugify', () {
    test('converts to lowercase and replaces spaces with hyphens', () {
      expect(slugify('Hello World'), 'hello-world');
    });

    test('removes special characters', () {
      expect(slugify('Agent@2024!'), 'agent-2024');
    });

    test('collapses multiple hyphens', () {
      expect(slugify('hello   world---test'), 'hello-world-test');
    });

    test('trims leading and trailing hyphens', () {
      expect(slugify('-hello-world-'), 'hello-world');
    });

    test('handles mixed case and symbols', () {
      expect(slugify('My Agent (v2)'), 'my-agent-v2');
    });

    test('handles only special characters', () {
      expect(slugify('!!!'), '');
    });
  });

  group('workspaceDir', () {
    test('returns directory for workspace id', () async {
      expect(await service.workspaceDir('ws-1'), p.join(tempDir.path, 'ws-1'));
    });
  });

  group('skillsDir', () {
    test('returns skills subdirectory', () async {
      expect(
        await service.skillsDir('ws-1'),
        p.join(tempDir.path, 'ws-1', 'skills'),
      );
    });
  });

  group('skillDir', () {
    test('returns skill subdirectory', () async {
      expect(
        await service.skillDir('ws-1', 'dart-dev'),
        p.join(tempDir.path, 'ws-1', 'skills', 'dart-dev'),
      );
    });
  });

  group('skillFilePath', () {
    test('returns SKILL.md path in skill directory', () async {
      final path = await service.skillFilePath('ws-1', 'dart-dev');
      expect(
        path,
        p.join(tempDir.path, 'ws-1', 'skills', 'dart-dev', 'SKILL.md'),
      );
    });
  });

  group('ensureWorkspaceDirs', () {
    test('creates the workspace and skills directories', () async {
      await service.ensureWorkspaceDirs('ws-new');

      final wsDir = Directory(p.join(tempDir.path, 'ws-new'));
      final skillsDir = Directory(p.join(tempDir.path, 'ws-new', 'skills'));

      expect(wsDir.existsSync(), isTrue);
      expect(skillsDir.existsSync(), isTrue);
      expect(Directory(p.join(wsDir.path, 'agents')).existsSync(), isFalse);
    });

    test('does not throw when directories already exist', () async {
      await service.ensureWorkspaceDirs('ws-dup');
      await service.ensureWorkspaceDirs('ws-dup');
    });
  });

  group('writeSkillFile', () {
    test('creates skill dir and writes SKILL.md', () async {
      await service.writeSkillFile('ws-1', 'dart', '# Dart Skill');

      final file = File(
        p.join(tempDir.path, 'ws-1', 'skills', 'dart', 'SKILL.md'),
      );
      expect(file.existsSync(), isTrue);
      expect(file.readAsStringSync(), '# Dart Skill');
    });
  });

  group('readSkillFile', () {
    test('returns content when skill file exists', () async {
      await service.writeSkillFile('ws-1', 'dart', '# Dart');

      final content = await service.readSkillFile('ws-1', 'dart');

      expect(content, '# Dart');
    });

    test('returns null when skill file does not exist', () async {
      final content = await service.readSkillFile('ws-1', 'nonexistent');

      expect(content, isNull);
    });
  });

  group('deleteSkillDir', () {
    test('deletes skill directory recursively', () async {
      await service.writeSkillFile('ws-1', 'temp-skill', 'content');
      final dir = Directory(
        p.join(tempDir.path, 'ws-1', 'skills', 'temp-skill'),
      );
      expect(dir.existsSync(), isTrue);

      await service.deleteSkillDir('ws-1', 'temp-skill');

      expect(dir.existsSync(), isFalse);
    });

    test('does not throw when directory does not exist', () async {
      await service.deleteSkillDir('ws-1', 'nonexistent');
    });
  });

  group('listSkillSlugs', () {
    test('returns empty list when skills dir does not exist', () async {
      final slugs = await service.listSkillSlugs('ws-empty');
      expect(slugs, isEmpty);
    });

    test('returns only directories containing SKILL.md', () async {
      await service.writeSkillFile('ws-1', 'dart', 'content');
      await service.writeSkillFile('ws-1', 'flutter', 'content');

      final slugs = await service.listSkillSlugs('ws-1');

      expect(slugs, containsAll(['dart', 'flutter']));
      expect(slugs.length, 2);
    });

    test('excludes directories without SKILL.md', () async {
      await service.writeSkillFile('ws-1', 'dart', 'content');
      final emptyDir = Directory(
        p.join(tempDir.path, 'ws-1', 'skills', 'empty'),
      );
      await emptyDir.create(recursive: true);

      final slugs = await service.listSkillSlugs('ws-1');

      expect(slugs, contains('dart'));
      expect(slugs, isNot(contains('empty')));
    });
  });

  group('spacesDir', () {
    test('returns the spaces subdirectory', () async {
      expect(
        await service.spacesDir('ws-1'),
        p.join(tempDir.path, 'ws-1', 'spaces'),
      );
    });
  });

  group('spaceDir', () {
    test('returns the space subdirectory for an id', () async {
      expect(
        await service.spaceDir('ws-1', 'conv-42'),
        p.join(tempDir.path, 'ws-1', 'spaces', 'conv-42'),
      );
    });
  });

  group('ensureSpaceDir', () {
    test('creates the space directory on first call', () async {
      final dir = await service.ensureSpaceDir('ws-1', 'conv-1');
      expect(Directory(dir).existsSync(), isTrue);
      expect(dir, p.join(tempDir.path, 'ws-1', 'spaces', 'conv-1'));
    });

    test('does not throw on repeated calls', () async {
      await service.ensureSpaceDir('ws-1', 'conv-1');
      await service.ensureSpaceDir('ws-1', 'conv-1');
    });
  });

  group('prCloneDir', () {
    test('returns pr_clones subdirectory for owner/repo', () async {
      expect(
        await service.prCloneDir('ws-1', 'acme', 'project'),
        p.join(tempDir.path, 'ws-1', 'pr_clones', 'acme__project'),
      );
    });

    test('sanitizes special characters in owner', () async {
      expect(
        await service.prCloneDir('ws-1', 'evil/../owner', 'repo'),
        p.join(tempDir.path, 'ws-1', 'pr_clones', 'evil_.._owner__repo'),
      );
    });

    test('sanitizes special characters in repo', () async {
      expect(
        await service.prCloneDir('ws-1', 'owner', 'repo;rm -rf'),
        p.join(tempDir.path, 'ws-1', 'pr_clones', 'owner__repo_rm_-rf'),
      );
    });

    test('preserves hyphens and dots', () async {
      expect(
        await service.prCloneDir('ws-1', 'my-org', 'my.repo'),
        p.join(tempDir.path, 'ws-1', 'pr_clones', 'my-org__my.repo'),
      );
    });
  });

  group('persistLogo', () {
    test('copies source file to workspace as logo with extension', () async {
      final wsDir = Directory(p.join(tempDir.path, 'ws-1'));
      await wsDir.create(recursive: true);

      final source = File(p.join(tempDir.path, 'branding.png'));
      await source.writeAsBytes([1, 2, 3]);

      final result = await service.persistLogo('ws-1', source.path);

      expect(result, p.join(wsDir.path, 'logo.png'));
      final dest = File(result!);
      expect(dest.existsSync(), isTrue);
      expect(dest.readAsBytesSync(), [1, 2, 3]);
    });

    test('lowercases file extension', () async {
      final wsDir = Directory(p.join(tempDir.path, 'ws-1'));
      await wsDir.create(recursive: true);

      final source = File(p.join(tempDir.path, 'icon.PNG'));
      await source.writeAsString('data');

      final result = await service.persistLogo('ws-1', source.path);

      expect(result, p.join(wsDir.path, 'logo.png'));
    });

    test('uses bare "logo" when source has no extension', () async {
      final wsDir = Directory(p.join(tempDir.path, 'ws-1'));
      await wsDir.create(recursive: true);

      final source = File(p.join(tempDir.path, 'justbytes'));
      await source.writeAsBytes([1]);

      final result = await service.persistLogo('ws-1', source.path);

      expect(result, p.join(wsDir.path, 'logo'));
    });

    test('creates workspace directory if it does not already exist', () async {
      final source = File(p.join(tempDir.path, 'icon.svg'));
      await source.writeAsString('<svg/>');

      await service.persistLogo('ws-fresh', source.path);

      final wsDir = Directory(p.join(tempDir.path, 'ws-fresh'));
      expect(wsDir.existsSync(), isTrue);
    });

    test('returns null for empty source path', () async {
      final result = await service.persistLogo('ws-1', '');
      expect(result, isNull);
    });

    test('returns null when source file does not exist', () async {
      final result = await service.persistLogo('ws-1', '/no/such/file.png');
      expect(result, isNull);
    });
  });

  group('persistLogoBytes', () {
    test('writes bytes to workspace as logo with extension', () async {
      final wsDir = Directory(p.join(tempDir.path, 'ws-1'));
      await wsDir.create(recursive: true);

      final result = await service.persistLogoBytes('ws-1', [4, 5, 6], '.png');

      expect(result, p.join(wsDir.path, 'logo.png'));
      final dest = File(result!);
      expect(dest.existsSync(), isTrue);
      expect(dest.readAsBytesSync(), [4, 5, 6]);
    });

    test('lowercases extension', () async {
      final wsDir = Directory(p.join(tempDir.path, 'ws-1'));
      await wsDir.create(recursive: true);

      final result = await service.persistLogoBytes('ws-1', [1], '.PNG');

      expect(result, p.join(wsDir.path, 'logo.png'));
    });

    test('uses bare "logo" when extension is empty', () async {
      final wsDir = Directory(p.join(tempDir.path, 'ws-1'));
      await wsDir.create(recursive: true);

      final result = await service.persistLogoBytes('ws-1', [1], '');

      expect(result, p.join(wsDir.path, 'logo'));
    });

    test('creates workspace directory if it does not already exist', () async {
      await service.persistLogoBytes('ws-fresh', [1, 2], '.png');

      expect(Directory(p.join(tempDir.path, 'ws-fresh')).existsSync(), isTrue);
    });

    test('returns null for empty bytes', () async {
      final result = await service.persistLogoBytes('ws-1', [], '.png');
      expect(result, isNull);
    });
  });

  group('ensureDir', () {
    test('creates directory if it does not exist', () async {
      final dirPath = p.join(tempDir.path, 'a', 'deep', 'path');
      await service.ensureDir(dirPath);

      expect(Directory(dirPath).existsSync(), isTrue);
    });

    test('does not throw when directory already exists', () async {
      final dirPath = p.join(tempDir.path, 'existing-dir');
      await Directory(dirPath).create();

      await service.ensureDir(dirPath);
    });

    test('creates nested directories recursively', () async {
      final dirPath = p.join(tempDir.path, 'level1', 'level2', 'level3');
      await service.ensureDir(dirPath);

      expect(Directory(dirPath).existsSync(), isTrue);
      expect(Directory(p.join(tempDir.path, 'level1')).existsSync(), isTrue);
    });
  });

  group('writeString', () {
    test('writes content to file, creating parent directories', () async {
      final filePath = p.join(tempDir.path, 'deep', 'nested', 'out.txt');
      await service.writeString(filePath, 'hello world');

      final file = File(filePath);
      expect(file.existsSync(), isTrue);
      expect(file.readAsStringSync(), 'hello world');
    });

    test('overwrites existing file', () async {
      final filePath = p.join(tempDir.path, 'overwrite.txt');
      await File(filePath).writeAsString('original');

      await service.writeString(filePath, 'updated');

      expect(File(filePath).readAsStringSync(), 'updated');
    });

    test('creates file when parent directory already exists', () async {
      final parentDir = Directory(p.join(tempDir.path, 'existing-parent'));
      await parentDir.create();
      final filePath = p.join(parentDir.path, 'child.txt');

      await service.writeString(filePath, 'content');

      expect(File(filePath).readAsStringSync(), 'content');
    });
  });

  group('listSkillSlugs - extended', () {
    test('ignores non-directory entries in skills dir', () async {
      await service.writeSkillFile('ws-1', 'dart', 'content');
      // Place a stray file directly inside skills dir
      final strayFile = File(
        p.join(tempDir.path, 'ws-1', 'skills', 'notes.txt'),
      );
      await strayFile.writeAsString('ignore me');

      final slugs = await service.listSkillSlugs('ws-1');

      expect(slugs, contains('dart'));
      expect(slugs, isNot(contains('notes.txt')));
    });
  });
}
