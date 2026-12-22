import 'package:cc_data/cc_data.dart' show RunModelListFailedException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/widgets/run_settings/run_model_lanes_note.dart';
import 'package:cc_remote/widgets/run_settings/run_settings_rows.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the run settings sheet for [workspaceId]: the models its runs can
/// use grouped by lane, the effort levels of the chosen model (when it has
/// any) and a first row that leaves the choice to [fallbackLabel] (the
/// workspace default, or the conversation's model for a goal checker),
/// described by [fallbackDetail]. Resolves to null when dismissed.
Future<RunSettingsPick?> showRunSettingsSheet(
  BuildContext context, {
  required String workspaceId,
  required RunSettings? current,
  required String fallbackLabel,
  required String fallbackDetail,
  required bool offerFallback,
  String? title,
}) => showCcDialog<RunSettingsPick>(
  context: context,
  builder: (_) => RunSettingsSheet(
    workspaceId: workspaceId,
    current: current,
    fallbackLabel: fallbackLabel,
    fallbackDetail: fallbackDetail,
    offerFallback: offerFallback,
    title: title,
  ),
);

/// The body of [showRunSettingsSheet].
class RunSettingsSheet extends ConsumerStatefulWidget {
  const RunSettingsSheet({
    super.key,
    required this.workspaceId,
    required this.current,
    required this.fallbackLabel,
    required this.fallbackDetail,
    required this.offerFallback,
    this.title,
  });

  final String workspaceId;
  final RunSettings? current;
  final String fallbackLabel;
  final String fallbackDetail;

  /// Whether the fallback row is offered. Without it a model must be chosen
  /// before the sheet saves (the fallback is what the server just refused).
  final bool offerFallback;
  final String? title;

  @override
  ConsumerState<RunSettingsSheet> createState() => _RunSettingsSheetState();
}

class _RunSettingsSheetState extends ConsumerState<RunSettingsSheet> {
  /// The chosen model, or null for the fallback.
  late RunSettings? _selected = widget.current;

  void _pickModel(RunModelOption option) => setState(() {
    final keep = _selected != null && option.matches(_selected!);
    _selected = RunSettings(
      adapterId: option.adapterId,
      modelId: option.modelId,
      effort: keep ? _selected!.effort : option.defaultEffort,
    );
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final models = ref.watch(phoneRunModelsProvider(widget.workspaceId));
    final options = models.value ?? const <RunModelOption>[];
    final selected = _selected;
    final chosen = selected == null
        ? null
        : runModelOptionOf(options, selected);
    final caption = CcTypography.caption.copyWith(color: t.textSecondary);
    return CcDialog(
      title: widget.title ?? l10n.runSettingsTitle,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: (MediaQuery.sizeOf(context).height * 0.45)
                  .clamp(160.0, 420.0)
                  .toDouble(),
            ),
            child: CcScrollbar(
              thumbVisibility: true,
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (widget.offerFallback)
                      RunSettingsRow(
                        title: widget.fallbackLabel,
                        detail: widget.fallbackDetail,
                        selected: selected == null,
                        onPressed: () => setState(() => _selected = null),
                      ),
                    // A list read again keeps the one shown meanwhile.
                    if (!models.hasValue && !models.hasError)
                      const Padding(
                        padding: EdgeInsets.all(AppSpacing.md),
                        child: Center(child: CcSpinner(size: 20)),
                      )
                    else if (models.hasError)
                      CcAlert(
                        variant: CcAlertVariant.danger,
                        title: l10n.runSettingsModelsFailed,
                        description: Text(
                          models.error is RunModelListFailedException
                              ? l10n.runSettingsModelsUnreadable
                              : refusalOrErrorText(l10n, models.error!),
                        ),
                        action: CcButton(
                          size: CcButtonSize.lg,
                          variant: CcButtonVariant.secondary,
                          onPressed: () => refreshPhoneRunModels(ref),
                          child: Text(l10n.retry),
                        ),
                      )
                    else if (options.isEmpty)
                      Text(l10n.runSettingsNoModels, style: caption)
                    else
                      for (final lane in _lanes(options)) ...[
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                            top: AppSpacing.md,
                            bottom: AppSpacing.xs,
                          ),
                          child: Semantics(
                            header: true,
                            child: Text(
                              lane.first.adapterName,
                              style: CcTypography.label.copyWith(
                                color: t.textSecondary,
                              ),
                            ),
                          ),
                        ),
                        for (final option in lane)
                          RunSettingsRow(
                            title: option.name,
                            detail: option.modelId == option.name
                                ? null
                                : option.modelId,
                            ltrDetail: true,
                            selected:
                                selected != null && option.matches(selected),
                            onPressed: () => _pickModel(option),
                          ),
                      ],
                  ],
                ),
              ),
            ),
          ),
          RunModelLanesNote(workspaceId: widget.workspaceId),
          if (selected != null &&
              chosen != null &&
              chosen.effortLevels.isNotEmpty)
            RunSettingsEffortChoice(
              option: chosen,
              effort: selected.effort,
              onChanged: (effort) => setState(
                () => _selected = effort == null
                    ? selected.copyWith(removeEffort: true)
                    : selected.copyWith(effort: effort),
              ),
            ),
        ],
      ),
      actions: [
        CcButton(
          size: CcButtonSize.lg,
          variant: CcButtonVariant.secondary,
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        CcButton(
          size: CcButtonSize.lg,
          onPressed: selected == null && !widget.offerFallback
              ? null
              : () => Navigator.pop<RunSettingsPick>(
                  context,
                  selected == null
                      ? const RunSettingsFallback()
                      : RunSettingsPicked(selected),
                ),
          child: Text(l10n.save),
        ),
      ],
    );
  }

  /// [options] grouped by lane, in the order the server lists them.
  static List<List<RunModelOption>> _lanes(List<RunModelOption> options) {
    final byLane = <String, List<RunModelOption>>{};
    for (final option in options) {
      byLane.putIfAbsent(option.adapterId, () => []).add(option);
    }
    return byLane.values.toList();
  }
}
