import 'package:path/path.dart' as p;

/// Where the server owner puts a workspace's shell hooks: under the
/// server's data directory, outside every workspace's storage.
///
/// A workspace's storage is `<data dir>/<workspace id>` and a workspace id
/// starts with a letter or digit, so a folder named with a leading `_` can
/// never be one. The fs ops are confined to the workspace's own folder, a
/// repository may not point into the data directory, and every sandbox hides
/// the data directory, so no client op, run or member terminal can write
/// here. There is no op that writes it: the owner creates
/// `<data dir>/_agent_hooks/<workspace id>/hooks.json` and the scripts it
/// names by hand on the host. Every run of the workspace uses them.
const agentHooksFolderName = '_agent_hooks';

/// `<dataDir>/_agent_hooks`.
String agentHooksRoot(String dataDir) => p.join(dataDir, agentHooksFolderName);

/// The hook folder for runs in [workspaceId], under [root]; null when either
/// is missing or the id is not a single plain path segment.
String? agentHookFolder(String? root, {required String? workspaceId}) {
  if (root == null || root.isEmpty) {
    return null;
  }
  final segment = workspaceId;
  if (segment == null ||
      segment.isEmpty ||
      segment == '.' ||
      segment == '..' ||
      p.basename(segment) != segment ||
      segment.contains(r'\')) {
    return null;
  }
  return p.join(root, segment);
}
