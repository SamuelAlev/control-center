/// Minimal workspace-member projection used for mention resolution — kept
/// decoupled from the full `User`/`WorkspaceMember` join so this parser has
/// no persistence dependency of its own.
typedef MentionableMember = ({String id, String handle, String displayName});

/// Resolves `@handle` mentions in a person's message to workspace members.
///
/// `MessagingService.sendAndDispatch` hands every `@token` here. A resolved
/// mention dispatches nothing: it exists so the notification router (PRD 16
/// §7) can ping the mentioned person.
class UserMentionParser {
  /// Creates a new [UserMentionParser].
  const UserMentionParser();

  /// Resolves `@handle` tokens in [text] against [members].
  ///
  /// Matches case-insensitively: an exact handle match first, then a
  /// handle-prefix match. Returns the distinct matched members, deduplicated
  /// by id.
  List<MentionableMember> resolveMentions(
    String text,
    List<MentionableMember> members,
  ) {
    if (members.isEmpty) {
      return const [];
    }
    final tokens = RegExp(
      r'@(\w+)',
    ).allMatches(text).map((m) => m.group(1)!.toLowerCase());
    final resolved = <String, MentionableMember>{};
    for (final token in tokens) {
      final member = members
          .where(
            (m) =>
                m.handle.toLowerCase() == token ||
                m.handle.toLowerCase().startsWith(token),
          )
          .firstOrNull;
      if (member != null) {
        resolved[member.id] = member;
      }
    }
    return resolved.values.toList(growable: false);
  }
}
