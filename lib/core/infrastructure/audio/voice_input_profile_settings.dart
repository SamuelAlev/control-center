import 'package:cc_domain/features/meetings/domain/value_objects/voice_input_processing.dart';
import 'package:control_center/core/constants/app_constants.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The saved input profile and the two switches its custom mode offers.
///
/// The switches keep their own values while another profile is selected, so
/// going to Voice isolation and back to Custom restores what was set.
@immutable
class VoiceInputProfileSettings {
  /// Creates a [VoiceInputProfileSettings].
  const VoiceInputProfileSettings({
    this.profile = VoiceInputProfile.voiceIsolation,
    this.customEchoCancellation = true,
    this.customNoiseSuppression = true,
  });

  /// The selected profile.
  final VoiceInputProfile profile;

  /// The custom profile's echo cancellation switch.
  final bool customEchoCancellation;

  /// The custom profile's noise suppression switch.
  final bool customNoiseSuppression;

  /// The steps a capture applies under these settings.
  VoiceInputProcessing get processing => switch (profile) {
    VoiceInputProfile.voiceIsolation => VoiceInputProcessing.isolation,
    VoiceInputProfile.studio => VoiceInputProcessing.none,
    VoiceInputProfile.custom => VoiceInputProcessing(
      echoCancellation: customEchoCancellation,
      noiseSuppression: customNoiseSuppression,
    ),
  };

  @override
  bool operator ==(Object other) =>
      other is VoiceInputProfileSettings &&
      other.profile == profile &&
      other.customEchoCancellation == customEchoCancellation &&
      other.customNoiseSuppression == customNoiseSuppression;

  @override
  int get hashCode =>
      Object.hash(profile, customEchoCancellation, customNoiseSuppression);
}

/// Persists the input profile on this device. It stays in local storage with
/// the microphone choice: both describe this machine's hardware and the room
/// it sits in, which another computer does not share.
class VoiceInputProfileNotifier extends Notifier<VoiceInputProfileSettings> {
  late AppPreferences _prefs;

  @override
  VoiceInputProfileSettings build() {
    _prefs = ref.watch(appPreferencesProvider);
    return VoiceInputProfileSettings(
      profile: VoiceInputProfile.fromStorage(
        _prefs.getString(voiceInputProfileKey),
      ),
      customEchoCancellation:
          _prefs.getBool(voiceInputEchoCancellationKey) ?? true,
      customNoiseSuppression:
          _prefs.getBool(voiceInputNoiseSuppressionKey) ?? true,
    );
  }

  /// Selects [profile].
  Future<void> setProfile(VoiceInputProfile profile) async {
    await _prefs.setString(voiceInputProfileKey, profile.name);
    state = VoiceInputProfileSettings(
      profile: profile,
      customEchoCancellation: state.customEchoCancellation,
      customNoiseSuppression: state.customNoiseSuppression,
    );
  }

  /// Sets the custom profile's echo cancellation switch.
  Future<void> setEchoCancellation({required bool enabled}) async {
    await _prefs.setBool(voiceInputEchoCancellationKey, value: enabled);
    state = VoiceInputProfileSettings(
      profile: state.profile,
      customEchoCancellation: enabled,
      customNoiseSuppression: state.customNoiseSuppression,
    );
  }

  /// Sets the custom profile's noise suppression switch.
  Future<void> setNoiseSuppression({required bool enabled}) async {
    await _prefs.setBool(voiceInputNoiseSuppressionKey, value: enabled);
    state = VoiceInputProfileSettings(
      profile: state.profile,
      customEchoCancellation: state.customEchoCancellation,
      customNoiseSuppression: enabled,
    );
  }
}

/// The saved input profile and its custom switches.
final voiceInputProfileProvider =
    NotifierProvider<VoiceInputProfileNotifier, VoiceInputProfileSettings>(
      VoiceInputProfileNotifier.new,
    );

/// The processing steps the next dictation or meeting recording applies.
final voiceInputProcessingProvider = Provider<VoiceInputProcessing>(
  (ref) => ref.watch(voiceInputProfileProvider).processing,
);
