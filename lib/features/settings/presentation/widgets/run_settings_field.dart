import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/field_placeholder.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The model and effort of a run, as one field: a select over every model the
/// workspace can run (`runModels.list`, labelled `Model · Lane`) and, under
/// it, a stepped effort slider with the levels of the chosen model (hidden
/// when it has none).
///
/// [unsetLabel] names what an unset value means where the field sits (the
/// workspace default, "Automatic"); picking it emits null. A stored model the
/// list no longer offers stays shown, so it can be seen and replaced.
class RunSettingsField extends ConsumerWidget {
  /// Creates a [RunSettingsField].
  const RunSettingsField({
    super.key,
    required this.workspaceId,
    required this.value,
    required this.onChanged,
    required this.unsetLabel,
    this.enabled = true,
    this.semanticLabel,
  });

  /// The workspace whose models are offered.
  final String workspaceId;

  /// The current settings, or null when unset.
  final RunSettings? value;

  /// Called with the new settings, or null when [unsetLabel] is picked.
  final ValueChanged<RunSettings?> onChanged;

  /// The label of the unset choice.
  final String unsetLabel;

  /// Whether the field takes input.
  final bool enabled;

  /// Accessible name of the model select.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ref
        .watch(runModelOptionsProvider(workspaceId))
        .when(
          loading: () => FieldPlaceholder(
            text: l10n.loadingModels,
            kind: FieldPlaceholderKind.loading,
          ),
          error: (e, _) => FieldPlaceholder(
            text: failureMessage(l10n, e),
            kind: FieldPlaceholderKind.error,
          ),
          data: (options) => _Fields(
            options: options,
            value: value,
            onChanged: onChanged,
            unsetLabel: unsetLabel,
            enabled: enabled,
            semanticLabel: semanticLabel,
          ),
        );
  }
}

class _Fields extends StatelessWidget {
  const _Fields({
    required this.options,
    required this.value,
    required this.onChanged,
    required this.unsetLabel,
    required this.enabled,
    required this.semanticLabel,
  });

  final List<RunModelOption> options;
  final RunSettings? value;
  final ValueChanged<RunSettings?> onChanged;
  final String unsetLabel;
  final bool enabled;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final current = value;
    final chosen = current == null
        ? null
        : options.where((o) => o.matches(current)).firstOrNull;
    final selectOptions = [
      CcSelectOption(value: '', label: unsetLabel),
      for (final option in options)
        CcSelectOption(
          value: option.ref,
          label: l10n.modelFieldOption(option.name, option.adapterName),
        ),
      if (current != null && chosen == null)
        CcSelectOption(
          value: modelRefOf(current),
          label: l10n.modelFieldUnavailable(modelRefOf(current)),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CcSelect<String>(
          options: selectOptions,
          value: current == null ? '' : modelRefOf(current),
          enabled: enabled,
          semanticLabel: semanticLabel ?? l10n.modelFieldLabel,
          onChanged: (ref) => onChanged(_settingsFor(ref)),
        ),
        if (current != null && chosen != null && chosen.effortLevels.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
            child: RunEffortSlider(
              levels: chosen.effortLevels,
              value: current.effort,
              defaultValue: chosen.defaultEffort,
              enabled: enabled,
              semanticLabel: l10n.reasoningEffort,
              onChanged: (effort) =>
                  onChanged(current.copyWith(effort: effort)),
            ),
          ),
      ],
    );
  }

  /// The settings [ref] names: null for the unset choice; a model switch
  /// keeps the current effort when the new model takes it.
  RunSettings? _settingsFor(String ref) {
    if (ref.isEmpty) {
      return null;
    }
    final option = options.where((o) => o.ref == ref).firstOrNull;
    if (option == null) {
      return value;
    }
    return option.settingsWith(effort: value?.effort);
  }
}

/// Stepped effort control: one stop per level the model takes, least to most
/// intensive, named with each level's label.
class RunEffortSlider extends StatelessWidget {
  /// Creates a [RunEffortSlider].
  const RunEffortSlider({
    super.key,
    required this.levels,
    required this.value,
    required this.onChanged,
    required this.semanticLabel,
    this.defaultValue,
    this.enabled = true,
  });

  /// The levels, lowest first.
  final List<ThinkingLevel> levels;

  /// The chosen level id, or null for the model's default.
  final String? value;

  /// The level the model runs at while [value] is null.
  final String? defaultValue;

  /// Called with the picked level id.
  final ValueChanged<String> onChanged;

  /// Accessible name of the slider.
  final String semanticLabel;

  /// Whether the slider takes input.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (levels.length == 1) {
      return Text(
        levels.single.label,
        style: CcTypography.bodySm.copyWith(color: context.ds.textPrimary),
      );
    }
    final ids = [for (final level in levels) level.id];
    final index = [
      ids.indexOf(value ?? ''),
      ids.indexOf(defaultValue ?? ''),
      0,
    ].firstWhere((i) => i >= 0);
    final last = levels.length - 1;
    return CcSlider(
      value: index.toDouble(),
      max: last.toDouble(),
      divisions: last,
      stepLabels: [for (final level in levels) level.label],
      showValue: false,
      semanticLabel: semanticLabel,
      onChanged: enabled
          ? (raw) => onChanged(levels[raw.round().clamp(0, last)].id)
          : null,
    );
  }
}
