import 'dart:math' as math;
import 'dart:typed_data';

/// Decides whether a chunk of 16 kHz mono PCM16 audio contains speech. Used by
/// the transcription service to gate decodes (silent windows are never sent to
/// the ASR model) and to drive chunk rotation on speech-end.
///
/// Two implementations: the always-available [RmsSpeechActivityDetector] (an
/// energy threshold) and a learned Silero-VAD adapter in the data layer. The
/// service takes one of these so the gate is swappable and unit-testable.
abstract interface class SpeechActivityDetector {
  /// Whether [pcm16] (little-endian 16-bit mono) currently contains speech.
  bool isSpeech(Uint8List pcm16);

  /// Resets any streaming state (called at the start of a recording).
  void reset();

  /// Releases native resources, if any.
  void dispose();
}

/// Energy-threshold speech gate: speech iff the chunk's RMS amplitude is at or
/// above [threshold] (normalized 0–1). The portable fallback used whenever the
/// Silero VAD model is not installed; equivalent to the old inline RMS check.
class RmsSpeechActivityDetector implements SpeechActivityDetector {
  /// Creates an [RmsSpeechActivityDetector].
  const RmsSpeechActivityDetector({this.threshold = 0.012});

  /// RMS at or above this (normalized 0–1) counts as speech.
  final double threshold;

  @override
  bool isSpeech(Uint8List pcm16) => rmsOfPcm16(pcm16) >= threshold;

  @override
  void reset() {}

  @override
  void dispose() {}
}

/// Energy gate for a microphone somebody chose to speak into: the threshold
/// follows the room instead of being one fixed loudness.
///
/// A fixed gate reads a quiet voice as silence (a laptop microphone at arm's
/// length, without automatic gain, sits around the fixed 0.012), and audio
/// read as silence before a window opens is thrown away: whole seconds of a
/// dictation went missing. Here the threshold is [floorRatio] times the
/// quietest chunk of the last [memoryChunks], never above [ceiling] and never
/// under [minThreshold]. It is therefore never stricter than the fixed gate
/// at [ceiling]; it only opens further when the room is quiet enough to tell
/// a low voice from it.
class AdaptiveRmsSpeechActivityDetector implements SpeechActivityDetector {
  /// Creates an [AdaptiveRmsSpeechActivityDetector].
  AdaptiveRmsSpeechActivityDetector({
    this.ceiling = 0.012,
    this.minThreshold = 0.0015,
    this.floorRatio = 3,
    this.memoryChunks = 96,
  }) {
    if (minThreshold <= 0 || ceiling < minThreshold) {
      throw ArgumentError.value(
        ceiling,
        'ceiling',
        'must be at least minThreshold, which must be positive',
      );
    }
    if (floorRatio <= 1) {
      throw ArgumentError.value(floorRatio, 'floorRatio', 'must be above 1');
    }
    if (memoryChunks < 1) {
      throw ArgumentError.value(memoryChunks, 'memoryChunks', 'must be >= 1');
    }
  }

  /// The threshold while the room is unknown or loud (normalized 0–1).
  final double ceiling;

  /// The lowest the threshold goes, however silent the room.
  final double minThreshold;

  /// How far above the room's quietest chunk a chunk must be to be speech.
  final double floorRatio;

  /// Chunks the quietest one is looked for in (three seconds of 32 ms
  /// chunks: long enough to hold a gap between words, short enough to follow
  /// a fan that starts).
  final int memoryChunks;

  /// A stream that has not started yet delivers exact zeros; they say nothing
  /// about the room.
  static const double _deadInput = 0.00005;

  final List<double> _recent = <double>[];
  int _next = 0;

  /// The RMS a chunk must reach right now to count as speech.
  double get threshold {
    if (_recent.isEmpty) {
      return ceiling;
    }
    var floor = _recent.first;
    for (final rms in _recent) {
      if (rms < floor) {
        floor = rms;
      }
    }
    return math.min(ceiling, math.max(minThreshold, floor * floorRatio));
  }

  @override
  bool isSpeech(Uint8List pcm16) {
    final rms = rmsOfPcm16(pcm16);
    if (rms >= _deadInput) {
      if (_recent.length < memoryChunks) {
        _recent.add(rms);
      } else {
        _recent[_next] = rms;
        _next = (_next + 1) % memoryChunks;
      }
    }
    return rms >= threshold;
  }

  @override
  void reset() {
    _recent.clear();
    _next = 0;
  }

  @override
  void dispose() {}
}

/// A speech gate that fires only when EVERY wrapped detector agrees. Used to
/// pair a learned VAD with the `RmsSpeechActivityDetector` energy floor: Silero
/// answers "is this speech?" (energy-agnostic — it flags quiet residual echo
/// bleed too), the RMS floor answers "is it loud enough to be the near party?"
/// (vs. the far-end echo AEC3 attenuated but did not fully remove). Requiring
/// both keeps the learned VAD's anti-hallucination benefit without re-decoding
/// the residual the energy gate used to drop.
class AndSpeechActivityDetector implements SpeechActivityDetector {
  /// Creates an [AndSpeechActivityDetector] over `detectors` (all must agree).
  const AndSpeechActivityDetector(this._detectors);

  final List<SpeechActivityDetector> _detectors;

  @override
  bool isSpeech(Uint8List pcm16) {
    // Evaluate every detector (Silero is stateful and must see each chunk),
    // then require unanimity.
    var speech = true;
    for (final d in _detectors) {
      if (!d.isSpeech(pcm16)) {
        speech = false;
      }
    }
    return speech;
  }

  @override
  void reset() {
    for (final d in _detectors) {
      d.reset();
    }
  }

  @override
  void dispose() {
    for (final d in _detectors) {
      d.dispose();
    }
  }
}

/// Root-mean-square amplitude of a little-endian PCM16 buffer, normalized 0–1.
double rmsOfPcm16(Uint8List pcm16) {
  if (pcm16.length < 2) {
    return 0;
  }
  final view = ByteData.sublistView(pcm16);
  final n = pcm16.length ~/ 2;
  var sumSq = 0.0;
  for (var i = 0; i < n; i++) {
    final s = view.getInt16(i * 2, Endian.little) / 32768.0;
    sumSq += s * s;
  }
  final mean = sumSq / n;
  return mean <= 0 ? 0 : math.sqrt(mean);
}
