/// Finds the meeting a transcript segment, action item or decision belongs
/// to, so an operation addressed by the item's id can be judged by the
/// meeting's access.
abstract interface class MeetingItemLocator {
  /// The meeting of transcript segment [segmentId] in [workspaceId], or null
  /// when there is no such segment.
  Future<String?> meetingOfSegment(String workspaceId, String segmentId);

  /// The meeting of action item [itemId] in [workspaceId], or null when there
  /// is no such item.
  Future<String?> meetingOfActionItem(String workspaceId, String itemId);

  /// The meeting of decision [decisionId] in [workspaceId], or null when
  /// there is no such decision.
  Future<String?> meetingOfDecision(String workspaceId, String decisionId);
}
