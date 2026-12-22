import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:control_center/l10n/app_localizations.dart';

/// The conversation's title, or the localized placeholder while it is empty.
///
/// Titles are optional at creation: the title model names a conversation once
/// its first human message lands (Settings → You → Conversation titles), so an
/// empty title is a real state the UI must render, not a bug.
String conversationDisplayName(
  Conversation conversation,
  AppLocalizations l10n,
) {
  final title = conversation.title.trim();
  return title.isNotEmpty ? title : l10n.untitledConversation;
}

/// Where [conversation] sits among [all] the space's conversations, for a
/// flat list (the command palette, the tray, the archived dialog): a root's
/// own name, a child's as `parent › child` from its root down. A parent
/// missing from [all] is left out.
String conversationPathName(
  Conversation conversation,
  Iterable<Conversation> all,
  AppLocalizations l10n,
) {
  final byId = {for (final c in all) c.id: c};
  final names = [conversationDisplayName(conversation, l10n)];
  var parentId = conversation.parentConversationId;
  for (
    var hops = 0;
    parentId != null && hops < Conversation.maxSpawnDepth;
    hops++
  ) {
    final parent = byId[parentId];
    if (parent == null) {
      break;
    }
    names.insert(0, conversationDisplayName(parent, l10n));
    parentId = parent.parentConversationId;
  }
  return names.join(' › ');
}
