import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Package-split purity, pubspec half: a server-rail or web-safe package must
/// not DECLARE a dependency that inverts the package graph.
///
/// What a package's source may import is the `*-purity` rules in
/// .dependency-cruiser.json at the repository root (scripts/dependency_cruiser.sh).
void main() {
  // apps/cc_server lives outside packages/.
  String pubspecFor(String pkg) => pkg == 'cc_server'
      ? 'apps/cc_server/pubspec.yaml'
      : 'packages/$pkg/pubspec.yaml';

  // Pubspec-dependency guard. The import rules are the primary rail, but a
  // forbidden dependency can still be added to a package's pubspec without an
  // import yet (e.g. an IDE/`pub add` quick-fix while a bad import existed
  // transiently). Because the pub WORKSPACE resolves all member packages, such
  // a dep silently inverts the dependency direction and lets a future import
  // through `flutter analyze` unnoticed. So assert the pubspec `dependencies:`
  // AND `dependency_overrides:` carry nothing forbidden (an override is the
  // more dangerous vector: it reroutes a dep graph-wide).
  const forbiddenDeps = <String, List<String>>{
    'cc_domain': [
      'control_center',
      'cc_infra',
      'cc_host',
      'cc_persistence',
      'cc_server_core',
      'cc_rpc',
      'drift',
      'rhttp',
      'sqlite3',
      'cc_natives',
      'flutter',
    ],
    'cc_rpc': ['control_center', 'cc_natives', 'drift', 'flutter'],
    'cc_data': [
      'control_center',
      'cc_infra',
      'cc_persistence',
      'cc_host',
      'cc_server_core',
      'cc_mcp',
      'cc_natives',
      'drift',
      'sqlite3',
      'rhttp',
      'flutter',
    ],
    'cc_host': [
      'control_center',
      'cc_infra',
      'cc_persistence',
      'cc_server_core',
      'cc_mcp',
      'cc_natives',
      'rhttp',
      'drift',
      'sqlite3',
      'flutter',
    ],
    'cc_infra': [
      'control_center',
      'cc_host',
      'cc_persistence',
      'cc_server_core',
      'cc_mcp',
      'cc_data',
      'flutter',
    ],
    'cc_persistence': [
      'control_center',
      'cc_host',
      'cc_infra',
      'cc_server_core',
      'cc_mcp',
      'cc_data',
      'cc_natives',
      'flutter',
    ],
    'cc_mcp': [
      'control_center',
      'flutter',
      'cc_natives',
      'cc_persistence',
      'cc_server_core',
      'drift',
      'sqlite3',
    ],
    'cc_mcp_client': [
      'control_center',
      'flutter',
      'cc_infra',
      'cc_persistence',
      'cc_server_core',
      'cc_host',
      'cc_natives',
      'drift',
      'sqlite3',
    ],
    'cc_server_core': ['control_center', 'flutter'],
    'cc_server': ['control_center', 'cc_natives', 'flutter'],
    // The native + on-device-inference leaf: no Flutter, no app, no Drift, no
    // cc_* back-edge EXCEPT cc_domain (the inference impls implement its ports /
    // name its value objects; cc_domain is a Flutter-free pure-Dart leaf so the
    // dep never contaminates the server binary).
    'cc_natives': [
      'control_center',
      'flutter',
      'drift',
      'cc_rpc',
      'cc_host',
      'cc_infra',
      'cc_persistence',
      'cc_server_core',
      'cc_data',
    ],
  };
  final depLine = RegExp(r'^\s{2}([A-Za-z0-9_]+)\s*:');

  // Scans the named top-level block (e.g. `dependencies:` /
  // `dependency_overrides:`) and returns the immediate child keys.
  List<String> childKeysOf(List<String> lines, String block) {
    final keys = <String>[];
    var inBlock = false;
    for (final line in lines) {
      if (line.startsWith('$block:')) {
        inBlock = true;
        continue;
      }
      // Any other top-level key (no leading space) ends the block.
      if (inBlock && line.isNotEmpty && !line.startsWith(' ')) {
        break;
      }
      if (!inBlock) {
        continue;
      }
      final m = depLine.firstMatch(line);
      if (m != null) {
        keys.add(m.group(1)!);
      }
    }
    return keys;
  }

  for (final entry in forbiddenDeps.entries) {
    final pkg = entry.key;
    final forbidden = entry.value.toSet();
    test(
      '$pkg/pubspec depends on nothing forbidden (Flutter-free server rail)',
      () {
        final file = File(pubspecFor(pkg));
        expect(file.existsSync(), isTrue, reason: 'missing pubspec for $pkg');
        final lines = file.readAsLinesSync();
        // Scan `dependencies:` AND `dependency_overrides:` (NOT dev_dependencies).
        final declared = <String>[
          ...childKeysOf(lines, 'dependencies'),
          ...childKeysOf(lines, 'dependency_overrides'),
        ];
        final bad = declared.where(forbidden.contains).toList();
        expect(
          bad,
          isEmpty,
          reason:
              '$pkg/pubspec.yaml must not depend on ${forbidden.join(", ")}. '
              'Found: ${bad.join(", ")}. A forbidden dependency here inverts the '
              'package graph and links Flutter/app code into the server binary '
              '(or dart:io/drift into the web-safe layer).',
        );
      },
    );
  }
}
