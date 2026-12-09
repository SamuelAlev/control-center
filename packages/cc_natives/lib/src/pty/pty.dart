import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cc_domain/features/sandboxing/domain/child_environment.dart';
import 'package:cc_natives/src/native_library.dart';
import 'package:cc_natives/src/native_library_paths.dart';
import 'package:cc_natives/src/native_unavailable.dart';
import 'package:cc_natives/src/pty/pty_ffi_bindings.dart';
import 'package:ffi/ffi.dart';

/// Base name of the pseudo-terminal native (`libccpty.dylib` / `.so` /
/// `ccpty.dll`). Built by `scripts/natives/build_pty.sh`, loaded at runtime.
const String ptyLibraryBaseName = 'ccpty';

/// Env override pointing at an explicit `libccpty` path (dev / CI).
const String ptyLibraryEnvVar = 'CC_PTY_DYLIB';

/// Resolves the `libccpty` [DynamicLibrary], or `null` when the native is
/// absent. Null is a PROBE RESULT, not a licence to degrade — `libccpty` is
/// required, so `Pty.start` turns it into a thrown [PtyUnavailable] and
/// `cc_server` refuses to boot without it.
///
/// Mirrors the rift / fff / tree-sitter / aec policy: an explicit env override,
/// then the host-injected app-support root (where `build_pty.sh` installs it),
/// then the packaged-bundle candidates (see `nativeLibraryCandidates`).
typedef PtyLibraryResolver = DynamicLibrary? Function();

/// Pseudo-terminal over the vendored `flutter_pty` native, ported to be
/// Flutter-free so it runs in the pure-Dart `cc_server` binary (and the desktop
/// alike). The native ABI is unchanged; only the library *lookup* differs —
/// `flutter_pty` hard-codes `DynamicLibrary.open('flutter_pty.framework/…')`
/// (its Flutter bundle), whereas this resolves `libccpty` through the cc_natives
/// runtime loader.
///
/// API mirrors `flutter_pty`'s `Pty` so consumers (sandboxed terminal
/// sessions) port with no behavioural change.
class Pty {
  /// Spawns [executable] in a pseudo-terminal. Arguments mirror `Process.start`.
  ///
  /// [ackRead] makes the native wait for [ackRead] before sending the next
  /// chunk (back-pressure). Throws [PtyUnavailable] when `libccpty` cannot be
  /// loaded and [StateError] when the native API table or the PTY fail to
  /// initialize.
  ///
  /// A program or a working directory that isn't there does not throw: the
  /// terminal says why and [exitCode] completes with 127 or 126, as a shell
  /// would report it.
  Pty.start(
    this.executable, {
    this.arguments = const [],
    String? workingDirectory,
    Map<String, String>? environment,
    int rows = 25,
    int columns = 80,
    bool ackRead = false,
  }) {
    final PtyBindings bindings;
    try {
      bindings = _ensureBindings();
    } on Object {
      // The ports opened with this object; an open one keeps the isolate
      // alive, so a start that never reaches the native must close them.
      _closePorts();
      rethrow;
    }

    final effectiveEnv = <String, String>{
      'TERM': 'xterm-256color',
      // Keep tool output UTF-8 (vi etc. otherwise emit non-UTF-8 sequences).
      'LANG': 'en_US.UTF-8',
      // A terminal starts from a handful of host variables, through the same
      // allowlist (and strip list) as every other child the server spawns.
      ...ChildEnvironment.build(
        Platform.environment,
        inheritBase: false,
        inherit: const [
          'LOGNAME',
          'USER',
          'DISPLAY',
          'LC_TYPE',
          'HOME',
          'PATH',
        ],
      ),
      ...?environment,
    };

    // argv: [executable, ...arguments, NULL]
    final argv = calloc<Pointer<Utf8>>(arguments.length + 2);
    argv[0] = executable.toNativeUtf8();
    for (var i = 0; i < arguments.length; i++) {
      argv[i + 1] = arguments[i].toNativeUtf8();
    }
    argv[arguments.length + 1] = nullptr;

    // envp: ["k=v", …, NULL]
    final envp = calloc<Pointer<Utf8>>(effectiveEnv.length + 1);
    var ei = 0;
    for (final entry in effectiveEnv.entries) {
      envp[ei++] = '${entry.key}=${entry.value}'.toNativeUtf8();
    }
    envp[effectiveEnv.length] = nullptr;

    final executablePtr = executable.toNativeUtf8();
    final workingDirectoryPtr = workingDirectory?.toNativeUtf8();

    final options = calloc<PtyOptions>();
    options.ref
      ..rows = rows
      ..cols = columns
      ..executable = executablePtr.cast()
      ..arguments = argv.cast()
      ..environment = envp.cast()
      ..stdout_port = _stdoutPort.sendPort.nativePort
      ..exit_port = _exitPort.sendPort.nativePort
      ..ackRead = ackRead
      ..working_directory = workingDirectoryPtr?.cast() ?? nullptr;

    _handle = bindings.pty_create(options);
    calloc.free(options);

    // `pty_create` copies everything it needs out of `options` (it has to —
    // the struct itself is freed on the line above), so every string and both
    // vectors are ours to release. Without this a long-lived server leaked a
    // few KB of argv/envp per terminal session, forever.
    for (var i = 0; i < arguments.length + 1; i++) {
      malloc.free(argv[i]);
    }
    calloc.free(argv);
    for (var i = 0; i < effectiveEnv.length; i++) {
      malloc.free(envp[i]);
    }
    calloc.free(envp);
    malloc.free(executablePtr);
    if (workingDirectoryPtr != null) {
      malloc.free(workingDirectoryPtr);
    }

    if (_handle == nullptr) {
      _closePorts();
      throw StateError('Failed to create PTY: ${_ptyError(bindings)}');
    }

    _exitPort.first.then(_onExitCode);
  }

  /// The executable running in the pseudo-terminal.
  final String executable;

  /// The arguments passed to [executable].
  final List<String> arguments;

  final _stdoutPort = ReceivePort();
  final _exitPort = ReceivePort();

  void _closePorts() {
    _stdoutPort.close();
    _exitPort.close();
  }

  final _exitCodeCompleter = Completer<int>();
  late final Pointer<PtyHandle> _handle;

  /// Combined stdout+stderr byte stream (a PTY does not separate them).
  /// Closes with [exitCode]. On macOS and Linux, what the process wrote
  /// arrives first.
  Stream<Uint8List> get output => _stdoutPort.cast();

  /// Completes with the process exit code (negative `-signal` if killed). On
  /// macOS and Linux that is after its last output was delivered.
  Future<int> get exitCode => _exitCodeCompleter.future;

  /// The OS pid of the process in the pseudo-terminal.
  int get pid => _ensureBindings().pty_getpid(_handle);

  /// Writes [data] to the pseudo-terminal's input.
  void write(Uint8List data) {
    final buf = malloc<Int8>(data.length);
    buf.asTypedList(data.length).setAll(0, data);
    _ensureBindings().pty_write(_handle, buf.cast(), data.length);
    malloc.free(buf);
  }

  /// Resizes the pseudo-terminal window.
  void resize(int rows, int cols) =>
      _ensureBindings().pty_resize(_handle, rows, cols);

  /// Sends [signal] to the process (default SIGTERM). Returns false if the pid
  /// no longer exists.
  bool kill([ProcessSignal signal = ProcessSignal.sigterm]) =>
      Process.killPid(pid, signal);

  /// Acknowledges a processed chunk so the native sends the next one (only
  /// meaningful when constructed with `ackRead: true`).
  void ackRead() => _ensureBindings().pty_ack_read(_handle);

  void _onExitCode(dynamic code) {
    _stdoutPort.close();
    _exitPort.close();
    if (!_exitCodeCompleter.isCompleted) {
      _exitCodeCompleter.complete(code as int);
    }
  }

  // --- native library resolution (shared, lazy, once per process) ---

  /// Host-overridable resolver. The server / desktop set this once at startup
  /// to point at their app-support root; defaults to env + bundle candidates so
  /// tests and tools work without wiring.
  static PtyLibraryResolver libraryResolver = defaultPtyLibraryResolver;

  static PtyBindings? _cachedBindings;

  static PtyBindings _ensureBindings() {
    final cached = _cachedBindings;
    if (cached != null) {
      return cached;
    }
    final lib = libraryResolver();
    if (lib == null) {
      throw const PtyUnavailable();
    }
    final bindings = PtyBindings(lib);
    final rc = bindings.Dart_InitializeApiDL(NativeApi.initializeApiDLData);
    if (rc != 0) {
      throw StateError(
        'Failed to initialize Dart Native API for libccpty (rc=$rc)',
      );
    }
    return _cachedBindings = bindings;
  }

  static String? _ptyError(PtyBindings bindings) {
    final err = bindings.pty_error();
    if (err == nullptr) {
      return null;
    }
    return err.cast<Utf8>().toDartString();
  }

  /// Whether `libccpty` can be loaded in this process (cheap; caches the lib).
  static bool get isAvailable {
    try {
      _ensureBindings();
      return true;
    } on PtyUnavailable {
      return false;
    } catch (_) {
      return false;
    }
  }
}

/// Default `libccpty` resolution: env override → bundle candidates. The host
/// installs a richer resolver (with its app-support root) via
/// [Pty.libraryResolver].
DynamicLibrary? defaultPtyLibraryResolver() => tryOpenFirst(
  nativeLibraryCandidates(ptyLibraryBaseName, envVar: ptyLibraryEnvVar),
);

/// Thrown by [Pty.start] when the `libccpty` native is not present. The
/// native ships inside the host bundle and `cc_server` refuses to boot without
/// it (the native preflight), so hitting this at spawn time means a broken
/// install — the failure propagates to the caller, there is no degraded mode.
/// See [NativeLibraryUnavailable].
class PtyUnavailable implements NativeLibraryUnavailable {
  /// Creates the marker exception.
  const PtyUnavailable();

  @override
  String get message =>
      'libccpty could not be loaded (build it with '
      'scripts/natives/build_pty.sh — on Windows '
      'scripts/release/windows_natives.sh — or set \$$ptyLibraryEnvVar)';

  @override
  String toString() => 'PtyUnavailable: $message.';
}
