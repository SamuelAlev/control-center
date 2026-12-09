import 'package:cc_domain/cc_domain.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Reads/mutates pipeline templates over the RPC client instead of a local
/// database.
///
/// Backs the web build and the desktop in REMOTE mode. Workspace-scoped calls
/// take no `workspaceId` argument here because `RemoteRpcClient` injects its
/// `activeWorkspaceId` as `workspace_id` into any call that does not already
/// name one (a CLIENT-side default — the server holds no session workspace).
/// The server then
/// enforces that any template read/written/deleted belongs to that workspace.
/// Mirrors the `pipeline_template.*` ops + the
/// `pipeline_template.watchForWorkspace` subscription in the host catalog.
class RemotePipelineTemplateRepository {
  /// Creates a [RemotePipelineTemplateRepository] over [_client].
  RemotePipelineTemplateRepository(this._client);

  final RemoteRpcClient _client;

  /// Live templates for [workspaceId] — a fresh snapshot on every change,
  /// built-ins first then alpha.
  Stream<List<PipelineTemplateDto>> watchForWorkspace(String workspaceId) =>
      _client
          .subscribe('pipeline_template.watchForWorkspace', {
            'workspace_id': workspaceId,
          })
          .map(_templates);

  /// One-shot fetch of every template in the bound workspace.
  Future<List<PipelineTemplateDto>> forWorkspace() async {
    final data = await _client.call('pipeline_template.forWorkspace', const {});
    return _templates(data);
  }

  /// A single template by id (scoped by the `workspace_id` the request carries), or
  /// null when it does not exist.
  Future<PipelineTemplateDto?> getById(String templateId) async {
    final data = await _client.call('pipeline_template.getById', {
      'template_id': templateId,
    });
    final template = data['template'];
    return template is Map
        ? PipelineTemplateDto.fromJson(template.cast<String, dynamic>())
        : null;
  }

  /// Inserts or replaces [template] (the host owns persistence + validation +
  /// version bumping).
  Future<void> upsert(PipelineTemplateDto template) =>
      _client.call('pipeline_template.upsert', {'template': template.toJson()});

  /// Deletes a template by id in the bound workspace. Returns the number of
  /// rows removed.
  Future<int> deleteById(String templateId) async {
    final data = await _client.call('pipeline_template.deleteById', {
      'template_id': templateId,
    });
    return (data['deleted'] as num?)?.toInt() ?? 0;
  }

  List<PipelineTemplateDto> _templates(Map<String, dynamic> data) =>
      ((data['templates'] as List?) ?? const [])
          .whereType<Map<Object?, Object?>>()
          .map((t) => PipelineTemplateDto.fromJson(t.cast<String, dynamic>()))
          .toList();
}
