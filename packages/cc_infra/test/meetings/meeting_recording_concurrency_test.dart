import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_repository.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_transcriber.dart';
import 'package:cc_infra/src/meetings/meeting_recording_session.dart';
import 'package:cc_infra/src/speech/speech_front_end.dart';
import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// One `cc_server`, two clients, each recording its own meeting at the same
/// time. The host keys sessions by `(workspaceId, meetingId)` with a
/// server-minted id per `start`, so concurrent recordings never collide; this
/// pins that isolation: distinct ids + distinct audio dirs and each session's
/// streamed PCM lands ONLY in its own `them.wav` (no cross-contamination).
void main() {
  group('MeetingRecordingService concurrency', () {
    late Directory dir;
    late _InMemoryMeetingRepo repo;
    late DomainEventBus bus;
    late MeetingRecordingService service;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mtg_concurrency');
      repo = _InMemoryMeetingRepo();
      bus = DomainEventBus();
      service = MeetingRecordingService(
        repository: repo,
        transcriber: _SilentTranscriber(),
        frontEnd: const EnergyOnlySpeechFrontEnd(),
        eventBus: bus,
        paths: CcPaths(dir.path),
      );
    });

    tearDown(() async {
      await service.dispose();
      bus.dispose();
      if (dir.existsSync()) {
        await dir.delete(recursive: true);
      }
    });

    test('two simultaneous recordings stay isolated', () async {
      const ws = 'ws-1';
      // Two clients open recordings concurrently against the same server.
      final idA = await service.start(
        workspaceId: ws,
        title: 'A',
        mode: 'remote',
        noiseSuppression: false,
      );
      final idB = await service.start(
        workspaceId: ws,
        title: 'B',
        mode: 'remote',
        noiseSuppression: false,
      );

      expect(idA, isNot(idB), reason: 'server mints a unique id per recording');
      expect(service.isRecording(ws, idA), isTrue);
      expect(
        service.isRecording(ws, idB),
        isTrue,
        reason: 'both recordings are live at once',
      );

      // Each client streams a distinct, recognizable PCM pattern.
      final aBytes = Uint8List.fromList(List.filled(32000, 0x11));
      final bBytes = Uint8List.fromList(List.filled(32000, 0x22));
      await service.ingest(
        workspaceId: ws,
        meetingId: idA,
        channel: 'them',
        seq: 0,
        pcm: aBytes,
      );
      await service.ingest(
        workspaceId: ws,
        meetingId: idB,
        channel: 'them',
        seq: 0,
        pcm: bBytes,
      );

      await service.stop(workspaceId: ws, meetingId: idA);
      await service.stop(workspaceId: ws, meetingId: idB);

      expect(service.isRecording(ws, idA), isFalse);
      expect(service.isRecording(ws, idB), isFalse);

      final mA = await repo.getById(ws, idA);
      final mB = await repo.getById(ws, idB);
      expect(mA, isNotNull);
      expect(mB, isNotNull);
      expect(mA!.audioPath, isNotNull);
      expect(mB!.audioPath, isNotNull);
      expect(
        mA.audioPath,
        isNot(mB.audioPath),
        reason: 'each meeting retains audio in its own directory',
      );

      // The retained per-channel WAV holds exactly that session's PCM, after the
      // 44-byte RIFF/WAVE header — neither stream bled into the other's file.
      final aWav = await File(p.join(mA.audioPath!, 'them.wav')).readAsBytes();
      final bWav = await File(p.join(mB.audioPath!, 'them.wav')).readAsBytes();
      expect(aWav.sublist(44), aBytes);
      expect(bWav.sublist(44), bBytes);
    });

    test('noise suppression cleans what the recognizer hears of the '
        'microphone, never the other side or the retained audio', () async {
      const ws = 'ws-1';
      final frontEnd = _MarkingFrontEnd();
      final transcriber = _ProbeTranscriber();
      final recorder = MeetingRecordingService(
        repository: repo,
        transcriber: transcriber,
        frontEnd: frontEnd,
        eventBus: bus,
        paths: CcPaths(dir.path),
      );
      final id = await recorder.start(
        workspaceId: ws,
        title: 'Noisy',
        mode: 'remote',
        noiseSuppression: true,
      );
      // Two seconds per channel, loud enough for the loudness gate.
      final mic = Uint8List(64000)..fillRange(0, 64000, 0x11);
      final them = Uint8List(64000)..fillRange(0, 64000, 0x22);
      await recorder.ingest(
        workspaceId: ws,
        meetingId: id,
        channel: 'me',
        seq: 0,
        pcm: mic,
      );
      await recorder.ingest(
        workspaceId: ws,
        meetingId: id,
        channel: 'them',
        seq: 0,
        pcm: them,
      );
      await recorder.stop(workspaceId: ws, meetingId: id);

      expect(frontEnd.asked, [true], reason: 'only the microphone is cleaned');
      expect(frontEnd.gates, 2, reason: 'both channels are gated');
      expect(transcriber.firstBytes.toSet(), {_MarkingFrontEnd.marker, 0x22});
      final meeting = await repo.getById(ws, id);
      final meWav = await File(
        p.join(meeting!.audioPath!, 'me.wav'),
      ).readAsBytes();
      expect(meWav.sublist(44), mic);
    });

    test('a resent batch is appended once, per channel', () async {
      const ws = 'ws-1';
      final id = await service.start(
        workspaceId: ws,
        title: 'Resend',
        mode: 'remote',
        noiseSuppression: false,
      );
      final first = Uint8List.fromList(List.filled(3200, 0x11));
      final second = Uint8List.fromList(List.filled(3200, 0x22));
      final mic = Uint8List.fromList(List.filled(3200, 0x33));

      Future<void> ingest(String channel, int seq, Uint8List pcm) =>
          service.ingest(
            workspaceId: ws,
            meetingId: id,
            channel: channel,
            seq: seq,
            pcm: pcm,
          );

      await ingest('them', 0, first);
      // The client never got the answer to seq 0 and sends it again.
      await ingest('them', 0, first);
      await ingest('them', 1, second);
      // Channels number their batches independently.
      await ingest('me', 0, mic);
      await service.stop(workspaceId: ws, meetingId: id);

      final meeting = await repo.getById(ws, id);
      final them = await File(
        p.join(meeting!.audioPath!, 'them.wav'),
      ).readAsBytes();
      final me = await File(p.join(meeting.audioPath!, 'me.wav')).readAsBytes();
      expect(them.sublist(44), [...first, ...second]);
      expect(me.sublist(44), mic);
    });
  });
}

/// A transcriber that recognizes nothing — keeps the concurrency test
/// deterministic (no segments), since WAV retention is independent of decoding.
/// Records what it was asked for and replaces a cleaned stream's audio with
/// [marker] bytes of the same length.
class _MarkingFrontEnd implements SpeechFrontEnd {
  static const marker = 0x5a;
  final List<bool> asked = [];
  int gates = 0;

  @override
  SpeechActivityDetector gate(SpeechActivityDetector energy) {
    gates++;
    return energy;
  }

  @override
  Stream<Uint8List> microphone(
    Stream<Uint8List> pcm, {
    required bool noiseSuppression,
  }) {
    asked.add(noiseSuppression);
    return noiseSuppression
        ? pcm.map((c) => Uint8List(c.length)..fillRange(0, c.length, marker))
        : pcm;
  }
}

/// Remembers the first byte of every window it is asked to decode.
class _ProbeTranscriber extends _SilentTranscriber {
  final List<int> firstBytes = [];

  @override
  Future<String> transcribeChunk(Uint8List pcm16) async {
    firstBytes.add(pcm16.first);
    return '';
  }
}

class _SilentTranscriber implements SpeechTranscriber {
  @override
  Future<void> initialize() async {}

  @override
  Future<String> transcribeChunk(Uint8List pcm16) async => '';

  @override
  Stream<TranscriptionResult> transcribe(Stream<List<int>> audio) =>
      const Stream.empty();

  @override
  Future<void> dispose() async {}

  @override
  bool get isReady => true;

  @override
  String get displayName => 'silent-fake';
}

/// Minimal in-memory [MeetingRepository] — only the methods the recording
/// session touches are implemented; the rest throw via [noSuchMethod].
class _InMemoryMeetingRepo implements MeetingRepository {
  final Map<String, Meeting> _meetings = {};
  final Map<String, List<MeetingSegment>> _segments = {};

  String _k(String workspaceId, String id) => '$workspaceId/$id';

  @override
  Future<void> upsert(Meeting meeting) async {
    _meetings[_k(meeting.workspaceId, meeting.id)] = meeting;
  }

  @override
  Future<Meeting?> getById(String workspaceId, String id) async =>
      _meetings[_k(workspaceId, id)];

  @override
  Future<void> appendSegment(MeetingSegment segment) async {
    (_segments[_k(segment.workspaceId, segment.meetingId)] ??= []).add(segment);
  }

  @override
  Future<List<MeetingSegment>> getSegments(
    String workspaceId,
    String meetingId,
  ) async => List.of(_segments[_k(workspaceId, meetingId)] ?? const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    '${invocation.memberName} not stubbed in _InMemoryMeetingRepo',
  );
}
