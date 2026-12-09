import 'dart:io';

import 'package:test/test.dart';

/// CI ratchet for commit identity (CLAUDE.md, "Commit identity is decided in
/// one place"): `AgentCommitIdentity` is the only code that names the
/// `GIT_AUTHOR_*` / `GIT_COMMITTER_*` identity variables. Anything else that
/// sets them would author or commit as someone the policy did not choose.
///
/// Scans every Dart library in the repository (`lib`, `apps/*/lib`,
/// `apps/*/bin`, `packages/*/lib`), whole-line comments excluded. The
/// allowlist is shrink-only: an entry that no longer names a variable fails.
void main() {
  final root = _repoRoot();
  final sources = _sources(root);

  test('the scan covers the repository', () {
    expect(sources, isNotEmpty);
    expect(sources.keys, contains(_identityFile));
  });

  test('only AgentCommitIdentity names the git identity variables', () {
    final offenders = [
      for (final MapEntry(key: path, value: text) in sources.entries)
        if (!_allowlist.containsKey(path))
          for (final m in _identityVariable.allMatches(text)) '$path: ${m[0]}',
    ];
    expect(
      offenders,
      isEmpty,
      reason:
          'Resolve the commit identity through AgentCommitIdentities and '
          'apply AgentCommitIdentity; set no GIT_AUTHOR_*/GIT_COMMITTER_* '
          'anywhere else:\n${offenders.join('\n')}',
    );
  });

  test('every allowlist entry still names a variable (shrink-only)', () {
    final stale = [
      for (final path in _allowlist.keys)
        if (!_identityVariable.hasMatch(sources[path] ?? '')) path,
    ];
    expect(
      stale,
      isEmpty,
      reason:
          'These allowlisted files no longer name an identity variable; '
          'remove them from the allowlist:\n${stale.join('\n')}',
    );
  });

  test('the detector', () {
    expect(_identityVariable.hasMatch("'GIT_AUTHOR_NAME': name"), isTrue);
    expect(_identityVariable.hasMatch("env['GIT_COMMITTER_EMAIL']"), isTrue);
    expect(_identityVariable.hasMatch('GIT_COMMITTER_DATE'), isFalse);
  });
}

/// The four identity variables (`GIT_COMMITTER_DATE` is not an identity).
final RegExp _identityVariable = RegExp(
  r'\bGIT_(?:AUTHOR|COMMITTER)_(?:NAME|EMAIL)\b',
);

const String _identityFile =
    'packages/cc_domain/lib/features/dispatch/domain/value_objects/'
    'agent_commit_identity.dart';

const Map<String, String> _allowlist = {
  _identityFile:
      'AgentCommitIdentity: the one place a commit identity is '
      'turned into git environment.',
};

Directory _repoRoot() {
  var dir = Directory.current.absolute;
  while (true) {
    if (File('${dir.path}/packages/cc_server_core/pubspec.yaml').existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      throw StateError('repo root not found from ${Directory.current.path}');
    }
    dir = parent;
  }
}

/// Repo-relative path → source with whole-line comments removed.
Map<String, String> _sources(Directory root) {
  final roots = <String>['lib'];
  for (final parent in const ['apps', 'packages']) {
    final dir = Directory('${root.path}/$parent');
    for (final child in dir.listSync().whereType<Directory>()) {
      final name = child.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      roots.add('$parent/$name/lib');
      if (parent == 'apps') {
        roots.add('$parent/$name/bin');
      }
    }
  }
  final out = <String, String>{};
  for (final rel in roots) {
    final dir = Directory('${root.path}/$rel');
    if (!dir.existsSync()) {
      continue;
    }
    for (final entity in dir.listSync(recursive: true, followLinks: false)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final path = entity.path
          .substring(root.path.length + 1)
          .replaceAll(r'\', '/');
      if (path.endsWith('.g.dart') || path.endsWith('.freezed.dart')) {
        continue;
      }
      out[path] = entity
          .readAsLinesSync()
          .where((line) => !line.trimLeft().startsWith('//'))
          .join('\n');
    }
  }
  return out;
}
