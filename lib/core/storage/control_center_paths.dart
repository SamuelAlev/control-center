import 'dart:io';

import 'package:cc_infra/cc_paths.dart';
import 'package:control_center/core/storage/app_support_path_provider.dart';

/// Single root for everything Control Center persists on disk.
///
/// The on-disk layout logic lives in cc_infra's [CcPaths] (Flutter-free, so
/// the headless server reuses it with its own root). lib supplies the
/// device-resolved app-support base via [AppSupportPathProvider] and exposes
/// the free functions below over it.
///
/// Layout under the root (see [CcPaths]): `global.db`, per-workspace
/// `<workspaceId>/workspace.db`, `mcp.json`, `rift.sqlite`, `models/`,
/// `grammars/`, `pipelines/<runId>/`, `meetings/<id>/`.
CcPaths get _paths => CcPaths(AppSupportPathProvider.realAppSupportDir.path);

/// The app-scoped storage root.
Future<Directory> controlCenterRootDir() => _paths.root();

/// Candidate absolute paths for the bundled echo-cancellation FFI library.
List<String> aecFfiDylibCandidatePaths() => _paths.aecFfiDylibCandidatePaths();

/// Restricts a persisted file/directory to its owner (0600/0700 on POSIX).
///
/// Forwarded from the cc_infra leaf this file already imports so client
/// storage code can protect private bytes without importing cc_infra itself
/// (the app's cc_infra import count is a frozen ratchet).
Future<void> protectOwnerOnly(String path, {required bool directory}) =>
    restrictToOwner(path, directory: directory);
