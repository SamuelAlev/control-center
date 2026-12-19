import 'dart:math' as math;
import 'dart:typed_data';

import 'package:control_center/core/infrastructure/audio/voice_spectrum.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List _tone(double hz, {double amplitude = 0.2, int samples = 512}) {
  final out = Uint8List(samples * 2);
  final view = ByteData.sublistView(out);
  for (var i = 0; i < samples; i++) {
    final v = amplitude * math.sin(2 * math.pi * hz * i / 16000);
    view.setInt16(i * 2, (v * 32767).round(), Endian.little);
  }
  return out;
}

void main() {
  test('silence reads flat', () {
    final meter = VoiceSpectrumMeter()..add(Uint8List(1024));
    expect(meter.levels.value, [0, 0, 0]);
  });

  test('a tone lifts the band it falls in above the others', () {
    final low = VoiceSpectrumMeter()..add(_tone(200));
    expect(low.levels.value[0], greaterThan(0.5));
    expect(low.levels.value[0], greaterThan(low.levels.value[2]));

    final high = VoiceSpectrumMeter()..add(_tone(2500));
    expect(high.levels.value[2], greaterThan(0.5));
    expect(high.levels.value[2], greaterThan(high.levels.value[0]));
  });

  test('levels rise at once and fall back gradually', () {
    final meter = VoiceSpectrumMeter()..add(_tone(200));
    final peak = meter.levels.value[0];
    meter.add(Uint8List(512 * 2));
    final after = meter.levels.value[0];
    expect(after, lessThan(peak));
    expect(after, greaterThan(0), reason: 'one quiet chunk is not a drop to 0');
  });

  test('audio arriving after dispose is ignored', () {
    final meter = VoiceSpectrumMeter()..dispose();
    expect(() => meter.add(_tone(200)), returnsNormally);
    expect(meter.reset, returnsNormally);
  });
}
