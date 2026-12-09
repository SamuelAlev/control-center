import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/core/domain/repositories/user_preferences_repository.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_folder_directory.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart'
    show RunPeopleForCaller, runPersonOf;

/// What a sidebar tool answers a run that acts for no single person.
const String noSidebarPersonRefusal =
    'This run acts for no person, so it has no sidebar to read or organize. '
    'Sidebar folders are changed by a run a person started.';

const Map<String, dynamic> _workspaceProperty = {
  'type': 'string',
  'description': 'The workspace whose sidebar this is.',
};

Map<String, dynamic> get _iconSchema => {
  'type': ['object', 'null'],
  'description':
      'The folder glyph, or null for the plain folder icon. kind "glyph" '
      'takes one of: ${SpaceFolderGlyphs.keys.join(', ')}. kind "emoji" '
      'takes one emoji. kind "monogram" takes one to three letters.',
  'properties': {
    'kind': {
      'type': 'string',
      'enum': [for (final kind in SpaceFolderIconKind.values) kind.name],
    },
    'value': {'type': 'string'},
  },
  'required': ['kind', 'value'],
};

Map<String, dynamic> get _colorSchema => {
  'type': 'string',
  'description':
      'Hue of the folder: one of '
      '${SpaceFolderColor.presets.map((c) => c.name).join(', ')}, '
      'or any colour as #rrggbb.',
};

/// Lists the sidebar of the person a run acts for: their folders with the
/// spaces inside, the unfiled spaces and their own arrangement.
class ListSpaceFoldersTool extends McpTool {
  /// Creates a [ListSpaceFoldersTool].
  ListSpaceFoldersTool({
    required this._folders,
    required this._messaging,
    required this._preferences,
    required this._hiddenSpaces,
    required this._runPeople,
  });

  final SpaceFolderDirectory _folders;
  final MessagingRepository _messaging;
  final UserPreferencesRepository _preferences;
  final HiddenSpacesForCaller _hiddenSpaces;
  final RunPeopleForCaller _runPeople;

  @override
  String get name => 'list_space_folders';

  @override
  bool get requiresRunGrant => true;

  @override
  String get description =>
      'Lists the space sidebar of the person this run acts for: each folder '
      'they can see with its spaces, the spaces filed in no folder, and how '
      'they sort and pin it. Read this before organize_space_folders.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': _workspaceProperty,
      McpCallScope.callerConversationKey: callerConversationProperty,
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String || workspaceId.isEmpty) {
      return CallResult.error(McpTool.missingArgument('workspace_id'));
    }
    final person = await runPersonOf(
      _runPeople,
      arguments,
      workspaceId: workspaceId,
    );
    if (person == null) {
      return CallResult.error(noSidebarPersonRefusal);
    }
    try {
      final views = await _folders.list(workspaceId, person);
      final hidden = await _hiddenSpaces(
        workspaceId: workspaceId,
        callerConversationId: callerConversationOf(arguments),
      );
      final spaces = {
        for (final space
            in await _messaging.watchSpacesByWorkspace(workspaceId).first)
          if (!space.isArchived &&
              !space.isHidden &&
              space.pipelineRunId == null &&
              !space.kind.isAgentPeer &&
              !hidden.contains(space.id))
            space.id: space,
      };
      final arrangement = SpaceSidebarArrangement.decode(
        await _preferences.get(
          person,
          SpaceSidebarArrangement.preferenceKey(workspaceId),
        ),
      );
      final byId = {for (final view in views) view.folder.id: view};
      final filed = <String>{};
      Map<String, dynamic> spaceJson(String id) => {
        'id': id,
        'name': spaces[id]!.name,
        'created_at': spaces[id]!.createdAt.toUtc().toIso8601String(),
      };
      final folders = [
        for (final id in arrangement.orderFolders(byId.keys))
          {
            'id': id,
            'name': byId[id]!.folder.name,
            'icon': byId[id]!.folder.icon?.toJson(),
            'color': byId[id]!.folder.color.name,
            'pinned': arrangement.pinnedFolderIds.contains(id),
            'shared': byId[id]!.shared,
            'can_edit': byId[id]!.canEdit,
            'can_delete': byId[id]!.canDelete,
            'spaces': [
              for (final spaceId in byId[id]!.spaceIds)
                if (spaces.containsKey(spaceId) && filed.add(spaceId))
                  spaceJson(spaceId),
            ],
          },
      ];
      return CallResult.success(
        jsonEncode({
          'folders': folders,
          'unfiled_spaces': [
            for (final id in spaces.keys)
              if (!filed.contains(id)) spaceJson(id),
          ],
          'sort': arrangement.sort.name,
          // What `arrangement.space_order` would replace, read while sort
          // is manual.
          'space_order': arrangement.manualOrder,
        }),
      );
    } on AppException catch (error) {
      return CallResult.error(error.message);
    }
  }
}

/// Applies a batch of sidebar changes for the person a run acts for.
class OrganizeSpaceFoldersTool extends McpTool {
  /// Creates an [OrganizeSpaceFoldersTool].
  OrganizeSpaceFoldersTool({
    required this._folders,
    required this._preferences,
    required this._runPeople,
  });

  /// Most operations one call applies.
  static const int maxOperations = 200;

  final SpaceFolderDirectory _folders;
  final UserPreferencesRepository _preferences;
  final RunPeopleForCaller _runPeople;

  @override
  String get name => 'organize_space_folders';

  @override
  bool get requiresRunGrant => true;

  @override
  bool get isMutating => true;

  @override
  String get description =>
      'Organizes the space sidebar of the person this run acts for, live in '
      'their app: creates, renames, restyles and deletes folders, files '
      'spaces into them, and sets their own sort, pins and order. Operations '
      'apply in order and stop at the first one refused; the result says '
      'which were applied. A new folder is private to the person; this tool '
      'never shares a folder, never deletes a space, and refuses a move that '
      'would change who can read a space. Call list_space_folders first for '
      'the ids.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': _workspaceProperty,
      McpCallScope.callerConversationKey: callerConversationProperty,
      'operations': {
        'type': 'array',
        'maxItems': maxOperations,
        'description': 'Folder changes, applied in order.',
        'items': {
          'type': 'object',
          'properties': {
            'op': {
              'type': 'string',
              'enum': [
                'create_folder',
                'update_folder',
                'delete_folder',
                'move_space',
              ],
            },
            'ref': {
              'type': 'string',
              'description':
                  'create_folder: a name of your choosing that later '
                  'operations in this call pass as folder_ref.',
            },
            'folder_id': {
              'type': ['string', 'null'],
              'description':
                  'update_folder, delete_folder: the folder. move_space: the '
                  'target folder, or null to unfile the space.',
            },
            'folder_ref': {
              'type': 'string',
              'description':
                  'In place of folder_id: the ref of a folder created '
                  'earlier in this call.',
            },
            'space_id': {
              'type': 'string',
              'description': 'move_space: the space to file.',
            },
            'name': {
              'type': 'string',
              'maxLength': SpaceFolder.maxNameLength,
              'description':
                  'create_folder: required. update_folder: omit to keep.',
            },
            'icon': _iconSchema,
            'color': _colorSchema,
          },
          'required': ['op'],
        },
      },
      'arrangement': {
        'type': 'object',
        'description':
            "The person's own view; every key is optional and replaces that "
            'part.',
        'properties': {
          'sort': {
            'type': 'string',
            'enum': [for (final sort in SpaceSidebarSort.values) sort.name],
            'description': 'How spaces are ordered inside every group.',
          },
          'pinned_folder_ids': {
            'type': 'array',
            'items': {'type': 'string'},
            'description': 'Folders kept above the rest.',
          },
          'folder_order': {
            'type': 'array',
            'items': {'type': 'string'},
            'description': 'Folder ids, top to bottom.',
          },
          'space_order': {
            'type': 'object',
            'description':
                'Hand-made order of spaces per group, read while sort is '
                'manual: a folder id, or "" for the unfiled spaces, mapped '
                'to space ids top to bottom.',
            'additionalProperties': {
              'type': 'array',
              'items': {'type': 'string'},
            },
          },
        },
      },
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String || workspaceId.isEmpty) {
      return CallResult.error(McpTool.missingArgument('workspace_id'));
    }
    final operations = arguments['operations'] ?? const <Object?>[];
    final arrangement = arguments['arrangement'];
    if (operations is! List || operations.any((op) => op is! Map)) {
      return CallResult.error('operations must be a list of objects.');
    }
    if (operations.length > maxOperations) {
      return CallResult.error(
        'At most $maxOperations operations per call; send the rest in '
        'another call.',
      );
    }
    if (arrangement != null && arrangement is! Map) {
      return CallResult.error('arrangement must be an object.');
    }
    if (operations.isEmpty && arrangement == null) {
      return CallResult.error('Pass operations, arrangement or both.');
    }
    final person = await runPersonOf(
      _runPeople,
      arguments,
      workspaceId: workspaceId,
    );
    if (person == null) {
      return CallResult.error(noSidebarPersonRefusal);
    }

    final refs = <String, String>{};
    final applied = <Map<String, dynamic>>[];
    Map<String, dynamic> result({String? refused}) => {
      'applied': applied,
      'refused': ?refused,
      if (refused != null) 'not_applied': operations.length - applied.length,
    };

    for (final (index, raw)
        in operations.cast<Map<Object?, Object?>>().indexed) {
      try {
        applied.add(await _apply(workspaceId, person, raw, refs));
      } on AppException catch (error) {
        return CallResult.error(
          jsonEncode(
            result(refused: 'Operation ${index + 1}: ${error.message}'),
          ),
        );
      } on _BadOperation catch (error) {
        return CallResult.error(
          jsonEncode(
            result(refused: 'Operation ${index + 1}: ${error.message}'),
          ),
        );
      }
    }

    if (arrangement is Map) {
      try {
        await _arrange(workspaceId, person, arrangement);
      } on _BadOperation catch (error) {
        return CallResult.error(
          jsonEncode(result(refused: 'arrangement: ${error.message}')),
        );
      } on AppException catch (error) {
        return CallResult.error(
          jsonEncode(result(refused: 'arrangement: ${error.message}')),
        );
      }
    }
    return CallResult.success(
      jsonEncode({...result(), 'arrangement_saved': arrangement is Map}),
    );
  }

  String _folderOf(Map<Object?, Object?> op, Map<String, String> refs) {
    final ref = op['folder_ref'];
    if (ref is String) {
      return refs[ref] ??
          (throw _BadOperation('no folder was created as "$ref" in this call'));
    }
    final id = op['folder_id'];
    if (id is! String || id.isEmpty) {
      throw const _BadOperation('folder_id or folder_ref is required');
    }
    return id;
  }

  SpaceFolderIcon? _icon(Object? raw) {
    if (raw == null) {
      return null;
    }
    final icon = raw is Map
        ? SpaceFolderIcon.tryParse(raw['kind'], raw['value'])
        : null;
    return icon ??
        (throw const _BadOperation(
          'icon must be {kind, value}: a known glyph key, one emoji, or one '
          'or two letters',
        ));
  }

  SpaceFolderColor _color(Object? raw, SpaceFolderColor fallback) => raw == null
      ? fallback
      : SpaceFolderColor.tryParse(raw) ??
            (throw _BadOperation(
              'color must be one of '
              '${SpaceFolderColor.presets.map((c) => c.name).join(', ')}, '
              'or a colour as #rrggbb',
            ));

  Future<Map<String, dynamic>> _apply(
    String workspaceId,
    String person,
    Map<Object?, Object?> op,
    Map<String, String> refs,
  ) async {
    switch (op['op']) {
      case 'create_folder':
        final name = op['name'];
        if (name is! String || name.trim().isEmpty) {
          throw const _BadOperation('create_folder needs a name');
        }
        final folder = await _folders.create(
          workspaceId,
          person,
          name: name,
          icon: _icon(op['icon']),
          color: _color(op['color'], SpaceFolderColor.neutral),
        );
        if (op['ref'] case final String ref) {
          refs[ref] = folder.id;
        }
        return {'op': 'create_folder', 'folder_id': folder.id};
      case 'update_folder':
        final id = _folderOf(op, refs);
        final current = (await _folders.list(
          workspaceId,
          person,
        )).where((view) => view.folder.id == id).firstOrNull?.folder;
        if (current == null) {
          throw const _BadOperation('no such folder in this sidebar');
        }
        final name = op['name'];
        if (name != null && name is! String) {
          throw const _BadOperation('name must be text');
        }
        await _folders.update(
          workspaceId,
          person,
          id,
          name: (name as String?) ?? current.name,
          icon: op.containsKey('icon') ? _icon(op['icon']) : current.icon,
          color: _color(op['color'], current.color),
        );
        return {'op': 'update_folder', 'folder_id': id};
      case 'delete_folder':
        final id = _folderOf(op, refs);
        await _folders.delete(workspaceId, person, id);
        return {'op': 'delete_folder', 'folder_id': id};
      case 'move_space':
        final spaceId = op['space_id'];
        if (spaceId is! String || spaceId.isEmpty) {
          throw const _BadOperation('move_space needs a space_id');
        }
        final unfile =
            !op.containsKey('folder_ref') &&
            op.containsKey('folder_id') &&
            op['folder_id'] == null;
        final folderId = unfile ? null : _folderOf(op, refs);
        await _folders.moveSpace(
          workspaceId,
          person,
          spaceId,
          folderId,
          keepAudience: true,
        );
        return {'op': 'move_space', 'space_id': spaceId, 'folder_id': folderId};
      default:
        throw const _BadOperation(
          'op must be create_folder, update_folder, delete_folder or '
          'move_space',
        );
    }
  }

  List<String> _ids(Object? raw, String key) {
    if (raw is! List || raw.any((id) => id is! String)) {
      throw _BadOperation('$key must be a list of ids');
    }
    if (raw.length > SpaceSidebarArrangement.maxIds) {
      throw _BadOperation(
        '$key holds more than ${SpaceSidebarArrangement.maxIds} ids',
      );
    }
    return raw.cast<String>();
  }

  Future<void> _arrange(
    String workspaceId,
    String person,
    Map<Object?, Object?> changes,
  ) async {
    final key = SpaceSidebarArrangement.preferenceKey(workspaceId);
    final current = SpaceSidebarArrangement.decode(
      await _preferences.get(person, key),
    );
    SpaceSidebarSort? sort;
    if (changes['sort'] case final Object raw) {
      sort =
          SpaceSidebarSort.tryParse(raw) ??
          (throw _BadOperation(
            'sort must be one of '
            '${SpaceSidebarSort.values.map((s) => s.name).join(', ')}',
          ));
    }
    Map<String, List<String>>? manual;
    if (changes['space_order'] case final Object raw) {
      if (raw is! Map || raw.keys.any((group) => group is! String)) {
        throw const _BadOperation('space_order must map a group to space ids');
      }
      manual = {
        ...current.manualOrder,
        for (final entry in raw.entries)
          entry.key! as String: _ids(entry.value, 'space_order'),
      };
    }
    final next = current.copyWith(
      sort: sort,
      pinnedFolderIds: changes['pinned_folder_ids'] == null
          ? null
          : _ids(changes['pinned_folder_ids'], 'pinned_folder_ids').toSet(),
      folderOrder: changes['folder_order'] == null
          ? null
          : _ids(changes['folder_order'], 'folder_order'),
      manualOrder: manual,
    );
    if (next != current) {
      await _preferences.set(person, key, next.encode());
    }
  }
}

class _BadOperation implements Exception {
  const _BadOperation(this.message);

  final String message;
}
