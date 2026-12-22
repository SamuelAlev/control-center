import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Asks for the words that go with a decision on a plan: what to change
/// (refine, [required] text) or why it was turned down (reject, optional).
///
/// Returns the trimmed text, an empty string for an optional field left
/// blank, or null when cancelled.
Future<String?> showPlanFeedbackDialog(
  BuildContext context, {
  required String title,
  required String hint,
  required String confirmLabel,
  required bool required,
  bool destructive = false,
}) => showCcDialog<String>(
  context: context,
  builder: (_) => PlanFeedbackDialog(
    title: title,
    hint: hint,
    confirmLabel: confirmLabel,
    required: required,
    destructive: destructive,
  ),
);

/// One multi-line field and a confirm action ([showPlanFeedbackDialog]).
class PlanFeedbackDialog extends StatefulWidget {
  /// Creates a [PlanFeedbackDialog].
  const PlanFeedbackDialog({
    required this.title,
    required this.hint,
    required this.confirmLabel,
    required this.required,
    this.destructive = false,
    super.key,
  });

  /// The dialog's title.
  final String title;

  /// The field's placeholder.
  final String hint;

  /// The confirm action's label.
  final String confirmLabel;

  /// Whether confirming needs text.
  final bool required;

  /// Whether the confirm action turns something down.
  final bool destructive;

  @override
  State<PlanFeedbackDialog> createState() => _PlanFeedbackDialogState();
}

class _PlanFeedbackDialogState extends State<PlanFeedbackDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _canConfirm =>
      !widget.required || _controller.text.trim().isNotEmpty;

  void _confirm() {
    if (_canConfirm) {
      Navigator.pop(context, _controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CcDialog(
      title: widget.title,
      content: SizedBox(
        width: 440,
        child: CcTextField(
          key: const ValueKey('plan-feedback-field'),
          controller: _controller,
          hintText: widget.hint,
          autofocus: true,
          minLines: 3,
          maxLines: 8,
          onChanged: (_) => setState(() {}),
        ),
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.ghost,
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        CcButton(
          variant: widget.destructive
              ? CcButtonVariant.destructive
              : CcButtonVariant.primary,
          onPressed: _canConfirm ? _confirm : null,
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
