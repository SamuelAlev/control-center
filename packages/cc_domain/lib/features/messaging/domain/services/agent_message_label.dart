import 'package:cc_domain/core/domain/entities/message.dart';

/// The metadata key of an agent's message that holds the display name of the
/// model its run used (`Claude Sonnet 4.5`), written when the run posts.
const String agentModelLabelKey = 'modelLabel';

/// The label an agent's message shows: the model's display name from its
/// run, with [childTitle] added when the message comes from a child
/// conversation's agent and is shown outside that child
/// (`Claude Sonnet 4.5 · Audit the auth module`). A message that records no
/// model reads as `Assistant`.
String agentMessageLabel(Message message, {String? childTitle}) {
  final model = message.metadata?[agentModelLabelKey];
  return agentLabel(
    model: model is String ? model : null,
    childTitle: childTitle,
  );
}

/// The label of an agent wherever it is named as an author: the [model]'s
/// display name, or `Assistant` when none is known, with [childTitle] added
/// for a child conversation's agent (`Assistant · Audit the auth module`).
String agentLabel({String? model, String? childTitle}) {
  final name = model != null && model.trim().isNotEmpty
      ? model.trim()
      : 'Assistant';
  final title = childTitle?.trim();
  return title == null || title.isEmpty ? name : '$name · $title';
}
