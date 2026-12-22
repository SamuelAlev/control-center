import 'package:cc_domain/features/meetings/domain/value_objects/voice_input_processing.dart';
import 'package:control_center/core/constants/app_constants.dart';
import 'package:control_center/core/infrastructure/audio/voice_input_profile_settings.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ProviderContainer containerWith(AppPreferences prefs) {
    final container = ProviderContainer(
      overrides: [appPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('a fresh install isolates the voice', () {
    final container = containerWith(AppPreferences.inMemory());
    expect(
      container.read(voiceInputProfileProvider).profile,
      VoiceInputProfile.voiceIsolation,
    );
    expect(
      container.read(voiceInputProcessingProvider),
      VoiceInputProcessing.isolation,
    );
  });

  test('studio turns all processing off', () async {
    final container = containerWith(AppPreferences.inMemory());
    await container
        .read(voiceInputProfileProvider.notifier)
        .setProfile(VoiceInputProfile.studio);
    expect(
      container.read(voiceInputProcessingProvider),
      VoiceInputProcessing.none,
    );
  });

  test('custom follows its two switches, and only custom does', () async {
    final container = containerWith(AppPreferences.inMemory());
    final notifier = container.read(voiceInputProfileProvider.notifier);
    await notifier.setEchoCancellation(enabled: false);

    // The switch is stored, but the profile in force still decides.
    expect(
      container.read(voiceInputProcessingProvider),
      VoiceInputProcessing.isolation,
    );

    await notifier.setProfile(VoiceInputProfile.custom);
    expect(
      container.read(voiceInputProcessingProvider),
      const VoiceInputProcessing(
        echoCancellation: false,
        noiseSuppression: true,
      ),
    );

    await notifier.setNoiseSuppression(enabled: false);
    expect(
      container.read(voiceInputProcessingProvider),
      VoiceInputProcessing.none,
    );
  });

  test('the choice is read back from this device', () async {
    final prefs = AppPreferences.inMemory();
    final first = containerWith(prefs);
    final notifier = first.read(voiceInputProfileProvider.notifier);
    await notifier.setProfile(VoiceInputProfile.custom);
    await notifier.setNoiseSuppression(enabled: false);

    final second = containerWith(prefs);
    final settings = second.read(voiceInputProfileProvider);
    expect(settings.profile, VoiceInputProfile.custom);
    expect(settings.customEchoCancellation, isTrue);
    expect(settings.customNoiseSuppression, isFalse);
  });

  test('a stored value this build does not know falls back to isolation', () {
    final container = containerWith(
      AppPreferences.inMemory({voiceInputProfileKey: 'krisp'}),
    );
    expect(
      container.read(voiceInputProfileProvider).profile,
      VoiceInputProfile.voiceIsolation,
    );
  });
}
