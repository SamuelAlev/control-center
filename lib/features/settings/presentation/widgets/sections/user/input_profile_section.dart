// You → Audio → Input profile: what happens to the microphone before speech
// is transcribed. Three profiles, as in a voice-chat app: everything on,
// nothing on, or the two kinds of processing picked one by one.
library;

import 'package:cc_domain/features/meetings/domain/value_objects/voice_input_processing.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/infrastructure/audio/voice_input_profile_settings.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_dependents.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/settings_shared.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The input profile of this machine's microphone, for dictation and
/// meetings alike.
///
/// The two switches hang under "Custom" and stay in view under the other
/// profiles, inert, showing what the chosen profile does: both on for voice
/// isolation, both off for studio.
///
/// Device-scoped like the microphone itself: a quiet desk with a studio
/// microphone and a laptop in a café want different answers.
class InputProfileSection extends ConsumerWidget {
  /// Creates an [InputProfileSection].
  const InputProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(voiceInputProfileProvider);
    final notifier = ref.read(voiceInputProfileProvider.notifier);
    final processing = settings.processing;
    final custom = settings.profile == VoiceInputProfile.custom;

    return SectionCard(
      label: l10n.inputProfileSection,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ProfileOption(
            value: VoiceInputProfile.voiceIsolation,
            selected: settings.profile,
            onSelected: notifier.setProfile,
            title: l10n.inputProfileVoiceIsolation,
            hint: l10n.inputProfileVoiceIsolationHint,
          ),
          _ProfileOption(
            value: VoiceInputProfile.studio,
            selected: settings.profile,
            onSelected: notifier.setProfile,
            title: l10n.inputProfileStudio,
            hint: l10n.inputProfileStudioHint,
          ),
          _ProfileOption(
            value: VoiceInputProfile.custom,
            selected: settings.profile,
            onSelected: notifier.setProfile,
            title: l10n.inputProfileCustom,
            hint: l10n.inputProfileCustomHint,
          ),
          const SizedBox(height: AppSpacing.xs),
          SettingsDependents(
            gap: AppSpacing.sm,
            children: [
              SettingsRow(
                icon: AppIcons.volumeOff,
                title: l10n.inputProfileEchoCancellation,
                subtitle: l10n.inputProfileEchoCancellationHint,
                trailing: CcSwitch(
                  value: processing.echoCancellation,
                  onChanged: custom
                      ? (v) => notifier.setEchoCancellation(enabled: v)
                      : null,
                  semanticLabel: l10n.inputProfileEchoCancellation,
                ),
              ),
              SettingsRow(
                icon: AppIcons.audioWaveform,
                title: l10n.inputProfileNoiseSuppression,
                subtitle: l10n.inputProfileNoiseSuppressionHint,
                trailing: CcSwitch(
                  value: processing.noiseSuppression,
                  onChanged: custom
                      ? (v) => notifier.setNoiseSuppression(enabled: v)
                      : null,
                  semanticLabel: l10n.inputProfileNoiseSuppression,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// One profile: a radio, its name and what it does. The whole row selects.
class _ProfileOption extends StatelessWidget {
  const _ProfileOption({
    required this.value,
    required this.selected,
    required this.onSelected,
    required this.title,
    required this.hint,
  });

  final VoiceInputProfile value;
  final VoiceInputProfile selected;
  final ValueChanged<VoiceInputProfile> onSelected;
  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return MergeSemantics(
      child: GestureDetector(
        onTap: () => onSelected(value),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CcRadio<VoiceInputProfile>(
                value: value,
                groupValue: selected,
                onChanged: onSelected,
                semanticLabel: title,
              ),
              // The title starts where a settings row's does: an 18px
              // leading mark, then the row gap.
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: CcTypography.body.copyWith(
                        fontWeight: FontWeight.w500,
                        color: tokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hint,
                      style: CcTypography.caption.copyWith(
                        color: tokens.textTertiary,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
