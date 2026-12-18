import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
part 'settings_field_label.dart';

/// How a [SettingsField] arranges its label against its control.
enum SettingsFieldLayout {
  /// Pick per available width: side-by-side when there is room, stacked when
  /// there is not. The default, and what makes the same field work on the
  /// desktop deck and the phone remote without a second widget.
  auto,

  /// Label and description in a fixed left column, control on the right. The
  /// column is what turns a form into something scannable: every control lands
  /// on the same vertical line, so the eye reads a list of values rather than a
  /// stack of unrelated boxes.
  inline,

  /// Label above, control below at full width. For values that need the room —
  /// pasted XML, a URL, a JSON blob — where an inline control would be a
  /// letterbox.
  stacked,
}

/// The shared label column width for [SettingsFieldLayout.inline].
///
/// One exported constant, because the alignment only works if every field on
/// the page agrees on it — including the ones a feature renders itself.
const double kSettingsFieldLabelWidth = 232;

/// Below this width an [SettingsFieldLayout.auto] field stacks. Chosen so the
/// control still has ~300px after the label column, which is the point at which
/// a text field stops being able to show a URL.
const double kSettingsFieldInlineBreakpoint = 560;

/// One labelled control: label, optional description, the control itself and an optional
/// hint or error beneath it.
/// Control: whatever the caller passes; the field never wraps it in
/// Never both.
class SettingsField extends StatelessWidget {
  /// Creates a [SettingsField].
  const SettingsField({
    super.key,
    required this.label,
    required this.child,
    this.description,
    this.hint,
    this.error,
    this.optional = false,
    this.badge,
    this.layout = SettingsFieldLayout.auto,
    this.controlWidth,
    this.labelWidth = kSettingsFieldLabelWidth,
    this.centerControl = false,
    this.trailingControl = false,
  }) : assert(
         !trailingControl || controlWidth != null,
         'A trailing control needs a controlWidth to cap it.',
       );

  /// The field label. Sentence case, and it names the value, not the action.
  final String label;

  /// The control.
  final Widget child;

  /// One sentence on what this value does or where it comes from.
  final String? description;

  /// A format example or follow-up note, rendered under the control.
  final String? hint;

  /// Validation message. Takes precedence over [hint] and colours the note.
  final String? error;

  /// Marks the field as not required. Rendered as a quiet caption beside the
  /// label — the honest half of a required/optional pair, since marking every
  /// required field is noise when most of them are.
  final bool optional;

  /// Optional badge beside the label (e.g. a scope or provenance tag).
  final Widget? badge;

  /// How to arrange label against control.
  final SettingsFieldLayout layout;

  /// Caps the control's width in [SettingsFieldLayout.inline]. A select or a
  /// number input that stretches to 600px reads as a mistake; a URL field
  /// should take everything it can get, so leave this null there.
  final double? controlWidth;

  /// Width of the label column in [SettingsFieldLayout.inline].
  final double labelWidth;

  /// Centres the control against the label block instead of aligning their
  /// tops, in [SettingsFieldLayout.inline].
  ///
  /// The default top alignment is right for a control that is TALLER than its
  /// label — a text field, a select, a stack of radios — where the label reads
  /// as the heading of the thing beside it. It is wrong for a short control
  /// beside a described label: a 32px button next to a label-plus-description
  /// block ends up floating at the top of a taller row, which reads as a
  /// misalignment rather than a hierarchy. Opt in there.
  final bool centerControl;

  /// Pins the control to the row's end, centred against the label, in
  /// [SettingsFieldLayout.inline], the way `SettingsToggle` places its switch.
  ///
  /// For a short control on a row of its own: a button, a select. The label
  /// takes the remaining width and [labelWidth] is ignored, and [controlWidth]
  /// becomes a ceiling, so a button hugs its label against the edge rather than
  /// sitting at the start of a wider box. Leave it off inside a form, where a
  /// capped field should keep the left edge of the full-width fields around it.
  ///
  /// With a [hint] or [error] it is a field rather than a button: the control
  /// top-aligns in a [controlWidth] column at the row's end and the note sits
  /// straight under it.
  final bool trailingControl;

  @override
  Widget build(BuildContext context) {
    switch (layout) {
      case SettingsFieldLayout.inline:
        return _inline(context);
      case SettingsFieldLayout.stacked:
        return _stacked(context);
      case SettingsFieldLayout.auto:
        return LayoutBuilder(
          builder: (context, constraints) =>
              constraints.maxWidth >= kSettingsFieldInlineBreakpoint
              ? _inline(context)
              : _stacked(context),
        );
    }
  }

  Widget _stacked(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _LabelBlock(
          label: label,
          description: description,
          optional: optional,
          badge: badge,
        ),
        const SizedBox(height: AppSpacing.sm),
        child,
        ..._note(context),
      ],
    );
  }

  Widget _inline(BuildContext context) {
    final note = _note(context);
    // An end-pinned control that carries a note is a field (a number, a
    // zone), taller than a button: it top-aligns like any other field and
    // keeps the note straight under it, instead of centring against a
    // description that would push the note a line or two below the control.
    final trailingNote = trailingControl && note.isNotEmpty;
    final centered = (centerControl || trailingControl) && !trailingNote;
    final labelBlock = Padding(
      // Nudges the label onto the optical centre line of a 40px control
      // sitting beside it. Centring already puts it there, so the nudge
      // would push it back off by the same amount it corrects for.
      padding: EdgeInsets.only(top: centered ? 0 : AppSpacing.sm),
      child: _LabelBlock(
        label: label,
        description: description,
        optional: optional,
        badge: badge,
      ),
    );
    // A top-aligned control carries its note in its own column, straight
    // under it. Below the row it would sit under the label block instead,
    // which a description makes taller than the control, and the gap made it
    // read as the next field's label. A centred control keeps the note below
    // the row, where it cannot pull the control off the label's centre line.
    final noteInColumn = !centered && !trailingControl && note.isNotEmpty;
    final row = Row(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (trailingControl)
          Expanded(child: labelBlock)
        else
          SizedBox(width: labelWidth, child: labelBlock),
        const SizedBox(width: AppSpacing.lg),
        if (trailingNote)
          SizedBox(
            width: controlWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(alignment: AlignmentDirectional.centerEnd, child: child),
                ...note,
              ],
            ),
          )
        else if (trailingControl)
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: controlWidth!),
            child: child,
          )
        else if (noteInColumn)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controlWidth == null)
                  child
                else
                  // The note may run past a capped control; only the
                  // control keeps the cap.
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SizedBox(width: controlWidth, child: child),
                  ),
                ...note,
              ],
            ),
          )
        else if (controlWidth == null)
          Expanded(child: child)
        else ...[
          SizedBox(width: controlWidth, child: child),
          const Spacer(),
        ],
      ],
    );

    if (note.isEmpty || noteInColumn || trailingNote) {
      return row;
    }
    final noteBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: note,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        row,
        // Lined up with the control: the note belongs to the control, not to
        // the label.
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: labelWidth + AppSpacing.lg,
          ),
          child: noteBlock,
        ),
      ],
    );
  }

  List<Widget> _note(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    if (error != null) {
      return [
        const SizedBox(height: AppSpacing.xs),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              AppIcons.circleAlert,
              size: 13,
              color: tokens.textErrorPrimary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                error!,
                style: CcTypography.caption.copyWith(
                  color: tokens.textErrorPrimary,
                ),
              ),
            ),
          ],
        ),
      ];
    }
    if (hint != null) {
      return [
        const SizedBox(height: AppSpacing.xs),
        Text(
          hint!,
          style: CcTypography.caption.copyWith(
            color: tokens.textTertiary,
            height: 1.45,
          ),
        ),
      ];
    }
    return const [];
  }
}
