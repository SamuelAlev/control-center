import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/constants/app_log_level.dart';
import 'package:control_center/core/providers/app_log_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// General Settings → Logging level selector.
///
/// Reuses the card-based option pattern from the old sandbox log-level UI.
class LoggingSection extends ConsumerWidget {
  /// Creates a [LoggingSection].
  const LoggingSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final level = ref.watch(appLogLevelProvider);
    final l10n = AppLocalizations.of(context);
    return SectionCard(
      label: l10n.logLevel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final option in AppLogLevel.values)
            _LogLevelOption(
              option: option,
              selected: option == level,
              onSelect: () async {
                await ref.read(appLogPreferencesProvider).setLogLevel(option);
                if (!context.mounted) {
                  return;
                }
                ref.invalidate(appLogPreferencesProvider);
              },
            ),
        ],
      ),
    );
  }
}

class _LogLevelOption extends StatelessWidget {
  const _LogLevelOption({
    required this.option,
    required this.selected,
    required this.onSelect,
  });

  final AppLogLevel option;
  final bool selected;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem;
    final borderColor = selected
        ? (tokens?.borderBrand ?? tokens?.textPrimary ?? const Color(0xFF9E9E9E))
        : (tokens?.borderSecondary ?? const Color(0xFF9E9E9E));
    final bg = selected
        ? (tokens?.bgBrandPrimary ?? const Color(0x00000000))
        : const Color(0x00000000);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: CcTappable(
        onPressed: onSelect,
        semanticChecked: selected,
        semanticInMutuallyExclusiveGroup: true,
        builder: (context, _) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: bg,
            border: Border.all(color: borderColor),
          ),
          child: Row(
            children: [
              Icon(_iconFor(option), size: 18, color: tokens?.fgSecondary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.resolvedLabel(AppLocalizations.of(context)),
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: tokens?.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      option.resolvedDescription(AppLocalizations.of(context)),
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.45,
                        color: tokens?.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              if (selected)
                Icon(
                  AppIcons.circleCheck,
                  size: 18,
                  color: tokens?.fgBrandPrimary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  static IconData _iconFor(AppLogLevel level) {
    switch (level) {
      case AppLogLevel.none:
        return AppIcons.volumeOff;
      case AppLogLevel.error:
        return AppIcons.alertCircle;
      case AppLogLevel.warning:
        return AppIcons.alertTriangle;
      case AppLogLevel.info:
        return AppIcons.info;
      case AppLogLevel.debug:
        return AppIcons.bug;
      case AppLogLevel.verbose:
        return AppIcons.terminal;
    }
  }
}
