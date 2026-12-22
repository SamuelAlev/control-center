/// How a microphone is treated before its audio is transcribed (You → Audio).
enum VoiceInputProfile {
  /// Everything on: the sound this machine plays is cancelled out of the
  /// microphone, and music, a television or room noise under the voice is
  /// turned down.
  voiceIsolation,

  /// The microphone as it is, nothing removed.
  studio,

  /// Each step chosen on its own.
  custom;

  /// Parses a stored profile name, defaulting to [voiceIsolation].
  static VoiceInputProfile fromStorage(String? value) =>
      VoiceInputProfile.values.asNameMap()[value] ??
      VoiceInputProfile.voiceIsolation;
}

/// The processing steps a dictation or a meeting recording applies to the
/// microphone: what a [VoiceInputProfile] resolves to.
///
/// [echoCancellation] runs where the audio is captured (it needs what the
/// machine is playing); [noiseSuppression] runs on the host, ahead of the
/// recognizer, so it is the part that travels with a session's start.
class VoiceInputProcessing {
  /// Creates a [VoiceInputProcessing].
  const VoiceInputProcessing({
    required this.echoCancellation,
    required this.noiseSuppression,
  });

  /// What [VoiceInputProfile.voiceIsolation] applies: every step.
  static const VoiceInputProcessing isolation = VoiceInputProcessing(
    echoCancellation: true,
    noiseSuppression: true,
  );

  /// What [VoiceInputProfile.studio] applies: no step.
  static const VoiceInputProcessing none = VoiceInputProcessing(
    echoCancellation: false,
    noiseSuppression: false,
  );

  /// Whether what the machine itself plays (a call, music, a film) is
  /// cancelled out of the microphone.
  final bool echoCancellation;

  /// Whether sound that is not the voice (music in the room, a television,
  /// noise) is turned down before the audio is transcribed.
  final bool noiseSuppression;

  @override
  bool operator ==(Object other) =>
      other is VoiceInputProcessing &&
      other.echoCancellation == echoCancellation &&
      other.noiseSuppression == noiseSuppression;

  @override
  int get hashCode => Object.hash(echoCancellation, noiseSuppression);

  @override
  String toString() =>
      'VoiceInputProcessing(echoCancellation: $echoCancellation, '
      'noiseSuppression: $noiseSuppression)';
}
