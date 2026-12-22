import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/context_usage_flyout.dart';
import 'package:control_center/features/messaging/providers/context_inspection_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A compact live context-window gauge — "145k / 200k" with a thin fill bar
/// that warms from neutral → amber (≥75%) → red (≥90%) as the conversation
/// approaches the model's window. Mirrors the estimate that drives
/// auto-compaction, so a full bar means a compaction pass is imminent.
///
/// The window is the conversation's own agent's; a child conversation's tab
/// meters the child's.
///
/// Tapping it opens a [ContextUsageFlyout] with the per-category breakdown.
class ContextMeterChip extends ConsumerStatefulWidget {
  /// Creates a [ContextMeterChip] for the conversation.
  const ContextMeterChip({
    super.key,
    required this.spaceId,
    required this.conversationId,
  });

  /// The space whose usage to show.
  final String spaceId;

  /// The selected conversation whose usage to show.
  final String conversationId;

  @override
  ConsumerState<ContextMeterChip> createState() => _ContextMeterChipState();
}

class _ContextMeterChipState extends ConsumerState<ContextMeterChip> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void initState() {
    super.initState();
    // Keep the hover wash and text colour while the flyout is open — the
    // pointer usually rests over the popover, not the chip, so hover
    // alone would drop it.
    _controller.addListener(_onOverlayToggled);
  }

  void _onOverlayToggled() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_onOverlayToggled);
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    // Opening the flyout is an explicit "show me now" — refresh the summary in
    // the background so the breakdown is fresh without blocking the open.
    if (!_controller.isOpen) {
      ref.invalidate(
        contextInspectionProvider((
          spaceId: widget.spaceId,
          conversationId: widget.conversationId,
          includeContent: false,
        )),
      );
    }
    _controller.toggle();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    // The SAME merged breakdown the flyout renders (server-measured persistent
    // segments + client conversation) — a conversation-only estimate here
    // would undercut the flyout's total by the whole persistent surface.
    final breakdown = ref.watch(
      contextBreakdownProvider((
        spaceId: widget.spaceId,
        conversationId: widget.conversationId,
      )),
    );
    if (breakdown.windowTokens <= 0 || breakdown.totalTokens <= 0) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final label = l10n.contextUsage;

    // The compaction trigger's thresholds (ContextWindowUsage.isWarning /
    // isCritical), applied to the merged fraction.
    final isWarning = breakdown.fraction >= 0.75;
    final isCritical = breakdown.fraction >= 0.90;
    final fillColor = isCritical
        ? tokens.bgErrorSolid
        : isWarning
        ? tokens.bgWarningSolid
        : tokens.bgSuccessSolid;

    return CcPopover(
      controller: _controller,
      toggleOnTargetTap: false,
      followerAnchor: AlignmentDirectional.topEnd,
      targetAnchor: AlignmentDirectional.bottomEnd,
      offset: const Offset(0, 6),
      semanticLabel: label,
      overlayBuilder: (context, _) => ContextUsageFlyout(
        spaceId: widget.spaceId,
        conversationId: widget.conversationId,
        controller: _controller,
      ),
      target: CcTappable(
        onPressed: _toggle,
        semanticLabel: label,
        semanticExpanded: _controller.isOpen,
        builder: (context, states) {
          final lit =
              states.contains(WidgetState.hovered) || _controller.isOpen;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            // The header row STRETCHES its children vertically; Center
            // hands the wash loose constraints so it hugs the meter
            // instead of filling the header's full height. The tap
            // target keeps the full height — only the decoration shrinks.
            child: Center(
              child: AnimatedContainer(
                duration: CcMotion.resolve(context, CcMotion.fast),
                curve: CcMotion.standard,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  // Idle is the SAME color at alpha 0, never transparent
                  // black: lerping to 0x00000000 sweeps through dark
                  // translucent shades — a visible flash on unhover.
                  // No radius: a rounded wash read as a bordered chip
                  // around the numbers.
                  color: lit
                      ? tokens.bgSecondaryHover
                      : tokens.bgSecondaryHover.withValues(alpha: 0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${_fmt(breakdown.totalTokens)} / '
                          '${_fmt(breakdown.windowTokens)}',
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.1,
                            color: isWarning
                                ? fillColor
                                : lit
                                ? tokens.textSecondary
                                : tokens.textTertiary,
                            decoration: TextDecoration.none,
                            fontFeatures: CcTypography.numeralFeatures,
                          ),
                        ),
                        const SizedBox(height: 3),
                        SizedBox(
                          width: 64,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: Stack(
                              children: [
                                // A fill-TINTED track: bgTertiary
                                // disappears into the hover wash
                                // (bgSecondaryHover).
                                Container(
                                  height: 3,
                                  color: fillColor.withValues(alpha: 0.18),
                                ),
                                FractionallySizedBox(
                                  widthFactor: breakdown.fraction.clamp(
                                    0.02,
                                    1.0,
                                  ),
                                  child: Container(height: 3, color: fillColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Formats a token count compactly: 145000 → "145k", 1000000 → "1M",
  /// 1500000 → "1.5M", 900 → "900".
  String _fmt(int tokens) {
    if (tokens >= 1000000) {
      final millions = (tokens / 1000000).toStringAsFixed(1);
      return '${millions.endsWith('.0') ? millions.substring(0, millions.length - 2) : millions}M';
    }
    if (tokens >= 1000) {
      return '${(tokens / 1000).round()}k';
    }
    return '$tokens';
  }
}
