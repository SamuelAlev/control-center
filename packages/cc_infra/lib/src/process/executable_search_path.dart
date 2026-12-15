import 'dart:io';

import 'package:cc_infra/src/process/binary_resolver.dart';
import 'package:cc_infra/src/process/host_search_path.dart';
import 'package:path/path.dart' as p;

/// The `PATH` a child that runs [executable] needs, built from [path] (the
/// server's own `PATH` when null).
///
/// A server started from a launcher (Finder, `launchd`, a `.desktop` entry)
/// has a minimal `PATH`. `resolveBinaryPath` still finds a CLI in the prefix
/// it was installed into, but a CLI that is a `#!/usr/bin/env node` script
/// then dies with `env: node: No such file or directory` (exit 127), because
/// nothing on that `PATH` reaches the `node` it was installed with. So the
/// result also reaches:
///
/// * [executable]'s own directory: a version manager (fnm, nvm) and Homebrew
///   put the interpreter beside what it installed;
/// * the directory of its `#!/usr/bin/env` interpreter, found the way
///   [candidateBinaryPaths] finds any binary, when neither the `PATH` nor the
///   executable's directory has it (an npm prefix of its own, such as
///   `~/.npm-global`, holds no `node`).
///
/// Both go at the END, so they never shadow what the `PATH` already finds.
/// An [executable] that is not absolute changes nothing.
String executableSearchPath(String executable, {String? path}) {
  final base = path ?? hostSearchPath();
  if (!p.isAbsolute(executable)) {
    return base;
  }
  final separator = Platform.isWindows ? ';' : ':';
  final dirs = [
    for (final dir in base.split(separator))
      if (dir.isNotEmpty) dir,
  ];
  final known = dirs.length;
  void reach(String dir) {
    if (!dirs.contains(dir)) {
      dirs.add(dir);
    }
  }

  reach(p.dirname(executable));
  final interpreter = _envInterpreter(executable);
  if (interpreter != null &&
      !dirs.any((dir) => File(p.join(dir, interpreter)).existsSync())) {
    for (final candidate in candidateBinaryPaths(interpreter)) {
      if (File(candidate).existsSync()) {
        reach(p.dirname(candidate));
        break;
      }
    }
  }
  return dirs.length == known ? base : dirs.join(separator);
}

/// [environment] with `PATH` set to [executableSearchPath] for [executable],
/// or [environment] itself when that adds nothing. Starts from the `PATH`
/// [environment] names, else the server's.
Map<String, String> withExecutableSearchPath(
  Map<String, String> environment,
  String executable,
) {
  // A Windows launcher hands a program the user's whole `Path`.
  if (Platform.isWindows) {
    return environment;
  }
  final current = environment['PATH'];
  final base = current ?? hostSearchPath();
  final path = executableSearchPath(executable, path: base);
  return path == base ? environment : {...environment, 'PATH': path};
}

final RegExp _envShebang = RegExp(
  r'^#![ \t]*/usr/bin/env[ \t]+(?:-S[ \t]+)?([A-Za-z0-9._+-]+)',
);

/// The program a `#!/usr/bin/env <program>` script asks `env` to find, or
/// null for anything else (a native binary, an absolute interpreter).
String? _envInterpreter(String executable) {
  if (Platform.isWindows) {
    return null;
  }
  RandomAccessFile? file;
  try {
    file = File(executable).openSync();
    final head = String.fromCharCodes(file.readSync(128));
    return _envShebang.firstMatch(head)?.group(1);
  } on FileSystemException {
    return null;
  } finally {
    file?.closeSync();
  }
}
