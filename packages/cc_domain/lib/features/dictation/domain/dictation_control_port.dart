import 'dart:typed_data';

/// One transcription update for an in-progress dictation (PRD 25 §2). The host
/// runs a rolling-window transcriber. While a window is being spoken it pushes
/// the window's text so far several times a second ([isInterim]), each update
/// replacing the one before; when the window is cut it pushes the settled
/// text, which replaces the tentative one for good. [isFinal] marks the last
/// update after the session stops.
class DictationPartial {
  /// Creates a [DictationPartial].
  const DictationPartial({
    required this.text,
    this.isInterim = false,
    this.isFinal = false,
  });

  /// The transcribed text of this window (already trimmed/de-hallucinated).
  /// Empty on an [isInterim] update that withdraws the tentative text.
  final String text;

  /// Whether [text] is the tentative reading of the window still being
  /// spoken, to be replaced by the next update.
  final bool isInterim;

  /// Whether this is the terminal update (the session stopped and drained).
  final bool isFinal;
}

/// Client-side control space for a host-run dictation session (PRD 25 §2).
///
/// The client captures the mic (16 kHz mono PCM16) and streams frames to the
/// host, which runs the SAME windowed transcriber the meeting recorder uses and
/// pushes back tentative and settled windows via [watchPartials]. The thin client owns no
/// ASR model — dictation runs over RPC exactly like meeting recording. The
/// owning workspace is injected by the host from the session binding, never a
/// parameter.
abstract interface class DictationControlPort {
  /// Starts a dictation session on the host; returns the server-minted id used
  /// for [ingestAudio] / [stop] / [watchPartials].
  ///
  /// With [noiseSuppression] the host turns down what is not the voice
  /// (music, a television, room noise) before it transcribes; without, it
  /// transcribes the audio as sent. It is the input profile's choice
  /// (`VoiceInputProcessing.noiseSuppression`).
  Future<String> start({required bool noiseSuppression});

  /// Streams one PCM16 (16 kHz mono) [pcm] frame into session [dictationId].
  /// [seq] is the per-session batch number, from 0; resending a batch under
  /// the same [seq] is safe, since the host ignores one it already has.
  Future<void> ingestAudio({
    required String dictationId,
    required int seq,
    required Uint8List pcm,
  });

  /// Stops the session, forcing a final flush of the trailing window.
  Future<void> stop({required String dictationId});

  /// The stream of transcription updates for [dictationId].
  Stream<DictationPartial> watchPartials(String dictationId);
}
