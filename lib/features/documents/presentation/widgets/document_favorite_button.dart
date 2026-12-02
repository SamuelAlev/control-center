import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_detail_actions.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The star beside the open document's name in the title-bar trail. Toggles
/// the caller's own favorite; a refusal is shown as a toast.
class DocumentFavoriteButton extends ConsumerWidget {
  /// Creates a [DocumentFavoriteButton].
  const DocumentFavoriteButton({
    super.key,
    required this.workspaceId,
    required this.documentId,
    required this.favorited,
  });

  /// Owning workspace identifier.
  final String workspaceId;

  /// Document whose favorite state the star toggles.
  final String documentId;

  /// Whether the caller has favorited the document.
  final bool favorited;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return CcIconButton(
      icon: AppIcons.star,
      size: CcButtonSize.sm,
      color: favorited ? t.accent : t.textTertiary,
      tooltip: favorited ? l10n.documentUnfavorite : l10n.documentFavorite,
      onPressed: () => unawaited(
        DocumentDetailActions(ref: ref, workspaceId: workspaceId).run(
          context,
          () => ref
              .read(documentActionsProvider(workspaceId))
              .setPrefs(documentId: documentId, favorited: !favorited),
        ),
      ),
    );
  }
}
