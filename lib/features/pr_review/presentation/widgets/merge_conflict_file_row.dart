import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/hover_focus_reveal.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// One conflicting file in the merge flyout: its whole path, wrapped rather
/// than cut (the file name is the end of the path, which an ellipsis ate
/// first), with a copy button revealed on hover or focus.
class MergeConflictFileRow extends StatefulWidget {
  /// Creates a [MergeConflictFileRow].
  const MergeConflictFileRow({super.key, required this.path});

  /// The repository-relative path of the conflicting file.
  final String path;

  @override
  State<MergeConflictFileRow> createState() => _MergeConflictFileRowState();
}

class _MergeConflictFileRowState extends State<MergeConflictFileRow> {
  bool _copied = false;
  Timer? _reset;

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.path));
    if (!mounted) {
      return;
    }
    setState(() => _copied = true);
    _reset?.cancel();
    _reset = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _copied = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final pathStyle = CcFonts.code(
      textStyle: CcTypography.caption,
    ).copyWith(color: tokens.textPrimary);
    return HoverFocusReveal(
      builder: (context, revealed) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 2, 4, 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Icon(
                AppIcons.fileText,
                size: 14,
                color: tokens.textTertiary,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                // RTL carve-out: a file path reads left to right in every
                // locale.
                child: Text(
                  widget.path,
                  style: pathStyle,
                  textDirection: TextDirection.ltr,
                ),
              ),
            ),
            const SizedBox(width: 4),
            HoverFocusReveal.fade(
              revealed: revealed || _copied,
              child: CcIconButton(
                icon: _copied ? AppIcons.check : AppIcons.copy,
                size: CcButtonSize.xs,
                color: _copied ? tokens.fgSuccessPrimary : tokens.textTertiary,
                tooltip: _copied ? l10n.copied : l10n.copyPath,
                onPressed: _copy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
