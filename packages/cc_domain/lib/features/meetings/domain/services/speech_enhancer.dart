import 'dart:typed_data';

/// Turns down what is not the voice in a stream of 16 kHz mono PCM16: music,
/// a television, room noise. One instance serves one stream, in order.
///
/// It runs ahead of the speech gate and the recognizer, so both hear mostly
/// speech. The implementation drives a native model and lives in the data
/// layer; the transcription service depends only on this interface.
abstract interface class SpeechEnhancer {
  /// Feeds the next [pcm16] chunk and returns the cleaned audio that is ready.
  ///
  /// The model works in fixed hops and holds back what does not fill one, so
  /// the result can be shorter than [pcm16] (even empty) or longer. Over a
  /// whole stream ended with [finish], as many bytes come out as went in.
  Uint8List process(Uint8List pcm16);

  /// Ends the stream and returns the cleaned audio still held back. The
  /// enhancer is ready for a new stream afterwards.
  Uint8List finish();

  /// Releases native resources. Idempotent.
  void dispose();
}

/// Cleans whole microphone streams for a host: the [SpeechEnhancer] work done
/// off the caller's event loop, one stream at a time.
abstract interface class SpeechEnhancementPort {
  /// [pcm] (16 kHz mono PCM16) with what is not the voice turned down, in
  /// order and on the same clock: once [pcm] ends, as many bytes have come
  /// out as went in.
  ///
  /// Never fails the stream it is given. Where the enhancer is not available
  /// (its model is not installed yet) the result is [pcm] itself, and one
  /// that breaks mid-stream hands the rest through as it came.
  Stream<Uint8List> enhance(Stream<Uint8List> pcm);
}
