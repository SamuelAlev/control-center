import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart'
    show modelRefOf;
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_host/cc_host.dart' show CcHostLog, RepoOpContext;
import 'package:cc_infra/cc_infra.dart'
    show RunActorResolver, WorkspaceDefaultRunSettings;

/// Reads a `run_settings`-shaped argument (`{adapter_id, model_id,
/// effort?}`, the JSON of [RunSettings.toJson]).
///
/// JSON null is null (the argument clears what it sets). Anything else that
/// does not name an adapter and a model is refused with [code] as its
/// `data.kind`, never read as "no settings".
RunSettings? runSettingsArg(Object? raw, {required String code}) {
  if (raw == null) {
    return null;
  }
  RunSettings? settings;
  if (raw is Map) {
    try {
      settings = RunSettings.tryFromJson(raw.cast<String, dynamic>());
    } on Object {
      settings = null;
    }
  }
  return settings ??
      (throw ValidationException(
        'Run settings are {adapter_id, model_id, effort?}.',
        code: code,
      ));
}

/// The `run_settings` argument [raw] of a person's op, null when absent:
/// settings that are malformed, or that [workspaceId] cannot run
/// ([modelAvailable]), are refused with `run_settings_unavailable`.
Future<RunSettings?> runnableSettingsArg(
  Object? raw, {
  required String workspaceId,
  required Future<bool> Function(String workspaceId, RunSettings settings)
  modelAvailable,
}) async {
  final settings = runSettingsArg(raw, code: RunActorResolver.unavailableKind);
  if (settings != null && !await modelAvailable(workspaceId, settings)) {
    throw ValidationException(
      '${modelRefOf(settings)} is not a model this workspace can run.',
      code: RunActorResolver.unavailableKind,
    );
  }
  return settings;
}

/// A run a person's `dispatch.dispatchAgent` ([ctx]) started on [settings]
/// they picked (checked runnable) in the conversation [conversationId]
/// resolves to: the workspace's first default when that is a root
/// ([WorkspaceDefaultRunSettings.adoptPick], the rule and audit row of
/// `conversation.setRunSettings`). Called only once the run started, so a
/// refused dispatch sets nothing; a failure here is logged, never the op's.
Future<void> adoptDispatchPick(
  RepoOpContext ctx, {
  required ConversationRepository? conversations,
  required WorkspaceDefaultRunSettings defaults,
  required RunSettings settings,
  required Future<String> Function() conversationId,
}) async {
  if (conversations == null) {
    return;
  }
  final workspaceId = ctx.workspaceId!;
  try {
    final conversation = await conversations.getById(
      workspaceId: workspaceId,
      conversationId: await conversationId(),
    );
    if (conversation == null) {
      return;
    }
    await defaults.adoptPick(
      workspaceId: workspaceId,
      settings: settings,
      conversation: conversation,
      userId: ctx.userId,
      deviceId: ctx.deviceId,
      via: 'dispatch.dispatchAgent',
    );
  } on Object catch (e) {
    CcHostLog.warning('workspace $workspaceId: first default not set: $e');
  }
}
