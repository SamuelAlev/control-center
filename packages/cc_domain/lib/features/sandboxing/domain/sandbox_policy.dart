import 'package:cc_domain/core/domain/value_objects/sandbox_spec.dart';
import 'package:cc_domain/features/dispatch/domain/modes/mode_capability_profile.dart';
import 'package:cc_domain/features/sandboxing/domain/network_baseline.dart';

/// Resolved, pure-data sandbox policy. Produced by [SandboxPolicyResolver]
/// (pure Dart, no `dart:io`) and materialized into a platform `SandboxConfig`
/// by the infra layer's `SandboxConfigBuilder`.
///
/// Everything the infra materializer needs to build a Seatbelt profile or
/// bwrap argv is here: the per-session filesystem/network/exec rules plus
/// the `homeDir`/`runDir` anchors the platform-specific mandatory-deny and
/// recursive emitters expand against.
class SandboxPolicySpec {
  /// Creates a [SandboxPolicySpec].
  const SandboxPolicySpec({
    required this.sessionId,
    required this.denyRead,
    required this.allowWrite,
    required this.denyWrite,
    required this.denyExecutables,
    required this.allowedDomains,
    required this.deniedDomains,
    required this.networkOn,
    this.readOnlyMounts = const [],
    this.homeDir,
    this.runDir,
    this.runnerStateDirs = const [],
    this.execGrantRoots = const [],
    this.toolDirs = const [],
    this.loopbackPorts = const [],
    this.environmentScope,
  });

  /// Sandbox session id.
  final String sessionId;

  /// Absolute paths denied for read (secrets: `~/.ssh`, `~/.aws`, …).
  final List<String> denyRead;

  /// Writable roots (bind mounts in chat; HOME + /tmp + run-dir in all
  /// modes). Read-only modes add no bind-mount writes.
  final List<String> allowWrite;

  /// Glob patterns denied for write (secrets: `**/.env`, `**/*.key`, …).
  final List<String> denyWrite;

  /// Single-token binary names that are always dangerous at any invocation
  /// (`rm`, `dd`, `chroot`, …). Resolved to absolute paths + denied at the
  /// exec level by the infra materializer.
  final List<String> denyExecutables;

  /// Domains allowed when [networkOn] is true.
  final List<String> allowedDomains;

  /// Domains always denied (metadata APIs, telemetry).
  final List<String> deniedDomains;

  /// Whether network access is on at all.
  final bool networkOn;

  /// Paths mounted read-only (visible but not writable) — the worktree
  /// bind mounts in review/plan/orchestrate modes.
  ///
  /// Both platform materializers consume this, in a specific order:
  /// Linux bwrap emits `--ro-bind` *after* the writable binds (last-mount-wins),
  /// and macOS Seatbelt emits `(deny file-write* …)` *after* the `$HOME`
  /// allowance (last-match-wins). Reads stay open on both. [runDir] is
  /// re-allowed after these on both platforms, because it sits inside a mount.
  final List<String> readOnlyMounts;

  /// Real user home (for platform mandatory-deny expansion). Null on
  /// platforms without a home concept.
  final String? homeDir;

  /// CC-managed run directory (writable scratch for plan artifacts, logs).
  /// Outside the worktree bind mounts in read-only modes.
  final String? runDir;

  /// Directories the external runner keeps its own state in — see
  /// [SandboxSpec.runnerStateDirs]. Both materializers re-open these LAST,
  /// alongside [runDir], so no later deny or read-only re-mount can close
  /// them.
  final List<String> runnerStateDirs;

  /// Operator-approved exec roots — see [SandboxSpec.execGrantRoots]. macOS
  /// emits these as `(allow process-exec (subpath …))` AFTER the writable-dir
  /// denies, so last-match-wins re-opens exec for exactly these trees. Linux
  /// ignores them: bwrap has no `$HOME` exec block to re-open.
  final List<String> execGrantRoots;

  /// See [SandboxSpec.toolDirs]. macOS denies writes to them after every
  /// write allowance and allows exec beneath them; Linux re-binds them
  /// read-only after every writable bind.
  final List<String> toolDirs;

  /// See [SandboxSpec.loopbackPorts].
  final List<int> loopbackPorts;

  /// See [SandboxSpec.environmentScope].
  final String? environmentScope;

  /// Returns a copy with the given overrides.
  ///
  /// Exists for the infra materializer, which resolves symlinked paths to the
  /// spelling the kernel matches on before handing the policy to a platform
  /// emitter. Keeping the resolution there rather than here is deliberate: it
  /// needs `dart:io` and this layer has none.
  SandboxPolicySpec copyWith({
    List<String>? denyRead,
    List<String>? allowWrite,
    List<String>? denyWrite,
    List<String>? readOnlyMounts,
    List<String>? runnerStateDirs,
    List<String>? execGrantRoots,
    List<String>? toolDirs,
  }) => SandboxPolicySpec(
    sessionId: sessionId,
    denyRead: denyRead ?? this.denyRead,
    allowWrite: allowWrite ?? this.allowWrite,
    denyWrite: denyWrite ?? this.denyWrite,
    denyExecutables: denyExecutables,
    allowedDomains: allowedDomains,
    deniedDomains: deniedDomains,
    networkOn: networkOn,
    readOnlyMounts: readOnlyMounts ?? this.readOnlyMounts,
    homeDir: homeDir,
    runDir: runDir,
    runnerStateDirs: runnerStateDirs ?? this.runnerStateDirs,
    execGrantRoots: execGrantRoots ?? this.execGrantRoots,
    toolDirs: toolDirs ?? this.toolDirs,
    loopbackPorts: loopbackPorts,
    environmentScope: environmentScope,
  );
}

/// Pure-Dart resolver that turns a [SandboxSpec] +
/// mode into a [SandboxPolicySpec]. Holds the baseline domain lists, secrets
/// globs and dangerous-file/dir names as data — the single source of truth
/// the infra materializer consults.
///
/// Default-deny network: when the agent cannot access the network, all
/// egress is blocked. When it can, only the curated baseline plus
/// GitHub and the spec's own allowlist are reachable.
class SandboxPolicyResolver {
  const SandboxPolicyResolver();

  // ---- Filesystem: secrets deny-write globs ----

  /// Secret-bearing files denied for write anywhere they appear under a
  /// writable root.
  static const List<String> secretsDenyWrite = [
    '**/.env',
    '**/.env.*',
    '**/*.key',
    '**/*.pem',
    '**/*.p12',
    '**/*.pfx',
  ];

  // ---- Filesystem: secrets deny-read ----

  /// Relative paths under `$HOME` denied for read, and for write as well: a
  /// sandbox that cannot read `~/.gnupg` must not be able to replace its
  /// config either. Expanded by the resolver with the supplied `homeDir`.
  static const List<String> secretsDenyReadRels = [
    '.ssh',
    '.aws',
    '.gnupg',
    '.config/gh',
    '.kube',
    '.docker',
    '.netrc',
    '.git-credentials',
    '.pypirc',
    '.cargo/credentials',
    '.cargo/credentials.toml',
    '.config/gcloud',
    'Library/Keychains',
  ];

  // ---- Filesystem: dangerous file/dir names (recursive emitter data) ----

  /// Files that must never be writable inside a bind mount (code-execution /
  /// exfil vectors).
  static const List<String> dangerousFiles = [
    '.gitconfig',
    '.gitmodules',
    '.bashrc',
    '.bash_profile',
    '.zshrc',
    '.zprofile',
    '.profile',
    '.ripgreprc',
    '.mcp.json',
  ];

  /// Directories that must never be writable inside a bind mount.
  static const List<String> dangerousDirectories = [
    '.vscode',
    '.idea',
    '.claude/commands',
    '.claude/agents',
  ];

  /// Always-blocked git internals under each writable root: everything that
  /// decides which config, hooks, attributes or objects git reads there. Git
  /// the server runs in a worktree an agent can write must never be steered
  /// into running a program: `config` and `config.worktree` define filters,
  /// diff and merge drivers and remote commands; `commondir` points git at
  /// another directory's config and hooks; `info/` holds attributes (which
  /// name those drivers) and grafts; `objects/info/` holds alternates, which
  /// redirect object reads to another repository. (`objects/info/` is also
  /// where `git gc` keeps its commit-graph, which a sandboxed run therefore
  /// cannot write.) Runs never use linked worktrees where a sandbox exists,
  /// so `.git` is always a directory here.
  static const List<String> dangerousGitPaths = [
    '.git/hooks',
    '.git/config',
    '.git/config.worktree',
    '.git/commondir',
    '.git/info',
    '.git/objects/info',
  ];

  /// Additional single files to block inside writable roots (npm auth).
  static const List<String> dangerousExtraFiles = ['.npmrc'];

  // ---- macOS/Linux home mandatory-deny (persistence + policy-flip) ----

  /// Paths under `$HOME` that must NEVER be writable, in ALL modes —
  /// credential stores, persistence vectors (LaunchAgents) and Claude
  /// config / CC's own plist (which would let the agent flip its own
  /// sandbox policy or persist outside the sandbox).
  static const List<String> homeMandatoryDenyRels = [
    '.ssh',
    '.aws',
    '.kube',
    '.docker',
    '.netrc',
    '.git-credentials',
    'Library/LaunchAgents',
    'Library/Preferences',
    '.config/gh',
    'Library/Keychains',
    // Git's global config (`config`, `allowed_signers`, ignore/attributes).
    // The user's own git runs hooks, fsmonitor and signers it names, and the
    // host signs agent commits with the signer and key it names. `.gitconfig`
    // is in [homeRcDenyRels].
    '.config/git',
    // Claude config — rewriting settings.json flips the agent's own
    // permissions; hooks is arbitrary code execution on next launch.
    '.claude/settings.json',
    '.claude/settings.local.json',
    '.claude.json',
    '.claude/hooks',
  ];

  /// Start-up files the server user's own shells, sessions and tools run or
  /// source, denied for write. Each one is code that runs outside the sandbox
  /// the next time that user logs in, opens a shell or starts a session.
  static const List<String> homeRcDenyRels = [
    // sh, bash.
    '.profile',
    '.bashrc',
    '.bash_profile',
    '.bash_login',
    '.bash_logout',
    '.inputrc',
    // zsh (`.zshenv` runs for every zsh, scripts included).
    '.zshenv',
    '.zprofile',
    '.zshrc',
    '.zlogin',
    '.zlogout',
    '.config/zsh',
    // fish, nushell, other shells.
    '.config/fish',
    '.config/nushell',
    '.kshrc',
    '.mkshrc',
    '.cshrc',
    '.tcshrc',
    '.login',
    '.logout',
    // Git's global config.
    '.gitconfig',
    // Linux sessions: user units, autostart entries, session environment.
    '.config/systemd/user',
    '.config/autostart',
    '.config/environment.d',
    '.pam_environment',
    '.xprofile',
    '.xinitrc',
    '.xsession',
    '.xsessionrc',
    // Interpreters that run a user start-up file on every launch.
    '.pythonrc',
    '.pythonstartup',
    '.irbrc',
    '.pryrc',
  ];

  // ---- Exec allow: toolchain installs under $HOME ----

  /// Toolchain install trees under `$HOME` whose binaries may exec, despite
  /// the `$HOME` exec deny.
  ///
  /// Version managers and package managers download real executables here and
  /// run them from here: corepack's pnpm 12 spawns `pnpm-native` from its
  /// cache, fvm's `dart` script execs the SDK's VM, Playwright launches the
  /// browsers it installed and `npx` runs bins from `~/.npm/_npx`. A literal
  /// allow per runtime binary cannot cover them. Their names change with every
  /// version and download, so every one of these tools failed with
  /// "Operation not permitted". Agents then worked around that by copying
  /// binaries into `/tmp`.
  ///
  /// Only trees a toolchain owns belong here, never a general location like
  /// `$HOME` itself or a repo checkout. The infra materializer expands these
  /// against the home, adds env relocations (`COREPACK_HOME`, `CARGO_HOME`, …)
  /// and emits only the ones that exist.
  static const List<String> homeToolchainExecRels = [
    // JavaScript: corepack-managed package managers, one-off runners and
    // version managers (global `npm i -g` CLIs live under the node version).
    '.cache/node/corepack',
    '.npm/_npx',
    'Library/Caches/pnpm/dlx',
    '.cache/pnpm/dlx',
    'Library/pnpm',
    '.local/share/pnpm',
    '.nvm/versions',
    '.local/share/fnm/node-versions',
    '.fnm/node-versions',
    'Library/Application Support/fnm/node-versions',
    '.volta',
    '.bun',
    '.deno',
    '.yarn/bin',
    // Browser automation downloads.
    'Library/Caches/ms-playwright',
    '.cache/ms-playwright',
    '.cache/puppeteer',
    // Rust, Go.
    '.cargo/bin',
    '.rustup/toolchains',
    'go/bin',
    'go/pkg/mod/golang.org',
    'sdk',
    // Dart and Flutter.
    'fvm/versions',
    '.fvm/versions',
    '.pub-cache/bin',
    '.puro/envs',
    // Python.
    '.pyenv/versions',
    '.local/share/uv',
    '.cache/uv',
    '.local/pipx',
    '.local/share/pipx',
    // Ruby, JVM.
    '.rbenv/versions',
    '.sdkman/candidates',
    '.jdks',
    // Polyglot version managers and user-level installs.
    '.local/share/mise/installs',
    '.asdf/installs',
    '.asdf/shims',
    '.local/bin',
    // Native installers that link `~/.local/bin/<tool>` to a version they
    // keep here and replace on every self-update.
    '.local/share/claude/versions',
  ];

  // ---- Exec deny: always-dangerous-at-any-invocation binaries ----

  /// Single-token binaries denied at the exec level regardless of args.
  /// These are dangerous at *any* invocation; multi-token dangerous
  /// commands (`git push`) are enforced by the command policy (Phase 2),
  /// NOT exec-deny. Tokens ending in `.*` are glob-expanded against the
  /// bin directories by the infra materializer (e.g. `mkfs.*` →
  /// `mkfs.ext4`, `mkfs.xfs`, `mkfs.btrfs`, …).
  static const List<String> alwaysDangerousExecutables = [
    'rm',
    'mkfs.*',
    'fdisk',
    'parted',
    'dd',
    'chroot',
    'unshare',
    'nsenter',
    'sudo',
  ];

  /// Resolves a sandbox policy from the session spec and environment anchors.
  ///
  /// [homeDir] is the real user home (for secrets/mandatory-deny expansion).
  /// [runDir] is the CC-managed writable run directory for the session.
  ///
  /// GitHub is on the allowlist whenever the network is. Shell preflight and
  /// the push gateway enforce action policy; only a narrowed GitHub App token
  /// also prevents direct pushes by credential scope. Fallback PATs do not.
  SandboxPolicySpec resolve({
    required SandboxSpec spec,
    String? homeDir,
    String? runDir,
  }) {
    // --- Network: default-deny. ---
    final networkOn = spec.networkEnabled;
    final allowed = <String>[];
    final denied = <String>[...kBaselineDeniedDomains];
    if (networkOn) {
      allowed.addAll(kBaselineAllowedDomains);
      allowed.addAll(kGithubDomains);
      allowed.addAll(spec.egressAllowlist);
    }

    // --- Secrets deny-read (expanded with home), also denied for write
    // below: one list, so a secret can never be hidden but replaceable. ---
    final denyRead = <String>[];
    if (homeDir != null && homeDir.isNotEmpty) {
      for (final rel in secretsDenyReadRels) {
        denyRead.add('$homeDir/$rel');
      }
    }

    // --- Writable + read-only mounts (mode-driven). ---
    // chat: full bind-mount writes. review/plan/orchestrate: fully read-only
    // bind mounts (the `plans/` carve-out is gone — plan artifacts are delivered
    // by `submit_plan`, never by writing a file). HOME + /tmp + run-dir are
    // always writable (the CLI needs ~/.claude, fnm node-versions, etc.).
    final allowWrite = <String>{};
    final readOnlyMounts = <String>{};
    // Whether the worktree is writable is NOT decided here — it is read from
    // the mode's capability profile, the same declaration the tool surface, the
    // guard preset and the prompt project from.
    final worktreeWritable = profileFor(spec.mode).worktreeWritable;
    for (final m in spec.bindMounts) {
      if (worktreeWritable && !m.readOnly) {
        allowWrite.add(m.hostPath);
      } else {
        readOnlyMounts.add(m.hostPath);
      }
    }
    if (homeDir != null && homeDir.isNotEmpty) {
      allowWrite.add(homeDir);
    }
    allowWrite.add('/tmp');
    if (runDir != null && runDir.isNotEmpty) {
      allowWrite.add(runDir);
    }
    // The runner's own state dirs are writable in EVERY mode. A read-only mode
    // restricts what the agent may change in the repo; it was never meant to
    // stop the CLI renewing its own credential, and a `CLAUDE_CONFIG_DIR` the
    // CLI cannot write is a CLI that cannot refresh its token.
    for (final dir in spec.runnerStateDirs) {
      if (dir.isNotEmpty) {
        allowWrite.add(dir);
      }
    }

    return SandboxPolicySpec(
      sessionId: spec.sessionId,
      denyRead: denyRead,
      allowWrite: allowWrite.toList(),
      // Protected paths (the original repo checkouts) join the secrets denies:
      // on macOS the deny rules are emitted after the `$HOME` write allowance
      // (last-match-wins, so the deny prevails); on Linux they are masked with
      // a /dev/null bind. Every mode — chat included — keeps originals
      // untouchable; agents only ever write in their CoW worktrees.
      denyWrite: [...secretsDenyWrite, ...denyRead, ...spec.protectedPaths],
      denyExecutables: alwaysDangerousExecutables,
      allowedDomains: allowed.toSet().toList(),
      deniedDomains: denied,
      networkOn: networkOn,
      readOnlyMounts: readOnlyMounts.toList(),
      homeDir: homeDir,
      runDir: runDir,
      runnerStateDirs: [
        for (final dir in spec.runnerStateDirs)
          if (dir.isNotEmpty) dir,
      ],
      // Carried through verbatim: a grant is an operator decision, not
      // something the resolver may widen, narrow or infer. Read-only modes are
      // no exception — a mode restricts what the agent may CHANGE in the repo,
      // and running a linter is not a change.
      execGrantRoots: [
        for (final root in spec.execGrantRoots)
          if (root.isNotEmpty) root,
      ],
      toolDirs: [
        for (final dir in spec.toolDirs)
          if (dir.isNotEmpty) dir,
      ],
      loopbackPorts: spec.loopbackPorts,
      environmentScope: spec.environmentScope,
    );
  }
}
