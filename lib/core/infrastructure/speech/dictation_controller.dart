import 'dart:async';

import 'package:cc_domain/features/dictation/domain/dictation_control_port.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart'
    show rmsOfPcm16;
import 'package:cc_domain/features/telemetry/telemetry.dart';
import 'package:control_center/core/constants/app_constants.dart';
import 'package:control_center/core/infrastructure/audio/audio_input_settings.dart';
import 'package:control_center/core/infrastructure/audio/pcm_uplink.dart';
import 'package:control_center/core/infrastructure/audio/voice_input_profile_settings.dart';
import 'package:control_center/core/infrastructure/audio/voice_spectrum.dart';
import 'package:control_center/core/infrastructure/speech/mic_front_end.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/core/server/transient_rpc_failure.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';

/// The lifecycle phase of a composer dictation session (PRD 25 §2).
enum DictationPhase {
  /// No session — the mic is idle.
  idle,

  /// A session is live: the mic streams to the host and windows arrive back.
  listening,

  /// The last start attempt failed (see [DictationState.errorKind]).
  error,
}

/// Why a dictation session could not start — surfaced by the UI, which owns the
/// `BuildContext` needed to localize it (the controller has none).
enum DictationErrorKind {
  /// No failure.
  none,

  /// The microphone permission was denied.
  micDenied,

  /// The host could not open the session (e.g. no ASR model installed, or no
  /// active workspace to bind it to).
  startFailed,
}

/// Immutable state of the composer dictation session.
///
/// [transcript] is the running text assembled from the host's settled windows
/// (each window appended, space-separated). [interim] is the host's tentative
/// reading of the window still being spoken, replaced several times a second.
/// [text] is the two together: what a field shows while the session is live.
class DictationState {
  /// Creates a [DictationState].
  const DictationState({
    this.phase = DictationPhase.idle,
    this.transcript = '',
    this.interim = '',
    this.errorKind = DictationErrorKind.none,
  });

  /// The idle state (no session).
  static const DictationState idle = DictationState();

  /// The current lifecycle phase.
  final DictationPhase phase;

  /// The accumulated settled transcript so far.
  final String transcript;

  /// The tentative text of the window still being spoken; empty between
  /// utterances.
  final String interim;

  /// Everything heard so far: [transcript] followed by [interim].
  String get text => interim.isEmpty
      ? transcript
      : transcript.isEmpty
      ? interim
      : '$transcript $interim';

  /// Why the session failed, when [phase] is [DictationPhase.error].
  final DictationErrorKind errorKind;

  /// Whether a session is live.
  bool get isListening => phase == DictationPhase.listening;

  /// Whether the last start attempt errored.
  bool get hasError => phase == DictationPhase.error;

  /// Returns a copy with the given fields replaced.
  DictationState copyWith({
    DictationPhase? phase,
    String? transcript,
    String? interim,
    DictationErrorKind? errorKind,
  }) => DictationState(
    phase: phase ?? this.phase,
    transcript: transcript ?? this.transcript,
    interim: interim ?? this.interim,
    errorKind: errorKind ?? this.errorKind,
  );

  @override
  bool operator ==(Object other) =>
      other is DictationState &&
      other.phase == phase &&
      other.transcript == transcript &&
      other.interim == interim &&
      other.errorKind == errorKind;

  @override
  int get hashCode => Object.hash(phase, transcript, interim, errorKind);
}

/// Drives a host-run dictation session for the composer over RPC (PRD 25 §2).
///
/// The client owns NO ASR model — like the meeting recorder, it captures the
/// microphone (16 kHz mono PCM16, one channel) and streams frames to the host
/// through [DictationControlPort] (`dictation.start` → `ingestAudio` →
/// `stop`). What the input profile (You → Audio) asks for is applied on the
/// way: the session's [MicFrontEnd] cancels what this machine is playing out
/// of the microphone before the audio leaves, and the host is told whether to
/// turn down the noise under the voice. The host runs the rolling
/// window transcriber and pushes each window back over
/// [DictationControlPort.watchPartials], tentatively while it is spoken and
/// settled once it is cut; this controller keeps the tentative one in
/// [DictationState.interim] and appends the settled ones into
/// [DictationState.transcript]. `package:record` streams PCM on both desktop
/// (native) and web (AudioWorklet), so a single controller serves both targets.
class DictationController extends Notifier<DictationState> {
  /// Raw mic capture: OS audio processing OFF (matching the meeting recorder —
  /// VPIO/AGC degrade Whisper). The session's [MicFrontEnd] has the last word
  /// on these switches: it leaves them off on the desktop, where the cleaning
  /// is done on the signal instead.
  static const RecordConfig _micConfig = RecordConfig(
    encoder: AudioEncoder.pcm16bits,
    sampleRate: 16000,
    numChannels: 1,
    autoGain: false,
    echoCancel: false,
    noiseSuppress: false,
  );

  /// Chunk levels kept for the end-of-session log line (ten minutes' worth).
  static const int _maxChunkLevels = 20000;

  final List<double> _chunkLevels = <double>[];
  int _capturedMs = 0;
  int _lostMs = 0;

  AudioRecorder? _mic;
  StreamSubscription<Uint8List>? _micSub;

  /// The live session's client-side microphone processing.
  MicFrontEnd? _frontEnd;
  StreamSubscription<DictationPartial>? _partialsSub;

  // Coalesces the mic's ~21 ms chunks into batches sent one at a time in
  // capture order: one RPC per chunk runs close to the session's request
  // budget on its own.
  PcmUplink? _uplink;

  /// 128 ms of 16 kHz mono PCM16. Every batch is that much delay between a
  /// word and the host hearing it, so a dictation sends smaller ones than a
  /// meeting does: about eight calls a second, what a two-channel recording
  /// already makes.
  ///
  /// The host budgets a session's requests per minute, and one call per
  /// captured chunk once overran it. This size is what keeps a dictation
  /// inside it; `audio_uplink_budget_test.dart` holds the sum of a dictation
  /// and a two-channel meeting under half the budget.
  static const int uplinkBatchBytes = 4096;

  final VoiceSpectrumMeter _spectrum = VoiceSpectrumMeter();

  /// The live level of the low, middle and high bands of the voice being
  /// captured, each in 0..1, for the microphone button's meter. All zero when
  /// no session is capturing.
  ValueListenable<List<double>> get voiceLevels => _spectrum.levels;

  // Captured at start so teardown/stop never touch `ref` during disposal.
  DictationControlPort? _control;
  String? _dictationId;

  /// Completes when the host's terminal partial (`isFinal`) arrives, so
  /// [stopAndDrain] can wait for the trailing window before returning.
  Completer<void>? _drained;

  /// A [start] is between its entry check and a live session. The state only
  /// turns listening after several awaits, so without this a second start
  /// (a double tap, the shortcut plus a click) would open a second microphone
  /// and host session over the first.
  bool _starting = false;

  @override
  DictationState build() {
    ref.onDispose(() {
      unawaited(_teardown());
      _spectrum.dispose();
    });
    return DictationState.idle;
  }

  /// When the live session started, for `dictation_ended.duration_s`.
  DateTime? _startedAt;

  int _secondsSinceStart() {
    final startedAt = _startedAt;
    _startedAt = null;
    return startedAt == null
        ? 0
        : DateTime.now().difference(startedAt).inSeconds;
  }

  /// Starts a session. Returns `true` when a NEW session began; `false` when
  /// one is already live or start failed (state carries the error).
  Future<bool> start() async {
    if (state.isListening || _starting) {
      return false;
    }
    _starting = true;
    // The workspace is auto-injected by the RPC transport (the composer only
    // renders inside a workspace-scoped route), so no workspace read here.
    final control = ref.read(dictationControlProvider);
    final wantedDeviceId = ref.read(audioInputDeviceProvider);
    final processing = ref.read(voiceInputProcessingProvider);
    final buildFrontEnd = ref.read(micFrontEndFactoryProvider);
    AudioRecorder? mic;
    MicFrontEnd? frontEnd;
    try {
      mic = AudioRecorder();
      if (!await mic.hasPermission()) {
        await mic.dispose();
        if (!ref.mounted) {
          return false;
        }
        state = const DictationState(
          phase: DictationPhase.error,
          errorKind: DictationErrorKind.micDenied,
        );
        ref.track(
          AnalyticsEvents.dictationEnded(
            outcome: 'failed',
            durationS: 0,
            errorKind: DictationErrorKind.micDenied.name,
          ),
        );
        return false;
      }

      // The microphone opens while the host opens its session, and what it
      // captures meanwhile is kept: the button shows recording from the
      // press, so the first words must not wait on a round trip to the host.
      final pendingId = control.start(
        noiseSuppression: processing.noiseSuppression,
      );
      // Awaited below; this only keeps a refusal from being reported as
      // unhandled when the microphone fails first.
      unawaited(pendingId.then<void>((_) {}, onError: (Object _) {}));
      final Stream<Uint8List> stream;
      try {
        final builtFrontEnd = frontEnd = buildFrontEnd(processing);
        final config = builtFrontEnd.configure(
          await _resolveConfig(mic, wantedDeviceId),
        );
        // The meter and the capture log read the microphone as it is; what
        // goes to the host is the cleaned stream.
        stream = builtFrontEnd.clean(
          (await mic.startStream(config)).map((pcm) {
            _spectrum.add(pcm);
            _noteLevel(pcm);
            return pcm;
          }),
        );
      } catch (_) {
        // No microphone: end the session the host may still be opening.
        unawaited(
          pendingId
              .then((id) => control.stop(dictationId: id))
              .catchError((Object _) {}),
        );
        rethrow;
      }
      final early = <Uint8List>[];
      final micSub = stream.listen(
        (pcm) {
          final uplink = _uplink;
          if (uplink == null) {
            early.add(pcm);
          } else {
            uplink.add(pcm);
          }
        },
        onError: (Object e, StackTrace s) =>
            AppLog.w('Dictation', 'mic stream error: $e'),
      );

      final String id;
      try {
        id = await pendingId;
      } catch (_) {
        await micSub.cancel();
        rethrow;
      }
      if (!ref.mounted) {
        // Disposed while the host opened the session: its teardown already
        // ran, so release what this call opened.
        await micSub.cancel();
        await frontEnd.dispose();
        await mic.dispose();
        unawaited(
          control
              .stop(dictationId: id)
              .catchError(
                (Object e) => AppLog.w('Dictation', 'stop failed: $e'),
              ),
        );
        return false;
      }
      _control = control;
      _dictationId = id;
      _mic = mic;
      _micSub = micSub;
      _frontEnd = frontEnd;
      _drained = Completer<void>();
      // Watch the host's windows before any audio reaches it.
      _partialsSub = control
          .watchPartials(id)
          .listen(
            _onPartial,
            onError: (Object e, StackTrace s) =>
                AppLog.w('Dictation', 'partials error: $e'),
            onDone: _completeDrain,
          );
      final uplink = _uplink = PcmUplink(
        send: (seq, pcm) =>
            control.ingestAudio(dictationId: id, seq: seq, pcm: pcm),
        isRetryable: isTransientRpcFailure,
        minBatchBytes: uplinkBatchBytes,
        onError: (e, {required willRetry}) => AppLog.w(
          'Dictation',
          'ingest failed${willRetry ? ', retrying' : ''}: $e',
        ),
        onDrop: (bytes) {
          _lostMs += bytes ~/ 32;
          AppLog.w(
            'Dictation',
            '${bytes ~/ 32} ms of audio never reached the host',
          );
        },
      );
      early.forEach(uplink.add);
      early.clear();
      state = const DictationState(phase: DictationPhase.listening);
      _startedAt = DateTime.now();
      ref.track(AnalyticsEvents.dictationStarted());
      return true;
    } catch (e, s) {
      AppLog.e('Dictation', 'start failed: $e', e, s);
      // Before `_mic` is assigned the recorder is only held here, so the
      // teardown below cannot release it.
      if (mic != null && !identical(mic, _mic)) {
        try {
          await mic.dispose();
        } catch (disposeError) {
          AppLog.w('Dictation', 'mic dispose failed: $disposeError');
        }
      }
      if (frontEnd != null && !identical(frontEnd, _frontEnd)) {
        try {
          await frontEnd.dispose();
        } catch (disposeError) {
          AppLog.w('Dictation', 'mic front end dispose failed: $disposeError');
        }
      }
      await _teardown();
      if (!ref.mounted) {
        return false;
      }
      state = const DictationState(
        phase: DictationPhase.error,
        errorKind: DictationErrorKind.startFailed,
      );
      ref.track(
        AnalyticsEvents.dictationEnded(
          outcome: 'failed',
          durationS: _secondsSinceStart(),
          errorKind: DictationErrorKind.startFailed.name,
        ),
      );
      return false;
    } finally {
      _starting = false;
    }
  }

  /// Stops capture, drains pending ingests, asks the host to flush its trailing
  /// window, waits (bounded) for the terminal partial and returns the final
  /// accumulated transcript. Idempotent — safe to call with no live session.
  ///
  /// The tentative text stays in the state while the host settles it, so a
  /// field showing it does not blank out and refill.
  Future<String> stopAndDrain() async {
    final id = _dictationId;
    if (id == null) {
      final text = state.text;
      if (!state.isListening) {
        return text;
      }
      state = DictationState.idle;
      return text;
    }
    await _micSub?.cancel();
    _micSub = null;
    await _disposeFrontEnd();
    try {
      await _mic?.stop();
    } catch (e) {
      AppLog.w('Dictation', 'mic stop failed: $e');
    }
    await _mic?.dispose();
    _mic = null;
    _spectrum.reset();
    _logCapture();
    // Send the buffered tail and let in-flight batches land before the host
    // drains the transcript.
    // Bounded: the caller is waiting on the text to insert.
    await _uplink?.flush(timeout: const Duration(seconds: 10));
    _uplink = null;
    try {
      await _control?.stop(dictationId: id);
    } catch (e) {
      AppLog.w('Dictation', 'stop failed: $e');
    }
    final drained = _drained;
    if (drained != null && !drained.isCompleted) {
      await drained.future.timeout(
        const Duration(seconds: 3),
        onTimeout: () {},
      );
    }
    await _partialsSub?.cancel();
    _partialsSub = null;
    _dictationId = null;
    _drained = null;
    _control = null;
    // The terminal partial clears the tentative text, every word of which the
    // host settled first. Text still tentative here means that partial never
    // came (the wait above ran out): keep the words the person watched appear.
    final finalText = state.text;
    state = DictationState.idle;
    ref.track(
      AnalyticsEvents.dictationEnded(
        outcome: 'completed',
        durationS: _secondsSinceStart(),
        transcriptChars: finalText.length,
      ),
    );
    return finalText;
  }

  /// Aborts the session and discards its transcript (no submit path).
  Future<void> cancel() async {
    final wasListening = _startedAt != null;
    await _teardown();
    state = DictationState.idle;
    if (wasListening) {
      ref.track(
        AnalyticsEvents.dictationEnded(
          outcome: 'cancelled',
          durationS: _secondsSinceStart(),
        ),
      );
    }
  }

  void _onPartial(DictationPartial partial) {
    if (partial.isFinal) {
      if (state.isListening && state.interim.isNotEmpty) {
        state = state.copyWith(interim: '');
      }
      _completeDrain();
      return;
    }
    if (state.phase != DictationPhase.listening) {
      return;
    }
    final text = partial.text.trim();
    if (partial.isInterim) {
      // Replaces the tentative text, or withdraws it when empty.
      if (text != state.interim) {
        state = state.copyWith(interim: text);
      }
      return;
    }
    if (text.isEmpty) {
      return;
    }
    // A settled window takes the place of its tentative reading.
    state = state.copyWith(
      transcript: state.transcript.isEmpty ? text : '${state.transcript} $text',
      interim: '',
    );
  }

  void _completeDrain() {
    final drained = _drained;
    if (drained != null && !drained.isCompleted) {
      drained.complete();
    }
  }

  /// Resolves the mic config, honouring the saved input device when still
  /// attached (falling back to the system default otherwise).
  Future<RecordConfig> _resolveConfig(
    AudioRecorder mic,
    String? wantedDeviceId,
  ) async {
    if (wantedDeviceId == null) {
      return _micConfig;
    }
    try {
      final devices = await mic.listInputDevices();
      final match = devices.firstWhere(
        (d) => d.id == wantedDeviceId,
        orElse: () => const InputDevice(id: '', label: ''),
      );
      if (match.id.isEmpty) {
        return _micConfig;
      }
      return RecordConfig(
        encoder: _micConfig.encoder,
        sampleRate: _micConfig.sampleRate,
        numChannels: _micConfig.numChannels,
        autoGain: false,
        echoCancel: false,
        noiseSuppress: false,
        device: match,
      );
    } catch (_) {
      return _micConfig;
    }
  }

  /// Cancels streams, releases the mic and best-effort-stops the host session.
  /// Uses the captured [_control] (never `ref`) so it is safe during disposal.
  /// What the microphone delivered, for a dictation that came back short:
  /// how much audio, how loud (a quiet input is what a speech gate drops)
  /// and how much of it never reached the host.
  void _noteLevel(Uint8List pcm) {
    _capturedMs += pcm.lengthInBytes ~/ 32;
    if (_chunkLevels.length < _maxChunkLevels) {
      _chunkLevels.add(rmsOfPcm16(pcm));
    }
  }

  void _logCapture() {
    if (_capturedMs == 0) {
      return;
    }
    final levels = _chunkLevels..sort();
    String at(double share) =>
        levels[((levels.length - 1) * share).round()].toStringAsFixed(4);
    AppLog.i(
      'Dictation',
      'captured $_capturedMs ms, level p50 ${at(0.5)} p90 ${at(0.9)} '
          '(of 1.0), $_lostMs ms never reached the host',
    );
    _capturedMs = 0;
    _lostMs = 0;
    _chunkLevels.clear();
  }

  /// Releases the session's microphone processing, after the subscription to
  /// its cleaned stream is cancelled (nothing is in flight in it then).
  Future<void> _disposeFrontEnd() async {
    final frontEnd = _frontEnd;
    _frontEnd = null;
    try {
      await frontEnd?.dispose();
    } catch (e) {
      AppLog.w('Dictation', 'mic front end dispose failed: $e');
    }
  }

  Future<void> _teardown() async {
    _logCapture();
    await _micSub?.cancel();
    _micSub = null;
    await _disposeFrontEnd();
    await _partialsSub?.cancel();
    _partialsSub = null;
    try {
      await _mic?.stop();
    } catch (e) {
      AppLog.w('Dictation', 'teardown: mic stop failed: $e');
    }
    await _mic?.dispose();
    _mic = null;
    _spectrum.reset();
    // Cancel and dispose discard the session, so its buffered audio goes too.
    _uplink = null;
    final id = _dictationId;
    final control = _control;
    if (id != null && control != null) {
      try {
        await control.stop(dictationId: id);
      } catch (e) {
        AppLog.w('Dictation', 'teardown: stop failed: $e');
      }
    }
    _dictationId = null;
    _control = null;
    _completeDrain();
    _drained = null;
  }
}

/// Controls the composer's active dictation session. A single global session
/// (only one field can be dictated into at a time).
final dictationControllerProvider =
    NotifierProvider<DictationController, DictationState>(
      DictationController.new,
    );

/// Persisted push-to-talk mode for dictation: `true` = hold-to-talk (dictate
/// while the mic button / shortcut is held, stop on release), `false` = toggle
/// (press once to start, again to stop). Defaults to toggle — the most
/// reliable across platforms (macOS can drop a held key's key-up event).
class DictationHoldToTalkNotifier extends Notifier<bool> {
  late AppPreferences _prefs;

  @override
  bool build() {
    _prefs = ref.watch(appPreferencesProvider);
    return _prefs.getBool(dictationHoldToTalkKey) ?? false;
  }

  /// Persists whether push-to-talk holds ([hold] true) or toggles.
  Future<void> setHoldToTalk({required bool hold}) async {
    await _prefs.setBool(dictationHoldToTalkKey, value: hold);
    state = hold;
  }
}

/// Whether dictation push-to-talk is hold-to-talk (true) or toggle (false).
final dictationHoldToTalkProvider =
    NotifierProvider<DictationHoldToTalkNotifier, bool>(
      DictationHoldToTalkNotifier.new,
    );
