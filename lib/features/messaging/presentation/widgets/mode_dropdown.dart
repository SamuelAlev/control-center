import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The modes the dropdown offers (Review is set by the work that starts a
/// review, not picked).
const List<Mode> selectableModes = [Mode.chat, Mode.plan, Mode.orchestrate];

/// The name of [mode] (`Mode.chat` is the Agent mode).
String modeName(AppLocalizations l10n, Mode mode) => switch (mode) {
  Mode.chat => l10n.modeAgent,
  Mode.plan => l10n.modePlan,
  Mode.review => l10n.modeReview,
  Mode.orchestrate => l10n.modeOrchestrate,
};

/// What [mode] lets the conversation's agent do, for the selector's tooltip.
String modeDescription(AppLocalizations l10n, Mode mode) => switch (mode) {
  Mode.chat => l10n.modeAgentDescription,
  Mode.plan => l10n.modePlanDescription,
  Mode.review => l10n.modeReviewDescription,
  Mode.orchestrate => l10n.modeOrchestrateDescription,
};

/// Compact mode selector rendered on the far-left of the composer toolbar.
///
/// Displays the current [Mode] as a label (e.g. "Agent", "Plan") and opens a
/// [CcMenu] with the selectable subset of modes; hovering it says what the
/// current mode lets the agent do. When [Mode.plan] is active the label is
/// tinted with the brand accent so the restriction is visually obvious.
class ModeDropdown extends StatelessWidget {
  /// Creates a [ModeDropdown].
  const ModeDropdown({
    required this.currentMode,
    required this.onChanged,
    super.key,
  });

  /// The currently selected conversation mode.
  final Mode currentMode;

  /// Called when the user selects a different mode from the menu.
  final ValueChanged<Mode> onChanged;

  static const double _height = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final isPlan = currentMode == Mode.plan;
    final foregroundColor = isPlan ? t.fgBrandPrimary : t.fgSecondary;
    final backgroundColor = isPlan ? t.accentSoft : t.bgTertiary;

    return CcMenu(
      semanticLabel: l10n.conversationMode,
      targetAnchor: AlignmentDirectional.topStart,
      followerAnchor: AlignmentDirectional.bottomStart,
      offset: const Offset(0, -4),
      minWidth: 160,
      items: [
        for (final mode in selectableModes)
          CcMenuItem(
            label: modeName(l10n, mode),
            icon: _iconFor(mode),
            onSelected: () => onChanged(mode),
          ),
      ],
      // A narrow composer squeezes the picker: the label ellipsizes first, and
      // below the width the icon, chevron and padding need it collapses to a
      // square chip with just the mode icon.
      target: CcTooltip(
        message: modeDescription(l10n, currentMode),
        placement: CcTooltipPlacement.top,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < _minLabelledWidth;
            return Container(
              height: _height,
              padding: EdgeInsets.symmetric(
                horizontal: compact ? (_height - 16) / 2 : 10,
              ),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: AppRadii.brLg,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_iconFor(currentMode), size: 16, color: foregroundColor),
                  if (!compact) ...[
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        modeName(l10n, currentMode),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: foregroundColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      AppIcons.chevronDown,
                      size: 16,
                      color: foregroundColor,
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// Padding, mode icon, gaps, chevron and a few characters of label: below
  /// this the labelled chip would show an empty or overflowing label.
  static const double _minLabelledWidth = 10 + 16 + 6 + 24 + 4 + 16 + 10;

  IconData _iconFor(Mode mode) => switch (mode) {
    Mode.chat => AppIcons.sparkles,
    Mode.plan => AppIcons.squarePen,
    Mode.review => AppIcons.messageSquare,
    Mode.orchestrate => AppIcons.workflow,
  };
}
