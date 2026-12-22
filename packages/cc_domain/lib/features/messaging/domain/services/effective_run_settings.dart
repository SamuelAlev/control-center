import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';

/// The run settings the agent of [conversation] runs on: the conversation's
/// own, else [workspaceDefault]. Null means no run may start
/// (`run_settings_missing`).
RunSettings? effectiveRunSettings(
  Conversation conversation,
  RunSettings? workspaceDefault,
) => conversation.runSettings ?? workspaceDefault;

/// The [RunActor] of [conversation]'s agent in [workspaceId], or null when
/// neither the conversation nor [workspaceDefault] names run settings.
///
/// A child conversation's actor is read-only when the child is, and carries
/// the child's brief ([Conversation.task]) as [RunActor.task] on every run:
/// the first, a retry, and one a person starts by writing in the child.
RunActor? conversationRunActor({
  required String workspaceId,
  required Conversation conversation,
  required RunSettings? workspaceDefault,
}) {
  final settings = effectiveRunSettings(conversation, workspaceDefault);
  if (settings == null) {
    return null;
  }
  return RunActor(
    workspaceId: workspaceId,
    conversationId: conversation.id,
    settings: settings,
    instructions: conversation.instructions,
    skills: conversation.skills,
    task: conversation.task,
    readOnly: conversation.readOnly,
  );
}
