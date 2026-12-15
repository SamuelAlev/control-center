import 'dart:io';

import 'package:cc_domain/features/sandboxing/domain/sandbox_config.dart';
import 'package:cc_domain/features/sandboxing/domain/sandbox_policy.dart';
import 'package:cc_infra/src/sandboxing/macos_sandbox.dart';
import 'package:test/test.dart';

/// Pins the order of the Seatbelt `process-exec` rules. Seatbelt is
/// last-match-wins, so the order is the policy: toolchain trees re-open the
/// `$HOME` exec deny, and the always-dangerous denies after them keep `rm` and
/// `sudo` closed even when one sits inside a toolchain tree.
void main() {
  const home = '/Users/agent';
  const toolchain = '$home/.cargo/bin';
  const dangerous = '$home/.cargo/bin/rm';

  final profile = MacosSandbox.generateSeatbeltProfile(
    const SandboxConfig(
      sessionId: 's',
      network: NetworkConfig(),
      filesystem: FilesystemConfig(),
      denyExecutables: [dangerous],
      toolchainExecRoots: [toolchain],
      policy: SandboxPolicySpec(
        sessionId: 's',
        denyRead: [],
        allowWrite: [],
        denyWrite: [],
        denyExecutables: [],
        allowedDomains: [],
        deniedDomains: [],
        networkOn: false,
        homeDir: home,
      ),
    ),
  );

  int line(String rule) {
    final index = profile.split('\n').indexOf(rule);
    expect(index, isNot(-1), reason: 'missing rule: $rule');
    return index;
  }

  test('a toolchain allow follows the home exec deny', () {
    expect(
      line('(allow process-exec (subpath "$toolchain"))'),
      greaterThan(line('(deny process-exec (subpath "$home"))')),
    );
  });

  test('dangerous denies follow the toolchain allows', () {
    expect(
      line('(deny process-exec (literal "$dangerous"))'),
      greaterThan(line('(allow process-exec (subpath "$toolchain"))')),
    );
  });

  test('a linked host program is allowed before the dangerous denies', () {
    const linked = '$home/.local/share/tool/versions/1.0.0';
    final lines = MacosSandbox.generateSeatbeltProfile(
      const SandboxConfig(
        sessionId: 's',
        network: NetworkConfig(),
        filesystem: FilesystemConfig(
          hostExecutables: HostExecutableDirs(
            linkedPrograms: [linked, '/opt/elsewhere/tool'],
          ),
        ),
        denyExecutables: [dangerous],
        policy: SandboxPolicySpec(
          sessionId: 's',
          denyRead: [],
          allowWrite: [],
          denyWrite: [],
          denyExecutables: [],
          allowedDomains: [],
          deniedDomains: [],
          networkOn: false,
          homeDir: home,
        ),
      ),
    ).split('\n');
    final allow = lines.indexOf('(allow process-exec (literal "$linked"))');
    expect(
      allow,
      greaterThan(lines.indexOf('(deny process-exec (subpath "$home"))')),
    );
    expect(
      allow,
      lessThan(lines.indexOf('(deny process-exec (literal "$dangerous"))')),
    );
    expect(lines.join('\n'), isNot(contains('/opt/elsewhere/tool')));
  });

  test('a CLI reached through a link under home runs in the sandbox', () async {
    // Claude Code's installer: `~/.local/bin/claude` links to
    // `~/.local/share/claude/versions/<v>`. The kernel matches the resolved
    // path, which no toolchain tree covers.
    final home = Directory(
      Directory.systemTemp
          .createTempSync('cc-linked-cli-')
          .resolveSymbolicLinksSync(),
    );
    addTearDown(() => home.deleteSync(recursive: true));
    final target = File('${home.path}/.local/share/tool/versions/1.0.0')
      ..createSync(recursive: true)
      ..writeAsStringSync('#!/bin/sh\necho "\$1"\n');
    Process.runSync('/bin/chmod', ['755', target.path]);
    final link = Link('${home.path}/.local/bin/tool')
      ..createSync(target.path, recursive: true);

    final wrap = MacosSandbox.wrapCommand(
      config: SandboxConfig(
        sessionId: 'linked',
        network: const NetworkConfig(),
        filesystem: const FilesystemConfig(),
        toolchainExecRoots: ['${home.path}/.local/bin'],
        policy: SandboxPolicySpec(
          sessionId: 'linked',
          denyRead: const [],
          allowWrite: const [],
          denyWrite: const [],
          denyExecutables: const [],
          allowedDomains: const [],
          deniedDomains: const [],
          networkOn: false,
          homeDir: home.path,
        ),
      ),
      argv: [link.path, 'ran'],
      profilesDir: Directory('${home.path}/profiles'),
    );
    final profile = File(wrap.profilePath).readAsStringSync();
    expect(
      profile,
      contains('(deny process-exec (subpath "${home.path}"))'),
      reason: 'the deny this allow has to get past',
    );
    final result = await Process.run(wrap.executable, wrap.argv);
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect('${result.stdout}'.trim(), 'ran');
  }, testOn: 'mac-os');
}
