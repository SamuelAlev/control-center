import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/features/dictation/domain/dictation_control_port.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_transcriber.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/meetings/meeting_transcription_service.dart';
import 'package:cc_infra/src/speech/speech_front_end.dart';

/// Server-side dictation transcription (PRD 25 §2). Reuses the meeting
/// recorder's rolling-window transcriber, so a long dictation never hits the
/// 30-second single-decode cliff. Each window is pushed back to the client as
/// a [DictationPartial] twice over: tentatively while it is being spoken, so
/// the text follows the voice, then settled once it is cut.
///
/// Its windows are shorter than a meeting's ([dictationSoftMaxWindowMs],
/// [dictationMaxWindowMs]). The tentative text re-reads the whole open window
/// each time, at about 65 ms of decoding per second of audio on the bundled
/// Parakeet model (Apple silicon, measured 2026-12-18: 4 s in 255 ms, 12 s in
/// 737 ms), so a 12-second window let the text fall over a second behind
/// someone speaking without pausing.
///
/// One PCM16 (16 kHz mono) space per session, keyed by a server-minted id. The
/// heavy decode already runs on the transcriber's worker isolate, off the
/// server's main loop.
///
/// What reaches the recognizer goes through the [SpeechFrontEnd] first: only
/// the stretches its gate takes for speech become windows, and a session
/// started with noise suppression has what plays under the voice turned down.
class DictationService {
  /// Creates a [DictationService] over [transcriber] (the installed ASR model).
  ///
  /// `onIdle` fires when the last session stops. The transcriber holds the
  /// loaded ASR model (hundreds of MB), and with no idle hook one dictation
  /// kept it resident for the rest of the server's life.
  DictationService({
    required SpeechTranscriber transcriber,
    required SpeechFrontEnd frontEnd,
    MeetingTranscriptionService? transcription,
    this._onIdle,
  }) : _transcriber = transcriber,
       _frontEnd = frontEnd,
       _transcription =
           transcription ??
           MeetingTranscriptionService(
             transcriber,
             softMaxWindowMs: dictationSoftMaxWindowMs,
             maxWindowMs: dictationMaxWindowMs,
             // The microphone is opened without automatic gain, and a
             // dictation has no echo to reject: a fixed loudness gate only
             // loses the words of a quiet voice.
             detectorFactory: () =>
                 frontEnd.gate(AdaptiveRmsSpeechActivityDetector()),
           );

  /// After this much of an open window, a dictation cuts at the next short
  /// pause between words.
  static const int dictationSoftMaxWindowMs = 4000;

  /// A dictation window is cut by this length even mid-sentence, at the
  /// quietest point of its last two seconds.
  static const int dictationMaxWindowMs = 7000;

  final SpeechTranscriber _transcriber;
  final SpeechFrontEnd _frontEnd;
  final MeetingTranscriptionService _transcription;
  final void Function()? _onIdle;

  /// Whether any dictation session is open.
  bool get hasActiveSessions => _sessions.isNotEmpty;

  final Map<String, _DictationSession> _sessions = {};
  int _counter = 0;

  /// Starts a session for [workspaceId] and returns its id. The workspace is
  /// carried for isolation/audit even though a single dictation writes nothing
  /// to the DB — it exists only in memory until the client inserts the text.
  ///
  /// With [noiseSuppression] the audio is cleaned before it is transcribed
  /// (see [SpeechFrontEnd.microphone]).
  String start(String workspaceId, {required bool noiseSuppression}) {
    final id = 'dictation-$workspaceId-${_counter++}';
    final session = _DictationSession();
    _sessions[id] = session;

    // Load the model while the first words are spoken. Left to the first
    // decode, a model released after a quiet minute came back only once that
    // decode asked for it, seconds into the dictation.
    unawaited(
      _transcriber.initialize().catchError(
        (Object e) =>
            CcInfraLog.warning('dictation $id: model load failed: $e'),
      ),
    );

    session.sub = _transcription
        .transcribe(
          _frontEnd.microphone(
            session.input.stream,
            noiseSuppression: noiseSuppression,
          ),
          onInterim: (window) {
            if (!session.output.isClosed) {
              session.output.add(
                DictationPartial(text: window?.text ?? '', isInterim: true),
              );
            }
          },
        )
        .listen(
          (window) {
            final text = window.text.trim();
            if (text.isNotEmpty && !session.output.isClosed) {
              session.output.add(DictationPartial(text: text));
            }
          },
          onError: (Object e) =>
              CcInfraLog.warning('dictation $id transcription error: $e'),
          onDone: () {
            if (!session.output.isClosed) {
              session.output
                ..add(const DictationPartial(text: '', isFinal: true))
                ..close();
            }
            if (!session._drained.isCompleted) {
              session._drained.complete();
            }
          },
        );
    return id;
  }

  /// Feeds one PCM16 batch into session [dictationId] (no-op if unknown or
  /// closed). [seq] is the client's batch number, from 0; the client resends a
  /// batch whose answer it never got under the same [seq], so a [seq] the
  /// session already has is ignored rather than transcribed twice.
  void ingest(String dictationId, int seq, Uint8List pcm) {
    final session = _sessions[dictationId];
    if (session == null || session.input.isClosed || seq < session.nextSeq) {
      return;
    }
    if (seq > session.nextSeq) {
      CcInfraLog.warning(
        'dictation $dictationId: batches ${session.nextSeq}–${seq - 1} '
        'never arrived',
      );
    }
    session.nextSeq = seq + 1;
    session.input.add(pcm);
  }

  /// Stops session [dictationId]: closes the input so the transcriber drains
  /// its final window, then cancels the subscription and closes the output
  /// (which emits the terminal partial).
  Future<void> stop(String dictationId) async {
    final session = _sessions.remove(dictationId);
    if (session == null) {
      return;
    }
    await session.dispose();
    if (_sessions.isEmpty) {
      _onIdle?.call();
    }
  }

  /// The stream of tentative and settled windows for [dictationId] (empty
  /// when unknown).
  Stream<DictationPartial> watch(String dictationId) =>
      _sessions[dictationId]?.output.stream ??
      const Stream<DictationPartial>.empty();

  /// Tears down every live session (server shutdown).
  Future<void> dispose() async {
    final ids = _sessions.keys.toList();
    for (final id in ids) {
      await stop(id);
    }
  }
}

class _DictationSession {
  final StreamController<Uint8List> input = StreamController<Uint8List>();

  /// Next expected client batch number (see [DictationService.ingest]).
  int nextSeq = 0;
  final StreamController<DictationPartial> output =
      StreamController<DictationPartial>.broadcast();
  StreamSubscription<Object?>? sub;

  /// Completes when the transcription subscription has finished (its done event
  /// has fired), so [dispose] can close the input and AWAIT the final window's
  /// decode before tearing down — cancelling the subscription outright would
  /// race the flush and drop the last partial.
  final Completer<void> _drained = Completer<void>();

  /// Closes the input so the transcriber drains its final window (the input's
  /// done event runs the last flush while the stream is still live), awaits
  /// that flush, then cancels the (now-done) subscription and closes the
  /// output.
  Future<void> dispose() async {
    await input.close();
    await _drained.future;
    await sub?.cancel();
    await output.close();
  }
}
