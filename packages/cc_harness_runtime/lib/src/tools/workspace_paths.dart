import 'dart:io';

import 'package:cc_harness/tools.dart';
import 'package:path/path.dart' as p;

/// Resolves [relative] against [workspaceRoot]; returns absolute path only if
/// inside the workspace (union of [workspaceRoot] and [sharedRoots]), else null.
/// Absolute inputs accepted only when already inside a root.
///
/// Containment uses the canonical path: resolve the deepest existing ancestor
/// through symlinks, then re-join the remainder. Lexical-only checks miss
/// intermediate symlinks that escape the root.
String? resolveInsideWorkspace(
  String workspaceRoot,
  String relative, {
  List<String> sharedRoots = const [],
}) {
  final root = p.normalize(p.absolute(workspaceRoot));
  final roots = <String>[
    root,
    for (final shared in sharedRoots) p.normalize(p.absolute(shared)),
  ];
  final resolved = p.isAbsolute(relative)
      ? p.normalize(relative)
      : p.normalize(p.join(root, relative));
  final inside = roots.any(
    (r) => p.equals(resolved, r) || p.isWithin(r, resolved),
  );
  if (!inside) {
    return null;
  }
  // Canonical containment. Cheap lexical check above rejects the obvious
  // cases; this one rejects the ones that only differ after the kernel
  // resolves them.
  try {
    final realRoots = <String>[for (final r in roots) _canonicalize(r) ?? r];
    final realResolved = _canonicalizeDeepest(resolved);
    final insideReal = realRoots.any(
      (r) => p.equals(realResolved, r) || p.isWithin(r, realResolved),
    );
    if (!insideReal) {
      return null;
    }
  } on FileSystemException {
    // Can't verify — refuse rather than risk an escape.
    return null;
  }
  return resolved;
}

/// The refusal for changing [path] when it lies under one of [roots], else
/// null. [path] is a path the tool already resolved inside the workspace.
///
/// Both the written path and its canonical form are checked, so a link the
/// agent made in its own directory cannot carry a write into a read-only one.
/// Every file-changing tool asks this right before it writes.
HarnessToolResult? readOnlyRefusal(String path, List<ReadOnlyRoot> roots) {
  if (roots.isEmpty) {
    return null;
  }
  final written = p.normalize(p.absolute(path));
  final String real;
  try {
    real = _canonicalizeDeepest(written);
  } on FileSystemException {
    return HarnessToolResult.refused(
      '${roots.first.reason} (could not resolve $path)',
      roots.first.refusal,
    );
  }
  for (final root in roots) {
    final dir = p.normalize(p.absolute(root.path));
    final realDir = _canonicalize(dir) ?? dir;
    bool under(String base, String target) =>
        p.equals(base, target) || p.isWithin(base, target);
    if (under(dir, written) || under(realDir, real)) {
      return HarnessToolResult.refused('${root.reason} ($path)', root.refusal);
    }
  }
  return null;
}

/// Whether [path], resolved through symlinks, lands inside one of [roots]
/// (themselves resolved). Empty [roots] is always false.
///
/// This asks the CANONICAL question only, which is what a symlink gate needs
/// and what [resolveInsideWorkspace] deliberately does not answer: that one
/// rejects lexically before it ever canonicalizes, so an overlay link like
/// `.agents/skills/<slug> → <wsRoot>/skills/<slug>` — whose whole point is to
/// sit outside the root it targets — fails its first check.
///
/// The context loaders autoload what they find straight into a system prompt,
/// so a link is followed only when its TARGET is a directory the server itself
/// manages. A link planted by an agent or shipped in a cloned repo resolves
/// somewhere else and is refused.
bool resolvesInsideRoots(String path, List<String> roots) {
  if (roots.isEmpty) {
    return false;
  }
  final target = _canonicalize(path);
  if (target == null) {
    return false;
  }
  for (final root in roots) {
    final resolvedRoot = _canonicalize(root);
    if (resolvedRoot == null) {
      continue;
    }
    if (p.equals(target, resolvedRoot) || p.isWithin(resolvedRoot, target)) {
      return true;
    }
  }
  return false;
}

/// The kernel's own bound on links followed in one lookup (`MAXSYMLINKS`).
const _maxLinkHops = 40;

/// [path] with symlinks resolved, or null when it does not exist.
String? _canonicalize(String path) {
  try {
    if (FileSystemEntity.typeSync(path) == FileSystemEntityType.notFound) {
      return null;
    }
    return p.normalize(Directory(path).resolveSymbolicLinksSync());
  } on FileSystemException {
    return null;
  }
}

/// [path] with every EXISTING component resolved through symlinks, and the
/// not-yet-created tail appended verbatim.
///
/// A write/create targets a path that does not exist yet, so the whole path
/// cannot be canonicalized — but its parent chain can, and that is where an
/// escaping link would sit.
///
/// A dangling link does not exist when followed, yet a write through it
/// creates its target, so it is followed by hand instead of being taken for
/// a not-yet-created name. Throws [FileSystemException] on a link loop.
String _canonicalizeDeepest(String path) {
  final segments = <String>[];
  var current = p.normalize(path);
  var hops = 0;
  while (true) {
    final canonical = _canonicalize(current);
    if (canonical != null) {
      return segments.isEmpty
          ? canonical
          : p.normalize(p.joinAll([canonical, ...segments.reversed]));
    }
    if (FileSystemEntity.isLinkSync(current)) {
      if (++hops > _maxLinkHops) {
        throw FileSystemException('Too many levels of symbolic links', path);
      }
      // The link sits in a directory that exists, so its parent resolves.
      final linkParent = p.dirname(current);
      final base = _canonicalize(linkParent) ?? linkParent;
      current = p.join(base, Link(current).targetSync());
      continue;
    }
    final parent = p.dirname(current);
    if (parent == current) {
      // Walked to the filesystem root without finding anything that exists.
      return p.normalize(path);
    }
    segments.add(p.basename(current));
    current = parent;
  }
}

/// Human-readable list of the workspace roots for refusal messages, so the
/// agent learns where it IS allowed to look instead of retrying blind.
String describeWorkspaceRoots(
  String workspaceRoot, {
  List<String> sharedRoots = const [],
}) {
  final roots = <String>[
    p.normalize(p.absolute(workspaceRoot)),
    for (final shared in sharedRoots) p.normalize(p.absolute(shared)),
  ];
  return roots.join(', ');
}

/// Builds the refusal message for a path outside the workspace, naming the
/// accessible roots and steering the agent to `repos/` when worktrees exist —
/// without this, agents retry the original checkout path blind.
String outsideWorkspaceMessage(
  String action,
  String path, {
  required String workspaceRoot,
  List<String> sharedRoots = const [],
}) {
  final roots = describeWorkspaceRoots(workspaceRoot, sharedRoots: sharedRoots);
  final buffer = StringBuffer(
    'Refusing to $action outside the workspace: $path. '
    'Accessible roots: $roots.',
  );
  if (sharedRoots.isNotEmpty) {
    buffer.write(
      ' Repository working copies are available under `repos/` in your '
      'working directory; never operate on an original checkout.',
    );
  }
  return buffer.toString();
}

/// The largest file `read` and `edit` load whole. A bigger one is refused
/// before it is read, rather than held in the server's memory as a string.
const maxWholeFileBytes = 64 * 1024 * 1024;

/// The refusal for [action] on [path] when it is [length] bytes long.
String fileTooLargeMessage(String action, String path, int length) =>
    'File too large to $action: $path is $length bytes '
    '(the limit is ${maxWholeFileBytes ~/ (1024 * 1024)} MiB).';

/// VCS, dependency and build directories `find` and `search` neither walk
/// nor report.
const ignoredWorkspaceDirNames = {
  '.git',
  'node_modules',
  '.dart_tool',
  'build',
  '.fvm',
};

/// Recursively lists [base] without following symlinks, then additionally
/// walks direct-child symlinks of [base] that resolve inside the workspace
/// (the provisioner's `repos → ../../repos` overlay link), keeping the
/// symlinked prefix so results stay addressable from the cwd.
///
/// Without the expansion, a workspace-wide `find`/`search` from the cwd
/// silently misses every repo worktree (symlinks are never followed), which
/// pushes agents toward absolute original-checkout paths.
///
/// A directory named in [skipDirNames] is listed but never entered, so a
/// `node_modules` or `.git` tree is not walked only to be filtered out.
List<FileSystemEntity> listWorkspaceTree(
  String base, {
  required String workspaceRoot,
  required Set<String> skipDirNames,
  List<String> sharedRoots = const [],
}) {
  final entities = _listDepthFirst(base, skipDirNames);
  final result = [...entities];
  final normalizedBase = p.normalize(p.absolute(base));
  for (final entity in entities) {
    if (!isLinkLike(entity.path) ||
        !p.equals(p.dirname(entity.path), normalizedBase) ||
        skipDirNames.contains(p.basename(entity.path))) {
      continue;
    }
    final allowed = resolveInsideWorkspace(
      workspaceRoot,
      entity.path,
      sharedRoots: sharedRoots,
    );
    if (allowed == null ||
        FileSystemEntity.typeSync(entity.path) !=
            FileSystemEntityType.directory) {
      continue;
    }
    try {
      result.addAll(_listDepthFirst(entity.path, skipDirNames));
    } on FileSystemException {
      // Best-effort: an unreadable link target is skipped, not fatal.
    }
  }
  return result;
}

/// `listSync(recursive: true, followLinks: false)` of [dir] — the same
/// pre-order, each directory's entries in listing order — except that a
/// directory named in [skip] is yielded without being entered.
List<FileSystemEntity> _listDepthFirst(String dir, Set<String> skip) {
  final result = <FileSystemEntity>[];
  void walk(String path) {
    for (final entity in Directory(path).listSync(followLinks: false)) {
      result.add(entity);
      // A Windows junction lists as a Directory; the recursive listing this
      // replaces did not enter one, so neither does this.
      if (entity is Directory &&
          !skip.contains(p.basename(entity.path)) &&
          !(Platform.isWindows && isLinkLike(entity.path))) {
        walk(entity.path);
      }
    }
  }

  walk(dir);
  return result;
}

/// Whether [path] is a symlink/junction-style entry that a
/// `followLinks: false` listing would NOT have descended into — i.e. an
/// expansion candidate for [listWorkspaceTree].
///
/// `entity is Link` alone misses Windows reparse points (junctions and some
/// directory symlinks surface as `Directory` from `listSync`), which made the
/// expansion a no-op on Windows. A real directory never qualifies: it either
/// carries the link type flag or resolves to itself.
///
/// Public because the context loaders hit the same wall: a `followLinks: false`
/// listing yields a `Link` for the provisioner's overlay links
/// (`repos → ../../repos`, `AGENTS.md` → the agent's global profile, and each
/// attached skill → the workspace skills dir), so a plain `entity is Directory`
/// / `entity is File` test silently skips every one of them.
bool isLinkLike(String path) {
  if (FileSystemEntity.isLinkSync(path)) {
    return true;
  }
  if (FileSystemEntity.typeSync(path, followLinks: false) !=
      FileSystemEntityType.directory) {
    return false;
  }
  // A junction typed as a directory: it resolves somewhere OTHER than its own
  // canonical self.
  //
  // Compared against the resolved PARENT plus this basename, not against the
  // lexical absolute path — otherwise any symlinked ANCESTOR makes every real
  // directory below it look like a junction. `/var → /private/var` on macOS
  // means that is every path under a temp dir.
  try {
    final resolved = Directory(path).resolveSymbolicLinksSync();
    final parent = Directory(p.dirname(path)).resolveSymbolicLinksSync();
    return !p.equals(resolved, p.join(parent, p.basename(path)));
  } on FileSystemException {
    return false;
  }
}
