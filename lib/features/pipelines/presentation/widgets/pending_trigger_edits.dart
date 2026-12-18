import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:uuid/uuid.dart';

/// A trigger for [eventType] as the editor first adds it, under a fresh id.
///
/// Only a manual start is armed from the outset; a schedule starts as daily. A
/// webhook carries no token: the server mints it (it is the route and the HMAC
/// secret, so a client must never choose it) and the trigger stream delivers
/// it.
PipelineTrigger newPipelineTrigger({
  required String eventType,
  required String pipelineId,
  required String workspaceId,
}) => PipelineTrigger(
  id: const Uuid().v4(),
  eventType: eventType,
  pipelineId: pipelineId,
  workspaceId: workspaceId,
  enabled: eventType == PipelineTrigger.manualEventType,
  cronExpression: eventType == PipelineTrigger.scheduleEventType
      ? 'every:86400'
      : null,
);

/// The editor's own trigger adds and deletes that the trigger stream has not
/// echoed back yet.
///
/// The server's rows are the truth, but they arrive a round-trip later, and a
/// busy server makes that seconds. The editor shows [apply] of the stream's
/// rows in the meantime, so a deleted node goes at once and an added one is
/// there to see (and to refuse a second add of the same event).
class PendingTriggerEdits {
  final _added = <String, PipelineTrigger>{};
  final _removed = <String>{};

  Future<void> _lastWrite = Future.value();

  /// Runs [write] after every write queued before it has ended, whether it
  /// succeeded or not. The server takes calls side by side, so the insert of
  /// a re-added trigger could otherwise overtake the delete of the one it
  /// replaces and be refused as a duplicate.
  Future<void> inOrder(Future<void> Function() write) {
    final previous = _lastWrite;
    return _lastWrite = () async {
      try {
        await previous;
      } on Object {
        // Its own caller reports it.
      }
      await write();
    }();
  }

  /// Whether a delete of [id] is on its way.
  bool isRemoving(String id) => _removed.contains(id);

  /// Shows [trigger] before its insert is confirmed.
  void add(PipelineTrigger trigger) => _added[trigger.id] = trigger;

  /// Takes back an [add] whose insert was refused.
  void cancelAdd(String id) => _added.remove(id);

  /// Hides the trigger [id] before its delete is confirmed.
  void remove(String id) {
    _added.remove(id);
    _removed.add(id);
  }

  /// Takes back a [remove] whose delete was refused.
  void cancelRemove(String id) => _removed.remove(id);

  /// Forgets every edit [rows] already shows: an added trigger that is in it
  /// (the stored row wins, it carries what the server filled in) and a removed
  /// one that is gone from it.
  void settle(List<PipelineTrigger> rows) {
    final ids = {for (final row in rows) row.id};
    _added.removeWhere((id, _) => ids.contains(id));
    _removed.removeWhere((id) => !ids.contains(id));
  }

  /// [rows] as the editor shows them: without the triggers being deleted, with
  /// the ones being added.
  List<PipelineTrigger> apply(List<PipelineTrigger> rows) => [
    for (final row in rows)
      if (!_removed.contains(row.id) && !_added.containsKey(row.id)) row,
    ..._added.values,
  ];
}
