import 'package:cc_domain/features/pipelines/domain/builtin/call_flow_body.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_field.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The `flow.callPipeline` node's own fields: the pipeline it runs
/// (`extras['pipelineId']`) and what that pipeline starts with
/// (`extras['inputs']`, a value per input name that may hold
/// `{{placeholders}}`).
///
/// The inputs the picked pipeline declares each get a row under their own
/// label; any other name is a row the author adds. A row with no name or no
/// value is not written.
class CallPipelineFields extends StatefulWidget {
  /// Creates the fields for a node whose extras are [extras].
  const CallPipelineFields({
    super.key,
    required this.extras,
    required this.pipelines,
    required this.onChanged,
  });

  /// The node's extras as saved.
  final Map<String, dynamic> extras;

  /// The pipelines this node may run: the workspace's, without the one
  /// being edited (a pipeline cannot call itself).
  final List<PipelineDefinition> pipelines;

  /// Called with the extras to save.
  final ValueChanged<Map<String, dynamic>> onChanged;

  /// The key of the row that sets the input named [name].
  static Key inputKey(String name) => ValueKey('call-input-$name');

  @override
  State<CallPipelineFields> createState() => _CallPipelineFieldsState();
}

class _CallPipelineFieldsState extends State<CallPipelineFields> {
  String? _pipelineId;
  final _declared = <String, TemplateTextController>{};
  final _custom =
      <({TextEditingController name, TextEditingController value})>[];

  @override
  void initState() {
    super.initState();
    final id = widget.extras['pipelineId'];
    _pipelineId = id is String && id.isNotEmpty ? id : null;
    _layOut(callFlowInputTemplates(PipelineNodeConfig(extras: widget.extras)));
  }

  @override
  void didUpdateWidget(CallPipelineFields old) {
    super.didUpdateWidget(old);
    // The pipelines arrive after the panel does; re-sort the rows once the
    // picked one's declared inputs are known.
    if (!_sameNames(_declaredNames(old.pipelines), _declaredNames())) {
      _layOut(_values());
    }
  }

  @override
  void dispose() {
    _disposeRows();
    super.dispose();
  }

  void _disposeRows() {
    for (final c in _declared.values) {
      c.dispose();
    }
    for (final row in _custom) {
      row.name.dispose();
      row.value.dispose();
    }
    _declared.clear();
    _custom.clear();
  }

  PipelineDefinition? _picked([List<PipelineDefinition>? pipelines]) {
    for (final p in pipelines ?? widget.pipelines) {
      if (p.pipelineId == _pipelineId) {
        return p;
      }
    }
    return null;
  }

  List<String> _declaredNames([List<PipelineDefinition>? pipelines]) => [
    for (final input in _picked(pipelines)?.inputs ?? const <PipelineInput>[])
      input.key,
  ];

  bool _sameNames(List<String> a, List<String> b) =>
      a.length == b.length &&
      [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((same) => same);

  /// Splits [values] into the picked pipeline's declared rows and the rest.
  void _layOut(Map<String, String> values) {
    _disposeRows();
    final declared = _declaredNames();
    for (final name in declared) {
      _declared[name] = TemplateTextController(text: values[name] ?? '')
        ..addListener(_emit);
    }
    for (final MapEntry(:key, :value) in values.entries) {
      if (!declared.contains(key)) {
        _custom.add((
          name: TextEditingController(text: key),
          value: TextEditingController(text: value),
        ));
      }
    }
  }

  Map<String, String> _values() => {
    for (final MapEntry(:key, :value) in _declared.entries)
      if (value.text.trim().isNotEmpty) key: value.text,
    for (final row in _custom)
      if (row.name.text.trim().isNotEmpty && row.value.text.trim().isNotEmpty)
        row.name.text.trim(): row.value.text,
  };

  void _emit() {
    final extras = Map<String, dynamic>.from(widget.extras);
    extras['pipelineId'] = _pipelineId ?? '';
    final values = _values();
    if (values.isEmpty) {
      extras.remove('inputs');
    } else {
      extras['inputs'] = values;
    }
    widget.onChanged(extras);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final current = _pipelineId;
    final options = [
      for (final p in widget.pipelines)
        CcSelectOption(value: p.pipelineId, label: p.name),
      // A pipeline that is gone stays selectable as itself, so a set value
      // never reads as an empty field.
      if (current != null && _picked() == null)
        CcSelectOption(value: current, label: current),
    ];
    final picked = _picked();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NodeFieldLabel(
          label: l10n.nodeConfigCallPipeline,
          child: CcSelect<String>(
            options: options,
            value: current,
            hintText: l10n.nodeConfigCallPipelineHint,
            errorText: current == null
                ? l10n.nodeConfigCallPipelineMissing
                : null,
            onChanged: (v) {
              final values = _values();
              setState(() {
                _pipelineId = v;
                _layOut(values);
              });
              _emit();
            },
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        NodeFieldLabel(
          label: l10n.pipelineRunSettingsInputsTitle,
          description: l10n.nodeConfigCallInputsHelp,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final input in picked?.inputs ?? const <PipelineInput>[])
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: AppSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // RTL carve-out: an input name is an identifier.
                      Text(
                        input.label == input.key
                            ? input.key
                            : '${input.label} · ${input.key}',
                        textDirection: TextDirection.ltr,
                        style: CcFonts.code(
                          textStyle: CcTypography.caption.copyWith(
                            color: tokens.textTertiary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      VariableField(
                        key: CallPipelineFields.inputKey(input.key),
                        controller: _declared[input.key]!,
                        hintText: '{{${input.key}}}',
                      ),
                    ],
                  ),
                ),
              for (final row in _custom)
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: AppSpacing.sm,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CcTextField(
                          controller: row.name,
                          hintText: l10n.nodeConfigCallInputName,
                          onChanged: (_) => _emit(),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: CcTextField(
                          controller: row.value,
                          hintText: l10n.nodeConfigCallInputValue,
                          onChanged: (_) => _emit(),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      CcIconButton(
                        variant: CcButtonVariant.ghost,
                        icon: AppIcons.x,
                        tooltip: l10n.remove,
                        onPressed: () {
                          setState(() {
                            _custom.remove(row);
                            row.name.dispose();
                            row.value.dispose();
                          });
                          _emit();
                        },
                      ),
                    ],
                  ),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: CcButton(
                  onPressed: () => setState(
                    () => _custom.add((
                      name: TextEditingController(),
                      value: TextEditingController(),
                    )),
                  ),
                  size: CcButtonSize.sm,
                  variant: CcButtonVariant.secondary,
                  icon: AppIcons.plus,
                  child: Text(l10n.pipelineRunSettingsAddInput),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
