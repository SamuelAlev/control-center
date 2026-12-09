import 'dart:async';
import 'dart:io';

import 'package:cc_signaling_server/cc_signaling_server.dart';

/// Entry point for the `signaling-server` CLI.
///
/// Binds an [HttpServer], upgrades WebSocket requests at any path and relays
/// signaling through a [SignalingBroker]. Defaults to `0.0.0.0:8788`.
Future<void> main(List<String> arguments) async {
  final settings = _parse(arguments);
  if (settings == null) {
    return;
  }
  final broker = SignalingBroker(
    maxPeersPerRoom: settings.maxPeers,
    log: (m) => stderr.writeln(m),
  )..start();
  final handle = await serveSignaling(
    host: settings.host,
    port: settings.port,
    broker: broker,
  );
  stdout.writeln('listening on ${settings.host}:${handle.port}');

  await _waitForShutdown();
  stdout.writeln('shutting down');
  await handle.close();
}

Future<void> _waitForShutdown() async {
  final stop = Completer<void>();
  final signals = <ProcessSignal>[
    ProcessSignal.sigint,
    if (!Platform.isWindows) ProcessSignal.sigterm,
  ];
  // Subscribe to every shutdown signal, then cancel ALL of them once the first
  // one fires. Leaving the un-fired watcher subscribed pins the event loop and
  // prevents the AOT-compiled binary from exiting after shutdown (the JIT VM
  // happens to exit anyway, which is why this only bites the deployed binary).
  final subscriptions = <StreamSubscription<ProcessSignal>>[];
  for (final signal in signals) {
    subscriptions.add(
      signal.watch().listen((_) {
        if (!stop.isCompleted) {
          stop.complete();
        }
      }),
    );
  }
  try {
    await stop.future;
  } finally {
    for (final subscription in subscriptions) {
      await subscription.cancel();
    }
  }
}

class _Settings {
  _Settings({required this.host, required this.port, required this.maxPeers});

  final String host;

  final int port;

  final int maxPeers;
}

const String _usage =
    'usage: dart run bin/server.dart [--host <address>] [--port <0-65535>] '
    '[--max-peers <n>]';

/// Reports a usage error and sets the conventional usage exit code (64,
/// `EX_USAGE`), so a supervisor sees a misconfigured start as a failure.
Null _usageError(String message) {
  stderr.writeln('error: $message\n$_usage');
  exitCode = 64;
  return null;
}

_Settings? _parse(List<String> arguments) {
  var host = defaultSignalingHost;
  var port = defaultSignalingPort;
  var maxPeers = 16;

  String? value(List<String> args, int i, String flag) {
    if (i + 1 == args.length) {
      return _usageError('$flag requires a value');
    }
    return args[i + 1];
  }

  for (var i = 0; i < arguments.length; i++) {
    final arg = arguments[i];
    if (arg == '--help' || arg == '-h') {
      stdout.writeln(_usage);
      stdout.writeln(
        '  --host <address>       interface to bind (default $host)',
      );
      stdout.writeln('  --port <0-65535>       port to bind (default $port)');
      stdout.writeln(
        '  --max-peers <n>        room capacity (default $maxPeers)',
      );
      return null;
    } else if (arg == '--host') {
      final v = value(arguments, i, arg);
      if (v == null) {
        return null;
      }
      host = v;
      i++;
    } else if (arg == '--port') {
      final v = value(arguments, i, arg);
      if (v == null) {
        return null;
      }
      final parsed = int.tryParse(v);
      if (parsed == null || parsed < 0 || parsed > 65535) {
        return _usageError('--port must be an integer in 0..65535');
      }
      port = parsed;
      i++;
    } else if (arg == '--max-peers') {
      final v = value(arguments, i, arg);
      if (v == null) {
        return null;
      }
      final parsed = int.tryParse(v);
      if (parsed == null || parsed < 2 || parsed > 256) {
        return _usageError('--max-peers must be an integer in 2..256');
      }
      maxPeers = parsed;
      i++;
    } else {
      return _usageError('unknown argument "$arg"');
    }
  }
  return _Settings(host: host, port: port, maxPeers: maxPeers);
}
