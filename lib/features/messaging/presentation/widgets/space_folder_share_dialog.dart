import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show UserDto, WorkspaceMemberDto;
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Who holds a grant on one folder, live.
final _folderGrantsProvider = StreamProvider.autoDispose
    .family<List<RebacGrantView>, ({String workspaceId, String folderId})>(
      (ref, key) => ref
          .watch(rebacRepositoryProvider(key.workspaceId))
          .watchObjectGrants(RebacObject.spaceFolder(key.folderId))
          .map((state) => state.grants),
    );

/// Opens the dialog that shares [view]'s folder with people or the workspace.
/// Someone who cannot share it sees who has access and changes nothing.
Future<void> showSpaceFolderShareDialog(
  BuildContext context, {
  required SpaceFolderView view,
}) => showCcDialog<void>(
  context: context,
  builder: (_) => _SpaceFolderShareDialog(view: view),
);

class _SpaceFolderShareDialog extends ConsumerWidget {
  const _SpaceFolderShareDialog({required this.view});

  final SpaceFolderView view;

  static const _roles = ['viewer', 'editor'];

  String _roleLabel(AppLocalizations l10n, String relation) =>
      switch (relation) {
        'owner' => l10n.documentRoleOwner,
        'editor' => l10n.documentRoleEditor,
        _ => l10n.documentRoleViewer,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final folder = view.folder;
    final workspaceId = folder.workspaceId;
    final object = RebacObject.spaceFolder(folder.id);
    final rebac = ref.read(rebacRepositoryProvider(workspaceId));
    final grants =
        ref
            .watch(
              _folderGrantsProvider((
                workspaceId: workspaceId,
                folderId: folder.id,
              )),
            )
            .value ??
        const <RebacGrantView>[];
    final usersById =
        ref.watch(usersByIdProvider).value ?? const <String, UserDto>{};
    final members =
        ref.watch(workspaceMembersProvider(workspaceId)).value ??
        const <WorkspaceMemberDto>[];
    final canShare = view.canShare;

    final everyone = RebacSubject.workspaceMembers(workspaceId);
    final everyoneGrant = grants
        .where((grant) => grant.tuple.subject == everyone)
        .firstOrNull;
    final people = [
      for (final grant in grants)
        if (grant.tuple.subject.type == 'user') grant,
    ];
    final owners = people.where((g) => g.tuple.relation == 'owner').length;
    final granted = {for (final grant in people) grant.tuple.subject.id};

    void grant(RebacSubject subject, String relation) => unawaited(
      runSpaceFolderAction(
        context,
        () => rebac.grantObject(
          object: object,
          relation: relation,
          subject: subject,
        ),
      ),
    );
    void revoke(RebacTuple tuple) => unawaited(
      runSpaceFolderAction(
        context,
        () => rebac.revokeObject(
          object: object,
          relation: tuple.relation,
          subject: tuple.subject,
        ),
      ),
    );
    Widget roleOf(RebacTuple tuple, {required bool editable}) => editable
        ? SizedBox(
            width: 116,
            child: CcSelect<String>(
              value: tuple.relation,
              semanticLabel: l10n.spaceFolderShareRole,
              options: [
                for (final role in _roles)
                  CcSelectOption(value: role, label: _roleLabel(l10n, role)),
              ],
              onChanged: (role) => grant(tuple.subject, role),
            ),
          )
        : Text(
            _roleLabel(l10n, tuple.relation),
            style: CcTypography.bodySm.copyWith(color: t.textSecondary),
          );

    return CcDialog(
      title: l10n.spaceFolderShareTitle(folder.name),
      onClose: () => Navigator.of(context).pop(),
      maxWidth: 480,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.spaceFolderShareSubtitle,
            style: CcTypography.bodySm.copyWith(color: t.textSecondary),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: t.surface,
              border: Border.all(color: t.borderSecondary),
            ),
            child: Row(
              children: [
                Icon(AppIcons.globe, size: 16, color: t.textSecondary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.documentShareWithWorkspace),
                      Text(
                        l10n.spaceFolderShareWorkspaceDesc,
                        style: CcTypography.caption.copyWith(
                          color: t.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (everyoneGrant != null) ...[
                  const SizedBox(width: AppSpacing.sm),
                  roleOf(everyoneGrant.tuple, editable: canShare),
                ],
                const SizedBox(width: AppSpacing.sm),
                CcSwitch(
                  value: everyoneGrant != null,
                  semanticLabel: l10n.documentShareWithWorkspace,
                  onChanged: !canShare
                      ? null
                      : (on) => on
                            ? grant(everyone, 'viewer')
                            : revoke(everyoneGrant!.tuple),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.documentShareAccessList,
                  style: CcTypography.caption.copyWith(color: t.textTertiary),
                ),
              ),
              if (canShare)
                _AddPersonMenu(
                  items: [
                    for (final member in members)
                      if (!granted.contains(member.userId))
                        CcMenuItem(
                          label:
                              usersById[member.userId]?.displayName ??
                              member.userId,
                          icon: AppIcons.user,
                          onSelected: () =>
                              grant(RebacSubject.user(member.userId), 'viewer'),
                        ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 220),
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final grant in people)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Icon(AppIcons.user, size: 16, color: t.textSecondary),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            usersById[grant.tuple.subject.id]?.displayName ??
                                grant.tuple.subject.id,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        roleOf(
                          grant.tuple,
                          editable: canShare && grant.tuple.relation != 'owner',
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        // The slot stays so the roles line up; the last owner
                        // cannot be removed.
                        SizedBox.square(
                          dimension: 28,
                          child:
                              canShare &&
                                  (grant.tuple.relation != 'owner' ||
                                      owners > 1)
                              ? CcIconButton(
                                  icon: AppIcons.x,
                                  size: CcButtonSize.sm,
                                  variant: CcButtonVariant.ghost,
                                  tooltip: l10n.documentShareRevoke,
                                  onPressed: () => revoke(grant.tuple),
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        CcButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.close),
        ),
      ],
    );
  }
}

/// "Add person": a live button that opens the searchable member menu.
class _AddPersonMenu extends StatefulWidget {
  const _AddPersonMenu({required this.items});

  final List<CcMenuItem> items;

  @override
  State<_AddPersonMenu> createState() => _AddPersonMenuState();
}

class _AddPersonMenuState extends State<_AddPersonMenu> {
  final CcOverlayController _menu = CcOverlayController();

  @override
  void dispose() {
    _menu.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CcMenu(
    controller: _menu,
    toggleOnTargetTap: false,
    searchable: true,
    items: widget.items,
    target: CcButton(
      size: CcButtonSize.sm,
      variant: CcButtonVariant.secondary,
      icon: AppIcons.userPlus,
      onPressed: widget.items.isEmpty ? null : _menu.toggle,
      child: Text(AppLocalizations.of(context).spaceFolderShareAddPerson),
    ),
  );
}
