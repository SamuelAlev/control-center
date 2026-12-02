import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/bubble_shared.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Renders a centered system message with divider lines.
class SystemMessage extends StatelessWidget {
  /// Creates a [SystemMessage].
  const SystemMessage({super.key, required this.content});

  /// The system message content.
  final String content;

  @override
  Widget build(BuildContext context) {
    final tokens = resolveTokens(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Semantics(
        container: true,
        label: AppLocalizations.of(context).systemMessageLabel(content),
        child: ExcludeSemantics(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final hasBound = constraints.hasBoundedWidth;
              final maxTextWidth = hasBound
                  ? math.max(0.0, (constraints.maxWidth - 48) * 0.85)
                  : double.infinity;
              return Row(
                children: [
                  Expanded(child: CcDivider(color: tokens.borderSecondary)),
                  const SizedBox(width: 12),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxTextWidth),
                    child: Text(
                      content,
                      textAlign: TextAlign.center,
                      style: CcTypography.caption.copyWith(
                        color: tokens.textTertiary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: CcDivider(color: tokens.borderSecondary)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
