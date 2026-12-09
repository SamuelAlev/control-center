import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_persistence/database/global/global_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/repositories/dao_space_folder_repository.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/catalog/space_folder_conversion.dart';
import 'package:cc_server_core/src/catalog/space_folder_service.dart';

/// Builds the sidebar folder service: one set of rules for the catalog's ops
/// and the agents' tools, reading spaces through the same gate ([spaceData])
/// as the space list. Before returning it converts, once per server and
/// before any listener opens, the folders people kept as a personal
/// preference into private workspace folders they own.
Future<SpaceFolderService> startSpaceFolders({
  required WorkspaceDatabaseManager workspaceDbs,
  required GlobalDatabase globalDb,
  required RebacRepository rebac,
  required RebacEngine engine,
  required MessagingRepository messaging,
  required Future<bool> Function(String workspaceId, String userId) isMember,
  required PrDataGate spaceData,
  required void Function(String message) log,
}) async {
  final service = SpaceFolderService(
    folders: DaoSpaceFolderRepository(workspaceDbs),
    rebac: rebac,
    engine: engine,
    messaging: messaging,
    isMember: isMember,
    hiddenSpaces: spaceData.hiddenSpaces,
    watchHiddenSpaces: spaceData.watchHiddenSpaces,
    requireSpace: spaceData.requireSpace,
  );
  // CROSS-WORKSPACE BY DESIGN: the retired preference rows live in the global
  // database, one per person and workspace, and each is converted inside the
  // workspace its key names.
  await PersonalSpaceFolderConversion(
    global: globalDb,
    folders: service,
    liveWorkspaceIds: workspaceDbs.liveWorkspaceIds,
    log: log,
  ).run();
  return service;
}
