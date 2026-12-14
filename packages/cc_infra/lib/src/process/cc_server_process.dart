import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_infra/src/util/command_redaction.dart';
import 'package:meta/meta.dart';

/// The loopback endpoint a spawned [CcServerProcess] is listening on.
class CcServerEndpoint {
  /// Creates an endpoint for [host]:[port].
  const CcServerEndpoint({required this.host, required this.port});

  /// The bound host (loopback by default).
  final String host;

  /// The bound TCP port (resolved from the server's ready line; `0` becomes the
  /// real ephemeral port the OS assigned).
  final int port;

  /// The RPC WebSocket URI a `RemoteRpcClient` dials.
  Uri get rpcUri => Uri.parse('ws://$host:$port/rpc');

  @override
  String toString() => 'CcServerEndpoint($host:$port)';
}

/// Thrown when the spawned server fails to report readiness in time, or exits
/// before it ever became ready.
class CcServerStartException implements Exception {
  /// Creates a [CcServerStartException].
  const CcServerStartException(this.message);

  /// Human-readable detail.
  final String message;

  @override
  String toString() => 'CcServerStartException: $message';
}

/// The environment variable a Dart executable reads its VM options from.
const dartVmOptionsEnvVar = 'DART_VM_OPTIONS';

/// The Dart VM options `cc_server` is meant to run with. A spawned server
/// gets them unless `DART_VM_OPTIONS` is already set; the container image
/// sets the same value, and a server started by hand takes it from the
/// operator (see the server README).
///
/// `--new_gen_semi_max_size=8` caps each half of the young generation at
/// 8 MB. The VM's own bound is 16 MB a half, it grows towards that with the
/// number of isolates as much as with the garbage they make (every database
/// connection is one), and it never shrinks again. Measured on an idle server
/// with two workspaces, forty-five seconds after it came up: 150 to 157 MB
/// of written memory at the VM's bound, 127 MB at this one, with boot
/// unchanged. Lower still (4 MB) bought nothing more. The price is more
/// frequent collections of a smaller young generation while the server is
/// busy.
const ccServerVmOptions = '--new_gen_semi_max_size=8';

/// Spawns and supervises the pure-Dart `cc_server` binary as a child process,
/// then exposes the loopback [CcServerEndpoint] it bound.
///
/// This is the desktop half of Fork A: instead of opening the database itself,
/// the desktop launches `cc_server` (which owns the data) and talks to it over
/// loopback RPC — the same thin-client path the web build uses. The binary is a
/// `dart build cli` native executable (see `apps/cc_server`); it prints a
/// `cc_server ready on <host>:<port>` line on stdout once listening, which is
/// how [start] learns the bound port (supporting `--port 0` ephemeral binding).
///
/// Lifecycle: [start] → [endpoint]/[exitCode] → [stop]. A handle is SINGLE-USE:
/// [start] throws once this instance has been started, stopped or has become
/// ready, because the readiness completer cannot be re-armed. The supervisor
/// does not auto-restart; callers that want resilience watch [exitCode] and
/// construct a FRESH instance (a dead child means a new endpoint).
class CcServerProcess {
  /// Creates a supervisor that will run [executable] with [args].
  ///
  /// [onLog] receives every stdout/stderr line (level `'info'`/`'error'`) for
  /// surfacing in the desktop's diagnostics. [environment] and [workingDirectory]
  /// are passed through to [Process.start].
  CcServerProcess({
    required this.executable,
    required this.args,
    this.onLog,
    this.environment,
    this.workingDirectory,
  });

  /// The program to run (the `cc_server` binary, or a Dart SDK for `dart run`).
  final String executable;

  /// Arguments (e.g. `--data-dir`, `--port`, `--bind`).
  final List<String> args;

  /// Optional sink for the child's stdout/stderr lines.
  final void Function(String level, String message)? onLog;

  /// Optional process environment overrides.
  final Map<String, String>? environment;

  /// Optional working directory for the child process.
  final String? workingDirectory;

  static final RegExp _readyPattern = RegExp(
    r'cc_server ready on ([^\s:]+):(\d+)',
  );
  static const _maxDiagnosticLines = 12;
  static const _maxDiagnosticLineLength = 512;
  final List<String> _startupOutput = [];

  Process? _process;
  final Completer<CcServerEndpoint> _ready = Completer<CcServerEndpoint>();
  CcServerEndpoint? _endpoint;
  bool _stopRequested = false;
  bool _exited = false;
  StreamSubscription<String>? _stdoutSub;
  StreamSubscription<String>? _stderrSub;
  Future<void>? _outputDone;

  /// The endpoint once the server is ready, else null.
  CcServerEndpoint? get endpoint => _endpoint;

  /// Whether the child process is currently running (became ready and has not
  /// exited or been stopped). Flips to `false` the moment the child exits on its
  /// own, not only when [stop] is called.
  bool get isRunning =>
      _process != null && _endpoint != null && !_stopRequested && !_exited;

  /// Resolves with the child's exit code (after [start] has spawned it).
  Future<int>? get exitCode => _process?.exitCode;

  /// Spawns the server and resolves once it reports the loopback endpoint it
  /// bound. Throws [CcServerStartException] on timeout or premature exit, after
  /// killing the child so no orphan is left behind.
  Future<CcServerEndpoint> start({
    Duration timeout = const Duration(seconds: 20),
  }) async {
    // A handle is single-use. `stop()`/`_kill()` null `_process`, so guarding on
    // that alone let a reused handle spawn a SECOND child whose ready line could
    // never complete the already-completed `_ready` — the caller then waited the
    // full timeout and SIGKILLed a perfectly healthy server. Refuse instead:
    // construct a fresh CcServerProcess per launch (what every caller does).
    if (_process != null || _ready.isCompleted || _stopRequested) {
      throw StateError(
        'CcServerProcess is single-use — construct a new one to restart',
      );
    }
    final Process process;
    try {
      process = await Process.start(
        executable,
        args,
        environment: {
          // The child inherits this process's environment, so one set there
          // (or by the caller) is the operator's own choice and wins.
          if (!Platform.environment.containsKey(dartVmOptionsEnvVar))
            dartVmOptionsEnvVar: ccServerVmOptions,
          ...?environment,
        },
        workingDirectory: workingDirectory,
      );
    } on ProcessException catch (e) {
      throw CcServerStartException(
        'could not spawn cc_server: ${redactSecrets(e.message)}',
      );
    }
    _process = process;

    _stdoutSub = process.stdout
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter())
        .listen(_onStdoutLine);
    _stderrSub = process.stderr
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter())
        .listen(_onStderrLine);
    final stdoutDone = _stdoutSub!.asFuture<void>();
    final stderrDone = _stderrSub!.asFuture<void>();
    _outputDone = Future.wait([stdoutDone, stderrDone]).then((_) {});

    // Process.exitCode can complete before the final pipe events have been
    // delivered. Wait for both streams before constructing the startup error,
    // otherwise the line explaining a bind or native failure disappears.
    unawaited(
      process.exitCode.then((code) async {
        _exited = true;
        await _drainOutput();
        if (!_ready.isCompleted) {
          _ready.completeError(
            CcServerStartException(
              _startupFailure(
                'cc_server exited with code $code before becoming ready',
              ),
            ),
          );
        }
      }),
    );

    try {
      final endpoint = await _ready.future.timeout(timeout);
      _endpoint = endpoint;
      return endpoint;
    } on TimeoutException {
      await _kill();
      throw CcServerStartException(
        _startupFailure('cc_server did not report readiness in time'),
      );
    }
  }

  Future<void> _drainOutput() async {
    await _outputDone?.timeout(
      const Duration(milliseconds: 500),
      onTimeout: () async {
        // A descendant may inherit the pipes after cc_server itself exits.
        await _stdoutSub?.cancel();
        await _stderrSub?.cancel();
      },
    );
  }

  void _onStdoutLine(String line) {
    final safeLine = redactSecrets(line);
    onLog?.call('info', safeLine);
    if (_ready.isCompleted) {
      return;
    }
    _rememberStartupLine(safeLine);
    final match = _readyPattern.firstMatch(line);
    if (match != null) {
      final port = int.tryParse(match.group(2) ?? '');
      if (port != null) {
        _ready.complete(
          CcServerEndpoint(host: match.group(1) ?? '127.0.0.1', port: port),
        );
        _startupOutput.clear();
      }
    }
  }

  void _onStderrLine(String line) {
    final safeLine = redactSecrets(line);
    onLog?.call('error', safeLine);
    if (!_ready.isCompleted) {
      _rememberStartupLine(safeLine);
    }
  }

  void _rememberStartupLine(String line) {
    _startupOutput.add(
      line.length <= _maxDiagnosticLineLength
          ? line
          : '…${line.substring(line.length - _maxDiagnosticLineLength)}',
    );
    if (_startupOutput.length > _maxDiagnosticLines) {
      _startupOutput.removeAt(0);
    }
  }

  String _startupFailure(String reason) => _startupOutput.isEmpty
      ? reason
      : '$reason\nRecent cc_server output:\n${_startupOutput.join('\n')}';

  /// Stops the server (SIGTERM, escalating to SIGKILL after a grace period) and
  /// awaits its exit. Idempotent.
  Future<void> stop({Duration grace = const Duration(seconds: 5)}) async {
    _stopRequested = true;
    final process = _process;
    if (process == null) {
      return;
    }
    process.kill(ProcessSignal.sigterm);
    try {
      await process.exitCode.timeout(grace);
    } on TimeoutException {
      process.kill(ProcessSignal.sigkill);
      await process.exitCode;
    } finally {
      await _stdoutSub?.cancel();
      await _stderrSub?.cancel();
      _process = null;
    }
  }

  /// Best-effort SYNCHRONOUS kill for use in `State.dispose()` (which cannot
  /// await [stop]). Sends SIGKILL immediately so a fast app-quit does not leave
  /// an orphaned cc_server holding the SQLite file open (which would then fail
  /// the next boot's seed). Idempotent.
  void killSync() {
    _stopRequested = true;
    _process?.kill(ProcessSignal.sigkill);
  }

  Future<void> _kill() async {
    final process = _process;
    if (process != null) {
      process.kill(ProcessSignal.sigkill);
      await process.exitCode;
    }
    await _drainOutput();
    await _stdoutSub?.cancel();
    await _stderrSub?.cancel();
    _process = null;
  }
}

/// Builds a [CcServerProcess] for the real `cc_server`, resolving where the
/// binary lives.
///
/// Resolution order:
///   1. an explicit `binaryPath` (e.g. one bundled next to the desktop app);
///   2. the `dart build cli` output under `apps/cc_server/build/cli/.../bin`
///      (developer machines that have built it);
///   3. a dev fallback: `<dartSdk> run apps/cc_server/bin/cc_server.dart`.
///
/// Returns null when nothing is runnable (no binary and no Dart SDK), so the
/// desktop can fall back to its in-process path instead of crashing.
class CcServerLauncher {
  const CcServerLauncher._();

  /// Standard server args from a [dataDir] / [port] / [bind].
  static List<String> serverArgs({
    required String dataDir,
    int port = 0,
    String bind = 'loopback',
  }) => ['--data-dir', dataDir, '--port', '$port', '--bind', bind];

  /// A supervisor for an already-built binary at [binaryPath].
  static CcServerProcess fromBinary({
    required String binaryPath,
    required String dataDir,
    int port = 0,
    String bind = 'loopback',
    void Function(String level, String message)? onLog,
    Map<String, String>? environment,
  }) {
    return CcServerProcess(
      executable: binaryPath,
      args: serverArgs(dataDir: dataDir, port: port, bind: bind),
      onLog: onLog,
      environment: environment,
    );
  }

  /// Best-effort resolution of a runnable server for the desktop thin client.
  ///
  /// Tries, in order: a binary bundled beside the app (packaged release); a
  /// `dart build cli` binary under
  /// `<root>/apps/cc_server/build/cli/<os_arch>/bundle/bin/cc_server`; then a
  /// dev `dart run` via the repo's fvm-pinned SDK. Returns null when none is
  /// available so the caller can surface a clear message instead of crashing.
  ///
  /// `<root>` is [repoRoot] if given, else the repo root discovered by walking
  /// up from the running executable (see [_discoverRepoRoot]) — so a `flutter
  /// run` / unpackaged build resolves the source-tree server even though its
  /// working directory is not reliably the repo root — falling back to the
  /// current directory.
  static CcServerProcess? resolve({
    required String dataDir,
    String? repoRoot,
    int port = 0,
    String bind = 'loopback',
    void Function(String level, String message)? onLog,
    Map<String, String>? environment,
  }) {
    final root = repoRoot ?? _discoverRepoRoot() ?? Directory.current.path;
    final exeDir = File(Platform.resolvedExecutable).parent.path;

    // First runnable prebuilt binary wins: the bundle copied next to a packaged
    // desktop app, then any `dart build cli` arch output under the repo. See
    // [_binaryCandidates] for the full probe order and rationale.
    for (final binary in _binaryCandidates(exeDir: exeDir, root: root)) {
      if (File(binary).existsSync()) {
        return fromBinary(
          binaryPath: binary,
          dataDir: dataDir,
          port: port,
          bind: bind,
          onLog: onLog,
          environment: environment,
        );
      }
    }

    // Dev fallback: run from source with a Dart SDK.
    final dart = devDartPath(root);
    final entry = _devEntryPath(root);
    if (dart != null && File(entry).existsSync()) {
      return devRun(
        dartExecutable: dart,
        repoRoot: root,
        dataDir: dataDir,
        port: port,
        bind: bind,
        onLog: onLog,
        environment: environment,
      );
    }
    return null;
  }

  /// The Dart executable the dev fallback runs `cc_server` with, or null when
  /// this machine has none.
  ///
  /// The repo's fvm-pinned SDK is probed FIRST and that ordering is the whole
  /// point: the pinned SDK is the one the lockfile resolved against, so a
  /// developer with fvm keeps getting exactly it. The fallbacks exist because
  /// "no `.fvm/` checkout" is not the same as "no Dart", and treating them as
  /// the same meant this resolver returned null — no server at all — on any
  /// machine that installed Flutter the ordinary way, CI runners included.
  /// That is what kept the desktop's thin-client boot path
  /// (`test/integration/fork_a_spawn_connect_test.dart`) skipped in CI
  /// forever.
  @visibleForTesting
  static String? devDartPath(String root) {
    final flutterRoot = Platform.environment['FLUTTER_ROOT'];
    final exeDir = File(Platform.resolvedExecutable).parent.path;
    final suffix = Platform.isWindows ? '.exe' : '';
    for (final candidate in [
      '$root/.fvm/flutter_sdk/bin/dart$suffix',
      if (flutterRoot != null && flutterRoot.isNotEmpty) ...[
        '$flutterRoot/bin/dart$suffix',
        '$flutterRoot/bin/cache/dart-sdk/bin/dart$suffix',
      ],
      // A plain `dart test` run: the process IS the Dart VM, so its own
      // directory holds the executable we want.
      '$exeDir/dart$suffix',
    ]) {
      if (File(candidate).existsSync()) {
        return candidate;
      }
    }
    return null;
  }

  static String _devEntryPath(String root) =>
      '$root/apps/cc_server/bin/cc_server.dart';

  /// Walks up from the running executable — and the current directory — to find
  /// the repo root: the nearest ancestor containing the server's source entry
  /// (`apps/cc_server/bin/cc_server.dart`).
  ///
  /// Under `flutter run` the process working directory is not reliably the repo
  /// root, but the (debug/profile) executable lives *inside* the source tree
  /// (`build/<platform>/.../<app>`), so walking up from it recovers the root and
  /// lets [resolve] find the source-tree binary or dev `dart run` without a CWD
  /// assumption. Returns null for a packaged app installed outside the source
  /// tree (which resolves its bundled, exe-relative binary first regardless).
  static String? _discoverRepoRoot() {
    const marker = 'apps/cc_server/bin/cc_server.dart';
    final starts = <String>{
      File(Platform.resolvedExecutable).parent.path,
      Directory.current.path,
    };
    for (final start in starts) {
      for (var dir = Directory(start); ; dir = dir.parent) {
        if (File('${dir.path}/$marker').existsSync()) {
          return dir.path;
        }
        if (dir.parent.path == dir.path) {
          break; // reached the filesystem root
        }
      }
    }
    return null;
  }

  /// The concrete prebuilt-binary paths [resolve] probes, highest priority
  /// first:
  ///   1. the bundle copied beside a packaged desktop app (macOS
  ///      `Contents/Resources/cc_server`, Linux/Windows a `cc_server/` dir
  ///      beside the exe) — so a shipped app finds its server without the
  ///      source tree;
  ///   2. each `dart build cli` arch output under
  ///      `<root>/apps/cc_server/build/cli/<arch>/bundle/bin/cc_server`.
  ///
  /// Shared with [describeSearchedLocations] so the "could not locate" error
  /// reports exactly the paths a failed lookup probed.
  static List<String> _binaryCandidates({
    required String exeDir,
    required String root,
  }) {
    final candidates = <String>[
      '$exeDir/../Resources/cc_server/bin/cc_server', // macOS .app
      '$exeDir/cc_server/bin/cc_server', // Linux / Windows beside the exe
      '$exeDir/cc_server/bin/cc_server.exe', // Windows
    ];
    final cliDir = Directory('$root/apps/cc_server/build/cli');
    if (cliDir.existsSync()) {
      // Newest build first. A checkout collects output directories (renamed
      // backups, one-off builds) and a directory listing has no useful order,
      // so the first one found could be a server months older than the tree.
      DateTime builtAt(String binary) {
        final file = File(binary);
        return file.existsSync()
            ? file.lastModifiedSync()
            : DateTime.fromMillisecondsSinceEpoch(0);
      }

      final built = [
        for (final arch in cliDir.listSync().whereType<Directory>())
          '${arch.path}/bundle/bin/cc_server',
      ]..sort((a, b) => builtAt(b).compareTo(builtAt(a)));
      candidates.addAll(built);
    }
    return candidates;
  }

  /// A multi-line, human-readable account of every location [resolve] probes
  /// for a runnable server, each flagged `[found]`/`[missing]` by whether it
  /// exists right now, preceded by the working directory it resolved against.
  ///
  /// Surfaced verbatim in the "could not locate cc_server" error so a failed
  /// lookup shows exactly where it looked. When the binary *is* built but the
  /// lookup still fails, the usual cause is a working directory that is not the
  /// repo root — then `<root>/apps/cc_server/build/cli` does not exist and no
  /// arch candidate is probed; this lists that expected path explicitly so the
  /// wrong working directory is obvious.
  static String describeSearchedLocations({String? repoRoot}) {
    final root = repoRoot ?? _discoverRepoRoot() ?? Directory.current.path;
    final exeDir = File(Platform.resolvedExecutable).parent.path;
    String line(String path, {required bool exists}) =>
        '  ${exists ? '[found]  ' : '[missing]'} $path';

    final lines = <String>['working directory: $root'];
    for (final binary in _binaryCandidates(exeDir: exeDir, root: root)) {
      lines.add(line(binary, exists: File(binary).existsSync()));
    }
    final cliDir = '$root/apps/cc_server/build/cli';
    if (!Directory(cliDir).existsSync()) {
      lines.add(line('$cliDir/<arch>/bundle/bin/cc_server', exists: false));
    }
    final dart = devDartPath(root);
    final entry = _devEntryPath(root);
    final devOk = dart != null && File(entry).existsSync();
    lines.add(
      line('dev run: ${dart ?? '<no Dart SDK found>'} $entry', exists: devOk),
    );
    return lines.join('\n');
  }

  /// A supervisor that runs the server from source via the Dart SDK
  /// (`<dartExecutable> run <repoRoot>/apps/cc_server/bin/cc_server.dart`).
  static CcServerProcess devRun({
    required String dartExecutable,
    required String repoRoot,
    required String dataDir,
    int port = 0,
    String bind = 'loopback',
    void Function(String level, String message)? onLog,
    Map<String, String>? environment,
  }) {
    final entry = _devEntryPath(repoRoot);
    return CcServerProcess(
      executable: dartExecutable,
      args: [
        'run',
        entry,
        ...serverArgs(dataDir: dataDir, port: port, bind: bind),
      ],
      workingDirectory: repoRoot,
      onLog: onLog,
      environment: environment,
    );
  }
}
