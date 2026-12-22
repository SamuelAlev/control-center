import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_action_item.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_decision.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_repository.dart'
    show MeetingRepository;
import 'package:cc_domain/features/meetings/domain/services/meeting_audio_capture_port.dart';
import 'package:control_center/core/infrastructure/audio/pcm_uplink.dart';
import 'package:control_center/core/infrastructure/audio/voice_input_profile_settings.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_state.dart';
import 'package:control_center/features/meetings/providers/meeting_channel_uplink.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

/// Web meeting recorder. Production captures mic and shared-system audio and
/// streams PCM to the host. The demo branch, selected before capture starts,
/// controls a server-owned fictional transcript through demo-only RPC ops.
/// Notes, title, action items and decisions use [MeetingRepository] in both.
class MeetingRecorderController extends Notifier<MeetingRecorderState> {
  static const _uuid = Uuid();

  /// Sort-order base for user-added rows, matching the desktop controller so a
  /// re-run keeps manual rows after agent-extracted ones.
  static const _manualSortBase = 1000000;

  /// Throttle (ms) on input-level state pushes so the meter is smooth without
  /// rebuilding the recorder UI on every audio frame (~8 Hz).
  static const _levelPushIntervalMs = 125;

  MeetingAudioCapturePort? _capture;
  String? _meetingId;
  bool _demoRecording = false;
  bool _demoPausePending = false;
  StreamSubscription<Uint8List>? _micSub;
  StreamSubscription<Uint8List>? _systemSub;

  // Per-channel uplinks (see [meetingChannelUplink]): batched, in capture
  // order, resent until they land.
  PcmUplink? _micUplink;
  PcmUplink? _systemUplink;
  int _lastLevelPushMs = 0;

  @override
  MeetingRecorderState build() {
    ref.onDispose(() {
      unawaited(_micSub?.cancel());
      unawaited(_systemSub?.cancel());
      unawaited(_capture?.stop());
    });
    return MeetingRecorderState.idle;
  }

  /// Starts a web recording: captures the mic + system (screenshare) audio in
  /// the browser and streams 16 kHz PCM16 to the host, which transcribes and
  /// appends segments this client watches via `meeting.watchSegments`.
  ///
  /// Recording REQUIRES system audio (the meeting audio): the capture port
  /// refuses to start — surfaced here as an error — when the screenshare yields
  /// no audio track (e.g. Safari/Firefox, or full-screen sharing on macOS).
  Future<void> start({
    String? title,
    String? sourceId,
    MeetingMode mode = MeetingMode.remote,
  }) async {
    if (!ref.mounted || state.isRecording) {
      return;
    }
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      state = MeetingRecorderState.failed(
        'Select a workspace before recording.',
      );
      return;
    }
    if (ref.read(isDemoServerProvider)) {
      try {
        final result = await ref
            .read(rpcClientProvider)
            .call('meeting.demoStart', const <String, dynamic>{});
        if (!ref.mounted) {
          return;
        }
        final meetingId = result['meeting_id'] as String;
        _meetingId = meetingId;
        _demoRecording = true;
        state = MeetingRecorderState.recording(meetingId, DateTime.now());
      } catch (e) {
        if (ref.mounted) {
          state = MeetingRecorderState.failed(
            'Could not start simulated meeting: $e',
          );
        }
      }
      return;
    }
    final control = ref.read(meetingRecordingControlProvider);

    // 1) Browser capture first — fail before creating a host meeting if the mic
    // is denied or no system audio is shared.
    final processing = ref.read(voiceInputProcessingProvider);
    final capture = ref.read(meetingAudioCaptureFactoryProvider)(processing);
    try {
      await capture.start();
    } on MeetingCaptureException catch (e) {
      await capture.stop();
      if (ref.mounted) {
        state = MeetingRecorderState.failed(e.message);
      }
      return;
    } catch (e) {
      await capture.stop();
      if (ref.mounted) {
        state = MeetingRecorderState.failed(
          'Could not start audio capture: $e',
        );
      }
      return;
    }
    if (!ref.mounted) {
      await capture.stop();
      return;
    }

    // 2) Open the host recording session (server mints the meeting id).
    final String meetingId;
    try {
      meetingId = await control.startRecording(
        title: (title ?? '').trim(),
        mode: mode.name,
        noiseSuppression: processing.noiseSuppression,
      );
    } catch (e) {
      await capture.stop();
      if (ref.mounted) {
        state = MeetingRecorderState.failed(
          'Could not start recording on the host: $e',
        );
      }
      return;
    }
    if (!ref.mounted) {
      await capture.stop();
      try {
        await control.stopRecording(meetingId: meetingId);
      } on Object catch (_) {}
      return;
    }

    // 3) Stream both channels to the host.
    _capture = capture;
    _meetingId = meetingId;
    _micUplink = meetingChannelUplink(control, meetingId, channel: 'me');
    _systemUplink = meetingChannelUplink(control, meetingId, channel: 'them');
    _lastLevelPushMs = 0;
    _micSub = capture.micStream.listen(
      (pcm) => _ingest(meetingId, isMic: true, pcm: pcm),
    );
    _systemSub = capture.systemStream.listen(
      (pcm) => _ingest(meetingId, isMic: false, pcm: pcm),
    );
    state = MeetingRecorderState.recording(meetingId, DateTime.now());
  }

  /// Stops capture, drains pending sends and tells the host to finalize
  /// (which fires the summary pipeline). Returns the recorder to idle.
  Future<void> stop() async {
    if (!ref.mounted || !state.isRecording) {
      return;
    }
    final meetingId = _meetingId;
    if (_demoRecording) {
      final id = _meetingId!;
      try {
        await ref.read(rpcClientProvider).call('meeting.demoStop', {
          'meeting_id': id,
        });
        _demoRecording = false;
        _meetingId = null;
        if (ref.mounted) {
          state = MeetingRecorderState.idle;
        }
      } catch (e) {
        AppLog.w('MeetingRecorder', 'demoStop failed: $e');
      }
      return;
    }
    final control = ref.read(meetingRecordingControlProvider);
    await _micSub?.cancel();
    await _systemSub?.cancel();
    _micSub = null;
    _systemSub = null;
    await _capture?.stop();
    _capture = null;
    // Send the buffered tail and let in-flight batches land (bounded) before
    // the host drains the transcript.
    await Future.wait([
      ?_micUplink?.flush(timeout: meetingStopFlushTimeout),
      ?_systemUplink?.flush(timeout: meetingStopFlushTimeout),
    ]);
    _micUplink = null;
    _systemUplink = null;
    if (meetingId != null) {
      try {
        await control.stopRecording(meetingId: meetingId);
      } catch (e) {
        AppLog.w('MeetingRecorder', 'stopRecording failed: $e');
      }
    }
    _meetingId = null;
    if (ref.mounted) {
      state = MeetingRecorderState.idle;
    }
  }

  /// Toggles pause. While paused, captured frames are dropped (not sent to the
  /// host) and the elapsed timer is frozen — mirroring the desktop recorder.
  void togglePause() {
    if (!state.isRecording) {
      return;
    }
    if (_demoRecording) {
      if (_demoPausePending) {
        return;
      }
      _demoPausePending = true;
      final paused = !state.paused;
      final id = _meetingId!;
      unawaited(() async {
        try {
          await ref.read(rpcClientProvider).call(
            paused ? 'meeting.demoPause' : 'meeting.demoResume',
            {'meeting_id': id},
          );
          if (ref.mounted && _demoRecording && _meetingId == id) {
            _updatePauseState();
          }
        } catch (e) {
          AppLog.w('MeetingRecorder', 'demo pause/resume failed: $e');
        } finally {
          _demoPausePending = false;
        }
      }());
      return;
    }
    _updatePauseState();
  }

  void _updatePauseState() {
    if (state.paused) {
      final pausedSince = state.pausedSince;
      final added = pausedSince != null
          ? DateTime.now().difference(pausedSince)
          : Duration.zero;
      state = state.copyWith(
        paused: false,
        pausedTotal: state.pausedTotal + added,
        clearPausedSince: true,
      );
    } else {
      state = state.copyWith(
        paused: true,
        pausedSince: DateTime.now(),
        inputLevel: 0,
      );
      // Deliver what was captured before the pause now rather than holding it
      // until the next batch after resume.
      unawaited(_micUplink?.flush());
      unawaited(_systemUplink?.flush());
    }
  }

  /// Queues one captured [pcm] frame on the mic (`me`) or system (`them`)
  /// uplink. Dropped while paused. Mic frames also drive the input-level
  /// meter.
  void _ingest(
    String meetingId, {
    required bool isMic,
    required Uint8List pcm,
  }) {
    if (!ref.mounted || state.paused || state.meetingId != meetingId) {
      return;
    }
    if (isMic) {
      _pushLevel(pcm);
      _micUplink?.add(pcm);
    } else {
      _systemUplink?.add(pcm);
    }
  }

  /// Pushes a throttled, normalized RMS level (0–1) from a mic [pcm] frame.
  void _pushLevel(Uint8List pcm) {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (!ref.mounted || now - _lastLevelPushMs < _levelPushIntervalMs) {
      return;
    }
    _lastLevelPushMs = now;
    if (state.isRecording && !state.paused) {
      state = state.copyWith(inputLevel: _rms(pcm));
    }
  }

  /// Normalized RMS (0–1) of a PCM16 little-endian frame.
  static double _rms(Uint8List pcm) {
    final view = ByteData.sublistView(pcm);
    final samples = pcm.lengthInBytes ~/ 2;
    if (samples == 0) {
      return 0;
    }
    var sumSq = 0.0;
    for (var i = 0; i < samples; i++) {
      final s = view.getInt16(i * 2, Endian.little) / 32768.0;
      sumSq += s * s;
    }
    final rms = (sumSq / samples) > 0 ? _sqrt(sumSq / samples) : 0.0;
    return rms > 1.0 ? 1.0 : rms;
  }

  static double _sqrt(double x) {
    // Avoid importing dart:math for one call site.
    var guess = x;
    for (var i = 0; i < 8; i++) {
      guess = (guess + x / guess) / 2;
    }
    return guess;
  }

  /// Inert: summarization runs on the desktop host's pipeline engine.
  Future<void> resummarize(String meetingId) async {}

  /// Inert: summarization runs on the desktop host's pipeline engine.
  Future<void> cancelProcessing(String meetingId) async {}

  // ---- Data edits (served over RPC) ----

  /// Persists the user's notes for [meetingId] over RPC.
  /// [workspaceId] is the one the edit was made in, never resolved here: the
  /// active workspace may have changed since.
  Future<void> updateNotes({
    required String workspaceId,
    required String meetingId,
    required String notes,
  }) async {
    await ref
        .read(meetingRepositoryProvider)
        .updateNotes(
          workspaceId: workspaceId,
          meetingId: meetingId,
          notes: notes,
        );
  }

  /// Persists an edited [title] for [meetingId] over RPC.
  /// [workspaceId] is the one the edit was made in, never resolved here.
  Future<void> updateTitle({
    required String workspaceId,
    required String meetingId,
    required String title,
  }) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      return;
    }
    await ref
        .read(meetingRepositoryProvider)
        .updateTitle(
          workspaceId: workspaceId,
          meetingId: meetingId,
          title: trimmed,
        );
  }

  /// Adds a user-authored action item to [meetingId] over RPC.
  Future<void> addActionItem(
    String meetingId, {
    required String content,
    String? owner,
  }) async {
    final text = content.trim();
    if (text.isEmpty) {
      return;
    }
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    await ref
        .read(meetingRepositoryProvider)
        .addActionItem(
          MeetingActionItem(
            id: _uuid.v4(),
            meetingId: meetingId,
            workspaceId: workspaceId,
            content: text,
            owner: _nullIfBlank(owner),
            sortOrder: _manualSortBase,
            isManual: true,
            createdAt: DateTime.now(),
          ),
        );
  }

  /// Edits an action item's [content] + [owner] over RPC.
  Future<void> updateActionItem(
    String id, {
    required String content,
    String? owner,
  }) async {
    final text = content.trim();
    if (text.isEmpty) {
      return;
    }
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    await ref
        .read(meetingRepositoryProvider)
        .updateActionItem(
          workspaceId: workspaceId,
          id: id,
          content: text,
          owner: _nullIfBlank(owner),
        );
  }

  /// Deletes action item [id] over RPC.
  Future<void> deleteActionItem(String id) async {
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    await ref.read(meetingRepositoryProvider).deleteActionItem(workspaceId, id);
  }

  /// Adds a user-authored decision to [meetingId] over RPC.
  Future<void> addDecision(String meetingId, {required String content}) async {
    final text = content.trim();
    if (text.isEmpty) {
      return;
    }
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    await ref
        .read(meetingRepositoryProvider)
        .addDecision(
          MeetingDecision(
            id: _uuid.v4(),
            meetingId: meetingId,
            workspaceId: workspaceId,
            content: text,
            sortOrder: _manualSortBase,
            isManual: true,
            createdAt: DateTime.now(),
          ),
        );
  }

  /// Edits a decision's [content] over RPC.
  Future<void> updateDecision(String id, {required String content}) async {
    final text = content.trim();
    if (text.isEmpty) {
      return;
    }
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    await ref
        .read(meetingRepositoryProvider)
        .updateDecision(workspaceId: workspaceId, id: id, content: text);
  }

  /// Deletes decision [id] over RPC.
  Future<void> deleteDecision(String id) async {
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    await ref.read(meetingRepositoryProvider).deleteDecision(workspaceId, id);
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

/// Controls the active meeting on web, including the capture-free demo.
final meetingRecorderControllerProvider =
    NotifierProvider<MeetingRecorderController, MeetingRecorderState>(
      MeetingRecorderController.new,
    );
