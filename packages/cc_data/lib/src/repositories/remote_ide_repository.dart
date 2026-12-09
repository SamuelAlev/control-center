import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Drives the server host's editor / IDE capabilities over the RPC client.
///
/// Editors and PR worktrees live on the SERVER's machine (the desktop
/// in-process host, or a desktop-hosted server). Mirrors the
/// `ide.detectEditors` + `ide.openPrInEditor` ops in the host catalog. A
/// headless server registers neither op, so [detectEditors] returns an empty
/// list there and the open-in-IDE button hides itself — exactly like the
/// desktop button on an unsupported platform. All three ops are the server
/// owner's: anyone else is refused `server_owner_required`.
class RemoteIdeRepository {
  /// Creates a [RemoteIdeRepository] over [_client].
  RemoteIdeRepository(this._client);

  final RemoteRpcClient _client;

  /// The editors the server host can launch, each flagged installed. Returns an
  /// empty list when the host exposes no editor capability (a headless server).
  Future<List<IdeEditor>> detectEditors() async {
    try {
      final data = await _client.call('ide.detectEditors', const {});
      return ((data['editors'] as List?) ?? const [])
          .whereType<Map<Object?, Object?>>()
          .map((e) => _editor(e.cast<String, dynamic>()))
          .toList();
    } on RemoteRpcException catch (e) {
      // Absent on a headless host (default-deny → opUnknown): treat as "no
      // editors available" rather than surfacing an error to the UI.
      if (e.code == RpcErrorCodes.opUnknown) {
        return const [];
      }
      rethrow;
    }
  }

  /// Opens the conversation worktree for [repoId] in [editorId] on the host.
  /// The server resolves the path; the client never names a directory.
  Future<void> openSpaceWorktree({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String editorId,
  }) async {
    await _client.call('ide.openSpaceWorktree', {
      'workspace_id': workspaceId,
      'space_id': spaceId,
      'repo_id': repoId,
      'editor_id': editorId,
    });
  }

  /// Resolves PR #[prNumber]'s space worktree on the server (creating +
  /// provisioning it if needed — the SAME worktree the in-app workbench edits,
  /// not a separate checkout) and opens it in the editor [editorId] on the host's
  /// display.
  Future<void> openPrInEditor({
    required String repoFullName,
    required int prNumber,
    required String prExternalId,
    required String editorId,
    String? repoId,
    String title = '',
  }) async {
    await _client.call('ide.openPrInEditor', {
      'repo_full_name': repoFullName,
      'pr_number': prNumber,
      'pr_external_id': prExternalId,
      'editor_id': editorId,
      'repo_id': ?repoId,
      if (title.isNotEmpty) 'title': title,
    });
  }

  IdeEditor _editor(Map<String, dynamic> w) => IdeEditor(
    id: w['id'] as String? ?? '',
    displayName: w['display_name'] as String? ?? '',
    installed: w['installed'] as bool? ?? false,
  );
}
