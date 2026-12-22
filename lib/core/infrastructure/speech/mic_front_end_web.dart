import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/value_objects/voice_input_processing.dart';
import 'package:control_center/core/infrastructure/speech/mic_front_end.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';

/// The browser's side of [MicFrontEnd]: the page cannot hear what the machine
/// plays, so the browser's own echo cancellation and noise suppression are
/// switched on in the capture itself, as the input profile asks.
class BrowserMicFrontEnd implements MicFrontEnd {
  /// Creates a [BrowserMicFrontEnd] applying [_processing].
  const BrowserMicFrontEnd(this._processing);

  final VoiceInputProcessing _processing;

  @override
  RecordConfig configure(RecordConfig base) => base.copyWith(
    echoCancel: _processing.echoCancellation,
    noiseSuppress: _processing.noiseSuppression,
  );

  @override
  Stream<Uint8List> clean(Stream<Uint8List> micRaw) => micRaw;

  @override
  Future<void> dispose() async {}
}

/// Builds a session's [MicFrontEnd].
final micFrontEndFactoryProvider = Provider<MicFrontEndFactory>(
  (ref) => BrowserMicFrontEnd.new,
);
