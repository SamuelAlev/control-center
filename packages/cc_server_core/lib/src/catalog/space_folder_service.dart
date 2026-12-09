import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_folder_directory.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_folder_repository.dart';
import 'package:uuid/uuid.dart';

/// Refusal `data.kind`s of the folder ops, localized by the clients.
abstract final class SpaceFolderRefusals {
  /// The caller may not see or change this folder.
  static const String denied = 'space_folder_denied';

  /// The space sits in a folder the caller may not change, and they may not
  /// share the space either.
  static const String locked = 'space_folder_locked';

  /// Filing would change who can read a space that is not open to the
  /// workspace, and the caller may not share that space.
  static const String needsShare = 'space_folder_needs_share';

  /// The same, asked by an agent: a person has to make this move.
  static const String needsPerson = 'space_folder_needs_person';
}

/// The folder rules, judged by [RebacEngine] and written through
/// [SpaceFolderRepository] and [RebacRepository].
///
/// A folder grant is the space's own grant only. Reading a space inside a
/// shared folder still passes the space read gate (the repository grant and
/// the person's forge sign-in), which is why the lists here are filtered by
/// the space gate's hidden list, the same answer the space list gives.
final class SpaceFolderService implements SpaceFolderDirectory {
  /// Creates the service.
  ///
  /// `hiddenSpaces` and `watchHiddenSpaces` are the space gate's list of
  /// spaces a person may not read; `requireSpace` is its refusal for one.
  /// `isMember` answers whether a person belongs to a workspace.
  SpaceFolderService({
    required this._folders,
    required this._rebac,
    required this._engine,
    required this._messaging,
    required this._isMember,
    required this._hiddenSpaces,
    required this._watchHiddenSpaces,
    required this._requireSpace,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  /// Most folders one workspace holds.
  static const int maxFolders = 500;

  final SpaceFolderRepository _folders;
  final RebacRepository _rebac;
  final RebacEngine _engine;
  final MessagingRepository _messaging;
  final Future<bool> Function(String workspaceId, String userId) _isMember;
  final Future<Set<String>> Function(String workspaceId, String userId)
  _hiddenSpaces;
  final Stream<Set<String>> Function(String workspaceId, String userId)
  _watchHiddenSpaces;
  final Future<void> Function(String workspaceId, String userId, String spaceId)
  _requireSpace;
  final DateTime Function() _now;

  Future<void> _requireMember(String workspaceId, String userId) async {
    if (!await _isMember(workspaceId, userId)) {
      throw const AuthException('Not a member of this workspace');
    }
  }

  Future<bool> _can(
    String workspaceId,
    String userId,
    RebacObject object,
    String permission,
  ) => _engine.check(
    workspaceId,
    RebacSubject.user(userId),
    object,
    permission,
  );

  Future<SpaceFolder> _requireFolder(
    String workspaceId,
    String userId,
    String folderId,
    String permission,
  ) async {
    final folder = await _folders.getById(workspaceId, folderId);
    // One answer for a folder that does not exist and one the caller may not
    // touch, so an id tells nothing about a private folder.
    if (folder == null ||
        !await _can(
          workspaceId,
          userId,
          RebacObject.spaceFolder(folderId),
          permission,
        )) {
      throw const AuthException(
        'You cannot change this folder',
        code: SpaceFolderRefusals.denied,
      );
    }
    return folder;
  }

  @override
  Future<List<SpaceFolderView>> list(String workspaceId, String userId) async {
    await _requireMember(workspaceId, userId);
    final folders = await _folders.getForWorkspace(workspaceId);
    if (folders.isEmpty) {
      return const [];
    }
    final principal = RebacSubject.user(userId);
    final ids = [for (final folder in folders) folder.id];
    Future<Set<String>> holding(String permission) => _engine.listAccessibleIds(
      workspaceId,
      principal,
      'space_folder',
      permission,
      candidateIds: ids,
    );
    final visible = await holding('view');
    if (visible.isEmpty) {
      return const [];
    }
    final editable = await holding('edit');
    final shareable = await holding('share');
    final deletable = await holding('delete');
    final hidden = await _hiddenSpaces(workspaceId, userId);
    final existing = {
      for (final space
          in await _messaging.watchSpacesByWorkspace(workspaceId).first)
        space.id,
    };

    final filed = <String, List<RebacTuple>>{};
    for (final tuple in await _rebac.tuplesForObjectType(
      workspaceId,
      'space',
    )) {
      if (tuple.relation == 'folder' &&
          tuple.subject.type == 'space_folder' &&
          existing.contains(tuple.object.id) &&
          !hidden.contains(tuple.object.id)) {
        filed.putIfAbsent(tuple.subject.id, () => []).add(tuple);
      }
    }
    final shared = <String>{};
    final owners = <String, int>{};
    for (final tuple in await _rebac.tuplesForObjectType(
      workspaceId,
      'space_folder',
    )) {
      if (tuple.relation != 'owner') {
        shared.add(tuple.object.id);
      } else if ((owners[tuple.object.id] =
              (owners[tuple.object.id] ?? 0) + 1) >
          1) {
        shared.add(tuple.object.id);
      }
    }
    return [
      for (final folder in folders)
        if (visible.contains(folder.id))
          SpaceFolderView(
            folder: folder,
            spaceIds: [
              for (final tuple
                  in [...?filed[folder.id]]..sort((a, b) {
                    final byTime = a.createdAt.compareTo(b.createdAt);
                    return byTime != 0
                        ? byTime
                        : a.object.id.compareTo(b.object.id);
                  }))
                tuple.object.id,
            ],
            canEdit: editable.contains(folder.id),
            canShare: shareable.contains(folder.id),
            canDelete: deletable.contains(folder.id),
            shared: shared.contains(folder.id),
          ),
    ];
  }

  @override
  Stream<List<SpaceFolderView>> watch(String workspaceId, String userId) =>
      Stream<List<SpaceFolderView>>.multi((out) {
        var chain = Future<void>.value();
        List<SpaceFolderView>? last;
        void emit() {
          // Serialized, so an older answer never lands after a newer one.
          chain = chain
              .then((_) async {
                final next = await list(workspaceId, userId);
                final previous = last;
                if (out.isClosed ||
                    (previous != null && _sameViews(previous, next))) {
                  return;
                }
                last = next;
                out.add(next);
              })
              .catchError((Object error, StackTrace stack) {
                if (!out.isClosed) {
                  out.addError(error, stack);
                }
              });
        }

        final subscriptions = <StreamSubscription<Object?>>[
          _folders
              .watchForWorkspace(workspaceId)
              .listen((_) => emit(), onError: out.addError),
          // Skips the first event of each: the folder rows above already
          // produce the first answer.
          _rebac
              .watchChanges(workspaceId)
              .skip(1)
              .listen((_) => emit(), onError: out.addError),
          _watchHiddenSpaces(
            workspaceId,
            userId,
          ).skip(1).listen((_) => emit(), onError: out.addError),
          _messaging
              .watchSpacesByWorkspace(workspaceId)
              .map((spaces) => spaces.length)
              .distinct()
              .skip(1)
              .listen((_) => emit(), onError: out.addError),
        ];
        out.onCancel = () async {
          for (final subscription in subscriptions) {
            await subscription.cancel();
          }
        };
      });

  static bool _sameViews(List<SpaceFolderView> a, List<SpaceFolderView> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  SpaceFolder _validated(SpaceFolder Function() build) {
    try {
      return build();
    } on ArgumentError catch (error) {
      throw ValidationException('${error.message}');
    }
  }

  @override
  Future<SpaceFolder> create(
    String workspaceId,
    String userId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) => createWithId(
    workspaceId,
    userId,
    id: const Uuid().v4(),
    name: name,
    icon: icon,
    color: color,
  );

  /// [create] with a chosen [id]. Returns the folder, or throws a
  /// [ValidationException] when a folder with that id exists.
  Future<SpaceFolder> createWithId(
    String workspaceId,
    String userId, {
    required String id,
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) async {
    await _requireMember(workspaceId, userId);
    final now = _now().toUtc();
    final folder = _validated(
      () => SpaceFolder(
        id: id,
        workspaceId: workspaceId,
        name: name,
        icon: icon,
        color: color,
        createdByUserId: userId,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await _rebac.transaction(workspaceId, () async {
      final count = (await _folders.getForWorkspace(workspaceId)).length;
      if (count >= maxFolders) {
        throw const ValidationException(
          'This workspace has reached its folder limit ($maxFolders).',
        );
      }
      if (!await _folders.insert(folder)) {
        throw const ValidationException('A folder with this id exists.');
      }
      // The row and its owner land together: a folder with no tuple would be
      // one nobody but an admin could ever reach.
      await _rebac.writeTuple(
        RebacTuple(
          workspaceId: workspaceId,
          object: RebacObject.spaceFolder(folder.id),
          relation: 'owner',
          subject: RebacSubject.user(userId),
          grantedBy: RebacSubject.user(userId).canonical,
          createdAt: now,
        ),
      );
    });
    return folder;
  }

  @override
  Future<SpaceFolder> update(
    String workspaceId,
    String userId,
    String folderId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) async {
    await _requireMember(workspaceId, userId);
    final current = await _requireFolder(workspaceId, userId, folderId, 'edit');
    final updated = _validated(
      () => current.restyled(
        name: name,
        icon: icon,
        color: color,
        at: _now().toUtc(),
      ),
    );
    await _folders.update(updated);
    return updated;
  }

  @override
  Future<void> delete(
    String workspaceId,
    String userId,
    String folderId,
  ) async {
    await _requireMember(workspaceId, userId);
    await _requireFolder(workspaceId, userId, folderId, 'delete');
    await _folders.delete(workspaceId, folderId);
  }

  /// Turns one folder of a person's retired sidebar preference into a private
  /// folder they own, keeping its [id], and files in it the [spaceIds] the
  /// filing rule allows: a space that exists here, that they can read, that
  /// no folder holds yet, and that is open to the workspace or theirs to
  /// share. The rest are left unfiled and counted.
  ///
  /// A boot-time pass with nobody signed in, so the space's own grant decides
  /// and no forge is asked: the folder is private to the same person, and it
  /// reaches nobody else until they share it.
  Future<({bool adopted, int filed, int skipped})> adoptPersonalFolder(
    String workspaceId,
    String userId, {
    required String id,
    required String name,
    required List<String> spaceIds,
  }) async {
    if (id.isEmpty || !await _isMember(workspaceId, userId)) {
      return (adopted: false, filed: 0, skipped: spaceIds.length);
    }
    final trimmed = name.trim();
    final existing = await _folders.getById(workspaceId, id);
    if (existing == null) {
      await createWithId(
        workspaceId,
        userId,
        id: id,
        name: trimmed.isEmpty
            ? 'Folder'
            : trimmed.length > SpaceFolder.maxNameLength
            ? trimmed.substring(0, SpaceFolder.maxNameLength)
            : trimmed,
        icon: null,
        color: SpaceFolderColor.neutral,
      );
    } else if (existing.createdByUserId != userId) {
      // Someone else's folder took this id first.
      return (adopted: false, filed: 0, skipped: spaceIds.length);
    }
    var filed = 0;
    var skipped = 0;
    for (final spaceId in spaceIds.toSet()) {
      final space = await _messaging.getSpaceById(workspaceId, spaceId);
      final object = RebacObject.space(spaceId);
      if (space == null ||
          space.workspaceId != workspaceId ||
          !await _can(workspaceId, userId, object, 'view')) {
        skipped++;
        continue;
      }
      final tuples = await _rebac.tuplesForObject(workspaceId, object);
      final alreadyFiled = tuples.any((t) => t.relation == 'folder');
      final open = tuples.any(
        (t) =>
            t.subject.type == 'workspace' &&
            t.subject.id == workspaceId &&
            t.subject.relation == 'member',
      );
      if (alreadyFiled ||
          (!open && !await _can(workspaceId, userId, object, 'share'))) {
        skipped++;
        continue;
      }
      await _rebac.replaceRelation(
        workspaceId,
        object,
        'folder',
        RebacSubject.spaceFolder(id),
        grantedBy: RebacSubject.user(userId).canonical,
        createdAt: _now().toUtc(),
      );
      filed++;
    }
    return (adopted: true, filed: filed, skipped: skipped);
  }

  /// The folder [spaceId] is filed in, or null.
  Future<String?> folderOf(String workspaceId, String spaceId) async {
    for (final tuple in await _rebac.tuplesForObject(
      workspaceId,
      RebacObject.space(spaceId),
    )) {
      if (tuple.relation == 'folder' && tuple.subject.type == 'space_folder') {
        return tuple.subject.id;
      }
    }
    return null;
  }

  @override
  Future<void> moveSpace(
    String workspaceId,
    String userId,
    String spaceId,
    String? folderId, {
    required bool keepAudience,
  }) async {
    await _requireMember(workspaceId, userId);
    final space = await _messaging.getSpaceById(workspaceId, spaceId);
    if (space == null || space.workspaceId != workspaceId) {
      throw const NotFoundException('Space not found');
    }
    // The space's whole read gate, so filing never confirms a space the
    // caller could not open.
    await _requireSpace(workspaceId, userId, spaceId);

    final object = RebacObject.space(spaceId);
    final tuples = await _rebac.tuplesForObject(workspaceId, object);
    String? current;
    var open = false;
    for (final tuple in tuples) {
      if (tuple.relation == 'folder' && tuple.subject.type == 'space_folder') {
        current = tuple.subject.id;
      } else if (tuple.subject.type == 'workspace' &&
          tuple.subject.id == workspaceId &&
          tuple.subject.relation == 'member') {
        open = true;
      }
    }
    if (current == folderId) {
      return;
    }
    final canShare = await _can(workspaceId, userId, object, 'share');
    if (folderId != null) {
      await _requireFolder(workspaceId, userId, folderId, 'edit');
    }
    // Taking a space out of a folder: whoever may edit that folder, or
    // whoever may share the space.
    if (current != null &&
        !canShare &&
        !await _can(
          workspaceId,
          userId,
          RebacObject.spaceFolder(current),
          'edit',
        )) {
      throw const AuthException(
        'This space is filed in a folder you cannot change',
        code: SpaceFolderRefusals.locked,
      );
    }
    // A folder's grants reach what it holds. For a space every member already
    // reads, a move changes nobody's access. For any other space it adds or
    // removes readers, which is sharing the space.
    if (!open) {
      if (keepAudience) {
        throw const AuthException(
          'Moving this space would change who can read it. A person has to '
          'make this move in Control Center.',
          code: SpaceFolderRefusals.needsPerson,
        );
      }
      if (!canShare) {
        throw const AuthException(
          'Only someone who can share this space can file it',
          code: SpaceFolderRefusals.needsShare,
        );
      }
    }
    await _rebac.transaction(workspaceId, () async {
      // Re-read inside the write: the folder may have been deleted since the
      // check, and a tuple naming a missing folder would grant nothing but
      // would hide the space from every folder list.
      if (folderId != null &&
          await _folders.getById(workspaceId, folderId) == null) {
        throw const AuthException(
          'You cannot change this folder',
          code: SpaceFolderRefusals.denied,
        );
      }
      await _rebac.replaceRelation(
        workspaceId,
        object,
        'folder',
        folderId == null ? null : RebacSubject.spaceFolder(folderId),
        grantedBy: RebacSubject.user(userId).canonical,
        createdAt: _now().toUtc(),
      );
    });
  }
}
