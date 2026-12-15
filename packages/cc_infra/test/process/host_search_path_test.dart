@TestOn('!windows')
library;

import 'dart:io';

import 'package:cc_domain/features/sandboxing/domain/child_environment.dart';
import 'package:cc_infra/src/process/child_process.dart';
import 'package:cc_infra/src/process/host_search_path.dart';
import 'package:test/test.dart';

/// A server started from Finder has `/usr/bin:/bin:/usr/sbin:/sbin`. The
/// owner's shell knows where Homebrew, a version manager and their own
/// scripts live.
void main() {
  // `/bin/sh` because the shell named in SHELL is only used when it exists,
  // and a Linux machine need not have zsh.
  const launcher = {
    'PATH': '/usr/bin:/bin:/usr/sbin:/sbin',
    'HOME': '/Users/owner',
    'SHELL': '/bin/sh',
  };

  tearDown(() => ChildEnvironment.hostSearchPath = null);

  test('mergeSearchPaths keeps the first order and drops relatives', () {
    expect(
      mergeSearchPaths('/opt/homebrew/bin:/usr/bin::bin:.', '/usr/bin:/sbin'),
      '/opt/homebrew/bin:/usr/bin:/sbin',
    );
  });

  test('the shell PATH comes first, then what the server already had', () async {
    // Checked after the call: a failure thrown inside the reader would be
    // taken for a shell that could not run.
    String? asked;
    final adopted = await adoptShellSearchPath(
      environment: launcher,
      readShellPath: (shell, _) async {
        asked = shell;
        return '/Users/owner/.local/bin:/opt/homebrew/bin:/usr/bin:/bin';
      },
    );
    expect(asked, '/bin/sh');
    expect(
      adopted,
      '/Users/owner/.local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',
    );
    expect(hostSearchPath(), adopted);
  });

  test(
    'every child environment inherits it; an explicit PATH still wins',
    () async {
      await adoptShellSearchPath(
        environment: launcher,
        readShellPath: (_, _) async => '/opt/homebrew/bin:/usr/bin',
      );
      expect(
        ChildEnvironment.build(launcher)['PATH'],
        '/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',
      );
      expect(
        ChildEnvironment.build(launcher, overrides: {'PATH': '/x'})['PATH'],
        '/x',
      );
      expect(
        ChildEnvironment.build(launcher, inheritBase: false),
        isNot(contains('PATH')),
      );
    },
  );

  test('a server started from a shell keeps its PATH', () async {
    var asked = false;
    final adopted = await adoptShellSearchPath(
      environment: {...launcher, 'SHLVL': '1'},
      readShellPath: (_, _) async {
        asked = true;
        return '/opt/homebrew/bin';
      },
    );
    expect(adopted, isNull);
    expect(asked, isFalse);
    expect(ChildEnvironment.hostSearchPath, isNull);
  });

  test('a shell that fails or stays silent changes nothing', () async {
    expect(
      await adoptShellSearchPath(
        environment: launcher,
        readShellPath: (_, _) async => null,
      ),
      isNull,
    );
    expect(
      await adoptShellSearchPath(
        environment: launcher,
        readShellPath: (_, _) => throw const ProcessException('zsh', []),
      ),
      isNull,
    );
    expect(ChildEnvironment.hostSearchPath, isNull);
  });

  test(
    'an unknown or missing SHELL falls back to the platform shell',
    () async {
      String? used;
      await adoptShellSearchPath(
        environment: {...launcher, 'SHELL': '/usr/sbin/nologin'},
        readShellPath: (shell, _) async {
          used = shell;
          return null;
        },
      );
      expect(used, Platform.isMacOS ? '/bin/zsh' : '/bin/bash');
    },
  );

  test(
    'reads the PATH a real login shell builds from its startup files',
    () async {
      // A scratch home whose startup files add a directory, as `brew shellenv`
      // or a version manager does, and print noise around it.
      final home = Directory.systemTemp.createTempSync('cc-shell-home-');
      addTearDown(() => home.deleteSync(recursive: true));
      const added = '/opt/cc-test-tools/bin';
      for (final rc in ['.bash_profile', '.zshrc']) {
        File('${home.path}/$rc').writeAsStringSync(
          'echo "welcome back"\nexport PATH="$added:\$PATH"\n',
        );
      }
      final shell = Platform.isMacOS ? '/bin/zsh' : '/bin/bash';
      // The real reader runs through ChildProcess, which reads HOME from the
      // host; point the shell at the scratch home through ZDOTDIR/HOME instead.
      final result = await ChildProcess.run(
        shell,
        ['-ilc', '/bin/sh -c \'printf "__M__%s__M__" "\$PATH"\''],
        environment: {
          'HOME': home.path,
          'ZDOTDIR': home.path,
          'PATH': '/usr/bin:/bin',
        },
        inheritBase: false,
      );
      final out = '${result.stdout}';
      final path = out.substring(
        out.indexOf('__M__') + 5,
        out.lastIndexOf('__M__'),
      );
      expect(path.split(':'), contains(added));
      expect(
        out,
        contains('welcome back'),
        reason: 'noise is outside the markers',
      );
    },
  );
}
