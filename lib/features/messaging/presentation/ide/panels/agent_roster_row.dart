import 'package:cc_domain/features/agents/domain/value_objects/agent_live_state.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/observability/presentation/widgets/agent_status.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// One row of a conversation's Agents panel: the conversation's own agent,
/// one of its child conversations, or a run nested beneath them (a lane's own
/// subagent run, a working checker).
///
/// Line one carries the status dot, the name, an unread mark, the cost and
/// the row's actions (stop for a child, pause/resume for the conversation's
/// own run); line two the model and effort; line three the task a child was
/// given.
class AgentRosterRow extends StatelessWidget {
  /// Creates an [AgentRosterRow].
  const AgentRosterRow({
    super.key,
    required this.visual,
    required this.title,
    required this.depth,
    this.model,
    this.task,
    this.unread = false,
    this.cost,
    this.action,
    this.onTap,
    this.onMenu,
    this.emphasized = false,
  });

  /// The resolved status (dot colour and the label a screen reader hears).
  final AgentStatusVisual visual;

  /// The conversation's title, or a nested run's summary.
  final String title;

  /// Nesting depth: 0 for the conversation, 1 for its children and runs.
  final int depth;

  /// `model · effort`, when the row has settings.
  final String? model;

  /// The task a child conversation was given.
  final String? task;

  /// Whether the row's conversation has a message the person has not read.
  final bool unread;

  /// What the row's runs cost so far, formatted.
  final String? cost;

  /// The trailing action button, when the row has one.
  final Widget? action;

  /// Opens what the row stands for; null leaves it inert.
  final VoidCallback? onTap;

  /// Opens the row's context menu at a global position.
  final ValueChanged<Offset>? onMenu;

  /// Whether the title is set in the heading weight (the conversation's own
  /// row).
  final bool emphasized;

  static const double _indent = 12;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final caption = CcTypography.caption.copyWith(color: t.textSecondary);
    final semantics = [
      title,
      visual.label,
      ?model,
      ?task,
      if (unread) l10n.filterUnread,
      ?cost,
    ].join(', ');
    final menu = onMenu;
    return Actions(
      actions: {
        _OpenMenuIntent: CallbackAction<_OpenMenuIntent>(
          onInvoke: (_) => menu?.call(_center(context)),
        ),
      },
      child: GestureDetector(
        onSecondaryTapDown: menu == null
            ? null
            : (details) => menu(details.globalPosition),
        child: CcTappable(
          onPressed: onTap,
          onLongPress: menu == null ? null : () => menu(_center(context)),
          shortcuts: menu == null ? null : _menuShortcuts,
          semanticLabel: semantics,
          focusableWhenDisabled: true,
          borderRadius: AppRadii.brSm,
          builder: (context, states) => ColoredBox(
            color: states.contains(WidgetState.hovered) && onTap != null
                ? t.bgSecondaryHover
                : const Color(0x00000000),
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: AppSpacing.md + depth * _indent,
                end: AppSpacing.sm,
                top: 5,
                bottom: 5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      AgentStatusDot(visual: visual),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CcTypography.bodySm.copyWith(
                            color: t.textPrimary,
                            fontWeight: emphasized
                                ? CcTypography.semiboldWeight
                                : CcTypography.regularWeight,
                          ),
                        ),
                      ),
                      if (unread) ...[
                        const SizedBox(width: AppSpacing.xs),
                        const _UnreadDot(),
                      ],
                      if (cost case final text?) ...[
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          text,
                          style: CcTypography.numeric.copyWith(
                            fontSize: 12,
                            color: t.textSecondary,
                          ),
                        ),
                      ],
                      if (action case final button?) ...[
                        const SizedBox(width: AppSpacing.xs),
                        button,
                      ],
                    ],
                  ),
                  for (final line in [?model, ?task])
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 8 + AppSpacing.sm,
                      ),
                      child: Text(
                        line,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: caption,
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

  static Offset _center(BuildContext context) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      return Offset.zero;
    }
    return box.localToGlobal(box.size.center(Offset.zero));
  }
}

/// A square icon action at the end of an Agents panel row (stop, pause,
/// resume, view logs).
class AgentRosterRowAction extends StatelessWidget {
  /// Creates an [AgentRosterRowAction].
  const AgentRosterRowAction({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  /// The glyph.
  final IconData icon;

  /// What the action does, for the tooltip and screen readers.
  final String semanticLabel;

  /// Runs the action.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return CcTooltip(
      message: semanticLabel,
      child: CcTappable(
        onPressed: onPressed,
        borderRadius: AppRadii.brSm,
        semanticLabel: semanticLabel,
        builder: (context, states) => Padding(
          padding: const EdgeInsets.all(2),
          child: Icon(
            icon,
            size: 14,
            color: states.contains(WidgetState.hovered)
                ? t.textPrimary
                : t.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// The unread mark: a small accent dot, the one the sidebar rows use. The
/// row's semantics say "Unread", so the colour is never the only signal.
class _UnreadDot extends StatelessWidget {
  const _UnreadDot();

  @override
  Widget build(BuildContext context) => Container(
    width: 6,
    height: 6,
    decoration: BoxDecoration(
      color: context.ds.fgBrandPrimary,
      shape: BoxShape.circle,
    ),
  );
}

class _OpenMenuIntent extends Intent {
  const _OpenMenuIntent();
}

const Map<ShortcutActivator, Intent> _menuShortcuts = {
  SingleActivator(LogicalKeyboardKey.f10, shift: true): _OpenMenuIntent(),
  SingleActivator(LogicalKeyboardKey.contextMenu): _OpenMenuIntent(),
};

/// The status a stopped child conversation shows: a hollow neutral dot and
/// "Stopped".
AgentStatusVisual stoppedAgentVisual(
  DesignSystemTokens t,
  AppLocalizations l10n,
) => AgentStatusVisual(
  label: l10n.stopped,
  dotColor: t.fgQuaternary,
  textColor: t.textSecondary,
  fillColor: t.bgSecondary,
  isLive: false,
  icon: AppIcons.circleStop,
  filled: false,
);

/// A child conversation's status visual: its state, with "Stopped" drawn
/// hollow.
AgentStatusVisual childStateVisual(
  SubAgentState state,
  DesignSystemTokens t,
  AppLocalizations l10n,
) => switch (state) {
  SubAgentState.stopped => stoppedAgentVisual(t, l10n),
  SubAgentState.running => AgentStatusVisual.resolve(
    AgentLiveState.running,
    t,
    l10n,
  ),
  SubAgentState.queued => AgentStatusVisual.resolve(
    AgentLiveState.queued,
    t,
    l10n,
  ),
  SubAgentState.idle => AgentStatusVisual.resolve(AgentLiveState.idle, t, l10n),
};
