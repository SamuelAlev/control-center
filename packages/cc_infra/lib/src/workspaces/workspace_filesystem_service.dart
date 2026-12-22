import 'dart:io';

import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:path/path.dart' as p;

/// Concrete implementation of [WorkspaceFilesystemPort] using the local filesystem.
///
/// The port is `dart:io`-free (paths/content as `String`), so all `dart:io`
/// usage is confined to this desktop/server-side implementation.
class WorkspaceFilesystemService implements WorkspaceFilesystemPort {
  /// Creates a service rooted at [_paths] (the app/server on-disk layout).
  WorkspaceFilesystemService(this._paths);

  final CcPaths _paths;

  /// Durable catalog hook; the bytes stay at the established logo path.
  Future<void> Function(String workspaceId, String path)? onLogoPersisted;

  @override
  Future<String> workspaceDir(String workspaceId) async {
    final cc = await _paths.root();
    return p.join(cc.path, workspaceId);
  }

  @override
  Future<String> spacesDir(String workspaceId) async {
    final ws = await workspaceDir(workspaceId);
    return p.join(ws, 'spaces');
  }

  @override
  Future<String> spaceDir(String workspaceId, String spaceId) async {
    final root = await spacesDir(workspaceId);
    return p.join(root, spaceId);
  }

  @override
  Future<String> ensureSpaceDir(String workspaceId, String spaceId) async {
    final path = await spaceDir(workspaceId, spaceId);
    final dir = Directory(path);
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return path;
  }

  @override
  Future<String> skillsDir(String workspaceId) async {
    final ws = await workspaceDir(workspaceId);
    return p.join(ws, 'skills');
  }

  @override
  Future<String> skillDir(String workspaceId, String skillSlug) async {
    final dir = await skillsDir(workspaceId);
    return p.join(dir, skillSlug);
  }

  @override
  Future<String> skillFilePath(String workspaceId, String skillSlug) async {
    final dir = await skillDir(workspaceId, skillSlug);
    return p.join(dir, 'SKILL.md');
  }

  @override
  Future<void> ensureWorkspaceDirs(String workspaceId) async {
    final wsPath = await workspaceDir(workspaceId);
    final ws = Directory(wsPath);
    if (!ws.existsSync()) {
      await ws.create(recursive: true);
    }
    final skills = Directory(p.join(wsPath, 'skills'));
    if (!skills.existsSync()) {
      await skills.create(recursive: true);
    }
  }

  @override
  Future<void> writeSkillFile(
    String workspaceId,
    String skillSlug,
    String content,
  ) async {
    final dir = Directory(await skillDir(workspaceId, skillSlug));
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    final file = File(await skillFilePath(workspaceId, skillSlug));
    await file.writeAsString(content);
  }

  @override
  Future<String?> readSkillFile(String workspaceId, String skillSlug) async {
    final path = await skillFilePath(workspaceId, skillSlug);
    final file = File(path);
    if (file.existsSync()) {
      return file.readAsString();
    }

    return null;
  }

  @override
  Future<void> deleteSkillDir(String workspaceId, String skillSlug) async {
    final dir = Directory(await skillDir(workspaceId, skillSlug));
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  }

  @override
  Future<List<String>> listSkillSlugs(String workspaceId) async {
    final dir = Directory(await skillsDir(workspaceId));
    if (!dir.existsSync()) {
      return [];
    }

    final entries = dir.listSync();
    return entries
        .whereType<Directory>()
        .where((d) {
          final fp = p.join(d.path, 'SKILL.md');
          return File(fp).existsSync();
        })
        .map((d) => p.basename(d.path))
        .toList();
  }

  @override
  Future<String> prCloneDir(
    String workspaceId,
    String owner,
    String repo,
  ) async {
    final ws = await workspaceDir(workspaceId);
    // Sanitize owner/repo to avoid path injection; replace any non-alphanumeric
    // characters (except `-` and `.`) with `_`.
    final safeName = '${_sanitize(owner)}__${_sanitize(repo)}';
    return p.join(ws, 'pr_clones', safeName);
  }

  static String _sanitize(String s) =>
      s.replaceAll(RegExp(r'[^a-zA-Z0-9\-.]'), '_');

  @override
  Future<String?> persistLogo(String workspaceId, String sourcePath) async {
    if (sourcePath.isEmpty) {
      return null;
    }
    final source = File(sourcePath);
    if (!source.existsSync()) {
      return null;
    }
    final wsPath = await workspaceDir(workspaceId);
    final ws = Directory(wsPath);
    if (!ws.existsSync()) {
      await ws.create(recursive: true);
    }
    // Lowercase the extension to keep filenames stable across platforms; if
    // none is present, drop the dot so we just write `logo` (rare for picked
    // images, but handle it defensively).
    final ext = p.extension(sourcePath).toLowerCase();
    final destName = ext.isEmpty ? 'logo' : 'logo$ext';
    final dest = File(p.join(wsPath, destName));
    await source.copy(dest.path);
    await onLogoPersisted?.call(workspaceId, dest.path);
    return dest.path;
  }

  @override
  Future<String?> persistLogoBytes(
    String workspaceId,
    List<int> bytes,
    String extension,
  ) async {
    if (bytes.isEmpty) {
      return null;
    }
    final wsPath = await workspaceDir(workspaceId);
    final ws = Directory(wsPath);
    if (!ws.existsSync()) {
      await ws.create(recursive: true);
    }
    final ext = extension.toLowerCase();
    final destName = ext.isEmpty ? 'logo' : 'logo$ext';
    final dest = File(p.join(wsPath, destName));
    await dest.writeAsBytes(bytes, flush: true);
    await onLogoPersisted?.call(workspaceId, dest.path);
    return dest.path;
  }

  @override
  Future<void> ensureDir(String path) async {
    final dir = Directory(path);
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
  }

  @override
  Future<void> writeString(String path, String content) async {
    final file = File(path);
    if (!file.parent.existsSync()) {
      await file.parent.create(recursive: true);
    }
    await file.writeAsString(content);
  }
}
