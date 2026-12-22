import 'package:cc_domain/core/domain/entities/user_activity_entry.dart';
import 'package:cc_domain/core/domain/repositories/user_activity_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:uuid/uuid.dart';

/// The one rule by which a workspace gets its default run settings
/// ([defaultRunSettingsSettingKey]) when it has none: the first write wins
/// ([WorkspaceSettingFirstWrite.setIfAbsent], one transaction) and a default
/// once set is never replaced here.
///
/// Two writers use it: the server's seeding ([seed]: workspace creation, an
/// upgrade, only on settings that can run now), and the pick of a member who
/// may post in the space, on a root conversation, through any op
/// ([adoptPick]: `conversation.setRunSettings`, `conversation.create`,
/// `dispatch.dispatchAgent`), recorded in the audit trail as
/// [auditAction] by that member (not an admin's `workspace_settings.set`).
/// A child conversation's or a thread's settings never become the default,
/// nor does anything a model chooses.
class WorkspaceDefaultRunSettings {
  /// Creates a [WorkspaceDefaultRunSettings].
  WorkspaceDefaultRunSettings({
    required this._store,
    this._activity,
    this._listed,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final WorkspaceSettingFirstWrite _store;
  final UserActivityRepository? _activity;
  final DateTime Function() _clock;

  /// Whether a lane of a workspace itself lists settings now
  /// (`RunModelCatalog.isListed`). Without it no pick is adopted: a pick is
  /// accepted on a lane whose list is unknown (a failed probe), and such a
  /// pick must not become every member's default.
  final Future<bool> Function(String workspaceId, RunSettings settings)?
  _listed;

  /// The audit action of a member's pick that became the default: the
  /// member's own action through op `details.via`, not an admin write.
  static const String auditAction = 'workspace_settings.adoptFirstPick';

  /// Stores [settings] as [workspaceId]'s default unless it has one; whether
  /// they were stored. For the server's own seeding: not audited.
  Future<bool> seed(String workspaceId, RunSettings settings) =>
      _store.setIfAbsent(
        workspaceId,
        defaultRunSettingsSettingKey,
        encodeRunSettingsSetting(settings),
      );

  /// [userId]'s pick of [settings] (checked runnable by the caller, as is
  /// that [userId] may post in the conversation's space) on [conversation],
  /// through op [via] from [deviceId]: the default of a workspace that has
  /// none, unless [conversation] is a child or a thread, or its lane does
  /// not itself list [settings] now ([_listed]: the seeder's rule, never a
  /// pick on a lane whose list is unknown). Whether it became the default.
  Future<bool> adoptPick({
    required String workspaceId,
    required RunSettings settings,
    required Conversation conversation,
    required String userId,
    required String deviceId,
    required String via,
  }) async {
    final listed = _listed;
    if (conversation.isChild ||
        conversation.isThread ||
        listed == null ||
        !await listed(workspaceId, settings) ||
        !await seed(workspaceId, settings)) {
      return false;
    }
    try {
      await _activity?.append(
        UserActivityEntry(
          id: const Uuid().v4(),
          workspaceId: workspaceId,
          userId: userId,
          deviceId: deviceId,
          action: auditAction,
          targetType: 'workspace_settings',
          targetId: defaultRunSettingsSettingKey,
          details: {
            'key': defaultRunSettingsSettingKey,
            'value': encodeRunSettingsSetting(settings),
            'via': via,
            'conversation_id': conversation.id,
          },
          createdAt: _clock(),
        ),
      );
    } on Object catch (e) {
      CcInfraLog.warning('audit append for the first default failed: $e');
    }
    return true;
  }
}
