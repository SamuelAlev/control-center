import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart'
    show kPipelineCapMaxMicros;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/core/utils/money_input.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Outcome of reading the cost cap field: a blank field means no cap
/// (`value: null`); `isInvalid` marks typed text that is not an amount of
/// dollars above zero and up to the server's ceiling
/// ([kPipelineCapMaxMicros]).
typedef PipelineCostCapParse = ({int? value, bool isInvalid});

/// Parses the cost cap field's dollars, typed in [locale] (digits of any
/// script, the locale's separators), into micro-dollars. See
/// [PipelineCostCapParse].
PipelineCostCapParse parsePipelineCostCap(
  String raw, {
  required String locale,
}) {
  if (raw.trim().isEmpty) {
    return (value: null, isInvalid: false);
  }
  final micros = parseDollarMicros(raw, locale: locale);
  if (micros == null || micros <= 0 || micros > kPipelineCapMaxMicros) {
    return (value: null, isInvalid: true);
  }
  return (value: micros, isInvalid: false);
}

/// The optional cost cap of a pipeline, in dollars: each run starts
/// with it, and a run that reaches it is held until someone raises it.
/// Sends a valid cap (or null once emptied) to [onChanged] as it is typed;
/// an invalid value stays in the field with its error and leaves the draft
/// at the last valid cap.
class PipelineCostCapField extends StatefulWidget {
  /// Creates the field, seeded once with [initialMicros].
  const PipelineCostCapField({
    super.key,
    required this.initialMicros,
    required this.onChanged,
  });

  /// The draft's cap in micro-dollars; null means no cap.
  final int? initialMicros;

  /// Called with a valid new cap in micro-dollars, or null once emptied.
  final ValueChanged<int?> onChanged;

  @override
  State<PipelineCostCapField> createState() => _PipelineCostCapFieldState();
}

class _PipelineCostCapFieldState extends State<PipelineCostCapField> {
  // Seeded once, with the cap as stored (a fraction of a dollar stays one):
  // the field is the only editor of the cap while it is open, and resyncing
  // from the draft would fight the caret on every keystroke.
  TextEditingController? _controller;
  bool _invalid = false;

  String get _locale => AppLocalizations.of(context).localeName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller ??= TextEditingController(
      text: switch (widget.initialMicros) {
        final micros? => dollarFieldText(micros, locale: _locale),
        null => '',
      },
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _onChanged(String raw) {
    final parsed = parsePipelineCostCap(raw, locale: _locale);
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
    final t = context.ds;
    final ceiling = fmtMicrosExact(kPipelineCapMaxMicros, locale: _locale);
    return NodeFieldLabel(
      label: l10n.pipelineRunSettingsCostCap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CcTextField(
            controller: _controller!,
            hintText: l10n.pipelineRunSettingsCostCapHint,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            onChanged: _onChanged,
          ),
          const SizedBox(height: AppSpacing.xs + AppSpacing.xxs),
          Text(
            _invalid
                ? l10n.pipelineRunSettingsCostCapInvalid(ceiling)
                : l10n.pipelineRunSettingsCostCapHelp,
            style: CcTypography.caption.copyWith(
              color: _invalid ? t.textErrorPrimary : t.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
