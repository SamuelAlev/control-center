import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_client_repository.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One space of one workspace: the key of the space memory providers.
typedef SpaceMemoryRef = ({String workspaceId, String spaceId});

/// The live memory of a space as the signed-in person sees it
/// (`spaceMemory.watch`). Closes with its last listener.
final spaceMemoryProvider = StreamProvider.autoDispose
    .family<SpaceMemorySnapshot, SpaceMemoryRef>(
      (ref, key) => ref
          .watch(spaceMemoryRepositoryProvider)
          .watch(workspaceId: key.workspaceId, spaceId: key.spaceId),
    );

/// What a person can do to a space's memory. Every call goes to the server,
/// which decides; the live [spaceMemoryProvider] shows the result.
final spaceMemoryActionsProvider =
    Provider.family<SpaceMemoryActions, SpaceMemoryRef>(
      (ref, key) =>
          SpaceMemoryActions(ref.watch(spaceMemoryRepositoryProvider), key),
    );

/// The space memory actions of one space ([spaceMemoryActionsProvider]).
class SpaceMemoryActions {
  /// Creates the actions of [_key] over [_repository].
  const SpaceMemoryActions(this._repository, this._key);

  final SpaceMemoryClientRepository _repository;
  final SpaceMemoryRef _key;

  /// Saves [content] over [revision], the revision the person edited.
  Future<SpaceMemorySnapshot> save(String content, {required int revision}) =>
      _repository.save(
        workspaceId: _key.workspaceId,
        spaceId: _key.spaceId,
        content: content,
        revision: revision,
      );

  /// Attaches the ticket or document [refId].
  Future<SpaceMemorySnapshot> attach(
    SpaceMemoryAttachmentKind kind,
    String refId,
  ) => _repository.attach(
    workspaceId: _key.workspaceId,
    spaceId: _key.spaceId,
    kind: kind,
    refId: refId,
  );

  /// Detaches the ticket or document [refId].
  Future<SpaceMemorySnapshot> detach(
    SpaceMemoryAttachmentKind kind,
    String refId,
  ) => _repository.detach(
    workspaceId: _key.workspaceId,
    spaceId: _key.spaceId,
    kind: kind,
    refId: refId,
  );
}
