import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The agent's context window: a free number plus one-tap presets.
///
/// The selected model's own window comes first, so a customized value is one
/// tap from the model default.
class AgentContextWindowField extends StatelessWidget {
  /// Creates an [AgentContextWindowField].
  const AgentContextWindowField({
    super.key,
    required this.controller,
    required this.value,
    required this.modelContextWindow,
  });

  /// Holds the typed value. Writing it is how a preset commits, so the form's
  /// own listener stays the one place the value is parsed.
  final TextEditingController controller;

  /// The parsed value, for the selected chip.
  final int? value;

  /// The selected model's window, when it is known.
  final int? modelContextWindow;

  static const List<int> _presets = [200000, 500000, 1000000];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsField(
      label: l10n.contextWindowSize,
      layout: SettingsFieldLayout.stacked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CcTextField(controller: controller, hintText: l10n.egTokenLimit),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs + 2,
            runSpacing: AppSpacing.xs + 2,
            children: [
              if (modelContextWindow case final modelContext?)
                CcChip(
                  label: l10n.modelContextChip(compactTokens(modelContext)),
                  selected: value == modelContext,
                  onPressed: () => controller.text = '$modelContext',
                ),
              for (final preset in _presets)
                CcChip(
                  label: compactTokens(preset),
                  selected: value == preset,
                  onPressed: () => controller.text = '$preset',
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Formats a token count compactly for the preset chips (200000 → "200k",
  /// 1000000 → "1M").
  static String compactTokens(int tokens) {
    if (tokens >= 1000000) {
      final m = tokens / 1000000;
      return '${m == m.roundToDouble() ? m.toInt() : m.toStringAsFixed(1)}M';
    }
    if (tokens >= 1000) {
      return '${(tokens / 1000).round()}k';
    }
    return '$tokens';
  }
}
