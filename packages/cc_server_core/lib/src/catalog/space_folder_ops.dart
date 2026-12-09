import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_folder_directory.dart';
import 'package:cc_host/cc_host.dart' show RepoOp, WatchQuery;

/// Reads a folder's glyph from the wire: absent or null is the plain folder
/// icon; anything else must be a `{kind, value}` the domain accepts.
SpaceFolderIcon? spaceFolderIconArg(Object? raw) {
  if (raw == null) {
    return null;
  }
  final icon = raw is Map
      ? SpaceFolderIcon.tryParse(raw['kind'], raw['value'])
      : null;
  if (icon == null) {
    throw const ValidationException(
      'icon must be {kind: glyph|emoji|monogram, value}: a known glyph key, '
      'one emoji, or one to three letters.',
    );
  }
  return icon;
}

/// Reads a folder's color from the wire; absent or null is neutral.
SpaceFolderColor spaceFolderColorArg(Object? raw) {
  if (raw == null) {
    return SpaceFolderColor.neutral;
  }
  final color = SpaceFolderColor.tryParse(raw);
  if (color == null) {
    throw ValidationException(
      'color must be one of: '
      '${SpaceFolderColor.presets.map((c) => c.name).join(', ')}, '
      'or a colour as #rrggbb.',
    );
  }
  return color;
}

String _name(Map<String, dynamic> args) {
  final name = args['name'];
  if (name is! String || name.trim().isEmpty) {
    throw const ValidationException('name must not be empty.');
  }
  return name;
}

/// The sidebar folder ops:
///
/// * `messaging.watchSpaceFolders` streams the folders the caller can see,
///   each with the spaces inside that they can read and what they may do.
/// * `messaging.createSpaceFolder` creates a private folder the caller owns,
///   optionally filing `space_ids` in it.
/// * `messaging.updateSpaceFolder` replaces a folder's name and appearance.
/// * `messaging.deleteSpaceFolder` deletes a folder; its spaces stay.
/// * `messaging.moveSpaceToFolder` files a space, or unfiles it.
///
/// Every rule lives in [SpaceFolderDirectory], which the agent tools share;
/// the person is always the session's, never an argument. Who a folder is
/// shared with goes through the generic `rebac.*` ops.
({List<RepoOp> ops, List<WatchQuery> watches}) buildSpaceFolderOps({
  required SpaceFolderDirectory folders,
}) => (
  ops: [
    RepoOp(
      name: 'messaging.createSpaceFolder',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'name'],
      handler: (ctx) async {
        final workspaceId = ctx.workspaceId!;
        final spaceIds = ctx.args['space_ids'];
        if (spaceIds != null &&
            (spaceIds is! List || spaceIds.any((id) => id is! String))) {
          throw const ValidationException('space_ids must be a list of ids.');
        }
        final folder = await folders.create(
          workspaceId,
          ctx.userId,
          name: _name(ctx.args),
          icon: spaceFolderIconArg(ctx.args['icon']),
          color: spaceFolderColorArg(ctx.args['color']),
        );
        for (final spaceId
            in (spaceIds as List?)?.cast<String>() ?? const <String>[]) {
          await folders.moveSpace(
            workspaceId,
            ctx.userId,
            spaceId,
            folder.id,
            keepAudience: false,
          );
        }
        return {'folder_id': folder.id};
      },
    ),
    RepoOp(
      name: 'messaging.updateSpaceFolder',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'folder_id', 'name'],
      handler: (ctx) async {
        await folders.update(
          ctx.workspaceId!,
          ctx.userId,
          ctx.args['folder_id'] as String,
          name: _name(ctx.args),
          icon: spaceFolderIconArg(ctx.args['icon']),
          color: spaceFolderColorArg(ctx.args['color']),
        );
        return {'ok': true};
      },
    ),
    RepoOp(
      name: 'messaging.deleteSpaceFolder',
      // A member deletes their own folder; the folder's `delete` grant
      // decides, as a space's does for `messaging.deleteSpace`.
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'folder_id'],
      handler: (ctx) async {
        await folders.delete(
          ctx.workspaceId!,
          ctx.userId,
          ctx.args['folder_id'] as String,
        );
        return {'ok': true};
      },
    ),
    RepoOp(
      name: 'messaging.moveSpaceToFolder',
      kind: RepoOpKind.mutate,
      requiredArgs: const ['workspace_id', 'space_id'],
      handler: (ctx) async {
        final folderId = ctx.args['folder_id'];
        if (folderId != null && folderId is! String) {
          throw const ValidationException('folder_id must be a folder id.');
        }
        await folders.moveSpace(
          ctx.workspaceId!,
          ctx.userId,
          ctx.args['space_id'] as String,
          folderId as String?,
          keepAudience: false,
        );
        return {'ok': true};
      },
    ),
  ],
  watches: [
    WatchQuery(
      name: 'messaging.watchSpaceFolders',
      handler: (ctx) => folders
          .watch(ctx.workspaceId!, ctx.userId)
          .map(
            (views) => {
              'folders': [for (final view in views) view.toJson()],
            },
          ),
    ),
  ],
);
