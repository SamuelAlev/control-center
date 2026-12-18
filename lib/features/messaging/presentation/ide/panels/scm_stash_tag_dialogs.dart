import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/worktree_git_ops_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';

/// Picks one of [stashes] from a list titled [title]. Null when dismissed.
Future<WorktreeStashEntry?> pickScmStash(
  BuildContext context,
  String title,
  List<WorktreeStashEntry> stashes,
) {
  return showCcDialog<WorktreeStashEntry>(
    context: context,
    presentation: CcDialogPresentation.immediate,
    builder: (context) => _StashPickDialog(title: title, stashes: stashes),
  );
}

/// Asks for a tag name and an optional message (an annotated tag when
/// given). Null when dismissed.
Future<({String name, String message})?> askScmTag(BuildContext context) {
  return showCcDialog<({String name, String message})>(
    context: context,
    presentation: CcDialogPresentation.immediate,
    builder: (context) => const _TagDialog(),
  );
}

/// Confirms a destructive git action: [title], what is lost ([body]) and the
/// red button's [action]. True only when confirmed.
Future<bool> confirmScmDestructive(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
}) async {
  final confirmed = await showCcDialog<bool>(
    context: context,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      final t = context.designSystem ?? DesignSystemTokens.light();
      return CcDialog(
        title: title,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(body, style: TextStyle(fontSize: 13, color: t.textPrimary)),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CcButton(
                  variant: CcButtonVariant.line,
                  size: CcButtonSize.sm,
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: AppSpacing.sm),
                CcButton(
                  variant: CcButtonVariant.destructive,
                  size: CcButtonSize.sm,
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(action),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
  return confirmed == true;
}

class _StashPickDialog extends StatelessWidget {
  const _StashPickDialog({required this.title, required this.stashes});

  final String title;
  final List<WorktreeStashEntry> stashes;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcDialog(
      title: title,
      content: SizedBox(
        height: 280,
        child: ListView(
          children: [
            for (final stash in stashes)
              CcTappable(
                onPressed: () => Navigator.of(context).pop(stash),
                semanticLabel: stash.message,
                builder: (context, states) => Container(
                  color: states.contains(WidgetState.hovered)
                      ? t.hover
                      : const Color(0x00000000),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          stash.message,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 13, color: t.textPrimary),
                        ),
                      ),
                      if (stash.at != null) ...[
                        const SizedBox(width: AppSpacing.sm),
                        AppTimestamp.relative(
                          stash.at!,
                          style: TextStyle(fontSize: 12, color: t.textTertiary),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TagDialog extends StatefulWidget {
  const _TagDialog();

  @override
  State<_TagDialog> createState() => _TagDialogState();
}

class _TagDialogState extends State<_TagDialog> {
  final _name = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _message.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      return;
    }
    Navigator.of(context).pop((name: name, message: _message.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedBuilder(
      animation: _name,
      builder: (context, _) => CcDialog(
        title: l10n.scmCreateTagTitle,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CcTextField(
              controller: _name,
              autofocus: true,
              size: CcTextFieldSize.sm,
              hintText: l10n.scmTagName,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: AppSpacing.sm),
            CcTextField(
              controller: _message,
              size: CcTextFieldSize.sm,
              hintText: l10n.scmTagMessage,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CcButton(
                  variant: CcButtonVariant.line,
                  size: CcButtonSize.sm,
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: AppSpacing.sm),
                CcButton(
                  variant: CcButtonVariant.primary,
                  size: CcButtonSize.sm,
                  onPressed: _name.text.trim().isEmpty ? null : _submit,
                  child: Text(l10n.create),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
