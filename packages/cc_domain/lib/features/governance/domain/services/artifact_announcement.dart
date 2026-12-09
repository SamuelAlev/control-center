/// The one-line message an agent's conversation gets when it publishes an
/// artifact. Built and recognised in one place: a step that reads an agent's
/// last message as its answer has to be able to tell this line from prose.
library;

const String _lead = 'Published an artifact: ';

/// The announcement for the artifact titled [title] holding [blocksLabel]
/// (for example `3 blocks`).
String artifactAnnouncement(String title, String blocksLabel) =>
    '$_lead$title ($blocksLabel)';

/// Whether [text] is nothing but an [artifactAnnouncement].
bool isArtifactAnnouncement(String text) {
  final trimmed = text.trim();
  return trimmed.startsWith(_lead) && !trimmed.contains('\n');
}
