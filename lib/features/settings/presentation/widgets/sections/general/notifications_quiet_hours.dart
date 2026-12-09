part of 'notifications_section.dart';

class _QuietHoursRow extends ConsumerWidget {
  const _QuietHoursRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config =
        ref.watch(_quietHoursProvider).asData?.value ??
        const QuietHoursConfig(
          enabled: false,
          start: TimeOfDay(hour: 22, minute: 0),
          end: TimeOfDay(hour: 8, minute: 0),
        );

    Future<void> update(QuietHoursConfig next) async {
      await ref.read(notificationPreferencesProvider).setQuietHours(next);
      if (!context.mounted) {
        return;
      }
      ref.invalidate(_quietHoursProvider);
    }

    final l10n = AppLocalizations.of(context);
    final title = l10n.notificationsQuietHours;
    final tokens = context.ds;
    final on = config.enabled;
    // The times hang under the switch and stay in view while it is off,
    // disabled, so the reader sees which hours turning it on would use.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsRow(
          icon: AppIcons.moonStar,
          title: title,
          subtitle: on
              ? l10n.notificationsQuietHoursOn(
                  _fmt(config.start),
                  _fmt(config.end),
                )
              : l10n.notificationsQuietHoursOff,
          trailing: CcSwitch(
            value: on,
            semanticLabel: title,
            onChanged: (v) => update(
              QuietHoursConfig(
                enabled: v,
                start: config.start,
                end: config.end,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SettingsDependents(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.notificationsQuietHoursWindow,
                        style: CcTypography.body.copyWith(
                          fontWeight: FontWeight.w500,
                          color: on ? tokens.textPrimary : tokens.textDisabled,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.notificationsQuietHoursWindowHint,
                        style: CcTypography.caption.copyWith(
                          color: on ? tokens.textTertiary : tokens.textDisabled,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _TimeInput(
                  value: config.start,
                  enabled: on,
                  onChanged: (t) => update(
                    QuietHoursConfig(enabled: on, start: t, end: config.end),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text('–'),
                ),
                _TimeInput(
                  value: config.end,
                  enabled: on,
                  onChanged: (t) => update(
                    QuietHoursConfig(enabled: on, start: config.start, end: t),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  String _fmt(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}';
}

class _TimeInput extends StatefulWidget {
  const _TimeInput({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });
  final TimeOfDay value;
  final bool enabled;
  final ValueChanged<TimeOfDay> onChanged;

  @override
  State<_TimeInput> createState() => _TimeInputState();
}

class _TimeInputState extends State<_TimeInput> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: _fmt(widget.value));
  }

  @override
  void didUpdateWidget(covariant _TimeInput old) {
    super.didUpdateWidget(old);
    final next = _fmt(widget.value);
    if (_ctrl.text != next) {
      _ctrl.text = next;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String _fmt(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}';

  void _commit(String v) {
    final parts = v.split(':');
    if (parts.length != 2) {
      return;
    }
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return;
    }
    widget.onChanged(TimeOfDay(hour: h, minute: m));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      child: CcTextField(
        controller: _ctrl,
        enabled: widget.enabled,
        textAlign: TextAlign.center,
        textStyle: CcTypography.caption.copyWith(
          color: context.ds.textTertiary,
        ),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[\d:]')),
          LengthLimitingTextInputFormatter(5),
        ],
        onSubmitted: _commit,
        onEditingComplete: () => _commit(_ctrl.text),
      ),
    );
  }
}
