import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_info_card.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The list a variable field opens under itself: what the node can read,
/// grouped by where it comes from, with the highlighted one explained at the
/// foot so a keyboard pick is as informed as a hover.
///
/// Holds no focus: the field keeps it and drives [highlighted].
class VariableSuggestionPanel extends StatefulWidget {
  /// Creates a [VariableSuggestionPanel].
  const VariableSuggestionPanel({
    super.key,
    required this.variables,
    required this.highlighted,
    required this.triggerLabel,
    required this.onPick,
    required this.onHighlight,
  });

  /// The variables matching what was typed, already in display order.
  final List<PipelineVariable> variables;

  /// Index of the row Enter would pick.
  final int highlighted;

  /// Names a trigger event type.
  final String Function(String eventType) triggerLabel;

  /// Called with the variable a click picks.
  final ValueChanged<PipelineVariable> onPick;

  /// Called with the row the pointer moves onto.
  final ValueChanged<int> onHighlight;

  @override
  State<VariableSuggestionPanel> createState() =>
      _VariableSuggestionPanelState();
}

class _VariableSuggestionPanelState extends State<VariableSuggestionPanel> {
  final _rowKeys = <int, GlobalKey>{};

  @override
  void didUpdateWidget(covariant VariableSuggestionPanel old) {
    super.didUpdateWidget(old);
    if (old.highlighted != widget.highlighted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final row = _rowKeys[widget.highlighted]?.currentContext;
        if (row != null && mounted) {
          Scrollable.ensureVisible(row, alignmentPolicy: _nearestEdge(row));
        }
      });
    }
  }

  /// Scrolls the least distance that shows the row, whichever way it is.
  ScrollPositionAlignmentPolicy _nearestEdge(BuildContext row) {
    final box = row.findRenderObject();
    final viewport = Scrollable.maybeOf(row)?.context.findRenderObject();
    if (box is! RenderBox || viewport is! RenderBox) {
      return ScrollPositionAlignmentPolicy.explicit;
    }
    final top = box.localToGlobal(Offset.zero, ancestor: viewport).dy;
    return top < 0
        ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
        : ScrollPositionAlignmentPolicy.keepVisibleAtEnd;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    // The panel floats in the root overlay, which has no app text style to
    // inherit: name the family and the decoration here.
    final family = context.ccTheme?.fontFamily;
    final caption = CcFonts.ui(
      family: family,
      textStyle: CcTypography.caption.copyWith(
        color: t.textTertiary,
        decoration: TextDecoration.none,
      ),
    );
    final variables = widget.variables;
    final current =
        widget.highlighted >= 0 && widget.highlighted < variables.length
        ? variables[widget.highlighted]
        : null;

    final rows = <Widget>[];
    PipelineVariableSource? group;
    for (var i = 0; i < variables.length; i++) {
      final v = variables[i];
      if (v.source != group) {
        group = v.source;
        rows.add(
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              rows.isEmpty ? AppSpacing.xs : AppSpacing.md,
              AppSpacing.md,
              AppSpacing.xs,
            ),
            child: Text(
              variableSourceLabel(l10n, v.source),
              style: CcFonts.ui(
                family: family,
                textStyle: CcTypography.label.copyWith(
                  color: t.textTertiary,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        );
      }
      rows.add(
        _Row(
          key: _rowKeys.putIfAbsent(i, GlobalKey.new),
          variable: v,
          selected: i == widget.highlighted,
          trailing: _trailing(l10n, v),
          onTap: () => widget.onPick(v),
          onHover: () => widget.onHighlight(i),
        ),
      );
    }

    return DefaultTextStyle(
      style: caption,
      child: Container(
        decoration: BoxDecoration(
          color: t.panel,
          border: Border.all(color: t.borderSecondary),
          boxShadow: CcElevation.floating,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (variables.isEmpty)
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(l10n.variableNoMatch),
              )
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 236),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: rows,
                  ),
                ),
              ),
            if (current != null) ...[
              CcDivider(color: t.borderSecondary),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(
                  [
                    variableProvenance(l10n, current, widget.triggerLabel),
                    if (current.description case final String d
                        when d.isNotEmpty)
                      d,
                  ].join('. ').replaceAll('..', '.'),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: caption.copyWith(color: t.textSecondary),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// What sets a row apart from its neighbours in the group: the step that
  /// wrote it, else the shape of the value.
  String? _trailing(AppLocalizations l10n, PipelineVariable v) =>
      v.source == PipelineVariableSource.step ||
          v.source == PipelineVariableSource.input
      ? v.sourceLabel ?? v.sourceId
      : variableTypeLabel(l10n, v.type);
}

class _Row extends StatelessWidget {
  const _Row({
    super.key,
    required this.variable,
    required this.selected,
    required this.trailing,
    required this.onTap,
    required this.onHover,
  });

  final PipelineVariable variable;
  final bool selected;
  final String? trailing;
  final VoidCallback onTap;
  final VoidCallback onHover;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onHover: (_) => onHover(),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        // Picking must not take focus from the field being typed in.
        onTapDown: (_) => onTap(),
        child: Semantics(
          button: true,
          selected: selected,
          label: variable.key,
          excludeSemantics: true,
          child: ColoredBox(
            color: selected ? t.hover : const Color(0x00000000),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs + AppSpacing.xxs,
              ),
              child: Row(
                children: [
                  Expanded(
                    // RTL carve-out: a variable reference is code.
                    child: Text(
                      variable.reference,
                      textDirection: TextDirection.ltr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcFonts.code(
                        textStyle: CcTypography.caption.copyWith(
                          color: t.textPrimary,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  if (trailing != null)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 140),
                      child: Text(
                        trailing!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
