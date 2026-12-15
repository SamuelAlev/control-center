@TestOn('!windows')
library;

import 'dart:io';

import 'package:cc_infra/src/process/child_process.dart';
import 'package:cc_infra/src/process/executable_search_path.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// A server started from Finder has `/usr/bin:/bin` for a `PATH`. A resolved
/// CLI that is a `#!/usr/bin/env node` script must still find its `node`.
void main() {
  late Directory root;

  setUp(() => root = Directory.systemTemp.createTempSync('cc-search-path-'));
  tearDown(() => root.deleteSync(recursive: true));

  String script(String dir, String name, String content) {
    final file = File(p.join(root.path, dir, name))
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
    Process.runSync('/bin/chmod', ['755', file.path]);
    return file.path;
  }

  test('appends the executable directory, after what PATH already has', () {
    final cli = script('fnm/bin', 'tool', '#!/bin/sh\n');
    expect(
      executableSearchPath(cli, path: '/usr/bin:/bin'),
      '/usr/bin:/bin:${p.dirname(cli)}',
    );
  });

  test('leaves PATH alone when it already reaches the directory', () {
    final cli = script('bin', 'tool', '#!/bin/sh\n');
    final path = '${p.dirname(cli)}:/usr/bin';
    expect(executableSearchPath(cli, path: path), path);
  });

  test('leaves PATH alone for a bare name', () {
    expect(executableSearchPath('claude', path: '/usr/bin'), '/usr/bin');
  });

  test('an env-shebang script starts with only the launcher PATH', () async {
    // The interpreter sits beside the script, as fnm and nvm install it.
    script('fnm/bin', 'cc-test-interp', '#!/bin/sh\necho ran "\$1"\n');
    final cli = script('fnm/bin', 'tool', '#!/usr/bin/env cc-test-interp\n');

    final bare = await Process.run(
      cli,
      const [],
      environment: const {'PATH': '/usr/bin:/bin'},
      includeParentEnvironment: false,
    );
    expect(bare.exitCode, 127, reason: 'the failure this guards against');

    final result = await ChildProcess.run(
      cli,
      const [],
      environment: const {'PATH': '/usr/bin:/bin'},
    );
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect('${result.stdout}'.trim(), 'ran $cli');
  });

  test(
    'a child with no base environment keeps the PATH it was given',
    () async {
      script('fnm/bin', 'cc-test-interp', '#!/bin/sh\necho ran\n');
      final cli = script('fnm/bin', 'tool', '#!/usr/bin/env cc-test-interp\n');
      final result = await ChildProcess.run(
        cli,
        const [],
        environment: const {'PATH': '/usr/bin:/bin'},
        inheritBase: false,
      );
      expect(result.exitCode, 127);
    },
  );

  test(
    'withExecutableSearchPath returns the same map when nothing changes',
    () {
      final env = {'PATH': '/usr/bin', 'A': 'b'};
      expect(identical(withExecutableSearchPath(env, 'claude'), env), isTrue);
      final cli = script('bin', 'tool', '#!/bin/sh\n');
      expect(withExecutableSearchPath(env, cli), {
        'PATH': '/usr/bin:${p.dirname(cli)}',
        'A': 'b',
      });
    },
  );
}
