import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/value_objects/meeting_live_text.dart';

/// Client-side control channel for a host-run meeting recording.
///
/// A thin client (the web app) captures mic + system audio in the browser,
/// downsamples to 16 kHz mono PCM16 and drives the host's recording session
/// through these three calls — the host (a headless `cc_server` with an ASR
/// model installed) transcribes, dedups and persists segments the client then
/// watches via `meeting.watchSegments`. The concrete implementation wraps the
/// RPC client and so lives in the data layer; the recorder controller depends
/// only on this abstraction.
///
/// The owning workspace is NOT a parameter: the host injects it authoritatively
/// from the session's binding (the RPC dispatcher overwrites `workspace_id`), so
/// a client physically cannot record into a workspace it is not bound to.
abstract interface class MeetingRecordingControlPort {
  /// Starts a recording on the host and returns the server-minted meeting id
  /// (used for [ingestAudio] / [stopRecording] and the `meeting.watchSegments`
  /// subscription). [mode] is a `MeetingMode` name (`remote` / `inPerson`).
  ///
  /// With [noiseSuppression] the host turns down what is not the voice in
  /// the microphone channel (music, a television, room noise) before it
  /// transcribes; the audio it keeps is the audio as sent either way. It is
  /// the input profile's choice (`VoiceInputProcessing.noiseSuppression`).
  Future<String> startRecording({
    required String title,
    required String mode,
    required bool noiseSuppression,
  });

  /// Streams one PCM16 (16 kHz mono) [pcm] batch on [channel] (`me` = mic,
  /// `them` = system/screenshare audio) into the host session for [meetingId].
  /// Clients coalesce capture chunks to a few calls a second, since one call per
  /// chunk overruns the session's request budget. [seq] is the per-channel
  /// batch number, from 0; resending a batch under the same [seq] is safe, since
  /// the host ignores one it already has.
  Future<void> ingestAudio({
    required String meetingId,
    required String channel,
    required int seq,
    required Uint8List pcm,
  });

  /// What each side of the recording [meetingId] is saying right now, before
  /// it settles into a segment: pushed several times a second while someone
  /// speaks, and ended with the recording.
  Stream<MeetingLiveText> watchLiveText(String meetingId);

  /// Stops the recording: the host drains transcription and fires the summary
  /// pipeline. [summaryInstructions] optionally pins the meeting-note template.
  Future<void> stopRecording({
    required String meetingId,
    String? summaryInstructions,
  });
}
