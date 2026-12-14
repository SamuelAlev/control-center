import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Hard-boundary ratchet for the thin-client exodus.
///
/// The end state: `lib/` (the desktop/web Flutter app) holds ONLY presentation
/// + thin-client wiring; ALL backend/data/infra/native code lives in the
/// `packages/cc_*` packages and runs in the server.
///
/// What `lib/` may IMPORT (no dart:ffi, drift, sqlite, cc_persistence,
/// cc_server_core, cc_host, cc_mcp, rhttp, cc_infra, ...) is the `client-no-*`
/// rules in .dependency-cruiser.json at the repository root
/// (scripts/dependency_cruiser.sh). This test keeps the two checks that read
/// code rather than imports.
///
/// Each metric is a RATCHET: the count must EQUAL the recorded baseline, so a
/// new backend leak fails CI immediately. NEVER raise a baseline to make a
/// leak pass: move the code into a package instead.
void main() {
  final libFiles = Directory('lib')
      .listSync(recursive: true, followLinks: false)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .toList();

  // (label, matcher, baseline, why-it's-backend)
  final ratchets = <({String label, bool Function(String) match, int baseline, String why})>[
    (
      label: 'repository IMPLEMENTATIONS (class X implements YRepository)',
      match: (s) =>
          RegExp(r'class\s+\w+\s+implements\s+\w*Repository').hasMatch(s),
      baseline: 0,
      why:
          'Repository implementations are the data layer — they belong in '
          'cc_data / cc_persistence / cc_infra. RpcCacheRepository and '
          'KeyValueSiteAllowlistRepository now live in cc_data. Do not raise '
          'this baseline to admit a lib/ impl.',
    ),
    (
      label: 'Process.run / runSync / start (process execution)',
      match: (s) => RegExp(r'Process\.(run|runSync|start)\(').hasMatch(s),
      baseline: 0,
      why:
          'Process execution belongs in cc_server / cc_infra. NativeEditorLauncher, '
          'RevealInFileManager, CcServerProcess and the Tailscale CLI now live in '
          'cc_infra. The former leak pr_review/.../pr_doc_agent.dart was UNWIRED '
          'dead code and was DELETED rather than have an unused server RPC op built '
          'for it. Do not raise this baseline.',
    ),
  ];

  test('the ratchets scan the app library', () {
    expect(libFiles, isNotEmpty, reason: 'No Dart files found under lib/.');
  });

  for (final r in ratchets) {
    test('lib/ backend ratchet: ${r.label} == ${r.baseline}', () {
      final hits = <String>[];
      for (final f in libFiles) {
        if (r.match(f.readAsStringSync())) {
          hits.add(f.path);
        }
      }
      // Exact, not <=: a removed leak must lower the baseline in the same
      // change, so the ratchet only ever tightens.
      expect(
        hits.length,
        r.baseline,
        reason:
            '${r.label}: found ${hits.length} (baseline ${r.baseline}). ${r.why}\n'
            'If you ADDED one, move it into a package instead. If you REMOVED '
            'one, lower the baseline in this test.\nFiles:\n${hits.join("\n")}',
      );
    });
  }
}
