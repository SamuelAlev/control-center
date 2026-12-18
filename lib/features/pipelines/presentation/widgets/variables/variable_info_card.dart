import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Where [variable] comes from, in a sentence. [triggerLabel] names a
/// trigger event type.
String variableProvenance(
  AppLocalizations l10n,
  PipelineVariable variable,
  String Function(String eventType) triggerLabel,
) {
  final label = variable.sourceLabel ?? variable.sourceId;
  return switch (variable.source) {
    PipelineVariableSource.step => l10n.variableFromStep(label ?? ''),
    PipelineVariableSource.input => l10n.variableFromInput(label ?? ''),
    PipelineVariableSource.trigger =>
      variable.sourceId == null
          ? l10n.variableFromTriggerAny
          : l10n.variableFromTrigger(triggerLabel(variable.sourceId!)),
    PipelineVariableSource.run => l10n.variableFromRun,
    PipelineVariableSource.loop => l10n.variableFromLoop,
  };
}

/// The group heading a variable of [source] is listed under.
String variableSourceLabel(
  AppLocalizations l10n,
  PipelineVariableSource source,
) => switch (source) {
  PipelineVariableSource.step => l10n.variableSourceStep,
  PipelineVariableSource.input => l10n.variableSourceInput,
  PipelineVariableSource.trigger => l10n.variableSourceTrigger,
  PipelineVariableSource.run => l10n.variableSourceRun,
  PipelineVariableSource.loop => l10n.variableSourceLoop,
};

/// The name of a value's shape, or null when it is not known before a run.
String? variableTypeLabel(AppLocalizations l10n, PipelineVariableType type) =>
    switch (type) {
      PipelineVariableType.text => l10n.variableTypeText,
      PipelineVariableType.number => l10n.variableTypeNumber,
      PipelineVariableType.boolean => l10n.variableTypeBoolean,
      PipelineVariableType.list => l10n.variableTypeList,
      PipelineVariableType.object => l10n.variableTypeObject,
      PipelineVariableType.any => null,
    };

/// What one variable reference reads: the key, its shape, where it comes
/// from and what it holds, or why it reads nothing.
///
/// The hover card of a `{{reference}}` in a field and of an entry in the
/// "Available here" list. It reads as the app's tooltip, ink-dark in both
/// themes: [framed] draws that panel for a card floated by hand, and is off
/// inside a `CcTooltip`, which already draws it. It sets its whole text
/// style itself, having no ambient one where it floats.
class VariableInfoCard extends StatelessWidget {
  /// Creates a card for a reference found in a field.
  const VariableInfoCard({
    super.key,
    required this.reference,
    required this.triggerLabel,
    this.framed = true,
  });

  /// Creates a card for a variable that is known to be available.
  VariableInfoCard.of(
    PipelineVariable variable, {
    super.key,
    required this.triggerLabel,
    this.framed = false,
  }) : reference = VariableReference(
         start: 0,
         end: 0,
         ref: variable.key,
         status: VariableReferenceStatus.known,
         variable: variable,
       );

  /// The reference described.
  final VariableReference reference;

  /// Names a trigger event type.
  final String Function(String eventType) triggerLabel;

  /// Whether the card draws its own panel.
  final bool framed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final variable = reference.variable;
    final type = variable == null
        ? null
        : variableTypeLabel(l10n, variable.type);
    final ink = t.textWhite;
    final quiet = ink.withValues(alpha: 0.72);
    final body = CcFonts.ui(
      family: context.ccTheme?.fontFamily,
      textStyle: CcTypography.caption.copyWith(
        color: quiet,
        decoration: TextDecoration.none,
      ),
    );
    final problem = switch (reference.status) {
      VariableReferenceStatus.unknown => l10n.variableUnknown,
      VariableReferenceStatus.unverified => l10n.variableUnverified,
      VariableReferenceStatus.notUpstream => l10n.variableNotUpstream(
        reference.writer?.sourceLabel ?? reference.writer?.sourceId ?? '',
      ),
      VariableReferenceStatus.known => null,
    };
    return DefaultTextStyle(
      style: body,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: framed
            ? BoxDecoration(color: t.bgOverlay, boxShadow: CcElevation.raised)
            : null,
        padding: framed
            ? const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs + AppSpacing.xxs,
              )
            : const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Flexible(
                  // RTL carve-out: a variable reference is code.
                  child: Text(
                    '{{${reference.ref}}}',
                    textDirection: TextDirection.ltr,
                    style: CcFonts.code(
                      textStyle: CcTypography.caption.copyWith(
                        color: ink,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
                if (type != null) ...[
                  const SizedBox(width: AppSpacing.md),
                  Text(type),
                ],
              ],
            ),
            if (variable != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(variableProvenance(l10n, variable, triggerLabel)),
              if (variable.description case final String description
                  when description.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(description, style: body.copyWith(color: ink)),
              ],
              if (variable.mayBeMissing) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(l10n.variableMayBeMissing),
              ],
            ],
            if (problem != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (reference.isProblem) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: CcIcon(
                        CcIcons.triangleAlert,
                        size: 14,
                        color: t.warn,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs + AppSpacing.xxs),
                  ],
                  Expanded(
                    child: Text(problem, style: body.copyWith(color: ink)),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
