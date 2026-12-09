import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The one line that says why a control cannot be used here, and what would
/// change that.
///
/// It keeps full secondary contrast beside dimmed controls: the controls are
/// inert, the sentence is the part the reader acts on.
class SettingsReason extends StatelessWidget {
  /// Creates a [SettingsReason].
  const SettingsReason(this.text, {super.key});

  /// The reason. One sentence; name the way out when there is one.
  final String text;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(AppIcons.info, size: 13, color: tokens.fgTertiary),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            text,
            style: CcTypography.caption.copyWith(
              color: tokens.textSecondary,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}

/// Where a [SettingsUnavailable] puts its reason.
enum SettingsReasonPlacement {
  /// Before the content: for a card body or a group of rows, where the
  /// reason is what to read first.
  above,

  /// After the content: for one control, where the reason reads as its note.
  below,
}

/// Shows settings that cannot be used right now, dimmed and inert, with the
/// reason spelled out.
///
/// Hiding them instead leaves the reader guessing whether the setting exists.
/// Showing it tells them it does and what it needs: another setting turned
/// on, the desktop app, an administrator.
///
/// A null [reason] passes [child] through untouched, so a caller wraps once
/// and lets the condition decide.
class SettingsUnavailable extends StatelessWidget {
  /// Creates a [SettingsUnavailable].
  const SettingsUnavailable({
    super.key,
    required this.reason,
    required this.child,
    this.placement = SettingsReasonPlacement.above,
  });

  /// Why [child] cannot be used; null when it can.
  final String? reason;

  /// The settings, built as usual.
  final Widget child;

  /// Where the reason goes.
  final SettingsReasonPlacement placement;

  @override
  Widget build(BuildContext context) {
    final reason = this.reason;
    if (reason == null) {
      return child;
    }
    // Inert for every way in: no pointer and no focus. The labels stay
    // readable to a screen reader, which hears the reason beside them.
    final inert = ExcludeFocus(
      child: IgnorePointer(child: Opacity(opacity: 0.5, child: child)),
    );
    final line = SettingsReason(reason);
    const gap = SizedBox(height: AppSpacing.sm);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: placement == SettingsReasonPlacement.above
          ? [line, gap, inert]
          : [inert, gap, line],
    );
  }
}
