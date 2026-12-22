/// @docImport 'package:cc_infra/src/meetings/meeting_summary_reconciler.dart';
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/meeting_events.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_repository.dart';
import 'package:cc_domain/features/meetings/domain/services/meeting_transcript_formatter.dart';
import 'package:cc_domain/features/meetings/domain/services/meeting_transcription_port.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_transcriber.dart';
import 'package:cc_domain/features/meetings/domain/services/transcribed_window.dart';
import 'package:cc_domain/features/meetings/domain/value_objects/meeting_live_text.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/meetings/meeting_echo_filter.dart';
import 'package:cc_infra/src/meetings/meeting_transcription_service.dart';
import 'package:cc_infra/src/speech/speech_front_end.dart';
import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:cc_infra/src/util/wav_io.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

/// Audio channel a [MeetingRecordingService.ingest] frame belongs to. Mirrors
/// [MeetingSpeaker]: `me` is the local microphone, `them` is the captured
/// system / meeting audio (browser screenshare).
enum RecordingChannel {
  /// The local user's microphone (`getUserMedia`).
  me,

  /// The shared system / meeting audio (`getDisplayMedia`).
  them;

  /// Parses a wire channel tag, rejecting anything unrecognized.
  static RecordingChannel parse(String value) =>
      RecordingChannel.values.firstWhere(
        (c) => c.name == value,
        orElse: () => throw ArgumentError.value(
          value,
          'channel',
          'unknown audio channel',
        ),
      );

  /// The transcript speaker channel this audio channel maps onto.
  MeetingSpeaker get speaker =>
      this == RecordingChannel.me ? MeetingSpeaker.me : MeetingSpeaker.them;
}

/// Host-side meeting recorder for streamed 16 kHz mono PCM16 over RPC
/// (`meeting.startRecording` / `ingestAudio` / `stopRecording`).
///
/// Same windowed transcription + [MeetingEchoFilter] as desktop capture: one
/// [_RecordingSession] per `(workspaceId, meetingId)`, RMS-gated
/// [MeetingTranscriptionService] per channel, live segments via
/// `meeting.watchSegments`. Stop → `processing` + [MeetingRecordingStopped]
/// (`meeting_summary` / [MeetingSummaryReconciler] finalize to `done`).
/// [ingest]/[stop] without an open session in the caller's workspace throw.
/// Many concurrent sessions; shared [SpeechTranscriber] serializes decodes
/// while channels buffer (no starve).
class MeetingRecordingService {
  /// Creates a [MeetingRecordingService].
  ///
  /// [_transcriber] is the shared speech recognizer (one worker isolate); every
  /// session's per-channel [MeetingTranscriptionService] decodes through it, so
  /// decodes serialize across channels and meetings — fine for the low
  /// concurrency a single host sees.
  MeetingRecordingService({
    required this._repository,
    required this._transcriber,
    required this._frontEnd,
    required this._eventBus,
    required this._paths,
    this._onIdle,
    this.onAudioPersisted,
  });

  final MeetingRepository _repository;
  final SpeechTranscriber _transcriber;

  /// Gates both channels and cleans the microphone (see [SpeechFrontEnd]).
  final SpeechFrontEnd _frontEnd;
  final DomainEventBus _eventBus;

  /// Invoked after the LAST live session drains and closes. The host uses it
  /// to release the loaded ASR model (hundreds of MB) between recordings; the
  /// transcriber reloads lazily when the next session's first window decodes.
  final void Function()? _onIdle;

  /// Resolves the on-disk meeting audio directory (`<dataDir>/meetings/<id>/`)
  /// where each session retains its per-channel WAVs for diarization + playback.
  final CcPaths _paths;

  /// Catalog retained WAV files once their headers and samples are complete.
  final Future<void> Function(String workspaceId, String path)?
  onAudioPersisted;

  static const Uuid _uuid = Uuid();
  final Map<String, _RecordingSession> _sessions = {};

  String _key(String workspaceId, String meetingId) =>
      '$workspaceId/$meetingId';

  /// Begins a recording: mints a meeting id, creates the [Meeting] row (status
  /// `recording`) in [workspaceId], opens a transcription session and returns
  /// the new meeting id (the client uses it for `ingestAudio` / `stopRecording`
  /// and `meeting.watchSegments`). [mode] is a [MeetingMode] name (`remote` /
  /// `inPerson`); an unknown value falls back to remote.
  ///
  /// The server mints the id (rather than trusting a client value) so a client
  /// can never collide with — and clobber, via `upsert`'s insert-or-replace — a
  /// meeting in another workspace; the new id is unique and owned by
  /// [workspaceId] from creation.
  ///
  /// With [noiseSuppression] the microphone is cleaned before it is
  /// transcribed. The other side is never touched, and the retained
  /// `me.wav` keeps the microphone as it arrived.
  Future<String> start({
    required String workspaceId,
    required String title,
    required String mode,
    required bool noiseSuppression,
  }) async {
    final meetingId = _uuid.v4();
    final trimmed = title.trim();
    final now = DateTime.now();

    // Retain the streamed PCM as per-channel WAVs (`me.wav` / `them.wav`) under
    // the meeting's audio dir and record that dir as `audioPath`. This is what
    // unlocks the host's offline `meeting_summary` steps — diarization (reads
    // `them.wav`/`me.wav`) and playback assembly (mixes them into `mixed.wav`) —
    // for audio that arrives over RPC rather than from native desktop capture.
    // Retention is best-effort: a filesystem failure disables it (audioPath stays
    // null, those steps skip) but never blocks transcription.
    WavStreamWriter? meWav;
    WavStreamWriter? themWav;
    String? audioPath;
    try {
      final dir = await _paths.meetingAudioDir(meetingId);
      meWav = await WavStreamWriter.create(p.join(dir.path, 'me.wav'));
      themWav = await WavStreamWriter.create(p.join(dir.path, 'them.wav'));
      audioPath = dir.path;
    } on Object catch (e) {
      CcInfraLog.warning(
        'MeetingRecordingService: audio retention disabled for $meetingId: $e',
      );
      await meWav?.close();
      await themWav?.close();
      meWav = null;
      themWav = null;
      audioPath = null;
    }

    await _repository.upsert(
      Meeting(
        id: meetingId,
        workspaceId: workspaceId,
        title: trimmed.isEmpty ? 'New meeting' : trimmed,
        status: MeetingStatus.recording,
        mode: MeetingMode.fromStorage(mode),
        // A user-supplied title is "custom" so the summarizer won't rename it;
        // an empty title leaves the door open for a content-derived title.
        titleIsCustom: trimmed.isNotEmpty,
        audioPath: audioPath,
        createdAt: now,
        updatedAt: now,
        startedAt: now,
      ),
    );
    final session = _RecordingSession(
      workspaceId: workspaceId,
      meetingId: meetingId,
      repository: _repository,
      transcription: MeetingTranscriptionService(
        _transcriber,
        interimEveryMs: 500,
        detectorFactory: () =>
            _frontEnd.gate(const RmsSpeechActivityDetector()),
      ),
      cleanMicrophone: (pcm) =>
          _frontEnd.microphone(pcm, noiseSuppression: noiseSuppression),
      meWav: meWav,
      themWav: themWav,
    )..start();
    _sessions[_key(workspaceId, meetingId)] = session;
    return meetingId;
  }

  /// What each side of the open recording [meetingId] is saying right now,
  /// before it settles into a segment (see [MeetingLiveText]): the current
  /// words first, so a late watcher is not blank until the next change, then
  /// every change until the recording ends. When [workspaceId] has no such
  /// recording open, a single empty frame.
  Stream<MeetingLiveText> watchLiveText(
    String workspaceId,
    String meetingId,
  ) async* {
    final session = _sessions[_key(workspaceId, meetingId)];
    yield session?.currentLiveText ?? MeetingLiveText.none;
    if (session != null) {
      yield* session.liveText;
    }
  }

  /// Feeds one PCM16 (16 kHz mono) [pcm] batch on [channel] into the open
  /// session for [meetingId] in [workspaceId]. [seq] is the client's per-channel
  /// batch number, from 0: the client awaits each call, so arrival order is
  /// capture order, and it resends a batch whose answer it never got under the
  /// same [seq]. A [seq] the session already has is that resend and is ignored,
  /// so the audio is never appended twice; a jump forward is logged as a gap.
  /// Throws when no session is open (a foreign or already-stopped meeting).
  Future<void> ingest({
    required String workspaceId,
    required String meetingId,
    required String channel,
    required int seq,
    required Uint8List pcm,
  }) async {
    final session = _sessions[_key(workspaceId, meetingId)];
    if (session == null) {
      throw StateError(
        'No active recording for meeting $meetingId in this workspace.',
      );
    }
    session.ingest(RecordingChannel.parse(channel), seq, pcm);
  }

  /// Stops the recording: drains transcription + the echo filter, marks the
  /// meeting `processing` and publishes [MeetingRecordingStopped] so the
  /// summary pipeline runs (or finalizes straight to `done` when nothing was
  /// transcribed). Throws when no session is open.
  Future<void> stop({
    required String workspaceId,
    required String meetingId,
    String? summaryInstructions,
  }) async {
    final session = _sessions.remove(_key(workspaceId, meetingId));
    if (session == null) {
      throw StateError(
        'No active recording for meeting $meetingId in this workspace.',
      );
    }
    await session.drainAndClose();
    final retained = await _repository.getById(workspaceId, meetingId);
    if (retained?.audioPath case final String dir) {
      for (final name in ['me.wav', 'them.wav']) {
        final file = File(p.join(dir, name));
        if (file.existsSync()) {
          await onAudioPersisted?.call(workspaceId, file.path);
        }
      }
    }
    if (_sessions.isEmpty) {
      _onIdle?.call();
    }

    final meeting = await _repository.getById(workspaceId, meetingId);
    if (meeting == null) {
      return;
    }
    final now = DateTime.now();
    await _repository.upsert(
      meeting.copyWith(
        status: MeetingStatus.processing,
        endedAt: now,
        updatedAt: now,
        summaryInstructions: summaryInstructions,
      ),
    );

    final segments = await _repository.getSegments(workspaceId, meetingId);
    final transcript = formatMeetingTranscript(segments);
    if (transcript.isEmpty) {
      // Nothing transcribed — finalize directly (no summary run to fire).
      await _repository.upsert(
        meeting.copyWith(
          status: MeetingStatus.done,
          endedAt: now,
          updatedAt: DateTime.now(),
        ),
      );
      return;
    }
    _eventBus.publish(
      MeetingRecordingStopped(
        workspaceId: workspaceId,
        meetingId: meetingId,
        title: meeting.title,
        userNotes: meeting.userNotes,
        transcript: transcript,
        occurredAt: DateTime.now(),
        summaryInstructions: summaryInstructions,
      ),
    );
  }

  /// Whether a recording session is open for [meetingId] in [workspaceId].
  bool isRecording(String workspaceId, String meetingId) =>
      _sessions.containsKey(_key(workspaceId, meetingId));

  /// Whether any recording session is open, in any workspace — the transcriber
  /// this service shares with dictation must stay loaded while one is.
  bool get hasActiveSessions => _sessions.isNotEmpty;

  /// Tears down every open session without finalizing (server shutdown). The
  /// stranded meetings are recovered by the `MeetingSummaryReconciler`'s startup
  /// sweep on next boot.
  Future<void> dispose() async {
    final open = _sessions.values.toList();
    _sessions.clear();
    for (final s in open) {
      await s.abort();
    }
  }
}

/// One live recording: two channel streams on a shared clock, transcribed and
/// echo-deduped into [MeetingSegment]s. Mirrors the desktop recorder's capture
/// loop (`_offerWindow` / `_persistSegment`) minus native audio I/O.
class _RecordingSession {
  _RecordingSession({
    required this.workspaceId,
    required this.meetingId,
    required this._repository,
    required this._transcription,
    required this._cleanMicrophone,
    this._meWav,
    this._themWav,
  });

  /// System-channel peak (normalized 0–1) above which the remote is considered
  /// actively playing — fed to [MeetingEchoFilter.noteSystemActivity] so a
  /// concurrent "me" window is held longer as possible bleed. Matches the
  /// desktop recorder's `_systemActivityThreshold`.
  static const double _systemActivityThreshold = 0.03;
  static const Uuid _uuid = Uuid();

  final String workspaceId;
  final String meetingId;
  final MeetingRepository _repository;
  final MeetingTranscriptionPort _transcription;

  /// What the microphone goes through on its way to the recognizer.
  final Stream<Uint8List> Function(Stream<Uint8List> pcm) _cleanMicrophone;

  /// Per-channel WAV sinks the streamed PCM is mirrored into for retention
  /// (null when retention is disabled — see [MeetingRecordingService.start]).
  /// `me.wav` holds the (echo-cancelled) microphone; `them.wav` the system /
  /// meeting audio. The transcription streams and these files receive the
  /// same frames in the same order (the microphone's cleaned copy keeps its
  /// length), so the WAV timeline aligns with the segment offsets the
  /// diarization step maps speakers onto.
  final WavStreamWriter? _meWav;
  final WavStreamWriter? _themWav;

  /// Single clock shared by both channels — the only timeline on which a "me"
  /// and "them" window are comparable (their per-channel byte offsets are not).
  final Stopwatch _clock = Stopwatch();
  final StreamController<Uint8List> _me = StreamController<Uint8List>();
  final StreamController<Uint8List> _them = StreamController<Uint8List>();
  late final MeetingEchoFilter _echo;
  StreamSubscription<TranscribedWindow>? _meTx;
  StreamSubscription<TranscribedWindow>? _themTx;
  final Completer<void> _meDone = Completer<void>();
  final Completer<void> _themDone = Completer<void>();

  /// Next expected client batch number per channel (see
  /// [MeetingRecordingService.ingest]).
  final Map<RecordingChannel, int> _nextSeq = {};

  /// In-flight segment appends, so [drainAndClose] can wait for them before the
  /// transcript is read (the echo filter commits "them" windows fire-and-forget).
  final Set<Future<void>> _inflight = {};
  bool _closed = false;

  // The tentative reading of each side's open window. A meeting decodes its
  // open windows less eagerly than a dictation does: two channels share the
  // recognizer with every other session for the length of the meeting.
  final StreamController<MeetingLiveText> _live =
      StreamController<MeetingLiveText>.broadcast();
  MeetingLiveText _liveText = MeetingLiveText.none;
  String _meInterim = '';
  String _themInterim = '';

  // Microphone windows that are cut but not yet segments: the echo filter
  // holds each one (briefly, or for as long as the other side was playing)
  // before accepting or dropping it. Their words stay on the live line
  // meanwhile, so what the speaker just said does not vanish and come back.
  final Map<TranscribedWindow, Timer> _heldMe = {};

  /// Longer than the echo filter's longest hold: a window it dropped as echo
  /// leaves the live line by this.
  static const Duration _heldMeExpiry = Duration(seconds: 15);

  Stream<MeetingLiveText> get liveText => _live.stream;

  MeetingLiveText get currentLiveText => _liveText;

  void _setInterim(MeetingSpeaker speaker, String text) {
    if (speaker == MeetingSpeaker.me) {
      _meInterim = text;
    } else {
      _themInterim = text;
    }
    _emitLive();
  }

  void _emitLive() {
    final next = MeetingLiveText(
      me: [
        for (final w in _heldMe.keys) w.text,
        if (_meInterim.isNotEmpty) _meInterim,
      ].join(' '),
      them: _themInterim,
    );
    if (next == _liveText || _live.isClosed) {
      return;
    }
    _liveText = next;
    _live.add(next);
  }

  void _releaseHeld(TranscribedWindow window) {
    final timer = _heldMe.remove(window);
    if (timer != null) {
      timer.cancel();
      _emitLive();
    }
  }

  Future<void> _closeLive() async {
    for (final timer in _heldMe.values) {
      timer.cancel();
    }
    _heldMe.clear();
    if (_live.isClosed) {
      return;
    }
    if (!_liveText.isEmpty) {
      _liveText = MeetingLiveText.none;
      _live.add(MeetingLiveText.none);
    }
    await _live.close();
  }

  void start() {
    _clock.start();
    // 12 s max transcription windows can delay "them" emission relative to an
    // early short "me" echo, so widen the echo hold + match band to cover it.
    _echo = MeetingEchoFilter(
      onAccepted: _persist,
      activeHoldMs: 14000,
      matchWindowMs: 14000,
      bufferMs: 20000,
    );
    _meTx = _transcription
        .transcribe(
          _cleanMicrophone(_me.stream),
          onInterim: (w) => _setInterim(MeetingSpeaker.me, w?.text ?? ''),
        )
        .listen(
          (w) => _offer(MeetingSpeaker.me, w),
          onError: (Object e, StackTrace s) => CcInfraLog.warning(
            'MeetingRecordingSession: me transcription error: $e',
          ),
          onDone: () {
            if (!_meDone.isCompleted) {
              _meDone.complete();
            }
          },
        );
    _themTx = _transcription
        .transcribe(
          _them.stream,
          onInterim: (w) => _setInterim(MeetingSpeaker.them, w?.text ?? ''),
        )
        .listen(
          (w) => _offer(MeetingSpeaker.them, w),
          onError: (Object e, StackTrace s) => CcInfraLog.warning(
            'MeetingRecordingSession: them transcription error: $e',
          ),
          onDone: () {
            if (!_themDone.isCompleted) {
              _themDone.complete();
            }
          },
        );
  }

  void ingest(RecordingChannel channel, int seq, Uint8List pcm) {
    if (_closed) {
      return;
    }
    final expected = _nextSeq[channel] ?? 0;
    if (seq < expected) {
      // A resend of a batch that already landed (its answer was lost).
      return;
    }
    if (seq > expected) {
      CcInfraLog.warning(
        'MeetingRecordingSession $meetingId: ${channel.name} batches '
        '$expected–${seq - 1} never arrived',
      );
    }
    _nextSeq[channel] = seq + 1;
    if (pcm.isEmpty) {
      return;
    }
    if (channel == RecordingChannel.them) {
      if (_peak(pcm) >= _systemActivityThreshold) {
        _echo.noteSystemActivity(_clock.elapsedMilliseconds);
      }
      _themWav?.add(pcm);
      if (!_them.isClosed) {
        _them.add(pcm);
      }
    } else {
      _meWav?.add(pcm);
      if (!_me.isClosed) {
        _me.add(pcm);
      }
    }
  }

  void _offer(MeetingSpeaker speaker, TranscribedWindow window) {
    // The window's settled text takes over from its tentative reading. The
    // other side's becomes a segment at once; the microphone's waits on the
    // echo filter, and stays on the live line until then.
    if (speaker == MeetingSpeaker.me && !_live.isClosed) {
      _heldMe[window] = Timer(_heldMeExpiry, () => _releaseHeld(window));
    }
    _setInterim(speaker, '');
    _echo.add(
      EchoCandidate(
        speaker: speaker,
        window: window,
        emitMs: _clock.elapsedMilliseconds,
      ),
    );
  }

  Future<void> _persist(MeetingSpeaker speaker, TranscribedWindow window) {
    _releaseHeld(window);
    final future = _repository.appendSegment(
      MeetingSegment(
        id: _uuid.v4(),
        meetingId: meetingId,
        workspaceId: workspaceId,
        speaker: speaker,
        text: window.text,
        startMs: window.startMs,
        endMs: window.endMs,
        createdAt: DateTime.now(),
      ),
    );
    _inflight.add(future);
    return future.whenComplete(() => _inflight.remove(future));
  }

  /// Closes both channel streams (so each [MeetingTranscriptionService] flushes
  /// its final window), drains the echo filter's held "me" windows and waits
  /// for every append to land before returning — so the caller reads a complete
  /// transcript.
  Future<void> drainAndClose() async {
    _closed = true;
    await _me.close();
    await _them.close();
    await Future.wait([_meDone.future, _themDone.future]);
    await _meTx?.cancel();
    await _themTx?.cancel();
    await _closeLive();
    await _echo.drain();
    // Let any fire-and-forget "them" commits enroll, then await all appends.
    await Future<void>.delayed(Duration.zero);
    if (_inflight.isNotEmpty) {
      await Future.wait(_inflight.toList());
    }
    // Finalize the retained WAVs (patches their size headers) so the offline
    // diarization + playback-assembly steps read complete files.
    await _meWav?.close();
    await _themWav?.close();
    _clock.stop();
  }

  /// Hard teardown without finalizing (server shutdown).
  Future<void> abort() async {
    _closed = true;
    _echo.dispose();
    await _meTx?.cancel();
    await _themTx?.cancel();
    await _closeLive();
    if (!_me.isClosed) {
      await _me.close();
    }
    if (!_them.isClosed) {
      await _them.close();
    }
    // Close the WAVs so the partial recording is still a valid (size-patched)
    // file the startup reconciler / a later re-run can read.
    await _meWav?.close();
    await _themWav?.close();
    _clock.stop();
  }

  /// Normalized peak amplitude (0–1) of a PCM16 little-endian frame.
  static double _peak(Uint8List pcm) {
    final view = ByteData.sublistView(pcm);
    final samples = pcm.lengthInBytes ~/ 2;
    var peak = 0;
    for (var i = 0; i < samples; i++) {
      final s = view.getInt16(i * 2, Endian.little).abs();
      if (s > peak) {
        peak = s;
      }
    }
    return peak / 32768.0;
  }
}
