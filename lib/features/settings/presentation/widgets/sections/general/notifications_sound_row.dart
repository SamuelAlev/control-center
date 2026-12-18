part of 'notifications_section.dart';

/// The notification sound, with its volume and a test hanging under it.
///
/// Volume and test only mean something while a sound is chosen. With "None"
/// they stay in view, disabled, so the reader sees what picking a sound gives.
class _SoundRow extends ConsumerWidget {
  const _SoundRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sound =
        ref.watch(_soundProvider).asData?.value ?? NotificationSound.ping;
    final volume = ref.watch(_volumeProvider).asData?.value ?? 1.0;
    final l10n = AppLocalizations.of(context);
    final silent = sound == NotificationSound.none;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsRow(
          icon: AppIcons.volume2,
          title: l10n.notificationSound,
          subtitle: l10n.notificationSoundDescription,
          trailing: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: CcSelect<NotificationSound>(
              semanticLabel: l10n.notificationSound,
              // Flattened from the grouped sound list — the group section
              // headers are dropped; options keep their original group order.
              options: [
                for (final group in NotificationSound.groups)
                  for (final s in NotificationSound.forGroup(group))
                    CcSelectOption(value: s, label: _labelForSound(l10n, s)),
              ],
              value: sound,
              // Each pick plays, so the list stays open to compare sounds.
              closeOnSelect: false,
              onChanged: (v) async {
                final player = ref.read(notificationSoundServiceProvider);
                await ref
                    .read(notificationPreferencesProvider)
                    .setNotificationSound(v);
                if (!context.mounted) {
                  return;
                }
                ref.invalidate(_soundProvider);
                // `play` ignores "None", which would leave the last pick
                // ringing.
                await (v == NotificationSound.none
                    ? player.stop()
                    : player.play(v, volume: volume));
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        SettingsDependents(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.notificationVolume,
                    style: CcTypography.body.copyWith(
                      fontWeight: FontWeight.w500,
                      color: silent
                          ? context.ds.textDisabled
                          : context.ds.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 160,
                  child: CcSlider(
                    value: volume,
                    divisions: 20,
                    semanticLabel: l10n.notificationVolume,
                    onChanged: silent
                        ? null
                        : (v) async {
                            await ref
                                .read(notificationPreferencesProvider)
                                .setVolume(v);
                            if (!context.mounted) {
                              return;
                            }
                            ref.invalidate(_volumeProvider);
                          },
                  ),
                ),
                const SizedBox(width: 8),
                CcButton(
                  onPressed: silent
                      ? null
                      : () => ref
                            .read(notificationSoundServiceProvider)
                            .play(sound, volume: volume),
                  child: Text(l10n.notificationSoundTest),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  static String _labelForSound(AppLocalizations l10n, NotificationSound s) =>
      switch (s) {
        NotificationSound.none => l10n.notificationSoundNone,
        NotificationSound.ping => l10n.notificationSoundPing,
        NotificationSound.chime => l10n.notificationSoundChime,
        NotificationSound.softPing => l10n.notificationSoundSoftPing,
        NotificationSound.ding => l10n.notificationSoundDing,
        NotificationSound.bell => l10n.notificationSoundBell,
        NotificationSound.deskBell => l10n.notificationSoundDeskBell,
        NotificationSound.messageLanded => l10n.notificationSoundMessageLanded,
        NotificationSound.migros => l10n.notificationSoundMigros,
        NotificationSound.sbb => l10n.notificationSoundSbb,
        NotificationSound.cff => l10n.notificationSoundCff,
        NotificationSound.ffs => l10n.notificationSoundFfs,
        NotificationSound.post => l10n.notificationSoundPost,
      };
}
