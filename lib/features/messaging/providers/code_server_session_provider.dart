import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/server_owner_required.dart';
import 'package:cc_domain/features/ide/domain/code_server_session.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/settings/providers/editor_preferences_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Resolved code-server session for one conversation worktree, fetched from the
/// connected `cc_server` via the `codeServer.open` op. The server spawns (or
/// reuses) a loopback-bound code-server on the conversation's isolated CoW
/// worktree and returns an app-relative proxy URL plus its readiness.
///
/// Requests carry the active workspace explicitly; the server validates
/// workspace, space and device ownership. Disposing the last view releases its
/// server reference, including when an in-flight open completes after disposal.
class CodeServerSessionRequest {
  /// Creates a [CodeServerSessionRequest].
  const CodeServerSessionRequest({
    required this.spaceId,
    this.repoId,
    this.path,
    this.line,
  });

  /// The conversation whose isolated worktree code-server should open.
  final String spaceId;

  /// The repo whose worktree to open (the conversation may hold several). Null
  /// lets the server pick the first linked worktree for the conversation.
  final String? repoId;

  /// Optional file to deep-link open first inside code-server.
  final String? path;

  /// Optional 1-based line to reveal in the deep-linked file (best-effort).
  final int? line;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CodeServerSessionRequest &&
          spaceId == other.spaceId &&
          repoId == other.repoId &&
          path == other.path &&
          line == other.line;

  @override
  int get hashCode => Object.hash(spaceId, repoId, path, line);
}

/// The resolved code-server handle: an app-relative proxy path and readiness.
@immutable
class CodeServerSessionResult {
  /// Creates a [CodeServerSessionResult].
  const CodeServerSessionResult({
    required this.sessionId,
    required this.url,
    required this.status,
  });

  /// The capability token authorizing `/proxy/vscode/<sessionId>/`.
  final String sessionId;

  /// App-relative proxy URL (`/proxy/vscode/<sid>/`) — embeds inline on every
  /// tier; same-origin to the web bundle and to the desktop-served bundle.
  final String url;

  /// Server-side readiness (spinner while installing, card when unavailable).
  final CodeServerStatus status;
}

/// Resolves a code-server session for the given request over the connected server.
///
/// Falls back to [CodeServerStatus.unavailable] when the op is unknown (the
/// host doesn't run code-server) so the pane can render guidance instead of an
/// error trace.
final codeServerSessionProvider = FutureProvider.autoDispose
    .family<CodeServerSessionResult, CodeServerSessionRequest>((
      ref,
      request,
    ) async {
      final client = ref.watch(rpcClientProvider);
      final workspaceId = ref.watch(activeWorkspaceIdProvider);
      if (workspaceId == null) {
        throw StateError('An editor requires an active workspace.');
      }
      var disposed = false;
      String? sessionId;
      Future<void> release() async {
        final id = sessionId;
        sessionId = null;
        if (id == null || id.isEmpty) {
          return;
        }
        try {
          await client.call('codeServer.close', {
            'workspace_id': workspaceId,
            'session_id': id,
          });
        } on Exception {
          // Cleanup cannot be sent after connection teardown.
        }
      }

      ref.onDispose(() {
        disposed = true;
        unawaited(release());
      });
      // Push the editor auto-save preference on every open. Read (not watch): a
      // preference change must NOT re-resolve — and thus flash/reload — an already
      // open editor. The change still takes effect the next time any editor tab
      // opens, because the server rewrites settings.json on every open (reuse path
      // included) and VS Code hot-reloads it for the whole worktree's windows.
      final autoSave = ref.read(editorAutoSaveModeProvider).wireValue;
      // Owner-only on the server: a refusal surfaces typed
      // (ServerOwnerRequiredException), never as a raw RPC error.
      final Map<String, dynamic> data;
      try {
        data = await client.call('codeServer.open', {
          'workspace_id': workspaceId,
          'space_id': request.spaceId,
          if (request.repoId != null) 'repo_id': request.repoId!,
          if (request.path != null) 'path': request.path!,
          if (request.line != null && request.line! > 0) 'line': request.line!,
          'auto_save': autoSave,
        });
      } on RemoteRpcException catch (e) {
        throw serverOwnerRequiredFromRpc(
              code: e.code,
              message: e.message,
              data: e.data,
            ) ??
            e;
      }
      sessionId = data['session_id'] as String?;
      if (disposed) {
        unawaited(release());
      }
      final statusName = data['status'] as String? ?? 'ready';
      CodeServerStatus status;
      switch (statusName) {
        case 'installing':
          status = CodeServerStatus.installing;
          break;
        case 'unavailable':
          status = CodeServerStatus.unavailable;
          break;
        default:
          status = CodeServerStatus.ready;
      }
      return CodeServerSessionResult(
        sessionId: data['session_id'] as String? ?? '',
        url: data['url'] as String? ?? '',
        status: status,
      );
    });

/// A server-pushed "open this file as a new app tab" request originating INSIDE
/// the embedded editor (the bundled bridge extension reports a file the user
/// navigated to). Carries a worktree-relative [path] and the `(repoId)` context.
@immutable
class CodeServerOpenEvent {
  /// Creates a [CodeServerOpenEvent].
  const CodeServerOpenEvent({
    required this.repoId,
    required this.path,
    this.line,
    this.windowId,
  });

  /// The repo whose worktree hosts the file (may be empty → server picks first).
  final String repoId;

  /// The file to open, RELATIVE to the worktree root.
  final String path;

  /// Best-effort 0-based go-to line, or null.
  final int? line;

  /// The bridge id of the editor window that navigated (null when the bridge
  /// names none), so the file's tab opens in the pane holding that window.
  final String? windowId;
}

/// Streams the embedded editor's in-editor open-file requests for the given
/// space id (reported by the bridge extension via `codeServer.watchOpenRequests`). The
/// IDE layout listens and opens a fresh code-server tab per event, so navigating
/// the editor spawns an app tab instead of swapping the current tab's file.
///
/// On a server that doesn't host the op (no code-server), the subscription
/// errors — the layout's listener simply ignores the error state.
final codeServerOpenRequestsProvider = StreamProvider.autoDispose
    .family<CodeServerOpenEvent, String>((ref, spaceId) {
      final client = ref.watch(rpcClientProvider);
      return client
          .subscribe('codeServer.watchOpenRequests', {'space_id': spaceId})
          .map(
            (m) => CodeServerOpenEvent(
              repoId: m['repo_id'] as String? ?? '',
              path: m['path'] as String? ?? '',
              line: (m['line'] as num?)?.toInt(),
              windowId: m['window_id'] as String?,
            ),
          );
    });

/// A server-pushed "this file's unsaved (dirty) state changed" event from the
/// embedded editor's bridge extension. The IDE layout keys it to the matching
/// app tab (by `(repoId, path)`) to show/hide the unsaved-changes dot.
@immutable
class CodeServerDirtyEvent {
  /// Creates a [CodeServerDirtyEvent].
  const CodeServerDirtyEvent({
    required this.repoId,
    required this.path,
    required this.dirty,
  });

  /// The repo whose worktree hosts the file (may be empty → server picked first).
  final String repoId;

  /// The file whose dirty state changed, RELATIVE to the worktree root.
  final String path;

  /// True when the file now has unsaved changes; false when it became clean.
  final bool dirty;
}

/// Streams the embedded editor's per-file dirty-state changes for the given
/// space (reported by the bridge extension via `codeServer.watchDirtyState`).
/// The IDE layout listens and toggles the matching tab's unsaved-changes dot.
///
/// On a server that doesn't host the op (no code-server), the subscription
/// errors — the layout's listener simply ignores the error state.
final codeServerDirtyStateProvider = StreamProvider.autoDispose
    .family<CodeServerDirtyEvent, String>((ref, spaceId) {
      final client = ref.watch(rpcClientProvider);
      return client
          .subscribe('codeServer.watchDirtyState', {'space_id': spaceId})
          .map(
            (m) => CodeServerDirtyEvent(
              repoId: m['repo_id'] as String? ?? '',
              path: m['path'] as String? ?? '',
              dirty: m['dirty'] == true,
            ),
          );
    });

/// Warms the workspace's single code-server daemon in the background (without
/// spawning a WebView or language server). Best-effort: ignores `opUnknown`,
/// owner refusal, or transport failures.
Future<void> warmCodeServerWorkspace(
  RemoteRpcClient rpcClient, {
  required String workspaceId,
  required String autoSave,
}) async {
  try {
    await rpcClient.call('codeServer.warm', {
      'workspace_id': workspaceId,
      'auto_save': autoSave,
    });
  } catch (_) {
    // opUnknown, owner-only refusal, or transient disconnect: best-effort.
  }
}

/// Asks the server to save a dirty worktree-relative [path] to disk by relaying
/// a save command to the embedded editor (the only holder of the unsaved
/// buffer). Backs the app's "Save" tab-close choice. Returns true when the
/// editor acked the save (or best-effort on timeout); false when there is no
/// running session or the op is unavailable.
Future<bool> saveCodeServerFile(
  RemoteRpcClient rpcClient, {
  required String spaceId,
  String? repoId,
  required String path,
}) async {
  try {
    final data = await rpcClient.call('codeServer.saveFile', {
      'space_id': spaceId,
      if (repoId != null && repoId.isNotEmpty) 'repo_id': repoId,
      'path': path,
    });
    return data['saved'] == true;
  } catch (_) {
    // A server without code-server (opUnknown) or a transport hiccup — treat as
    // "couldn't save"; the caller decides whether to still close the tab.
    return false;
  }
}

/// Asks the editor window [windowId] (its bridge id) to show the
/// worktree-relative [path], revealing the 1-based [line] when given. Backs a
/// shared editor window following the app's tab switches. Best-effort: a server
/// without code-server or a dropped call leaves the window on its old file.
Future<void> openCodeServerFile(
  RemoteRpcClient rpcClient, {
  required String spaceId,
  String? repoId,
  required String windowId,
  required String path,
  int? line,
}) async {
  try {
    await rpcClient.call('codeServer.openFile', {
      'space_id': spaceId,
      if (repoId != null && repoId.isNotEmpty) 'repo_id': repoId,
      'window_id': windowId,
      'path': path,
      if (line != null && line > 0) 'line': line,
    });
  } catch (_) {
    // opUnknown (no code-server) or a transport hiccup: nothing to switch.
  }
}

/// Closes the worktree-relative [path] in the worktree's editor windows after
/// its app tab closed; [revert] first discards unsaved edits (the close
/// prompt's "Don't save"). Best-effort, like [openCodeServerFile].
Future<void> closeCodeServerFile(
  RemoteRpcClient rpcClient, {
  required String spaceId,
  String? repoId,
  required String path,
  bool revert = false,
}) async {
  try {
    await rpcClient.call('codeServer.closeFile', {
      'space_id': spaceId,
      if (repoId != null && repoId.isNotEmpty) 'repo_id': repoId,
      'path': path,
      if (revert) 'revert': true,
    });
  } catch (_) {
    // opUnknown (no code-server) or a transport hiccup: nothing to close.
  }
}
