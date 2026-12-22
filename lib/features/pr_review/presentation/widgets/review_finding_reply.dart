import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sends [text] as the person's reply on the review finding [nodeId] of
/// [spaceId] (`messaging.sendMessage`, tagged `reviewNodeId`). Resolves to
/// whether it was stored; a refusal (the conversation or the space is
/// archived, …) is said in words by its kind and the reply stays in the
/// field.
Future<bool> sendReviewFindingReply(
  WidgetRef ref,
  BuildContext context, {
  required String spaceId,
  required String nodeId,
  required String text,
}) async {
  final workspaceId = ref.requireWorkspaceId();
  final repository = ref.read(messagingRepositoryProvider);
  try {
    await repository.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: text,
      senderId: 'user',
      senderType: 'user',
      metadata: {'reviewNodeId': nodeId},
    );
    return true;
  } on Object catch (e) {
    if (context.mounted) {
      CcToastScope.maybeOf(context)?.show(
        failureMessage(AppLocalizations.of(context), e),
        variant: CcToastVariant.danger,
      );
    }
    return false;
  }
}
