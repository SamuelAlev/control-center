/// What happens to a dictation's microphone where it is captured, before its
/// audio leaves for the host.
///
/// The desktop cancels what the machine itself is playing out of the
/// microphone, against the system audio as reference
/// (`mic_front_end_io.dart`). A browser has no access to that audio and does
/// its own echo cancellation inside the capture (`mic_front_end_web.dart`).
library;

import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/value_objects/voice_input_processing.dart';
import 'package:record/record.dart';

export 'mic_front_end_io.dart'
    if (dart.library.js_interop) 'mic_front_end_web.dart';

/// One capture's client-side microphone processing. Built per session by the
/// `micFrontEndFactoryProvider` and disposed when the session ends.
abstract interface class MicFrontEnd {
  /// [base] with this platform's capture switches for the session applied.
  RecordConfig configure(RecordConfig base);

  /// The microphone stream [micRaw], cleaned. Listening to the result starts
  /// the work; cancelling it stops it.
  Stream<Uint8List> clean(Stream<Uint8List> micRaw);

  /// Releases what the session held. Call after the cleaned stream's
  /// subscription is cancelled.
  Future<void> dispose();
}

/// Builds the [MicFrontEnd] for a session that applies [processing].
typedef MicFrontEndFactory =
    MicFrontEnd Function(VoiceInputProcessing processing);

/// A [MicFrontEnd] that changes nothing.
class PassthroughMicFrontEnd implements MicFrontEnd {
  /// Creates a [PassthroughMicFrontEnd].
  const PassthroughMicFrontEnd();

  @override
  RecordConfig configure(RecordConfig base) => base;

  @override
  Stream<Uint8List> clean(Stream<Uint8List> micRaw) => micRaw;

  @override
  Future<void> dispose() async {}
}
