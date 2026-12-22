part of '../cc_server_runtime.dart';

/// The services that turn streamed audio into text: the shared recognizer,
/// the meeting recorder and dictation, all listening through [frontEnd] (the
/// speech gate, and noise suppression on the microphone).
({
  SherpaOnnxTranscriber transcriber,
  MeetingRecordingService recording,
  DictationService dictation,
})
_wireSpeechServices({
  required VoiceModelPaths voicePaths,
  required String? inferenceLibPath,
  required SpeechFrontEnd frontEnd,
  required DaoMeetingRepository meetingRepository,
  required DomainEventBus eventBus,
  required CcPaths paths,
  required DaoFileCatalogRepository fileCatalog,
}) {
  // The web meeting recorder streams mic + system PCM16 to this service over
  // `meeting.ingestAudio`; it transcribes + appends segments the client
  // watches and on stop fires the summary pipeline. Lazy worker-isolate init.
  final transcriber = SherpaOnnxTranscriber(
    paths: voicePaths,
    libPath: inferenceLibPath,
  );
  // Meetings and dictation share the loaded ASR model (hundreds of MB of
  // weights). Either one going idle schedules the release; it happens once
  // NEITHER has a live session a minute later, so back-to-back dictations
  // keep the model warm. Only meetings used to release it at all — one
  // dictation kept it resident for the rest of the server's life.
  Timer? speechIdleTimer;
  late final MeetingRecordingService recording;
  late final DictationService dictation;
  void scheduleSpeechRelease() {
    speechIdleTimer?.cancel();
    speechIdleTimer = Timer(const Duration(minutes: 1), () {
      if (!recording.hasActiveSessions && !dictation.hasActiveSessions) {
        unawaited(transcriber.unload());
      }
    });
  }

  recording = MeetingRecordingService(
    repository: meetingRepository,
    transcriber: transcriber,
    frontEnd: frontEnd,
    eventBus: eventBus,
    paths: paths,
    onAudioPersisted: (workspaceId, path) async {
      await fileCatalog.recordArtifact(
        workspaceId: workspaceId,
        name: p.basename(path),
        path: path,
        mediaType: 'audio/wav',
        bytes: await File(path).length(),
      );
    },
    // The next recording reloads the model lazily while its first audio
    // window buffers.
    onIdle: scheduleSpeechRelease,
  );
  // Composer voice dictation (PRD 25 §2) rides the SAME transcriber instance
  // as the meeting recorder — one set of loaded ASR weights for both and
  // dictation reuses the identical rolling-window tuning. Sharing is safe in
  // both directions: `unload()` no-ops while decodes are pending and leaves
  // the transcriber reusable, so a meeting going idle mid-dictation cannot
  // strand a window (the next chunk re-initializes lazily).
  dictation = DictationService(
    transcriber: transcriber,
    frontEnd: frontEnd,
    onIdle: scheduleSpeechRelease,
  );
  return (transcriber: transcriber, recording: recording, dictation: dictation);
}
