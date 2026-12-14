import 'package:cc_ui/src/components/cc_truncated_text.dart';
import 'package:cc_ui/src/foundation/cc_typography.dart';
import 'package:cc_ui/src/theme/cc_theme.dart';
import 'package:cc_ui/src/tokens/app_radii.dart';
import 'package:cc_ui/src/tokens/app_spacing.dart';
import 'package:cc_ui/src/tokens/design_system_tokens.dart';
import 'package:flutter/widgets.dart';

/// The semantic intent of a [CcBadge].
enum CcBadgeVariant {
  /// Quiet, default state — secondary fill, tertiary text.
  neutral,

  /// Brand-tinted.
  brand,

  /// Positive / completed.
  success,

  /// Caution.
  warning,

  /// Error / blocking.
  danger,

  /// Informational — uses the brand tint with a distinct shape cue.
  info,

  /// Merged PR status — purple tint matching [DesignSystemTokens.fgMergedPrimary].
  merged,
}

/// A small status badge — a square, hairline-bordered tag carrying a short label
/// and an optional leading [icon]. The read-only tag of the design system:
/// purely informative, never interactive.
///
/// Status is conveyed by tint *and* the label text (and shape cue), never color
/// alone, per the accessibility bar in DESIGN.md.
///
/// Content guidance: keep [label] to a few words (under ~20 characters when
/// possible). A long label never wraps — it truncates with an ellipsis and
/// discloses the full text in a tooltip. When badges act as category labels
/// side by side, vary the [variant] per category so groups scan by color
/// *and* text; don't give every category the same tint. Never use a badge as
/// a link or button — reach for [CcChip] (tap/dismiss/select) when the tag
/// must respond to interaction.
class CcBadge extends StatelessWidget {
  /// Creates a [CcBadge] from a text [label].
  const CcBadge({
    super.key,
    required this.label,
    this.variant = CcBadgeVariant.neutral,
    this.icon,
    this.compact = false,
  });

  /// The badge's text.
  final String label;

  /// The semantic variant driving the tint.
  final CcBadgeVariant variant;

  /// Optional leading icon.
  final IconData? icon;

  /// Tighter padding and 11px type: a 14px-tall tag that sits inside a 16px
  /// caption line (inline names, dense rows) without growing it.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final colors = _resolve(t);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.bg,
        borderRadius: AppRadii.brSm,
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: compact
            ? const EdgeInsets.symmetric(horizontal: AppSpacing.xs)
            : const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xxs,
              ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: compact ? 10 : 12, color: colors.fg),
              const SizedBox(width: AppSpacing.xs),
            ],
            // Never wrap a tag label to a second line: truncate and let the
            // tooltip disclose the full text, so the badge shape and group
            // alignment hold.
            Flexible(
              child: CcTruncatedText(
                label,
                style: compact
                    ? CcTypography.label.copyWith(
                        fontSize: 11,
                        height: 14 / 11,
                        color: colors.fg,
                      )
                    : CcTypography.label.copyWith(color: colors.fg),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _BadgeColors _resolve(DesignSystemTokens t) {
    switch (variant) {
      case CcBadgeVariant.neutral:
        return _BadgeColors(
          bg: t.surface,
          fg: t.textSecondary,
          border: t.borderSecondary,
        );
      case CcBadgeVariant.brand:
        return _BadgeColors(
          bg: t.bgBrandPrimary,
          fg: t.textBrandPrimary,
          border: t.borderBrand.withValues(alpha: 0.30),
        );
      case CcBadgeVariant.success:
        return _BadgeColors(
          bg: t.successSoft,
          fg: t.textSuccessPrimary,
          border: t.success.withValues(alpha: 0.28),
        );
      case CcBadgeVariant.warning:
        return _BadgeColors(
          bg: t.warnSoft,
          fg: t.textWarningPrimary,
          border: t.warn.withValues(alpha: 0.32),
        );
      case CcBadgeVariant.danger:
        return _BadgeColors(
          bg: t.dangerSoft,
          fg: t.textErrorPrimary,
          border: t.danger.withValues(alpha: 0.28),
        );
      case CcBadgeVariant.info:
        return _BadgeColors(
          bg: t.accentSoft,
          fg: t.accentText,
          border: t.accent.withValues(alpha: 0.28),
        );
      case CcBadgeVariant.merged:
        return _BadgeColors(
          bg: t.mergedSoft,
          fg: t.textMergedPrimary,
          border: t.fgMergedPrimary.withValues(alpha: 0.28),
        );
    }
  }
}

/// One line of [text] followed by a compact [CcBadge] that qualifies it — a
/// name and its kind ("review-helper  [Bot]"). The text ellipsizes first, so
/// the badge always stays visible; with no [badge] it is a plain one-line
/// [Text].
///
/// Screen readers hear one node, "text, badge" ([semanticsLabel]), instead of
/// the two runs; a caller that composes its own label wraps this in
/// [ExcludeSemantics]. Sizes to its content (it never stretches), so it can
/// sit in an unbounded row; in a bounded one, wrap it in [Flexible].
class CcBadgedText extends StatelessWidget {
  /// Creates a [CcBadgedText].
  const CcBadgedText(
    this.text, {
    super.key,
    required this.badge,
    this.style,
    this.variant = CcBadgeVariant.neutral,
  });

  /// The text, ellipsized when space runs out.
  final String text;

  /// The badge label after [text], or null for none.
  final String? badge;

  /// The text style; the ambient [DefaultTextStyle] when null.
  final TextStyle? style;

  /// The badge tint.
  final CcBadgeVariant variant;

  /// What a screen reader hears for [text] and [badge].
  static String semanticsLabel(String text, String? badge) =>
      badge == null || badge.isEmpty ? text : '$text, $badge';

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
    final badge = this.badge;
    if (badge == null || badge.isEmpty) {
      return label;
    }
    return Semantics(
      container: true,
      label: semanticsLabel(text, badge),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Loose, so the row sizes to its content and the badge is laid
            // out first: only the text gives up width.
            Flexible(child: label),
            const SizedBox(width: AppSpacing.xs),
            CcBadge(label: badge, variant: variant, compact: true),
          ],
        ),
      ),
    );
  }
}

class _BadgeColors {
  const _BadgeColors({
    required this.bg,
    required this.fg,
    required this.border,
  });

  final Color bg;
  final Color fg;
  final Color border;
}
