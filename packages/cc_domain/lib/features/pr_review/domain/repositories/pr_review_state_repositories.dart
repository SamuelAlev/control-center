/// The reply a pull-request question is owed, written once its wake is
/// queued and consumed when the run that delivered the wake settles.
///
/// Losing it means the question on the forge is never answered: state, never
/// a cache row. It goes when its wake is deleted.
abstract interface class PendingPrReplyRepository {
  /// Records [reply] (its JSON object form) for the queued wake [wakeId].
  Future<void> save(String workspaceId, String wakeId, Map<String, dynamic> reply);

  /// Removes and returns the reply owed for [wakeId], or null. Of two
  /// concurrent calls only one receives it.
  Future<Map<String, dynamic>?> take(String workspaceId, String wakeId);
}
