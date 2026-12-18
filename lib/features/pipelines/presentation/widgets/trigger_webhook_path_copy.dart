import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The webhook trigger's path with a copy button, or the help text until the
/// server has minted its token.
class TriggerWebhookPathCopy extends StatelessWidget {
  /// Creates a [TriggerWebhookPathCopy] for [token].
  const TriggerWebhookPathCopy({super.key, required this.token});

  /// The server-minted webhook token; null or empty until it arrives.
  final String? token;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final path = token == null || token!.isEmpty ? null : '/webhooks/$token';
    if (path == null) {
      return Text(
        l10n.triggerWebhookHelp,
        style: TextStyle(color: tokens.textTertiary, fontSize: 12),
      );
    }
    return Row(
      children: [
        Expanded(
          child: Text(
            path,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: CcFonts.code(
              textStyle: CcTypography.caption.copyWith(
                color: tokens.textPrimary,
                height: 1.5,
              ),
            ),
          ),
        ),
        CcIconButton(
          icon: AppIcons.copy,
          size: CcButtonSize.sm,
          variant: CcButtonVariant.ghost,
          tooltip: l10n.copy,
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: path));
            if (context.mounted) {
              CcToastScope.maybeOf(context)?.show(l10n.copied);
            }
          },
        ),
      ],
    );
  }
}
