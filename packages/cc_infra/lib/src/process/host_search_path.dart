import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/sandboxing/domain/child_environment.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/process/child_process.dart';
import 'package:path/path.dart' as p;

/// The `PATH` the server finds programs on and hands to its children: the
/// owner's shell `PATH` once [adoptShellSearchPath] has read it, else the
/// server's own.
String hostSearchPath() =>
    ChildEnvironment.hostSearchPath ?? Platform.environment['PATH'] ?? '';

const String _marker = '__CC_SEARCH_PATH__';

/// Shells that take `-ilc <command>` (interactive login, one command).
const Set<String> _knownShells = {'zsh', 'bash', 'fish', 'ksh', 'sh', 'dash'};

/// Reads the `PATH` of the server user's own login shell and makes it the
/// `PATH` of everything the server looks up or starts
/// ([ChildEnvironment.hostSearchPath]). Returns what it adopted, or null when
/// it changed nothing.
///
/// A server started from a launcher (Finder, `launchd`, a `.desktop` entry,
/// systemd) gets `/usr/bin:/bin:/usr/sbin:/sbin`, not the `PATH` its owner
/// built in `.zprofile`/`.zshrc`: no Homebrew, no version manager, nothing a
/// script installed under the home. Guessing those directories is a list
/// that is always one installer behind. The owner's shell already knows, and
/// its startup files are where they add a directory of their own.
///
/// The shell runs once, as an interactive login shell (`-ilc`), because
/// version managers hook the interactive files. It runs on the host as the
/// server user, exactly as that user's terminal does; only `PATH` is read
/// from it, and only absolute directories are kept. The shell's entries come
/// first, in its order (that order is the owner's choice of which `git`
/// wins), then whatever the server's own `PATH` has beyond them.
///
/// Skipped when the server was itself started from a shell (`SHLVL` is set:
/// its `PATH` is already that shell's) and on Windows, where a launcher hands
/// a program the user's whole `Path`. A shell that fails or does not answer
/// within [timeout] changes nothing.
Future<String?> adoptShellSearchPath({
  Map<String, String>? environment,
  Duration timeout = const Duration(seconds: 5),
  Future<String?> Function(String shell, Duration timeout)? readShellPath,
}) async {
  final env = environment ?? Platform.environment;
  if (Platform.isWindows || (env['SHLVL'] ?? '').isNotEmpty) {
    return null;
  }
  final shell = _shellOf(env);
  final String? raw;
  try {
    raw = await (readShellPath ?? _readShellPath)(shell, timeout);
  } on Object catch (e) {
    CcInfraLog.warning('shell PATH: could not run $shell ($e); keeping PATH');
    return null;
  }
  if (raw == null) {
    CcInfraLog.warning(
      'shell PATH: $shell gave no answer within ${timeout.inSeconds}s; '
      'keeping the PATH the server was started with',
    );
    return null;
  }
  final merged = mergeSearchPaths(raw, env['PATH'] ?? '');
  if (merged.isEmpty || merged == (env['PATH'] ?? '')) {
    return null;
  }
  ChildEnvironment.hostSearchPath = merged;
  CcInfraLog.info(
    'shell PATH: using the PATH of $shell '
    '(${merged.split(':').length} directories)',
  );
  return merged;
}

/// [first]'s absolute directories in order, then [second]'s that are new.
String mergeSearchPaths(String first, String second) {
  final seen = <String>{};
  return [
    for (final dir in [...first.split(':'), ...second.split(':')])
      if (dir.isNotEmpty && p.isAbsolute(dir) && seen.add(dir)) dir,
  ].join(':');
}

String _shellOf(Map<String, String> env) {
  final shell = env['SHELL'] ?? '';
  if (p.isAbsolute(shell) &&
      _knownShells.contains(p.basename(shell)) &&
      File(shell).existsSync()) {
    return shell;
  }
  return Platform.isMacOS ? '/bin/zsh' : '/bin/bash';
}

/// Runs [shell] as an interactive login shell and returns the `PATH` it ends
/// up with, or null when it does not answer in time or prints none.
///
/// The shell hands over to `/bin/sh` to print it, so one command line works
/// whatever the shell's own syntax is; the markers set the value apart from
/// anything the startup files print.
Future<String?> _readShellPath(String shell, Duration timeout) async {
  final process = await ChildProcess.start(shell, [
    '-ilc',
    '/bin/sh -c \'printf "$_marker%s$_marker" "\$PATH"\'',
  ]);
  // No terminal and no input: a startup file that asks a question gets EOF.
  unawaited(process.stdin.close().catchError((_) {}));
  unawaited(process.stderr.drain<void>().catchError((_) {}));
  final output = process.stdout.transform(utf8.decoder).join();
  final exited = await process.exitCode
      .then<int?>((code) => code)
      .timeout(
        timeout,
        onTimeout: () {
          process.kill(ProcessSignal.sigkill);
          return null;
        },
      );
  if (exited == null) {
    return null;
  }
  final text = await output;
  final start = text.indexOf(_marker);
  final end = text.lastIndexOf(_marker);
  if (start == -1 || end <= start) {
    return null;
  }
  return text.substring(start + _marker.length, end);
}
