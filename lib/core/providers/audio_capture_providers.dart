// Desktop-only capture bindings (device I/O, not business logic): the system
// audio this machine plays and the signal-level echo canceller that takes it
// out of a microphone. Transcription, persistence and every model run on the
// connected `cc_server`; this is the part that has to happen where the audio
// is captured. cc_natives only, so it stays on the client side of the
// thin-client boundary. Never imported from a file the web build reaches.
library;

import 'package:cc_domain/features/meetings/domain/services/mic_echo_canceller.dart';
import 'package:cc_natives/cc_natives.dart';
import 'package:control_center/core/infrastructure/audio/aec_mic_filter.dart';
import 'package:control_center/core/infrastructure/audio/plugin_system_audio_capture.dart';
import 'package:control_center/core/infrastructure/audio/system_audio_loopback.dart';
import 'package:control_center/core/storage/control_center_paths.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// This machine's system (loopback) audio. One instance for the app: a
/// meeting recording captures it as the "them" channel through the
/// `SystemAudioCapturePort` it implements, and a dictation borrows it as the
/// echo canceller's reference when no recording holds it.
final systemAudioLoopbackProvider = Provider<SystemAudioLoopback>((ref) {
  return SystemAudioLoopback(PluginSystemAudioCapture());
});

/// Factory for a fresh native AEC processor. WebRTC AEC3's handle is stateful,
/// so one is created per capture and disposed when it ends.
///
/// The native library is REQUIRED: [AecProcessor.create] throws
/// [AecUnavailable] (failing the start loudly, with the build script named)
/// instead of silently capturing an echo-laden track.
final aecProcessorFactoryProvider = Provider<AecProcessor Function()>((ref) {
  return () => AecProcessor.create(explicitPaths: aecFfiDylibCandidatePaths());
});

/// Builds a signal-level mic echo canceller, returning the domain
/// [MicEchoCanceller] port so a capture controller never names the
/// implementation. A null [processor] (no far-end reference to cancel
/// against, or echo cancellation turned off) yields an identity passthrough.
MicEchoCanceller makeMicEchoCanceller({
  AecEngine? processor,
  int Function()? clockNow,
  void Function(String message)? log,
}) {
  return AecMicFilter(processor: processor, clockNow: clockNow, log: log);
}
