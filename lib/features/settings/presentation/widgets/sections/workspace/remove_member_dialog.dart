import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asks before removing [userId] from [workspaceId], and removes them.
Future<void> showRemoveMemberDialog(
  BuildContext context, {
  required String workspaceId,
  required String userId,
  required String memberName,
}) => showCcDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (_) => RemoveMemberDialog(
    workspaceId: workspaceId,
    userId: userId,
    memberName: memberName,
  ),
);

/// Confirms removing a member.
///
/// Nobody but its owner can share, move or delete a private document, so
/// documents only the leaving member owns would be lost with them. When
/// there are some, the dialog asks who takes them over (the person removing
/// them, unless they pick someone else) and removes nobody until it knows.
class RemoveMemberDialog extends ConsumerStatefulWidget {
  /// Creates a [RemoveMemberDialog] for [userId] in [workspaceId].
  const RemoveMemberDialog({
    super.key,
    required this.workspaceId,
    required this.userId,
    required this.memberName,
  });

  /// The workspace the member leaves.
  final String workspaceId;

  /// The member being removed.
  final String userId;

  /// Their display name.
  final String memberName;

  @override
  ConsumerState<RemoveMemberDialog> createState() => _RemoveMemberDialogState();
}

class _RemoveMemberDialogState extends ConsumerState<RemoveMemberDialog> {
  /// How many documents need a new owner; null until the server answered.
  int? _documents;
  bool _checkFailed = false;
  bool _removing = false;
  String? _newOwnerId;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    setState(() => _checkFailed = false);
    try {
      final count = await ref
          .read(identityRepositoryProvider)
          .documentsNeedingOwner(widget.workspaceId, widget.userId);
      if (mounted) {
        setState(() => _documents = count);
      }
    } on Object {
      if (mounted) {
        setState(() => _checkFailed = true);
      }
    }
  }

  Future<void> _remove(String? newOwnerId) async {
    final l10n = AppLocalizations.of(context);
    final toasts = CcToastScope.of(context);
    setState(() => _removing = true);
    try {
      await ref
          .read(identityRepositoryProvider)
          .removeMember(
            widget.workspaceId,
            widget.userId,
            documentOwnerId: newOwnerId,
          );
      if (mounted) {
        Navigator.pop(context);
      }
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => _removing = false);
      if (isDocumentsNeedOwnerRefusal(e)) {
        // A document became theirs alone since the dialog opened: ask.
        await _check();
        return;
      }
      toasts.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final documents = _documents;
    final candidates = _candidates();
    final me = ref.watch(currentUserIdProvider);
    final newOwnerId =
        _newOwnerId ??
        (candidates.any((c) => c.value == me)
            ? me
            : candidates.firstOrNull?.value);
    final needsOwner = documents != null && documents > 0;

    return CcDialog(
      title: l10n.removeMemberTitle,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.removeMemberConfirm(widget.memberName)),
          if (_checkFailed) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.removeMemberCheckFailed,
              style: CcTypography.bodySm.copyWith(color: t.textErrorPrimary),
            ),
            const SizedBox(height: AppSpacing.sm),
            CcButton(
              size: CcButtonSize.sm,
              variant: CcButtonVariant.secondary,
              onPressed: _check,
              child: Text(l10n.retry),
            ),
          ] else if (documents == null) ...[
            const SizedBox(height: AppSpacing.md),
            const Center(child: CcSpinner()),
          ] else if (needsOwner) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.removeMemberDocumentsNotice(documents, widget.memberName),
            ),
            const SizedBox(height: AppSpacing.sm),
            CcSelect<String>(
              semanticLabel: l10n.removeMemberNewOwnerLabel,
              hintText: l10n.removeMemberNewOwnerLabel,
              value: newOwnerId,
              enabled: !_removing,
              options: candidates,
              onChanged: (id) => setState(() => _newOwnerId = id),
            ),
          ],
        ],
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.ghost,
          onPressed: _removing ? null : () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        CcButton(
          variant: CcButtonVariant.destructive,
          onPressed:
              _removing ||
                  documents == null ||
                  (needsOwner && newOwnerId == null)
              ? null
              : () => _remove(needsOwner ? newOwnerId : null),
          child: Text(l10n.remove),
        ),
      ],
    );
  }

  /// The members who can take documents over: everyone who stays and may
  /// edit (not viewers or guests), by name.
  List<CcSelectOption<String>> _candidates() {
    final l10n = AppLocalizations.of(context);
    final members =
        ref.watch(workspaceMembersProvider(widget.workspaceId)).value ??
        const [];
    final users = ref.watch(usersByIdProvider).value ?? const {};
    final options = [
      for (final m in members)
        if (m.userId != widget.userId &&
            m.role != 'viewer' &&
            m.role != 'guest')
          CcSelectOption(
            value: m.userId,
            label: (users[m.userId]?.displayName.isNotEmpty ?? false)
                ? users[m.userId]!.displayName
                : l10n.unknownUserLabel,
          ),
    ]..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
    return options;
  }
}

/// Whether [error] is the server refusing to remove a member whose documents
/// have nobody to take them over.
bool isDocumentsNeedOwnerRefusal(Object error) =>
    refusalKindOf(error) == 'documents_need_owner';
