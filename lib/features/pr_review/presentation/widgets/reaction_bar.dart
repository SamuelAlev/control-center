import 'package:cc_domain/features/pr_review/domain/entities/reaction_group.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/reaction_label.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The add-reaction pill sits beside [CcChip] reaction chips and must render
/// at exactly their height, so it carries the chip's padding and an empty
/// line of the chip's label style: the font decides the height for both.
const EdgeInsets _kChipPadding = EdgeInsets.symmetric(
  horizontal: AppSpacing.sm,
  vertical: AppSpacing.xs,
);
const TextStyle _kChipLabelStrut = TextStyle(fontSize: 12, height: 1.4);

/// A bar of reaction chips with an add-reaction button.
class ReactionBar extends StatefulWidget {
  /// Creates a [ReactionBar].
  const ReactionBar({
    super.key,
    required this.reactions,
    required this.onToggle,
    this.showAdder = true,
  });

  /// Current reaction groups.
  final List<ReactionGroup> reactions;

  /// Called to toggle a reaction on or off. Returns a future that completes when the server round-trip finishes.
  final Future<void> Function(String content, {required bool add}) onToggle;

  /// Whether the add-reaction control is drawn.
  ///
  /// Comment surfaces put React on the hover toolbar and pass false here, so
  /// a comment with no reactions does not grow a second control under the body.
  final bool showAdder;

  @override
  State<ReactionBar> createState() => _ReactionBarState();
}

class _ReactionBarState extends State<ReactionBar> {
  List<ReactionGroup>? _optimistic;
  bool _pending = false;

  List<ReactionGroup> get _current => _optimistic ?? widget.reactions;

  @override
  void didUpdateWidget(covariant ReactionBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_pending) {
      _optimistic = null;
    }
  }

  Future<void> _handleToggle(String content, bool add) async {
    final prev = _current;
    setState(() {
      _pending = true;
      _optimistic = _applyOptimistic(prev, content, add);
    });
    try {
      await widget.onToggle(content, add: add);
    } on Exception {
      if (mounted) {
        setState(() {
          _optimistic = prev;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _pending = false;
        });
      }
    }
  }

  static List<ReactionGroup> _applyOptimistic(
    List<ReactionGroup> reactions,
    String content,
    bool add,
  ) {
    final idx = reactions.indexWhere((g) => g.content == content);
    if (add) {
      if (idx >= 0) {
        final g = reactions[idx];
        return List.from(reactions)
          ..[idx] = g.copyWith(count: g.count + 1, userReacted: true);
      }
      final emoji = ReactionGroup.emojiForContent(content);
      return [
        ...reactions,
        ReactionGroup(
          content: content,
          emoji: emoji,
          count: 1,
          userReacted: true,
        ),
      ];
    } else {
      if (idx < 0) {
        return reactions;
      }
      final g = reactions[idx];
      if (g.count <= 1) {
        return [...reactions]..removeAt(idx);
      }
      return List.from(reactions)
        ..[idx] = g.copyWith(count: g.count - 1, userReacted: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final reactions = _current;
    if (reactions.isEmpty && !widget.showAdder) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final group in reactions)
          _ReactionChip(
            group: group,
            onTap: () => _handleToggle(group.content, !group.userReacted),
          ),
        if (widget.showAdder)
          _ReactionPopoverChip(
            onSelected: (content) => _handleToggle(content, true),
          ),
      ],
    );
  }
}

class _ReactionPopoverChip extends StatefulWidget {
  const _ReactionPopoverChip({required this.onSelected});

  final void Function(String content) onSelected;

  @override
  State<_ReactionPopoverChip> createState() => _ReactionPopoverChipState();
}

class _ReactionPopoverChipState extends State<_ReactionPopoverChip> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CcPopover(
      controller: _controller,
      // We own the trigger tap (toggleOnTargetTap: false) because CcPopover's
      // built-in trigger swallows the interaction states; our own CcTappable
      // hands them to the pill so it can paint its hover/pressed treatment.
      toggleOnTargetTap: false,
      overlayBuilder: (context, _) => Padding(
        padding: const EdgeInsets.all(6),
        child: GitHubReactionPalette(
          onSelected: (content) {
            widget.onSelected(content);
            _controller.hide();
          },
        ),
      ),
      target: CcTooltip(
        message: AppLocalizations.of(context).reactionAddTooltip,
        child: CcTappable(
          onPressed: _controller.toggle,
          borderRadius: AppRadii.brSm,
          semanticLabel: AppLocalizations.of(context).reactionAddTooltip,
          builder: (context, states) => ListenableBuilder(
            listenable: _controller,
            builder: (context, _) =>
                _AddReactionChipBody(states: states, open: _controller.isOpen),
          ),
        ),
      ),
    );
  }
}

/// The GitHub reaction set, in one row. Comment reactions are stored on the
/// forge, so an emoji GitHub does not accept cannot be offered.
class GitHubReactionPalette extends StatelessWidget {
  /// Creates a [GitHubReactionPalette].
  const GitHubReactionPalette({super.key, required this.onSelected});

  /// Called with the GitHub content key (`+1`, `heart`, …).
  final void Function(String content) onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    const reactions = ReactionGroup.supportedReactions;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final r in reactions)
          CcTappable(
            onPressed: () => onSelected(r.content),
            semanticLabel: prReactionLabel(l10n, r.content),
            builder: (context, states) {
              final hovered = states.contains(WidgetState.hovered);
              return CcTooltip(
                message: prReactionLabel(l10n, r.content),
                child: AnimatedContainer(
                  duration: CcMotion.resolve(context, CcMotion.fast),
                  curve: CcMotion.standard,
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    // Alpha-0 (not transparent-black) so the wash lerps in.
                    color: hovered ? tokens.hover : const Color(0x00000000),
                  ),
                  child: Center(
                    child: Text(r.emoji, style: const TextStyle(fontSize: 20)),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

class _ReactionChip extends StatelessWidget {
  const _ReactionChip({required this.group, required this.onTap});

  final ReactionGroup group;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tooltip = prReactionChipTooltip(
      AppLocalizations.of(context),
      group.content,
      group.usernames,
    );

    // A toggle chip: selected is the viewer's own reaction, and pressing
    // flips it. The label names the reaction, who reacted and how many.
    return CcTooltip(
      message: tooltip,
      child: CcChip(
        label: '${group.emoji} ${group.count}',
        selected: group.userReacted,
        onPressed: onTap,
        semanticLabel: '$tooltip, ${group.count}',
      ),
    );
  }
}

class _AddReactionChipBody extends StatelessWidget {
  const _AddReactionChipBody({required this.states, required this.open});

  /// Live interaction states from the trigger's [CcTappable].
  final Set<WidgetState> states;

  /// Whether the reaction popover is open; keeps the pill lit while it is.
  final bool open;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final hovered = states.contains(WidgetState.hovered);
    final pressed = states.contains(WidgetState.pressed);
    final active = hovered || open;

    // State-Token Rule: hover is an ink wash, pressed the stronger wash and
    // the border strengthens to line-strong, like a secondary button.
    final Color bg = pressed
        ? tokens.hoverStrong
        : active
        ? tokens.hover
        // Alpha-0 (not transparent-black) so the AnimatedContainer lerps.
        : const Color(0x00000000);
    final Color border = active ? tokens.lineStrong : tokens.borderSecondary;
    final Color fg = active ? tokens.fg : tokens.muted;

    Widget child = AnimatedContainer(
      duration: CcMotion.resolve(context, CcMotion.fast),
      curve: CcMotion.standard,
      padding: _kChipPadding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadii.brSm,
        border: Border.all(color: border),
      ),
      // Shrink-wrapped: this pill sits in a stretched column, and anything
      // that expands would span the whole row.
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppIcons.smile, size: 14, color: fg),
          const Text('', style: _kChipLabelStrut),
        ],
      ),
    );

    // Flat 1px press nudge, same vocabulary as CcButton.
    if (pressed) {
      child = Transform.translate(offset: const Offset(0, 1), child: child);
    }

    return child;
  }
}
