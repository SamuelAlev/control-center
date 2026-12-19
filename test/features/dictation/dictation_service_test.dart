import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_transcriber.dart';
import 'package:cc_infra/src/dictation/dictation_service.dart';
import 'package:cc_infra/src/meetings/meeting_transcription_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Flags every chunk as speech so the windowing path never drops a window.
class _AlwaysSpeech implements SpeechActivityDetector {
  @override
  bool isSpeech(Uint8List pcm16) => true;
  @override
  void reset() {}
  @override
  void dispose() {}
}

/// Returns a fixed transcript for every decoded window.
class _FixedTranscriber implements SpeechTranscriber {
  _FixedTranscriber(this.text);
  final String text;
  @override
  bool get isReady => true;
  @override
  String get displayName => 'fixed';
  @override
  Future<void> initialize() async {}
  @override
  Future<void> dispose() async {}
  @override
  Stream<TranscriptionResult> transcribe(Stream<List<int>> audio) =>
      const Stream.empty();
  @override
  Future<String> transcribeChunk(Uint8List pcm16) async => text;
}

class _InitCountingTranscriber extends _FixedTranscriber {
  _InitCountingTranscriber() : super('unused');
  int initialized = 0;
  @override
  Future<void> initialize() async => initialized++;
}

void main() {
  DictationService service(String text) => DictationService(
    transcriber: _FixedTranscriber('unused'),
    transcription: MeetingTranscriptionService(
      _FixedTranscriber(text),
      detectorFactory: _AlwaysSpeech.new,
    ),
  );

  // ~1.6s of 16 kHz mono PCM16 (content irrelevant — the detector always flags
  // speech); enough for the final flush to emit one window on stop.
  final pcm = Uint8List(16000 * 2 * 2);

  test(
    'start mints a workspace-scoped id; stop drains a final partial',
    () async {
      final s = service('hello world');
      final id = s.start('ws1');
      expect(id, contains('ws1'));

      final collected = s.watch(id).toList();
      s.ingest(id, 0, pcm);
      await s.stop(id);

      final partials = await collected.timeout(const Duration(seconds: 5));
      expect(partials, isNotEmpty);
      expect(
        partials.any((p) => p.text == 'hello world'),
        isTrue,
        reason: 'the decoded window text must stream back',
      );
      expect(
        partials.last.isFinal,
        isTrue,
        reason: 'stop must emit a terminal isFinal partial',
      );
    },
  );

  test(
    'the words being spoken stream back tentatively before they settle',
    () async {
      final s = DictationService(
        transcriber: _FixedTranscriber('unused'),
        transcription: MeetingTranscriptionService(
          _FixedTranscriber('hello world'),
          detectorFactory: _AlwaysSpeech.new,
          interimEveryMs: 100,
        ),
      );
      final id = s.start('ws1');
      final collected = s.watch(id).toList();
      // Half a second of speech in microphone-sized batches.
      for (var seq = 0; seq < 4; seq++) {
        s.ingest(id, seq, Uint8List(16000 * 2 ~/ 8));
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      await s.stop(id);

      final partials = await collected.timeout(const Duration(seconds: 5));
      final firstSettled = partials.indexWhere((p) => !p.isInterim);
      expect(partials.first.isInterim, isTrue);
      expect(partials.first.text, 'hello world');
      expect(firstSettled, greaterThan(0));
      expect(partials[firstSettled].text, 'hello world');
      expect(partials.last.isFinal, isTrue);
    },
  );

  test('starting a session loads the model before the first decode', () async {
    final transcriber = _InitCountingTranscriber();
    final s = DictationService(
      transcriber: transcriber,
      transcription: MeetingTranscriptionService(
        _FixedTranscriber('x'),
        detectorFactory: _AlwaysSpeech.new,
      ),
    );
    final id = s.start('ws1');
    expect(transcriber.initialized, 1);
    await s.stop(id);
  });

  test('the last session stopping reports idle, not before', () async {
    var idle = 0;
    final s = DictationService(
      transcriber: _FixedTranscriber('unused'),
      transcription: MeetingTranscriptionService(
        _FixedTranscriber('x'),
        detectorFactory: _AlwaysSpeech.new,
      ),
      onIdle: () => idle++,
    );
    final a = s.start('ws1');
    final b = s.start('ws1');
    expect(s.hasActiveSessions, isTrue);

    await s.stop(a);
    expect(idle, 0, reason: 'another dictation still needs the model');

    await s.stop(b);
    expect(idle, 1);
    expect(s.hasActiveSessions, isFalse);
  });

  test('watch on an unknown session is an empty stream', () async {
    final s = service('x');
    expect(await s.watch('nope').toList(), isEmpty);
  });

  test('two sessions get distinct ids', () {
    final s = service('x');
    expect(s.start('ws1'), isNot(s.start('ws1')));
  });

  test('a low voice is transcribed, not gated out as silence', () async {
    // A laptop microphone without automatic gain: the voice (RMS 0.006) sits
    // under the fixed 0.012 gate, which threw seconds of a dictation away.
    Uint8List level(int chunks, int amplitude) {
      final out = Uint8List(chunks * 512 * 2);
      final view = ByteData.sublistView(out);
      for (var i = 0; i < chunks * 512; i++) {
        view.setInt16(i * 2, amplitude, Endian.little);
      }
      return out;
    }

    final audio = BytesBuilder()..add(level(16, 20)); // half a second of room
    for (var i = 0; i < 23; i++) {
      audio
        ..add(level(6, 200)) // voice
        ..add(level(2, 20)); // the gap between two words
    }
    final recording = audio.takeBytes();

    final windows = <int>[];
    final s = DictationService(transcriber: _CountingTranscriber(windows));
    final id = s.start('ws1');
    final collected = s.watch(id).toList();
    var seq = 0;
    for (var off = 0; off < recording.length; off += 4096) {
      final end = off + 4096 > recording.length ? recording.length : off + 4096;
      s.ingest(id, seq++, Uint8List.sublistView(recording, off, end));
    }
    await s.stop(id);
    final partials = await collected.timeout(const Duration(seconds: 5));

    expect(
      partials.where((p) => !p.isInterim && !p.isFinal).map((p) => p.text),
      ['x'],
    );
    // The window that settled holds the whole utterance (5.9 s of it).
    expect(windows.reduce((a, b) => a > b ? a : b), greaterThan(5 * 32000));
  });

  test('a resent batch is transcribed once', () async {
    Future<int> decodedBytes({required bool resend}) async {
      final windows = <int>[];
      final s = DictationService(
        transcriber: _FixedTranscriber('unused'),
        transcription: MeetingTranscriptionService(
          _CountingTranscriber(windows),
          detectorFactory: _AlwaysSpeech.new,
        ),
      );
      final id = s.start('ws1');
      final collected = s.watch(id).toList();
      s.ingest(id, 0, pcm);
      if (resend) {
        // The client never got the answer to seq 0 and sends it again.
        s.ingest(id, 0, pcm);
      }
      await s.stop(id);
      await collected.timeout(const Duration(seconds: 5));
      return windows.fold<int>(0, (sum, bytes) => sum + bytes);
    }

    expect(
      await decodedBytes(resend: true),
      await decodedBytes(resend: false),
      reason: 'the resend adds no audio to what is transcribed',
    );
  });
}

/// Records the byte length of every window it is asked to decode.
class _CountingTranscriber extends _FixedTranscriber {
  _CountingTranscriber(this.windows) : super('x');
  final List<int> windows;
  @override
  Future<String> transcribeChunk(Uint8List pcm16) async {
    windows.add(pcm16.length);
    return text;
  }
}
