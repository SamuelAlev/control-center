import 'dart:async';
import 'dart:convert';
import 'dart:io' show Process;
import 'dart:typed_data';

import 'package:cc_domain/features/rigs/domain/value_objects/rig_exec.dart';
import 'package:cc_infra/src/rigs/worktree_sync.dart';

/// Runs [argv] in a guest through [transport], bounded by the `kRigExec*` limits.
///
/// Each element is quoted for the guest's `sh`, so the argv reaches the
/// program as given: no word splitting, no globbing, no substitution. A shell
/// is what the caller asks for by naming one (`["sh", "-c", "..."]`).
///
/// Output is capped WHILE it streams, not after: a command that prints
/// gigabytes is read and dropped past the cap, so it finishes instead of
/// blocking on a full pipe, and the host never holds more than the cap.
///
/// At [timeout] the host side of the carrier (the `ssh` or `smolvm` client)
/// is killed. The carrier ends the guest session with it; a guest program
/// that detached from its session can outlive that.
Future<RigExecResult> runGuestArgv(
  WorktreeTransport transport,
  List<String> argv, {
  Duration timeout = kRigExecDefaultTimeout,
}) async {
  final error = rigExecArgvError(argv);
  if (error != null) {
    return RigExecResult.refused(error);
  }
  final Process process;
  try {
    process = await transport.start(argv.map(shellQuoteForGuest).join(' '));
  } on Object catch (e) {
    return RigExecResult.refused('Could not reach the guest: $e');
  }
  // Nothing is fed to the command: a program that reads stdin sees EOF
  // instead of hanging until the deadline.
  unawaited(process.stdin.close().catchError((Object _) {}));
  final stdout = _CappedSink(kRigExecMaxOutputBytes);
  final stderr = _CappedSink(kRigExecMaxOutputBytes);
  final outDone = process.stdout.listen(stdout.add).asFuture<void>();
  final errDone = process.stderr.listen(stderr.add).asFuture<void>();
  var timedOut = false;
  int? exitCode;
  try {
    exitCode = await process.exitCode.timeout(timeout);
  } on TimeoutException {
    timedOut = true;
    process.kill();
  }
  // The pipes close with the process; a killed carrier may leave them open a
  // moment longer, so the wait is bounded too.
  await Future.wait([
    outDone,
    errDone,
  ]).timeout(const Duration(seconds: 5), onTimeout: () => const []);
  return RigExecResult(
    exitCode: timedOut ? null : exitCode,
    stdout: stdout.text,
    stderr: stderr.text,
    stdoutTruncated: stdout.truncated,
    stderrTruncated: stderr.truncated,
    timedOut: timedOut,
  );
}

/// Keeps the first [cap] bytes of a stream and counts the rest.
class _CappedSink {
  _CappedSink(this.cap);

  final int cap;
  final BytesBuilder _bytes = BytesBuilder(copy: false);
  bool truncated = false;

  void add(List<int> chunk) {
    final room = cap - _bytes.length;
    if (room <= 0) {
      if (chunk.isNotEmpty) {
        truncated = true;
      }
      return;
    }
    if (chunk.length <= room) {
      _bytes.add(chunk);
      return;
    }
    _bytes.add(chunk.sublist(0, room));
    truncated = true;
  }

  String get text => utf8.decode(_bytes.toBytes(), allowMalformed: true);
}
