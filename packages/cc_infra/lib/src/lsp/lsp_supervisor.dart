import 'dart:async';
import 'dart:io';

import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/lsp/diagnostics_ledger.dart';
import 'package:cc_infra/src/lsp/lsp_client.dart';
import 'package:cc_infra/src/lsp/lsp_server_registry.dart';
import 'package:cc_infra/src/sandboxing/tool_process_launcher.dart';
import 'package:path/path.dart' as p;

/// Owns every running language server for one host: which ones exist, when
/// they start, and when they are swept.
///
/// **Lazy by default, and the default matters.** Starting every detected server
/// at boot means a Dart analyzer, a TypeScript server and a rust-analyzer all
/// indexing at once on a machine that has not been asked to do anything yet —
/// on a large repo that is minutes of CPU and gigabytes of RAM for a run that
/// may never touch those languages. A server starts on the first request that
/// needs it, which is almost always the first edit to a file it claims.
///
/// Keyed by `(server name, root)`: two workspaces on the same machine get two
/// analyzers, because a language server's whole model is one project.
///
/// Every server starts through the [ToolProcessLauncher] of the run that
/// needs it: inside the run's sandbox, never with more than that run gets. A
/// root is always inside the run's own working directory (see
/// [findProjectRoot]'s ceiling). Clients are kept per launcher, so a run is
/// never handed a server another run's sandbox session holds; a sandboxed
/// run's servers stop with it ([closeStartedBy]).
class LspSupervisor {
  /// Creates an [LspSupervisor].
  ///
  /// [idleTimeout] sweeps servers that have answered nothing for that long. A
  /// long-lived host would otherwise accumulate one analyzer per repo any
  /// agent ever touched.
  LspSupervisor({
    this.idleTimeout = const Duration(minutes: 10),
    this.warmupTimeout = const Duration(seconds: 20),
  });

  /// How long a server may sit unused before it is shut down.
  final Duration idleTimeout;

  /// How long to wait for `initialize`.
  final Duration warmupTimeout;

  /// Live clients by the launcher that started them, then (name, root).
  final Map<ToolProcessLauncher, Map<String, _Entry>> _clients = {};
  final Map<ToolProcessLauncher, Map<String, Future<LspClient?>>> _starting =
      {};
  /// Detected servers by the launcher that asked, then root. Dropped with the
  /// launcher's run, so a long-lived host does not keep every root any run
  /// ever touched.
  final Map<ToolProcessLauncher, Map<String, List<LspServerConfig>>>
  _detected = {};
  Timer? _sweepTimer;
  bool _disposed = false;

  /// The servers detected for [root], computed once and cached.
  ///
  /// Detection touches the filesystem (root markers, binary lookup) and the
  /// answer cannot change within a run, so it is cached per run and root
  /// rather than recomputed on every tool call. A project-local binary counts
  /// only when [launcher] is confined.
  List<LspServerConfig> serversFor(
    String root,
    ToolProcessLauncher launcher,
  ) => _detected.putIfAbsent(launcher, () => {}).putIfAbsent(root, () {
    final servers = detectLspServers(
      projectRoot: root,
      projectLocalBins: launcher.confined,
    );
    if (servers.isNotEmpty) {
      CcInfraLog.info(
        'lsp: detected ${servers.map((s) => s.name).join(', ')} in $root',
      );
    }
    return servers;
  });

  /// The servers that claim [path] under [root].
  ///
  /// [typeIntelligenceOnly] excludes linters — the flag that stops a
  /// definition request being answered (emptily) by `ruff`.
  List<LspServerConfig> serversForFile(
    String root,
    String path,
    ToolProcessLauncher launcher, {
    bool typeIntelligenceOnly = false,
  }) => [
    for (final server in serversFor(root, launcher))
      if (server.handles(path) && !(typeIntelligenceOnly && server.isLinter))
        server,
  ];

  /// Returns a live client for [config] under [root], starting it if needed.
  ///
  /// Concurrent callers share one start: two tool calls racing to touch the
  /// same file must not spawn two analyzers.
  Future<LspClient?> clientFor(
    LspServerConfig config,
    String root,
    ToolProcessLauncher launcher,
  ) async {
    if (_disposed) {
      return null;
    }
    final key = _keyOf(config.name, root);
    final clients = _clients.putIfAbsent(launcher, () => {});
    final starting = _starting.putIfAbsent(launcher, () => {});
    final existing = clients[key];
    if (existing != null && !existing.client.isDead) {
      existing.touch();
      return existing.client;
    }
    if (existing != null) {
      clients.remove(key);
    }
    final inFlight = starting[key];
    if (inFlight != null) {
      return inFlight;
    }
    final future = LspClient.start(
      config: config,
      rootPath: root,
      launcher: launcher,
      warmupTimeout: warmupTimeout,
    );
    starting[key] = future;
    try {
      final client = await future;
      if (client != null) {
        // Disposed, or this launcher's servers closed, while the start was in
        // flight: adopt nothing and tear the new server down rather than
        // leaking a process nobody is tracking.
        if (_disposed || !identical(_clients[launcher], clients)) {
          unawaited(client.close());
          return null;
        }
        clients[key] = _Entry(client);
        _armSweep();
      }
      return client;
    } finally {
      // The map holds Futures, so the discarded return value is one — hence
      // the explicit ignore rather than a bare `remove`.
      starting.remove(key)?.ignore();
    }
  }

  /// The first live client under [root] that claims [path], or null.
  Future<LspClient?> clientForFile(
    String root,
    String path,
    ToolProcessLauncher launcher, {
    bool typeIntelligenceOnly = false,
  }) async {
    for (final config in serversForFile(
      root,
      path,
      launcher,
      typeIntelligenceOnly: typeIntelligenceOnly,
    )) {
      final client = await clientFor(config, root, launcher);
      if (client != null) {
        return client;
      }
    }
    return null;
  }

  /// Every live client under [root] that claims [path] — including linters,
  /// because diagnostics legitimately come from several sources at once.
  Future<List<LspClient>> clientsForFile(
    String root,
    String path,
    ToolProcessLauncher launcher,
  ) async {
    final out = <LspClient>[];
    for (final config in serversForFile(root, path, launcher)) {
      final client = await clientFor(config, root, launcher);
      if (client != null) {
        out.add(client);
      }
    }
    return out;
  }

  /// The clients already running under [root] that claim [path]; starts
  /// nothing.
  List<LspClient> runningClientsForFile(
    String root,
    String path,
    ToolProcessLauncher launcher,
  ) => [
    for (final config in serversForFile(root, path, launcher))
      if (_clients[launcher]?[_keyOf(config.name, root)] case final entry?
          when !entry.client.isDead)
        (entry..touch()).client,
  ];

  /// A status line per detected server under [root]: whether it is running,
  /// available but not started, or unavailable.
  List<({String name, String status, bool isLinter})> statusFor(
    String root,
    ToolProcessLauncher launcher,
  ) => [
    for (final config in serversFor(root, launcher))
      (
        name: config.name,
        status: switch (_clients[launcher]?[_keyOf(config.name, root)]) {
          final entry? when !entry.client.isDead => 'running',
          _ => 'available',
        },
        isLinter: config.isLinter,
      ),
  ];

  /// Restarts every server under [root] (the `reload` action).
  Future<void> reload(String root) async {
    for (final roots in _detected.values) {
      roots.remove(root);
    }
    for (final clients in _clients.values) {
      final keys = clients.keys.where((k) => k.endsWith('\x00$root')).toList();
      for (final key in keys) {
        await clients.remove(key)?.client.close();
      }
    }
  }

  /// Stops every server [launcher] started, and any it is still starting.
  /// Called when the run that owns [launcher] ends, before its sandbox session
  /// is released: a later run starts its own.
  Future<void> closeStartedBy(ToolProcessLauncher launcher) async {
    _detected.remove(launcher);
    final clients = _clients.remove(launcher);
    final starting = _starting.remove(launcher);
    for (final pending in [...?starting?.values]) {
      try {
        await pending;
      } on Object {
        // A start that failed left nothing to stop.
      }
    }
    for (final entry in [...?clients?.values]) {
      try {
        await entry.client.close();
      } on Object {
        // The process is gone either way.
      }
    }
  }

  /// Shuts every server down. Called on host shutdown — an orphaned analyzer
  /// outlives the server that spawned it and holds a gigabyte answering to
  /// nobody.
  Future<void> dispose() async {
    _disposed = true;
    _sweepTimer?.cancel();
    _sweepTimer = null;
    final entries = [for (final clients in _clients.values) ...clients.values];
    _clients.clear();
    for (final entry in entries) {
      try {
        await entry.client.close();
      } on Object {
        // Shutdown is best-effort; the process is killed either way.
      }
    }
  }

  void _armSweep() {
    _sweepTimer ??= Timer.periodic(const Duration(minutes: 1), (_) => _sweep());
  }

  void _sweep() {
    final now = DateTime.now();
    for (final clients in _clients.values) {
      clients.removeWhere((_, entry) {
        final stale =
            entry.client.isDead ||
            now.difference(entry.lastUsed) > idleTimeout;
        if (stale) {
          unawaited(entry.client.close());
        }
        return stale;
      });
    }
    _clients.removeWhere((_, clients) => clients.isEmpty);
    if (_clients.isEmpty) {
      _sweepTimer?.cancel();
      _sweepTimer = null;
    }
  }

  static String _keyOf(String name, String root) => '$name $root';
}

class _Entry {
  _Entry(this.client) : lastUsed = DateTime.now();
  final LspClient client;
  DateTime lastUsed;
  void touch() => lastUsed = DateTime.now();
}

/// Walks up from [start] to find the nearest directory holding any of
/// [markers], falling back to [start].
///
/// A monorepo package is its own project to a language server: running
/// `dartls` from the repo root when the file lives in `packages/cc_infra`
/// gives it the wrong package config and the wrong answers.
///
/// The walk stops at [ceiling] (the run's working directory): a server rooted
/// above it would index, and run build scripts from, a tree the run was never
/// handed. [start] outside [ceiling] answers [ceiling].
String findProjectRoot(
  String start, {
  required String ceiling,
  List<String> markers = const [],
}) {
  final all = markers.isNotEmpty
      ? markers
      : [
          for (final server in builtinLspServers) ...server.rootMarkers,
          '.git',
        ];
  final top = p.normalize(Directory(ceiling).absolute.path);
  var dir = p.normalize(Directory(start).absolute.path);
  if (!p.equals(dir, top) && !p.isWithin(top, dir)) {
    return top;
  }
  while (true) {
    for (final marker in all) {
      if (FileSystemEntity.typeSync(p.join(dir, marker)) !=
          FileSystemEntityType.notFound) {
        return dir;
      }
    }
    final parent = p.dirname(dir);
    if (p.equals(dir, top) || parent == dir) {
      return p.normalize(start);
    }
    dir = parent;
  }
}

/// Renders only the diagnostics that are new for [path] since the last report.
///
/// The seam edit/write tools use: pass the run's ledger and the freshly
/// published diagnostics, get back the lines worth showing (empty when the
/// edit introduced nothing new).
String freshDiagnosticsReport({
  required DiagnosticsLedger ledger,
  required String path,
  required List<LspDiagnostic> current,
  int limit = 20,
}) {
  final fresh = ledger.fresh(path, current);
  if (fresh.isEmpty) {
    return '';
  }
  return renderDiagnostics(fresh, limit: limit, includePath: false);
}
