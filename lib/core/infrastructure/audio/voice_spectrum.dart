import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// Turns captured microphone audio into a few live band levels for a voice
/// meter: how loud the low, middle and high parts of the voice are right now,
/// each in 0..1.
///
/// Fed with the same 16 kHz mono PCM16 chunks the uplink sends, it measures
/// the newest [_frame] samples of each chunk (a 16 ms look at the spectrum),
/// so the bars are the signal the host is transcribing and a muted or dead
/// microphone reads flat. Levels rise at once and fall back over
/// [_releaseMs], which is what makes a bar meter readable rather than
/// flickering.
///
/// Listeners are notified once per chunk, about fifty times a second on
/// desktop. That is too often for provider state, so a widget listens to
/// [levels] directly and repaints only itself.
class VoiceSpectrumMeter {
  /// Creates a meter with [bandCount] bands (1 to 8).
  VoiceSpectrumMeter({this.bandCount = 3, this.sampleRate = 16000})
    : _levels = ValueNotifier<List<double>>(
        List.filled(bandCount < 1 ? 1 : bandCount, 0),
      ) {
    if (bandCount < 1 || bandCount > 8) {
      throw ArgumentError.value(bandCount, 'bandCount', 'must be 1 to 8');
    }
    // Bands are equal steps on a logarithmic scale across the range a voice
    // occupies, so each bar covers about the same musical width.
    const ratio = _highHz / _lowHz;
    _edges = [
      for (var i = 0; i <= bandCount; i++)
        (_lowHz * math.pow(ratio, i / bandCount) * _frame / sampleRate).round(),
    ];
  }

  /// Number of bands reported.
  final int bandCount;

  /// Sample rate of the audio passed to [add].
  final int sampleRate;

  static const int _frame = 256;
  static const double _lowHz = 120;
  static const double _highHz = 4000;

  // A band at or under the floor reads 0; one at the ceiling reads 1. Speech
  // captured without gain control sits between the two.
  static const double _floorDb = -62;
  static const double _ceilingDb = -24;

  // A voice carries less energy the higher the band; each band is lifted a
  // little more than the one below so the bars share the meter's range.
  static const double _tiltDbPerBand = 5;
  static const double _releaseMs = 220;

  static final Float64List _window = Float64List.fromList([
    for (var i = 0; i < _frame; i++)
      0.5 - 0.5 * math.cos(2 * math.pi * i / (_frame - 1)),
  ]);

  late final List<int> _edges;
  final ValueNotifier<List<double>> _levels;
  final Float64List _re = Float64List(_frame);
  final Float64List _im = Float64List(_frame);

  /// The current level of each band, lowest first, in 0..1.
  ValueListenable<List<double>> get levels => _levels;

  /// Measures [pcm16] (little-endian mono PCM16) and updates [levels].
  void add(Uint8List pcm16) {
    final samples = pcm16.lengthInBytes ~/ 2;
    if (_disposed || samples == 0) {
      return;
    }
    final view = ByteData.sublistView(pcm16);
    final take = math.min(samples, _frame);
    final first = samples - take;
    for (var i = 0; i < _frame; i++) {
      _re[i] = i < take
          ? view.getInt16((first + i) * 2, Endian.little) / 32768 * _window[i]
          : 0;
      _im[i] = 0;
    }
    _fft(_re, _im);

    final chunkMs = samples * 1000 / sampleRate;
    final release = math.min(1, chunkMs / _releaseMs);
    final previous = _levels.value;
    final next = List<double>.filled(bandCount, 0);
    for (var band = 0; band < bandCount; band++) {
      final from = math.max(1, _edges[band]);
      final to = math.max(from + 1, _edges[band + 1]);
      var power = 0.0;
      for (var k = from; k < to && k < _frame ~/ 2; k++) {
        power += _re[k] * _re[k] + _im[k] * _im[k];
      }
      // Scaled so a full-scale sine in the band reads about 0 dB (the Hann
      // window passes 3/8 of a signal's power).
      final meanSquare = 2 * power / (_frame * _frame * 0.375);
      final db = meanSquare <= 0
          ? _floorDb
          : 10 * math.log(meanSquare) / math.ln10 + band * _tiltDbPerBand;
      final target = ((db - _floorDb) / (_ceilingDb - _floorDb)).clamp(
        0.0,
        1.0,
      );
      final held = previous[band];
      next[band] = target >= held ? target : held + (target - held) * release;
    }
    _levels.value = next;
  }

  /// Drops every band to zero (the microphone closed).
  void reset() {
    if (!_disposed) {
      _levels.value = List.filled(bandCount, 0);
    }
  }

  bool _disposed = false;

  /// Releases the listenable. Audio still in flight from a closing
  /// microphone is ignored afterwards.
  void dispose() {
    _disposed = true;
    _levels.dispose();
  }

  // In-place radix-2 transform; [_frame] is a power of two.
  static void _fft(Float64List re, Float64List im) {
    final n = re.length;
    for (var i = 1, j = 0; i < n; i++) {
      var bit = n >> 1;
      for (; j & bit != 0; bit >>= 1) {
        j ^= bit;
      }
      j ^= bit;
      if (i < j) {
        final r = re[i];
        re[i] = re[j];
        re[j] = r;
        final m = im[i];
        im[i] = im[j];
        im[j] = m;
      }
    }
    for (var len = 2; len <= n; len <<= 1) {
      final angle = -2 * math.pi / len;
      final stepRe = math.cos(angle);
      final stepIm = math.sin(angle);
      for (var start = 0; start < n; start += len) {
        var wRe = 1.0;
        var wIm = 0.0;
        for (var k = 0; k < len ~/ 2; k++) {
          final a = start + k;
          final b = a + len ~/ 2;
          final tRe = re[b] * wRe - im[b] * wIm;
          final tIm = re[b] * wIm + im[b] * wRe;
          re[b] = re[a] - tRe;
          im[b] = im[a] - tIm;
          re[a] += tRe;
          im[a] += tIm;
          final nextRe = wRe * stepRe - wIm * stepIm;
          wIm = wRe * stepIm + wIm * stepRe;
          wRe = nextRe;
        }
      }
    }
  }
}
