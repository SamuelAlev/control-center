import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/max_parallel_runs_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_section.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_cost_cap_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_input_field_dialog.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// The pipeline's run settings as sections of the trigger inspector, under
/// the trigger's own sections: the concurrency and cost caps for every kind
/// of trigger (they limit runs however they start), and the input fields for
/// the manual trigger, the only one that shows a form.
///
/// Both are pipeline fields, so every edit goes to the caller's draft and
/// saves with the pipeline; nothing here persists on its own.
class PipelineRunSettingsSections extends StatefulWidget {
  /// Creates the run-settings sections of a trigger inspector.
  const PipelineRunSettingsSections({
    super.key,
    required this.showInputs,
    required this.draft,
    required this.onEdit,
  });

  /// Whether to show the input fields (the manual trigger's form).
  final bool showInputs;

  /// The pipeline being edited: its inputs, its concurrency cap (null means
  /// unlimited) and its cost cap per run (null means none).
  final PipelineDefinition draft;

  /// Applies an edit to the caller's latest draft.
  final ValueChanged<PipelineDefinition Function(PipelineDefinition draft)>
  onEdit;

  @override
  State<PipelineRunSettingsSections> createState() =>
      _PipelineRunSettingsSectionsState();
}

class _PipelineRunSettingsSectionsState
    extends State<PipelineRunSettingsSections> {
  bool _concurrencyOpen = true;
  bool _inputsOpen = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cap = widget.draft.maxParallelRuns;
    final count = NumberFormat.decimalPattern(l10n.localeName);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        NodeConfigSection(
          id: 'concurrency',
          title: l10n.pipelineRunSettingsConcurrencyTitle,
          expanded: _concurrencyOpen,
          onToggle: () => setState(() => _concurrencyOpen = !_concurrencyOpen),
          summary: _concurrencyOpen || cap == null ? null : count.format(cap),
          children: [
            _ConcurrencyField(
              initialValue: cap,
              onChanged: (cap) =>
                  widget.onEdit((d) => d.copyWith(maxParallelRuns: cap)),
            ),
            const SizedBox(height: AppSpacing.md),
            PipelineCostCapField(
              initialMicros: widget.draft.maxCostMicros,
              onChanged: (cap) =>
                  widget.onEdit((d) => d.copyWith(maxCostMicros: cap)),
            ),
          ],
        ),
        if (widget.showInputs)
          NodeConfigSection(
            id: 'inputs',
            title: l10n.pipelineRunSettingsInputsTitle,
            expanded: _inputsOpen,
            onToggle: () => setState(() => _inputsOpen = !_inputsOpen),
            summary: _inputsOpen || widget.draft.inputs.isEmpty
                ? null
                : count.format(widget.draft.inputs.length),
            children: [
              _InputsList(
                inputs: widget.draft.inputs,
                onChanged: (inputs) =>
                    widget.onEdit((d) => d.copyWith(inputs: inputs)),
              ),
            ],
          ),
      ],
    );
  }
}

class _ConcurrencyField extends StatefulWidget {
  const _ConcurrencyField({
    required this.initialValue,
    required this.onChanged,
  });

  final int? initialValue;
  final ValueChanged<int?> onChanged;

  @override
  State<_ConcurrencyField> createState() => _ConcurrencyFieldState();
}

class _ConcurrencyFieldState extends State<_ConcurrencyField> {
  // Seeded once: the field is the only editor of the cap while it is open,
  // and resyncing from the draft would fight the caret on every keystroke.
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue?.toString() ?? '',
  );
  bool _invalid = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Sends a valid cap to the draft as it is typed. A rejected value (0) stays
  /// in the field with its error and leaves the draft at the last valid cap.
  void _onChanged(String raw) {
    final parsed = parseMaxParallelRuns(raw);
    if (parsed.isInvalid != _invalid) {
      setState(() => _invalid = parsed.isInvalid);
    }
    if (!parsed.isInvalid) {
      widget.onChanged(parsed.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MaxParallelRunsField(
      controller: _controller,
      errorText: _invalid ? l10n.pipelineRunSettingsMaxParallelInvalid : null,
      onChanged: _onChanged,
    );
  }
}

class _InputsList extends StatelessWidget {
  const _InputsList({required this.inputs, required this.onChanged});

  final List<PipelineInput> inputs;
  final ValueChanged<List<PipelineInput>> onChanged;

  Future<void> _addOrEdit(BuildContext context, {int? index}) async {
    final result = await showInputFieldDialog(
      context: context,
      initial: index == null ? null : inputs[index],
    );
    if (result == null) {
      return;
    }
    onChanged(
      index == null ? [...inputs, result] : ([...inputs]..[index] = result),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (inputs.isEmpty)
          Text(
            l10n.pipelineRunSettingsNoInputs,
            style: CcTypography.caption.copyWith(color: tokens.textTertiary),
          )
        else
          for (var i = 0; i < inputs.length; i++)
            _InputRow(
              input: inputs[i],
              onEdit: () => _addOrEdit(context, index: i),
              onDelete: () => onChanged([...inputs]..removeAt(i)),
            ),
        const SizedBox(height: AppSpacing.sm),
        CcButton(
          onPressed: () => _addOrEdit(context),
          size: CcButtonSize.sm,
          variant: CcButtonVariant.secondary,
          icon: AppIcons.plus,
          child: Text(l10n.pipelineRunSettingsAddInput),
        ),
      ],
    );
  }
}

class _InputRow extends StatelessWidget {
  const _InputRow({
    required this.input,
    required this.onEdit,
    required this.onDelete,
  });

  final PipelineInput input;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  input.required ? '${input.label} *' : input.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: tokens.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${input.key} · ${input.type.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: tokens.textTertiary, fontSize: 12),
                ),
              ],
            ),
          ),
          CcIconButton(
            icon: AppIcons.pencil,
            variant: CcButtonVariant.ghost,
            size: CcButtonSize.sm,
            tooltip: l10n.edit,
            onPressed: onEdit,
          ),
          CcIconButton(
            variant: CcButtonVariant.ghost,
            icon: AppIcons.trash2,
            size: CcButtonSize.sm,
            tooltip: l10n.delete,
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
