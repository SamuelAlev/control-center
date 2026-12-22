import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/mic_echo_canceller.dart';
import 'package:cc_natives/cc_natives.dart' show AecEngine;
import 'package:control_center/core/infrastructure/audio/system_audio_loopback.dart';
import 'package:control_center/core/infrastructure/speech/mic_front_end.dart';
import 'package:control_center/core/providers/audio_capture_providers.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';

/// The desktop's side of [MicFrontEnd]: what this machine is playing (music,
/// a film, a call) is cancelled out of the microphone, with the system audio
/// as the echo canceller's reference, the way a meeting recording does it.
///
/// The microphone never waits for the system audio. The cleaned stream starts
/// at once, and the reference joins when the system lets it: the capture may
/// be unsupported, refused, or held by a meeting recording, and a dictation
/// then goes on with the microphone alone.
///
/// The capture switches of `record` stay off: on macOS either of them moves
/// the microphone to voice-processing I/O, which silenced it and ducked the
/// output the system-audio tap reads.
class LoopbackMicFrontEnd implements MicFrontEnd {
  /// Creates a [LoopbackMicFrontEnd].
  ///
  /// [createEngine] builds the native echo canceller and throws when its
  /// library is missing: a broken install, reported by the failed start.
  LoopbackMicFrontEnd({
    required SystemAudioLoopback loopback,
    required AecEngine Function() createEngine,
    void Function(String message)? log,
  }) : _loopback = loopback,
       _createEngine = createEngine,
       _log = log;

  final SystemAudioLoopback _loopback;
  final AecEngine Function() _createEngine;
  final void Function(String message)? _log;

  MicEchoCanceller? _aec;
  StreamSubscription<Uint8List>? _reference;
  bool _disposed = false;

  @override
  RecordConfig configure(RecordConfig base) => base;

  @override
  Stream<Uint8List> clean(Stream<Uint8List> micRaw) {
    final clock = Stopwatch()..start();
    final aec = _aec = makeMicEchoCanceller(
      processor: _createEngine(),
      clockNow: () => clock.elapsedMilliseconds,
      log: _log,
    );
    unawaited(_attachReference(aec));
    return aec.cleanMic(micRaw);
  }

  /// Feeds [aec] the system audio as its reference once the system allows it.
  Future<void> _attachReference(MicEchoCanceller aec) async {
    try {
      if (!await _loopback.isSupported()) {
        _log?.call('echo reference: system audio capture is not supported');
        return;
      }
      if (!await _loopback.requestPermission()) {
        _log?.call('echo reference: system audio capture was not allowed');
        return;
      }
      if (_disposed) {
        return;
      }
      final mixdown = _loopback.borrowMixdown();
      if (mixdown == null) {
        _log?.call('echo reference: system audio is in use by a recording');
        return;
      }
      // The tapped stream is listened to only to keep the reference flowing.
      _reference = aec
          .referenceTap(mixdown)
          .listen(
            (_) {},
            onError: (Object e) => _log?.call('echo reference error: $e'),
          );
      _log?.call('echo reference: system audio attached');
    } on Object catch (e) {
      _log?.call('echo reference unavailable: $e');
    }
  }

  @override
  Future<void> dispose() async {
    if (_disposed) {
      return;
    }
    _disposed = true;
    await _reference?.cancel();
    _reference = null;
    await _aec?.dispose();
    _aec = null;
  }
}

/// Builds a session's [MicFrontEnd]: echo cancellation against the system
/// audio when the input profile asks for it, nothing otherwise. Noise
/// suppression is the host's work on every platform.
final micFrontEndFactoryProvider = Provider<MicFrontEndFactory>((ref) {
  final loopback = ref.watch(systemAudioLoopbackProvider);
  final createEngine = ref.watch(aecProcessorFactoryProvider);
  return (processing) => processing.echoCancellation
      ? LoopbackMicFrontEnd(
          loopback: loopback,
          createEngine: createEngine,
          log: (m) => AppLog.i('MicFrontEnd', m),
        )
      : const PassthroughMicFrontEnd();
});
