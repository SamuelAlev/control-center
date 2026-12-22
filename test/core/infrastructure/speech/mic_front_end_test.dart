import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/ports/system_audio_capture_port.dart';
import 'package:cc_natives/cc_natives.dart' show AecEngine, AecMetrics;
import 'package:control_center/core/infrastructure/audio/system_audio_loopback.dart';
import 'package:control_center/core/infrastructure/speech/mic_front_end_io.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:record/record.dart';

class _Engine implements AecEngine {
  int reverse = 0;
  int capture = 0;
  int disposed = 0;

  @override
  void processReverse(Uint8List block) => reverse++;

  @override
  Uint8List processCapture(Uint8List block, int streamDelayMs) {
    capture++;
    return block;
  }

  @override
  AecMetrics metrics() => AecMetrics.empty;

  @override
  void dispose() => disposed++;
}

class _Capture implements SystemAudioCapturePort {
  _Capture({this.supported = true, this.allowed = true});

  final bool supported;
  final bool allowed;
  final StreamController<Uint8List> audio = StreamController<Uint8List>();
  int captures = 0;

  @override
  Future<bool> isSupported() async => supported;

  @override
  Future<bool> requestPermission() async => allowed;

  @override
  Future<List<SystemAudioSource>> listSources() async => const [];

  @override
  Stream<Uint8List> capture({String? sourceId}) {
    captures++;
    return audio.stream;
  }

  @override
  Future<void> stop() async {}
}

/// One second of 16 kHz mono PCM16.
Uint8List _second() => Uint8List(32000);

void main() {
  const base = RecordConfig(
    encoder: AudioEncoder.pcm16bits,
    sampleRate: 16000,
    numChannels: 1,
  );

  test('the recorder switches stay off: the canceller is ours', () {
    final frontEnd = LoopbackMicFrontEnd(
      loopback: SystemAudioLoopback(_Capture()),
      createEngine: _Engine.new,
    );
    final config = frontEnd.configure(base);
    expect(config.echoCancel, isFalse);
    expect(config.autoGain, isFalse);
    expect(config.noiseSuppress, isFalse);
  });

  test('the system audio becomes the echo reference', () async {
    final engine = _Engine();
    final capture = _Capture();
    final frontEnd = LoopbackMicFrontEnd(
      loopback: SystemAudioLoopback(capture),
      createEngine: () => engine,
    );
    final mic = StreamController<Uint8List>();
    final cleaned = <Uint8List>[];
    final sub = frontEnd.clean(mic.stream).listen(cleaned.add);
    await pumpEventQueue();

    capture.audio.add(_second());
    mic.add(_second());
    await pumpEventQueue();

    expect(capture.captures, 1);
    expect(engine.reverse, greaterThan(0));
    expect(cleaned, isNotEmpty);

    await sub.cancel();
    await frontEnd.dispose();
    expect(engine.disposed, greaterThan(0));
  });

  for (final (name, capture) in [
    ('unsupported', _Capture(supported: false)),
    ('refused', _Capture(allowed: false)),
  ]) {
    test('the microphone still flows when the system audio is $name', () async {
      final engine = _Engine();
      final messages = <String>[];
      final frontEnd = LoopbackMicFrontEnd(
        loopback: SystemAudioLoopback(capture),
        createEngine: () => engine,
        log: messages.add,
      );
      final mic = StreamController<Uint8List>();
      final cleaned = <Uint8List>[];
      final sub = frontEnd.clean(mic.stream).listen(cleaned.add);
      mic.add(_second());
      await pumpEventQueue();

      expect(capture.captures, 0);
      expect(cleaned, isNotEmpty);
      expect(messages.where((m) => m.startsWith('echo reference')), isNotEmpty);
      await sub.cancel();
      await frontEnd.dispose();
    });
  }

  test(
    'a recording keeps the system audio; the dictation goes without',
    () async {
      final capture = _Capture();
      final loopback = SystemAudioLoopback(capture);
      final recording = loopback.capture().listen((_) {});
      await pumpEventQueue();

      final messages = <String>[];
      final frontEnd = LoopbackMicFrontEnd(
        loopback: loopback,
        createEngine: _Engine.new,
        log: messages.add,
      );
      final mic = StreamController<Uint8List>();
      final cleaned = <Uint8List>[];
      final sub = frontEnd.clean(mic.stream).listen(cleaned.add);
      mic.add(_second());
      await pumpEventQueue();

      expect(capture.captures, 1, reason: 'only the recording captures');
      expect(cleaned, isNotEmpty);
      expect(messages, contains(contains('in use by a recording')));
      await sub.cancel();
      await frontEnd.dispose();
      await recording.cancel();
    },
  );

  test(
    'a front end disposed before permission answers borrows nothing',
    () async {
      final capture = _Capture();
      final frontEnd = LoopbackMicFrontEnd(
        loopback: SystemAudioLoopback(capture),
        createEngine: _Engine.new,
      );
      final sub = frontEnd
          .clean(const Stream<Uint8List>.empty())
          .listen((_) {});
      await frontEnd.dispose();
      await pumpEventQueue();

      expect(capture.captures, 0);
      await sub.cancel();
    },
  );
}
