import 'package:cc_domain/cc_domain.dart' show RepoOpKind;
import 'package:cc_domain/features/ide/domain/code_server_port.dart';
import 'package:cc_harness/cc_harness.dart' show ActionClass;
import 'package:cc_host/cc_host.dart';

/// Embedded editor navigation, warming, and session release. File operations
/// address the workspace's running code-server and return `{sent: bool}`, false
/// when none runs for the workspace. `codeServer.close` releases one
/// device-bound open reference. Like `codeServer.open`, every op is
/// server-owner only: the editor runs as the server's OS user.
///
/// Spread from `buildRemoteRpcCatalog` (under its `fullClientOnly` gate) so
/// the catalog freeze does not grow.
List<RepoOp> buildCodeServerFileOps({required CodeServerPort codeServer}) => [
  RepoOp(
    name: 'codeServer.warm',
    kind: RepoOpKind.mutate,
    actionClasses: const {ActionClass.processSpawn},
    serverAuthority: ServerAuthority.serverOwner,
    handler: (ctx) async {
      final status = await codeServer.warmWorkspace(
        workspaceId: ctx.workspaceId!,
        autoSave: ctx.args['auto_save'] as String? ?? 'afterDelay',
      );
      return {'status': status.name};
    },
  ),
  RepoOp(
    name: 'codeServer.close',
    kind: RepoOpKind.mutate,
    serverAuthority: ServerAuthority.serverOwner,
    requiredArgs: const ['workspace_id', 'session_id'],
    handler: (ctx) async {
      await codeServer.closeSession(
        workspaceId: ctx.workspaceId!,
        sessionId: ctx.args['session_id'] as String,
        deviceId: ctx.deviceId,
      );
      return {'ok': true};
    },
  ),
  // Switch the file one embedded editor window shows: a tab switch is an
  // `open` command to the bridge in that window (addressed by its
  // `window_id`) rather than a fresh VS Code boot.
  RepoOp(
    name: 'codeServer.openFile',
    kind: RepoOpKind.mutate,
    serverAuthority: ServerAuthority.serverOwner,
    requiredArgs: const ['space_id', 'window_id', 'path'],
    handler: (ctx) async {
      final line = ctx.args['line'];
      final sent = await codeServer.openFile(
        workspaceId: ctx.workspaceId!,
        spaceId: ctx.args['space_id'] as String,
        repoId: ctx.args['repo_id'] as String? ?? '',
        windowId: ctx.args['window_id'] as String,
        path: ctx.args['path'] as String,
        line: line is num ? line.toInt() : null,
      );
      return {'sent': sent};
    },
  ),
  // Close a file in the worktree's editor windows once its app tab closed,
  // discarding the unsaved buffer when `revert` is set (the close prompt's
  // "Don't save").
  RepoOp(
    name: 'codeServer.closeFile',
    kind: RepoOpKind.mutate,
    serverAuthority: ServerAuthority.serverOwner,
    requiredArgs: const ['space_id', 'path'],
    handler: (ctx) async {
      final sent = await codeServer.closeFile(
        workspaceId: ctx.workspaceId!,
        spaceId: ctx.args['space_id'] as String,
        repoId: ctx.args['repo_id'] as String? ?? '',
        path: ctx.args['path'] as String,
        revert: ctx.args['revert'] == true,
      );
      return {'sent': sent};
    },
  ),
];
