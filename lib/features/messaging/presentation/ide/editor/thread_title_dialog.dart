import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Asks for a new thread's title. Null is a cancel; an empty title is a real
/// choice (the thread starts untitled and is named after its first message).
Future<String?> showThreadTitleDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  final controller = TextEditingController();
  return showCcDialog<String>(
    context: context,
    builder: (ctx) => CcDialog(
      title: l10n.startThread,
      content: CcTextField(
        controller: controller,
        autofocus: true,
        hintText: l10n.conversationTitleOptionalHint,
        onSubmitted: (v) => Navigator.pop(ctx, v.trim()),
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.secondary,
          onPressed: () => Navigator.pop(ctx, null),
          child: Text(l10n.cancel),
        ),
        CcButton(
          onPressed: () => Navigator.pop(ctx, controller.text.trim()),
          child: Text(l10n.create),
        ),
      ],
    ),
  ).whenComplete(controller.dispose);
}
