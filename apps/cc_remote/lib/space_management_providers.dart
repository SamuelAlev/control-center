import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/autonomy_level.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_activity.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Server mutations used by the space management form. The server remains the
/// authority for membership, repo selection, and autonomy policy.
class SpaceManagementCommands {
  SpaceManagementCommands(this.client);

  final RemoteRpcClient client;

  Future<String> create(
    String workspaceId,
    String name, {
    required Mode mode,
    required List<String>? repoIds,
    required Map<String, String> repoBranches,
  }) async {
    final space = await RemoteMessagingDispatch(client).createSpace(
      workspaceId,
      name,
      mode: mode,
      repoIds: repoIds,
      repoBranches: repoBranches,
    );
    return space.id;
  }

  /// [standing] is the space's standing conversation as the form loaded it
  /// (null: none opened yet); [mode] is set on it, opening it first when the
  /// space has none and [mode] is not the chat it would start in.
  Future<void> save(
    String workspaceId,
    SpaceDto space, {
    required String name,
    required Conversation? standing,
    required Mode mode,
    required List<String>? repoIds,
    required List<String>? originalRepos,
    required bool Function() stillCurrent,
  }) async {
    final dispatch = RemoteMessagingDispatch(client);
    if (space.name != name) {
      await dispatch.updateSpaceName(workspaceId, space.id, name);
    }
    if (!stillCurrent()) return;
    if ((standing?.mode ?? Mode.chat) != mode) {
      final conversations = RpcConversationRepository(client);
      final target =
          standing ??
          await conversations.ensure(
            workspaceId: workspaceId,
            spaceId: space.id,
          );
      await conversations.setMode(
        workspaceId: workspaceId,
        conversationId: target.id,
        mode: mode,
      );
    }
    if (!stillCurrent()) return;
    if (originalRepos == null
        ? repoIds != null
        : repoIds == null ||
              originalRepos.length != repoIds.length ||
              !originalRepos.toSet().containsAll(repoIds)) {
      await dispatch.setSpaceRepos(workspaceId, space.id, repoIds);
    }
  }

  Future<void> addHuman(String workspaceId, String spaceId, String id) async {
    await client.call('messaging.addUserParticipant', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      'user_id': id,
    });
  }

  /// Adds or removes the person [userId] as a participant of [spaceId].
  Future<void> changeParticipant(
    String workspaceId,
    String spaceId,
    String userId, {
    required bool add,
  }) async {
    if (add) {
      await addHuman(workspaceId, spaceId, userId);
    } else {
      await RemoteMessagingDispatch(
        client,
      ).removeParticipant(workspaceId, spaceId, userId);
    }
  }

  Future<void> archive(String workspaceId, SpaceDto space) =>
      space.archivedAt == null
      ? RemoteMessagingDispatch(client).archiveSpace(workspaceId, space.id)
      : RemoteMessagingDispatch(client).unarchiveSpace(workspaceId, space.id);

  /// Sets the space's autonomy dial, or clears it with null (the server's
  /// default applies then). Workspace admins only.
  Future<void> autonomy(
    String workspaceId,
    String spaceId,
    AutonomyLevel? level,
  ) => RpcSpaceAutonomyRepository(
    client,
  ).set(workspaceId: workspaceId, spaceId: spaceId, level: level);
}

/// One server aggregate subscription per active workspace, never per list row.
final remoteSpaceActivityProvider = StreamProvider.autoDispose
    .family<List<SpaceActivity>, String>((ref, workspaceId) {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != workspaceId ||
          client == null) {
        return const Stream.empty();
      }
      return RemoteMessagingRepository(client)
          .watchSpaceActivity(workspaceId: workspaceId)
          .map(
            (rows) => [for (final row in rows) ?SpaceActivity.fromJson(row)],
          );
    });

/// The person's read cursors across the workspace's conversations, keyed by
/// conversation id. A missing cursor means they never read that
/// conversation; a space is unread when one of its conversations is.
final remoteConversationReadsProvider = StreamProvider.autoDispose
    .family<Map<String, FeedPosition>, String>((ref, workspaceId) {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != workspaceId ||
          client == null) {
        return const Stream.empty();
      }
      return RpcConversationReadRepository(
        client,
      ).watchUserConversationReads(workspaceId, '');
    });

/// Single run subscription for the list, filtered before any UI receives rows.
final remoteRunningSpacesProvider = StreamProvider.autoDispose
    .family<Set<String>, String>((ref, workspaceId) {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != workspaceId ||
          client == null) {
        return const Stream.empty();
      }
      return RemoteAgentRunLogRepository(client)
          .watchActiveByWorkspace(workspaceId)
          .map(
            (runs) => {
              for (final run in runs)
                if (run.spaceId != null) run.spaceId!,
            },
          );
    });

/// Scoped list of participant identities, watched only while managing a space.
final remoteSpaceParticipantsProvider = StreamProvider.autoDispose
    .family<List<SpaceParticipantDto>, (String, String)>((ref, key) {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != key.$1 ||
          client == null) {
        return const Stream.empty();
      }
      return RemoteMessagingRepository(
        client,
      ).watchParticipants(key.$1, key.$2);
    });

/// The space's standing conversation (its oldest active one that is no
/// thread), or null when none has been opened yet. Mode belongs to a
/// conversation; this is the one the space form's mode names.
final remoteSpaceStandingConversationProvider = FutureProvider.autoDispose
    .family<Conversation?, (String, String)>((ref, key) async {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != key.$1 ||
          client == null) {
        return null;
      }
      final conversations = await RpcConversationRepository(
        client,
      ).listForSpace(workspaceId: key.$1, spaceId: key.$2);
      return conversations
          .where((c) => !c.isArchived && !c.isThread && !c.isChild)
          .firstOrNull;
    });

/// Repo selection is tri-state: null inherits all; [] explicitly selects none.
final remoteSpaceReposProvider = FutureProvider.autoDispose
    .family<List<String>?, (String, String)>((ref, key) async {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != key.$1 ||
          client == null) {
        return null;
      }
      return RemoteMessagingDispatch(client).getSpaceRepos(key.$1, key.$2);
    });

/// Read-only persisted base branches of an existing space's linked repos.
final remoteSpaceBranchesProvider = FutureProvider.autoDispose
    .family<Map<String, String>, (String, String)>((ref, key) async {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != key.$1 ||
          client == null) {
        return {};
      }
      final data = await client.call('messaging.getSpaceRepoBranches', {
        'workspace_id': key.$1,
        'space_id': key.$2,
      });
      return (data['branches'] as Map? ?? const {}).cast<String, String>();
    });

/// The space's autonomy dial, one level for every run in the space; null
/// when unset (the server's default applies).
final remoteSpaceAutonomyProvider = StreamProvider.autoDispose
    .family<AutonomyLevel?, (String, String)>((ref, key) {
      final client = ref.watch(rpcClientProvider).value;
      if (ref.watch(activeWorkspaceIdProvider).value != key.$1 ||
          client == null) {
        return const Stream.empty();
      }
      return RpcSpaceAutonomyRepository(
        client,
      ).watch(workspaceId: key.$1, spaceId: key.$2);
    });

/// Branch suggestions for linked repositories in the active workspace, from
/// each repo's own forge.
final remoteRepoBranchesProvider = FutureProvider.autoDispose
    .family<List<String>, (String, String, String)>((ref, key) async {
      final client = ref.watch(rpcClientProvider).value;
      if (client == null ||
          ref.watch(activeWorkspaceIdProvider).value != key.$1) {
        return [];
      }
      final data = await client.call('forge.repoBranches', {
        'workspace_id': key.$1,
        'owner': key.$2,
        'repo': key.$3,
      });
      return (data['branches'] as List? ?? const [])
          .whereType<String>()
          .toList();
    });

/// Members eligible to be invited to a space in the active workspace.
final remoteSpaceMembersProvider = StreamProvider.autoDispose
    .family<List<WorkspaceMemberDto>, String>((ref, workspaceId) {
      final client = ref.watch(rpcClientProvider).value;
      if (client == null ||
          ref.watch(activeWorkspaceIdProvider).value != workspaceId) {
        return const Stream.empty();
      }
      return RemoteIdentityRepository(client).watchMembers(workspaceId);
    });
