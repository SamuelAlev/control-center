import 'package:cc_data/cc_data.dart';
import 'package:cc_remote/app_icons.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/widgets/messaging/detail_header.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the space screen shows when its conversation cannot be opened
/// ([error]). An archived space that never had a conversation is refused
/// `space_archived`: the screen says so and offers to reopen the space.
/// Anything else is said in words with a retry.
class ConversationUnavailable extends ConsumerStatefulWidget {
  const ConversationUnavailable({
    super.key,
    required this.spaceId,
    required this.error,
    required this.onRetry,
  });

  final String spaceId;
  final Object error;

  /// Resolves the conversation again.
  final VoidCallback onRetry;

  @override
  ConsumerState<ConversationUnavailable> createState() =>
      _ConversationUnavailableState();
}

class _ConversationUnavailableState
    extends ConsumerState<ConversationUnavailable> {
  bool _busy = false;
  Object? _reopenFailed;

  /// Reopens the space, then opens its conversation again (the server mints
  /// the first one once the space is open).
  Future<void> _reopen() async {
    final client = ref.read(rpcClientProvider).value;
    final workspaceId = ref.read(activeWorkspaceIdProvider).value;
    if (_busy || client == null || workspaceId == null) return;
    setState(() {
      _busy = true;
      _reopenFailed = null;
    });
    try {
      await RemoteMessagingDispatch(
        client,
      ).unarchiveSpace(workspaceId, widget.spaceId);
      if (mounted) widget.onRetry();
    } on Object catch (e) {
      if (mounted) setState(() => _reopenFailed = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final archived = refusalKindOf(widget.error) == 'space_archived';
    final failed = _reopenFailed;
    return SafeArea(
      child: Column(
        children: [
          DetailHeader(title: l.thread),
          Expanded(
            child: archived
                ? CcEmptyState(
                    icon: AppIcons.archive,
                    message: l.refusalSpaceArchived,
                    description: failed == null
                        ? null
                        : refusalOrErrorText(l, failed),
                  )
                : CcEmptyState(
                    icon: AppIcons.triangleAlert,
                    message: l.messagesLoadFailed,
                    description: refusalOrErrorText(l, widget.error),
                  ),
          ),
          CcButton(
            onPressed: _busy ? null : (archived ? _reopen : widget.onRetry),
            child: Text(archived ? l.mobileSpacesReopen : l.retry),
          ),
        ],
      ),
    );
  }
}
