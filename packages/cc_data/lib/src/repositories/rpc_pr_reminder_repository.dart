import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_reminder_repository.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Decodes one `prReminders.*` reminder row.
PrReminder prReminderFromWire(Map<String, dynamic> w) => PrReminder(
  id: w['id'] as String,
  workspaceId: w['workspace_id'] as String,
  userId: w['user_id'] as String,
  forge: ForgeHost.fromWire(w['forge'] as String?),
  repoFullName: w['repo_full_name'] as String,
  prNumber: (w['pr_number'] as num).toInt(),
  prTitle: w['pr_title'] as String? ?? '',
  remindAt: DateTime.parse(w['remind_at'] as String),
  createdAt: DateTime.parse(w['created_at'] as String),
);

/// [PrReminderRepository] over the `prReminders.*` RPC ops. The server acts
/// for the session's person; no user id is ever sent.
class RpcPrReminderRepository implements PrReminderRepository {
  /// Creates the repository over [_client].
  RpcPrReminderRepository(this._client);

  final RemoteRpcClient _client;

  Map<String, dynamic> _target(
    String workspaceId,
    ForgeHost forge,
    String repoFullName,
    int prNumber,
  ) {
    final slash = repoFullName.lastIndexOf('/');
    return {
      'workspace_id': workspaceId,
      'forge': forge.wire,
      'owner': repoFullName.substring(0, slash < 0 ? 0 : slash),
      'repo': repoFullName.substring(slash + 1),
      'pr_number': prNumber,
    };
  }

  static PrReminder? _decode(Map<String, dynamic> data) {
    final row = data['reminder'];
    return row is Map ? prReminderFromWire(row.cast<String, dynamic>()) : null;
  }

  @override
  Future<PrReminder?> get({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async => _decode(
    await _client.call(
      'prReminders.get',
      _target(workspaceId, forge, repoFullName, prNumber),
    ),
  );

  @override
  Future<PrReminder> set({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
    required String prTitle,
    required DateTime remindAt,
  }) async {
    final stored = _decode(
      await _client.call('prReminders.set', {
        ..._target(workspaceId, forge, repoFullName, prNumber),
        'pr_title': prTitle,
        'remind_at': remindAt.toUtc().toIso8601String(),
      }),
    );
    if (stored == null) {
      throw const FormatException('prReminders.set returned no reminder');
    }
    return stored;
  }

  @override
  Future<void> cancel({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async {
    await _client.call(
      'prReminders.cancel',
      _target(workspaceId, forge, repoFullName, prNumber),
    );
  }
}
