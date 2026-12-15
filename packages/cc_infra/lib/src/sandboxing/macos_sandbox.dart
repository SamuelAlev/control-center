// MacosSandbox is a namespace of pure functions (profile generation, argv
// assembly). Suppress the "no instance members" hint — that's the design.
// ignore_for_file: avoid_classes_with_only_static_members

import 'dart:io';

import 'package:cc_domain/features/sandboxing/domain/sandbox_config.dart';
import 'package:cc_infra/src/process/child_process.dart';
import 'package:cc_infra/src/sandboxing/hidden_roots.dart';
import 'package:cc_infra/src/sandboxing/host_executables.dart';

/// macOS `sandbox-exec` with a generated Seatbelt profile.
///
/// Permissive-by-default (`(allow default)`) — full deny-by-default breaks
/// dyld/xpc/mach shells — then explicit denies: secret `file-read*`; write
/// reset + subpath allows with mandatory-deny even inside writable roots;
/// `file-write-unlink` on denied paths + ancestors (block rename bypass);
/// `process-exec` deny for writable-dir exec (toolchain installs re-opened)
/// and dangerous bins; `network*` only
/// proxy ports + DNS (no blanket loopback, no unix sockets).
abstract final class MacosSandbox {
  /// Shared, writable temp trees, as the kernel spells them (`/tmp` and
  /// `/var` are symlinks into `/private`).
  static const List<String> _tempRoots = [
    '/private/tmp',
    '/private/var/folders',
  ];

  /// Generates an sbpl profile string from [config].
  ///
  /// [httpProxyPort] / [socksProxyPort] carve out the in-process proxy
  /// loopback endpoints when network is restricted. [allowedExecutables]
  /// are explicit process-exec allows for the legitimate CLI binary (so
  /// the writable-dir exec block doesn't block the agent's own CLI).
  /// [readOnlyToolDirs] hold tools the sandbox installs for itself (the
  /// keychain stand-in); they sit inside writable scratch, so they get a
  /// write-deny emitted last. [sessionTmpDir] is the session's private
  /// `TMPDIR`: the only temp tree where exec and unix sockets are allowed.
  static String generateSeatbeltProfile(
    SandboxConfig config, {
    int? httpProxyPort,
    int? socksProxyPort,
    List<String> allowedExecutables = const [],
    List<String> readOnlyToolDirs = const [],
    String? sessionTmpDir,
  }) {
    final policy = config.policy;
    final lines = <String>[];
    lines.add('(version 1)');
    lines.add('(allow default)');
    lines.add('');

    final hidden = HiddenRoots.of(config);
    for (final path in config.filesystem.denyRead) {
      lines.add('(deny file-read* ${_seatbeltPath(path)})');
    }
    // Server-private trees: closed whole, their path components stat-able (so
    // `getcwd` and `realpath` work inside a re-opened worktree), and re-opened
    // for exactly what the config names inside them.
    for (final root in hidden.roots) {
      lines.add('(deny file-read* ${_seatbeltPath(root)})');
    }
    for (final dir in hidden.traversal) {
      lines.add('(allow file-read-metadata (literal "${_escape(dir)}"))');
    }
    for (final path in config.filesystem.allowRead) {
      lines.add('(allow file-read* ${_seatbeltPath(path)})');
    }
    for (final path in hidden.readable) {
      lines.add('(allow file-read* ${_seatbeltPath(path)})');
    }
    if (config.filesystem.denyRead.isNotEmpty ||
        config.filesystem.allowRead.isNotEmpty ||
        hidden.roots.isNotEmpty) {
      lines.add('');
    }

    // Read-only bind mounts (review/plan/orchestrate modes). On Linux bwrap
    // gets an explicit `--ro-bind`; on macOS the equivalent is a deny-write
    // emitted AFTER the `$HOME` allowance, because Seatbelt is
    // last-match-wins. Without this the worktree — which lives under `$HOME`
    // — stays writable to spawned commands in read-only modes.
    final readOnlyMounts = policy?.readOnlyMounts ?? const <String>[];
    if (config.filesystem.allowWrite.isNotEmpty ||
        config.filesystem.denyWrite.isNotEmpty ||
        readOnlyMounts.isNotEmpty ||
        hidden.roots.isNotEmpty) {
      lines.add('(deny file-write*)');
      for (final path in config.filesystem.allowWrite) {
        lines.add('(allow file-write* ${_seatbeltPath(path)})');
      }
      // System scratch dirs the CLI needs (temp, caches).
      for (final standby in const ['/private/tmp', '/private/var/folders']) {
        lines.add('(allow file-write* (subpath "$standby"))');
      }
      for (final literal in const [
        '/dev/null',
        '/dev/dtracehelper',
        '/dev/tty',
        '/dev/stdout',
        '/dev/stderr',
      ]) {
        lines.add('(allow file-write* (literal "$literal"))');
      }
      // The hidden trees are closed after `$HOME`, which may contain them, and
      // re-opened for the worktrees and dirs the config may write inside them.
      for (final root in hidden.roots) {
        lines.add('(deny file-write* ${_seatbeltPath(root)})');
      }
      for (final path in hidden.writable) {
        lines.add('(allow file-write* ${_seatbeltPath(path)})');
      }
      // Secrets + mandatory-deny writes.
      for (final path in config.filesystem.denyWrite) {
        lines.addAll(_denyWriteRule(path));
      }
      // Read-only mounts: deny writes to the whole mount tree.
      for (final path in readOnlyMounts) {
        lines.addAll(_denyWriteRule(path));
      }
      // The CC-managed run directory is the sanctioned writable scratch even
      // in read-only modes and it can sit *inside* a read-only mount (it is
      // `<agentDir>/.cc-runs/<sessionId>`). Re-allow it last so last-match-wins
      // keeps it writable.
      final runDir = policy?.runDir;
      if (runDir != null && runDir.isNotEmpty) {
        lines.add('(allow file-write* (subpath "${_escape(runDir)}"))');
      }
      // Same treatment for the runner's own state dirs (the CC-managed
      // `CLAUDE_CONFIG_DIR`): last-match-wins, so re-allowing them here keeps
      // them writable whatever a read-only mount or a protected-path deny
      // above happened to cover. A CLI that cannot write here cannot refresh
      // its token, and the run dies mid-turn on a 401.
      for (final dir in policy?.runnerStateDirs ?? const <String>[]) {
        if (dir.isNotEmpty) {
          lines.add('(allow file-write* (subpath "${_escape(dir)}"))');
        }
      }
      lines.add('');
    }

    // For every denied path, deny file-write-unlink on the path AND its
    // ancestor directories. This prevents `mv payload ~/.bashrc` from
    // bypassing a write-deny via rename (rename(2) triggers
    // file-write-unlink on the destination).
    final moveBlocked = <String>{};
    for (final path in config.filesystem.denyWrite) {
      if (!path.contains('*')) {
        moveBlocked.add(path);
      }
    }
    if (moveBlocked.isNotEmpty) {
      for (final path in moveBlocked) {
        lines.add('(deny file-write-unlink (subpath "${_escape(path)}"))');
        for (final ancestor in _ancestorDirectories(path)) {
          lines.add(
            '(deny file-write-unlink (literal "${_escape(ancestor)}"))',
          );
        }
      }
      // A run directory inside a protected tree (a pipeline shell step's
      // lives under the server's data directory) keeps renames and deletes
      // within itself; nothing outside it is re-opened.
      final runDir = policy?.runDir;
      if (runDir != null &&
          runDir.isNotEmpty &&
          moveBlocked.any((p) => runDir == p || runDir.startsWith('$p/'))) {
        lines.add('(allow file-write-unlink (subpath "${_escape(runDir)}"))');
      }
      lines.add('');
    }

    // A hidden root is already closed to writes, unlinks included. Renaming
    // a directory above it would move it to a path no rule names, so those
    // are refused too. Only literals: the worktrees inside stay renameable.
    final hiddenAncestors = <String>{
      for (final root in hidden.roots) ...HiddenRoots.ancestorsOf(root),
    };
    for (final dir in hiddenAncestors) {
      lines.add('(deny file-write-unlink (literal "${_escape(dir)}"))');
    }
    if (hiddenAncestors.isNotEmpty) {
      lines.add('');
    }

    // Tools other code runs: the sandbox's own (under `/private/var/folders`,
    // which every session may write, and which every later session runs) and
    // the run's tool dirs (on its `PATH`; git runs its signer from one).
    // Denied after every write and unlink allowance above, with the
    // directories above them unrenameable, so nothing in the sandbox can
    // change what they hold.
    final toolDirs = <String>{
      ...readOnlyToolDirs,
      ...?policy?.toolDirs.where((d) => d.isNotEmpty),
    };
    for (final dir in toolDirs) {
      lines.add('(deny file-write* (subpath "${_escape(dir)}"))');
      for (final ancestor in _ancestorDirectories(dir)) {
        lines.add('(deny file-write-unlink (literal "${_escape(ancestor)}"))');
      }
    }
    if (toolDirs.isNotEmpty) {
      lines.add('');
    }

    // Where the host finds the programs it runs unconfined. Their direct
    // children cannot be created, replaced, deleted or renamed, nor the
    // directories, the links on the way or the trees a linked child resolves
    // into; the directories above them cannot be renamed. Below the direct
    // children everything stays writable (an SDK's `bin/cache`). Emitted
    // after every write and unlink allowance, so nothing re-opens them.
    final hostExecutables =
        hostExecutablesUnder(config.filesystem.hostExecutables, [
          ...config.filesystem.allowWrite,
          ..._tempRoots,
          ...hidden.writable,
          ?policy?.runDir,
          ...?policy?.runnerStateDirs,
        ]);
    if (!hostExecutables.isEmpty) {
      final unrenameable = <String>{};
      for (final dir in hostExecutables.dirs) {
        final escaped = _escape(dir);
        lines.add('(deny file-write* (literal "$escaped"))');
        // A `"` cannot be written inside a `#"…"` regex; such a directory
        // keeps the literal deny only.
        if (!dir.contains('"')) {
          lines.add(
            '(deny file-write* (regex #"^${_regexEscape(dir)}/[^/]+\$"))',
          );
        }
        unrenameable.addAll(_ancestorDirectories(dir));
      }
      for (final link in hostExecutables.links) {
        lines.add('(deny file-write* (literal "${_escape(link)}"))');
        unrenameable.addAll(_ancestorDirectories(link));
      }
      for (final root in hostExecutables.installRoots) {
        lines.add('(deny file-write* ${_seatbeltPath(root)})');
        unrenameable.addAll(_ancestorDirectories(root));
      }
      for (final dir in unrenameable) {
        lines.add('(deny file-write-unlink (literal "${_escape(dir)}"))');
      }
      lines.add('');
    }

    // Writable-dir exec blocks (no running binaries from $HOME or the temp
    // dirs — closes the TOCTOU where a copied/symlinked binary bypasses
    // literal exec-denies), toolchain installs and the session's private
    // TMPDIR re-opened beneath them, then the always-dangerous binaries
    // (resolved to absolute paths). Seatbelt is last-match-wins, so the
    // dangerous denies come after those allows and can never be re-opened.
    if (config.denyExecutables.isNotEmpty ||
        config.allowedExecRoots.isNotEmpty ||
        config.toolchainExecRoots.isNotEmpty ||
        policy != null) {
      final home = policy?.homeDir;
      if (home != null && home.isNotEmpty) {
        lines.add('(deny process-exec (subpath "${_escape(home)}"))');
      }
      // The resolved spellings: the kernel matches `/private/tmp`, so a deny
      // written against `/tmp` alone never fired, and `/var/folders` (the
      // per-user TMPDIR) was not denied at all.
      for (final temp in _tempRoots) {
        lines.add('(deny process-exec (subpath "$temp"))');
      }
      if (sessionTmpDir != null && sessionTmpDir.isNotEmpty) {
        lines.add('(allow process-exec (subpath "${_escape(sessionTmpDir)}"))');
      }
      for (final root in config.toolchainExecRoots) {
        if (root.isNotEmpty) {
          lines.add('(allow process-exec (subpath "${_escape(root)}"))');
        }
      }
      // Programs the host `PATH` reaches through a link into the home
      // (`~/.local/bin/claude` → `~/.local/share/claude/versions/<v>`): the
      // kernel matches the resolved path, which no toolchain tree covers.
      // Literals, write-protected like every host executable, and ahead of
      // the dangerous denies so a link to `rm` opens nothing.
      if (home != null && home.isNotEmpty) {
        for (final program
            in config.filesystem.hostExecutables.linkedPrograms) {
          if (program.startsWith('$home/')) {
            lines.add('(allow process-exec (literal "${_escape(program)}"))');
          }
        }
      }
      for (final exePath in config.denyExecutables) {
        lines.add('(deny process-exec (literal "${_escape(exePath)}"))');
        // Also deny realpaths (symlink resolution) — the kernel matches
        // `process-exec` against the RESOLVED path, so a deny written against
        // a symlink never fires and this is the rule that does the work.
        try {
          final real = File(exePath).resolveSymbolicLinksSync();
          if (real == exePath) {
            continue;
          }
          if (_isMultiCallBinary(real, exePath)) {
            // Denying the multiplexer would take out every applet it ships.
            // Left to the command-string layer, which CAN tell them apart.
            lines.add(
              ';; skipped realpath deny for ${_escape(exePath)} → '
              '${_escape(real)} (multi-call binary; denying it would block '
              'every applet it dispatches)',
            );
            continue;
          }
          lines.add('(deny process-exec (literal "${_escape(real)}"))');
        } catch (_) {}
      }
      // Explicit allows for the legitimate CLI binary + resolved runtime
      // tools (node, python, dart, …) so the writable-dir block doesn't
      // break fnm/nvm/pyenv-managed runtimes. These are more specific than
      // the subpath deny.
      final allAllowed = <String>{
        ...allowedExecutables,
        ...config.allowedExecutables,
      };
      for (final exe in allAllowed) {
        if (exe.isNotEmpty) {
          lines.add('(allow process-exec (literal "${_escape(exe)}"))');
        }
      }
      // Operator-approved exec roots, LAST so last-match-wins beats the
      // writable-dir denies above. A `subpath` (not `literal`) is the point:
      // the grant covers a whole worktree, so a repo's `node_modules/.bin`
      // tools work without the operator naming each one — and so does anything
      // else under it, which is the widening the confirmation asked about.
      for (final root in config.allowedExecRoots) {
        if (root.isNotEmpty) {
          lines.add('(allow process-exec (subpath "${_escape(root)}"))');
        }
      }
      // The run's tool dirs: executable, and (above) never writable.
      for (final dir in policy?.toolDirs ?? const <String>[]) {
        if (dir.isNotEmpty) {
          lines.add('(allow process-exec (subpath "${_escape(dir)}"))');
        }
      }
      lines.add('');
    }

    if (config.network.isRestricted) {
      lines.add('(deny network*)');
      // Permit local binding, not every network operation with a local IP:
      // `network* (local ip)` also admits outbound connections and lets a
      // child bypass the proxies by clearing its environment.
      lines.add('(allow network-bind (local ip))');
      if (httpProxyPort != null) {
        lines.add('(allow network* (remote tcp "localhost:$httpProxyPort"))');
      }
      if (socksProxyPort != null) {
        lines.add('(allow network* (remote tcp "localhost:$socksProxyPort"))');
      }
      // The server's own agent endpoint (MCP, the agent run gateway) is
      // reachable only on the explicitly registered loopback ports.
      for (final port in config.network.loopbackPorts) {
        lines.add('(allow network* (remote tcp "localhost:$port"))');
      }
      // DNS resolution via macOS mDNSResponder.
      lines.add(
        '(allow network-outbound (literal "/private/var/run/mDNSResponder"))',
      );
      // Unix sockets only inside the session's private TMPDIR: tsx's IPC pipe
      // and Chrome's singleton socket live there. Every other socket, the
      // user's SSH agent included, stays unreachable.
      if (sessionTmpDir != null && sessionTmpDir.isNotEmpty) {
        final dir = _escape(sessionTmpDir);
        lines.add(
          '(allow network-bind network-inbound '
          '(local unix-socket (subpath "$dir")))',
        );
        lines.add(
          '(allow network-outbound (remote unix-socket (subpath "$dir")))',
        );
      }
      // Explicit deny for container/runtime sockets (belt-and-suspenders —
      // they're already blocked by the blanket deny + removal of the
      // unix-socket allow).
      for (final sock in const [
        '/var/run/docker.sock',
        '/var/run/colima.sock',
        '/var/run/lima.sock',
        '/private/var/run/docker.sock',
        '/private/var/run/colima.sock',
      ]) {
        lines.add('(deny network-outbound (literal "$sock"))');
      }
      lines.add('');
    }

    return lines.join('\n');
  }

  /// The `security` every sandboxed process finds first on `PATH`.
  ///
  /// The profile denies `~/Library/Keychains`, and the real tool takes
  /// 0.3–2.7 s to fail against that deny. Claude Code (2.1.x) gives its
  /// keychain write 2 s and treats a TIMEOUT as transient, which skips its
  /// `.credentials.json` fallback. A refresh that lands on a slow failure
  /// therefore drops a token pair the server has already rotated, and the
  /// account stays signed out until someone logs in again (roughly daily). Answering
  /// at once, with the codes the CLI reads as "no item" (44) and "write failed,
  /// use the file" (1), keeps every renewal in the account's config dir.
  /// Everything that is not a login-keychain password call (certificates,
  /// trust settings) still reaches the real tool.
  static const String keychainStandIn = r'''#!/bin/sh
# Control Center macOS sandbox: the login keychain is denied in here. Answer
# its password calls at once so callers fall back instead of timing out.
case "$1" in
  find-generic-password|delete-generic-password|find-internet-password|delete-internet-password) exit 44 ;;
  add-generic-password|add-internet-password|show-keychain-info) exit 1 ;;
  -i) cat >/dev/null; exit 1 ;;
esac
exec /usr/bin/security "$@"
''';

  /// Installs [keychainStandIn] as `<profilesDir>/bin/security` and returns
  /// that directory, resolved (Seatbelt matches real paths; `/var` is a link).
  static String installKeychainStandIn(Directory profilesDir) =>
      _installTool(profilesDir, 'security', keychainStandIn);

  /// Rewritten whenever its content differs, through a rename so a concurrent
  /// spawn never runs a half-written script.
  static String _installTool(
    Directory profilesDir,
    String name,
    String content,
  ) {
    final dir = Directory('${profilesDir.path}/bin')
      ..createSync(recursive: true);
    final file = File('${dir.path}/$name');
    final current = file.existsSync() ? file.readAsStringSync() : null;
    if (current != content) {
      final tmp = File('${dir.path}/.$name.$pid.tmp')
        ..writeAsStringSync(content, flush: true);
      ChildProcess.runSync('/bin/chmod', ['755', tmp.path]);
      tmp.renameSync(file.path);
    }
    return dir.resolveSymbolicLinksSync();
  }

  /// Builds the argv used to invoke a sandboxed command via `sandbox-exec`.
  /// The profile is written to a temp file under [profilesDir] and its path
  /// is returned alongside the argv so the caller can clean it up.
  static MacosWrapResult wrapCommand({
    required SandboxConfig config,
    required List<String> argv,
    required Directory profilesDir,
    String? workingDirectory,
    int? httpProxyPort,
    int? socksProxyPort,
    String binShell = '/bin/bash',
    String? sessionTmpDir,
  }) {
    if (!profilesDir.existsSync()) {
      profilesDir.createSync(recursive: true);
    }
    final toolDir = installKeychainStandIn(profilesDir);
    // The legitimate CLI binary gets an explicit exec allow so the
    // writable-dir exec block doesn't block it.
    // Its resolved path too: the kernel matches an exec rule against the
    // RESOLVED path. A CLI reached through a link (Claude Code's installer
    // links `~/.local/bin/claude` to `~/.local/share/claude/versions/<v>`)
    // was otherwise refused by the `$HOME` exec deny, since only the link's
    // own directory is a toolchain tree.
    final allowedExecutables = <String>[
      if (argv.isNotEmpty) ...{argv.first, _resolvedOrSame(argv.first)},
      binShell,
      '$toolDir/security',
    ];
    final profile = generateSeatbeltProfile(
      config,
      httpProxyPort: httpProxyPort,
      socksProxyPort: socksProxyPort,
      allowedExecutables: allowedExecutables,
      readOnlyToolDirs: [toolDir],
      sessionTmpDir: sessionTmpDir,
    );
    final profileFile = File(
      '${profilesDir.path}/sandbox-${config.sessionId}.sb',
    );
    profileFile.writeAsStringSync(profile);

    final inner = _shellQuote(argv);
    final cd = workingDirectory == null
        ? ''
        : 'cd ${_shellQuote([workingDirectory])} && ';
    final path = 'PATH=${_shellQuote([toolDir])}:"\$PATH"; export PATH; ';
    // Set here, not in the caller's environment, so no env merge can point
    // the session back at a temp dir the profile keeps closed.
    final tmp = sessionTmpDir == null
        ? ''
        : 'TMPDIR=${_quoteOne(sessionTmpDir)}; export TMPDIR; ';
    final wrapped = <String>[
      '-f',
      profileFile.path,
      binShell,
      '-c',
      '$path$tmp$cd$inner',
    ];
    return MacosWrapResult(
      executable: '/usr/bin/sandbox-exec',
      argv: wrapped,
      profilePath: profileFile.path,
    );
  }

  /// Returns a seatbelt deny rule for a write-denied path. Glob patterns
  /// (`**/...`) are converted to regex rules; literal paths use subpath.
  static List<String> _denyWriteRule(String path) {
    if (path.contains('*')) {
      final regex = _globToSeatbeltRegex(path);
      if (regex != null) {
        return ['(deny file-write* (regex #"$regex"))'];
      }
    }
    return ['(deny file-write* ${_seatbeltPath(path)})'];
  }

  /// Converts a glob pattern to a seatbelt-flavoured POSIX regex string.
  /// `**` → `.*`, `*` → `[^/]*`, other chars are escaped.
  static String? _globToSeatbeltRegex(String glob) {
    final buf = StringBuffer();
    var i = 0;
    while (i < glob.length) {
      final c = glob[i];
      if (c == '*' && i + 1 < glob.length && glob[i + 1] == '*') {
        buf.write('.*');
        i += 2;
        // Skip optional trailing /.
        if (i < glob.length && glob[i] == '/') {
          i++;
        }
      } else if (c == '*') {
        buf.write('[^/]*');
        i++;
      } else if (RegExp(r'[.+?^${}()|[\]\\]').hasMatch(c)) {
        buf.write('\\$c');
        i++;
      } else {
        buf.write(c);
        i++;
      }
    }
    return '^${buf.toString()}\$';
  }

  /// [path] as a literal inside a Seatbelt regex.
  static String _regexEscape(String path) =>
      path.replaceAllMapped(RegExp(r'[.+?*^${}()|[\]\\]'), (m) => '\\${m[0]}');

  /// Returns all ancestor directories of [path] (not including `/` or `.`).
  /// E.g. `/Users/foo/.bashrc` → `['/Users/foo', '/Users']`.
  static List<String> _ancestorDirectories(String path) {
    final ancestors = <String>[];
    var current = File(path).parent.path;
    while (current != '/' && current != '.') {
      ancestors.add(current);
      final parent = Directory(current).parent.path;
      if (parent == current) {
        break;
      }
      current = parent;
    }
    return ancestors;
  }

  /// How many sibling links must resolve to the same target before it is
  /// treated as a multi-call multiplexer rather than a renamed single binary.
  static const int _multiCallSiblingThreshold = 3;

  /// Whether [realPath], reached through [viaPath], is a multi-call
  /// ("busybox-style") binary: ONE executable that dispatches on `argv[0]`,
  /// with a symlink per applet.
  ///
  /// This has to be detected because Seatbelt matches `process-exec` against
  /// the resolved path and has no `argv[0]` predicate — so on such a build
  /// `dd` and `cat` are not two rules, they are one. Nix ships coreutils 9.x
  /// this way: `rm`, `dd` AND `chroot` all resolve to `…/bin/coreutils`, and
  /// denying that realpath blocked every applet the package ships (`cat`,
  /// `echo`, `env`, `dirname`, `chmod`, `mkdir`, `head`, …) — roughly a
  /// hundred commands, to deny three. An agent could not run `ls`.
  ///
  /// The exec layer is defense-in-depth here, not the control: `CommandPolicy`
  /// matches the command STRING (`rm -rf /`, `dd if=`, `chroot`) and tells
  /// `dd if=…` from `cat foo`, which no exec rule on this host can do.
  static bool _isMultiCallBinary(String realPath, String viaPath) {
    // A same-named target is an ordinary symlink farm (`/usr/bin/rm` →
    // `/opt/…/bin/rm`), never a multiplexer — deny the realpath as before.
    if (_basename(realPath) == _basename(viaPath)) {
      return false;
    }
    // Names differ. Count how many siblings resolve to the same target: a
    // multiplexer has one link per applet, a renamed single binary (Homebrew's
    // `grm`) has none.
    var aliases = 0;
    try {
      for (final entry in Directory(
        File(realPath).parent.path,
      ).listSync(followLinks: false)) {
        if (entry is! Link) {
          continue;
        }
        try {
          if (entry.resolveSymbolicLinksSync() == realPath) {
            aliases++;
            if (aliases >= _multiCallSiblingThreshold) {
              return true;
            }
          }
        } on Object {
          // Dangling link — evidence neither way.
        }
      }
    } on Object {
      // Unreadable directory, and the names already differ. Skip the deny:
      // a wrong "skip" falls through to the command-string layer that catches
      // these anyway, while a wrong "deny" silently removes an unknown number
      // of unrelated commands — the exact failure this guard exists to stop.
      return true;
    }
    return false;
  }

  static String _basename(String path) {
    final i = path.lastIndexOf('/');
    return i < 0 ? path : path.substring(i + 1);
  }

  static String _seatbeltPath(String path) {
    // sbpl path predicates: `subpath` matches a directory tree, `literal`
    // matches an exact file. We prefer the filesystem-truth answer (if the
    // path exists, ask whether it's a directory). For non-existent paths,
    // prefer subpath (broader match — safer for deny rules).
    if (path.endsWith('/')) {
      return '(subpath "${_escape(path)}")';
    }
    try {
      final stat = FileSystemEntity.typeSync(path, followLinks: false);
      if (stat == FileSystemEntityType.directory) {
        return '(subpath "${_escape(path)}")';
      }
      if (stat == FileSystemEntityType.file) {
        return '(literal "${_escape(path)}")';
      }
    } catch (_) {}
    return '(subpath "${_escape(path)}")';
  }

  static String _escape(String s) =>
      s.replaceAll(r'\', r'\\').replaceAll('"', r'\"');

  /// [path] with every symlink followed, or [path] when it cannot be read.
  static String _resolvedOrSame(String path) {
    try {
      return File(path).resolveSymbolicLinksSync();
    } on FileSystemException {
      return path;
    }
  }

  static String _shellQuote(List<String> argv) {
    return argv.map(_quoteOne).join(' ');
  }

  static String _quoteOne(String s) {
    if (s.isEmpty) {
      return "''";
    }
    if (RegExp(r'^[A-Za-z0-9_\-./=:@%+,]+$').hasMatch(s)) {
      return s;
    }
    return "'${s.replaceAll("'", r"'\''")}'";
  }
}

/// Result of [MacosSandbox.wrapCommand].
class MacosWrapResult {
  /// Creates a [MacosWrapResult].
  const MacosWrapResult({
    required this.executable,
    required this.argv,
    required this.profilePath,
  });

  /// Executable to spawn (always `/usr/bin/sandbox-exec`).
  final String executable;

  /// Argv list passed to [Process.start].
  final List<String> argv;

  /// Path to the generated Seatbelt profile file. The caller should delete
  /// it when the session ends.
  final String profilePath;
}
