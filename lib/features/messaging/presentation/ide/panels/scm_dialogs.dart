import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Asks for a branch (or other ref) name. [from] names the start point,
/// [initial] prefills the field and [action] labels the confirm button
/// ("Create" when null). Null when dismissed.
Future<String?> askScmName(
  BuildContext context, {
  String? from,
  String? title,
  String? hint,
  String? initial,
  String? action,
}) {
  return showCcDialog<String>(
    context: context,
    presentation: CcDialogPresentation.immediate,
    builder: (context) => _BranchNameDialog(
      from: from,
      title: title,
      hint: hint,
      initial: initial,
      action: action,
    ),
  );
}

/// Picks one of [refs] from a list titled [title]. Null when dismissed.
Future<WorktreeRefEntry?> pickScmRef(
  BuildContext context,
  String title,
  List<WorktreeRefEntry> refs,
) {
  return showCcDialog<WorktreeRefEntry>(
    context: context,
    presentation: CcDialogPresentation.immediate,
    builder: (context) => _RefPickDialog(title: title, refs: refs),
  );
}

class _BranchNameDialog extends StatefulWidget {
  const _BranchNameDialog({
    this.from,
    this.title,
    this.hint,
    this.initial,
    this.action,
  });

  final String? from;
  final String? title;
  final String? hint;
  final String? initial;
  final String? action;

  @override
  State<_BranchNameDialog> createState() => _BranchNameDialogState();
}

class _BranchNameDialogState extends State<_BranchNameDialog> {
  late final _name = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      return;
    }
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return AnimatedBuilder(
      animation: _name,
      builder: (context, _) {
        final ready = _name.text.trim().isNotEmpty;
        return CcDialog(
          title: widget.title ?? l10n.scmCreateBranchTitle,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.from != null && widget.from!.isNotEmpty) ...[
                Text(
                  l10n.scmFromRef(widget.from!),
                  // RTL carve-out: the ref is an LTR token inside the sentence,
                  // and the ARB isolates it.
                  style: TextStyle(fontSize: 12, color: t.textTertiary),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              CcTextField(
                controller: _name,
                autofocus: true,
                size: CcTextFieldSize.sm,
                hintText: widget.hint ?? l10n.scmBranchName,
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
                    onPressed: ready ? _submit : null,
                    child: Text(widget.action ?? l10n.create),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RefPickDialog extends StatelessWidget {
  const _RefPickDialog({required this.title, required this.refs});

  final String title;
  final List<WorktreeRefEntry> refs;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcDialog(
      title: title,
      content: SizedBox(
        height: 280,
        child: ListView(
          children: [
            if (refs.isEmpty)
              Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Text(
                  AppLocalizations.of(context).scmNothingToPick,
                  style: TextStyle(fontSize: 13, color: t.textTertiary),
                ),
              ),
            for (final ref in refs)
              CcTappable(
                onPressed: () => Navigator.of(context).pop(ref),
                semanticLabel: ref.name,
                builder: (context, states) => Container(
                  color: states.contains(WidgetState.hovered)
                      ? t.hover
                      : const Color(0x00000000),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: Text(
                    ref.name,
                    // RTL carve-out: a ref name is an LTR token.
                    textDirection: TextDirection.ltr,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: t.textPrimary),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
