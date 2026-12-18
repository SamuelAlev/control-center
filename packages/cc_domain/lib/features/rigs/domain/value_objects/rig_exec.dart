import 'package:cc_domain/features/rigs/domain/entities/rig.dart';

/// The most arguments one argv run inside a rig may carry.
const int kRigExecMaxArgs = 256;

/// The most characters the whole argv may carry. Below the 16 KiB the guard
/// audit stores whole, so what ran is always what the audit shows.
const int kRigExecMaxArgvChars = 12 * 1024;

/// How much of stdout, and separately of stderr, comes back. The rest is read
/// and dropped so the command can finish.
const int kRigExecMaxOutputBytes = 64 * 1024;

/// The deadline when the caller names none.
const Duration kRigExecDefaultTimeout = Duration(seconds: 120);

/// The longest deadline a caller may name.
const Duration kRigExecMaxTimeout = Duration(minutes: 10);

/// Why [argv] may not run inside a rig, or null when it may.
String? rigExecArgvError(List<String> argv) {
  if (argv.isEmpty) {
    return 'argv is empty: name the program to run as its first element';
  }
  if (argv.length > kRigExecMaxArgs) {
    return 'argv has ${argv.length} elements, over the limit of '
        '$kRigExecMaxArgs';
  }
  if (argv.first.isEmpty) {
    return 'argv[0] is empty: name the program to run';
  }
  var chars = 0;
  for (final arg in argv) {
    if (arg.contains('\u0000')) {
      return 'an argument contains a NUL character';
    }
    chars += arg.length;
  }
  if (chars > kRigExecMaxArgvChars) {
    return 'argv is $chars characters, over the limit of '
        '$kRigExecMaxArgvChars; push a script with rig_files and run it '
        'instead';
  }
  return null;
}

/// What one argv run inside a rig produced.
class RigExecResult {
  /// Creates a [RigExecResult] for a command that ran.
  const RigExecResult({
    required this.exitCode,
    required this.stdout,
    required this.stderr,
    this.stdoutTruncated = false,
    this.stderrTruncated = false,
    this.timedOut = false,
  }) : refusal = null;

  /// A command that never started, with the reason.
  const RigExecResult.refused(String this.refusal)
    : exitCode = null,
      stdout = '',
      stderr = '',
      stdoutTruncated = false,
      stderrTruncated = false,
      timedOut = false;

  /// The exit code, or null when the command never started or was killed at
  /// its deadline.
  final int? exitCode;

  /// The command's stdout, up to [kRigExecMaxOutputBytes].
  final String stdout;

  /// The command's stderr, up to [kRigExecMaxOutputBytes].
  final String stderr;

  /// Whether stdout was longer than what came back.
  final bool stdoutTruncated;

  /// Whether stderr was longer than what came back.
  final bool stderrTruncated;

  /// Whether the command was killed at its deadline.
  final bool timedOut;

  /// Why the command did not run, or null when it did.
  final String? refusal;

  /// Whether the command did not run at all.
  bool get isRefused => refusal != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RigExecResult &&
          other.exitCode == exitCode &&
          other.stdout == stdout &&
          other.stderr == stderr &&
          other.stdoutTruncated == stdoutTruncated &&
          other.stderrTruncated == stderrTruncated &&
          other.timedOut == timedOut &&
          other.refusal == refusal;

  @override
  int get hashCode => Object.hash(
    exitCode,
    stdout,
    stderr,
    stdoutTruncated,
    stderrTruncated,
    timedOut,
    refusal,
  );
}

/// What `RigPort.park` or `RigPort.resume` did.
class RigParkOutcome {
  /// The machine changed state; [rig] is how it is now.
  const RigParkOutcome.done(Rig this.rig) : refusal = null;

  /// The machine was left as it was, with the reason.
  const RigParkOutcome.refused(String this.refusal) : rig = null;

  /// The rig after the change, or null when refused.
  final Rig? rig;

  /// Why nothing changed, or null when it did.
  final String? refusal;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RigParkOutcome && other.rig == rig && other.refusal == refusal;

  @override
  int get hashCode => Object.hash(rig, refusal);
}
