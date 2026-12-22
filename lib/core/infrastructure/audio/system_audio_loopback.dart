import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/ports/system_audio_capture_port.dart';

/// The one owner of this machine's system-audio capture.
///
/// The platform capture is a single session: starting it twice is a no-op and
/// stopping it stops it for everyone. Two things want it. A meeting recording
/// records it as the "them" channel and must never lose it. A dictation only
/// wants to know what the machine is playing, to cancel it out of the
/// microphone, and does fine without.
///
/// So the recorder uses this as its [SystemAudioCapturePort] and always gets
/// the capture, while a dictation asks for [borrowMixdown] and gets it only
/// when nothing else holds it. A recording that starts while the mixdown is
/// borrowed ends the loan first.
class SystemAudioLoopback implements SystemAudioCapturePort {
  /// Creates a [SystemAudioLoopback] over the platform capture [_port].
  SystemAudioLoopback(this._port);

  final SystemAudioCapturePort _port;

  /// Whether a recording holds the capture.
  bool _recording = false;

  StreamController<Uint8List>? _loan;
  StreamSubscription<Uint8List>? _loanSource;

  /// Completes when the platform capture a loan was using has stopped.
  Future<void>? _loanEnding;

  @override
  Future<bool> isSupported() => _port.isSupported();

  @override
  Future<bool> requestPermission() => _port.requestPermission();

  @override
  Future<List<SystemAudioSource>> listSources() => _port.listSources();

  /// Starts the recording's capture, ending a loan first. The platform capture
  /// starts once the returned stream is listened to.
  @override
  Stream<Uint8List> capture({String? sourceId}) {
    _recording = true;
    final ending = _endLoan();
    final controller = StreamController<Uint8List>();
    StreamSubscription<Uint8List>? source;
    var cancelled = false;
    controller.onListen = () async {
      // The loan's capture must be fully stopped before this one starts: a
      // start that overtakes the stop finds a session running and does
      // nothing, and the stop that follows then ends the recording's audio.
      try {
        await ending;
      } on Object catch (_) {
        // A loan that failed to stop cleanly has still let go of the stream.
      }
      if (cancelled) {
        return;
      }
      source = _port
          .capture(sourceId: sourceId)
          .listen(
            controller.add,
            onError: controller.addError,
            onDone: controller.close,
          );
    };
    controller.onCancel = () async {
      cancelled = true;
      _recording = false;
      await source?.cancel();
    };
    return controller.stream;
  }

  @override
  Future<void> stop() async {
    _recording = false;
    await _endLoan();
    await _port.stop();
  }

  /// Everything this machine is playing, for a listener that can do without
  /// it, or null while a recording or another borrower holds the capture.
  ///
  /// The stream ends when the borrower cancels it or a recording starts.
  Stream<Uint8List>? borrowMixdown() {
    if (_recording || _loan != null || _loanEnding != null) {
      return null;
    }
    final controller = StreamController<Uint8List>();
    _loan = controller;
    controller.onListen = () {
      _loanSource = _port.capture().listen(
        controller.add,
        onError: controller.addError,
        onDone: () => unawaited(_endLoan()),
      );
    };
    controller.onCancel = _endLoan;
    return controller.stream;
  }

  /// Ends the loan, if any, and completes once its platform capture stopped.
  Future<void> _endLoan() {
    final ending = _loanEnding;
    if (ending != null) {
      return ending;
    }
    final loan = _loan;
    if (loan == null) {
      return Future<void>.value();
    }
    final source = _loanSource;
    _loan = null;
    _loanSource = null;
    final done = () async {
      try {
        await source?.cancel();
      } finally {
        if (!loan.isClosed) {
          unawaited(loan.close());
        }
      }
    }();
    return _loanEnding = done.whenComplete(() => _loanEnding = null);
  }
}
