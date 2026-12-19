import 'dart:async';

import 'package:flutter/foundation.dart';

/// Persists one body of a document.
///
/// [baseRevisionId] is the revision the body was edited from; null replaces
/// whatever the head is now. With [newRevision] the body is kept as a history
/// entry of its own instead of being folded into the last autosave, so the
/// version it replaces stays recoverable. Returns the document's new head
/// revision id.
typedef DocumentBodySaver =
    Future<String?> Function(
      String content,
      String? baseRevisionId, {
      required bool newRevision,
    });

/// What the editor shows about its unsaved work.
enum DocumentSaveStatus {
  /// The editor holds what the server holds.
  saved,

  /// There are edits the server has not been sent yet.
  unsaved,

  /// A save is on its way.
  saving,

  /// The last save failed and the edits are still only here.
  failed,

  /// The document changed somewhere else under these edits. Nothing is saved
  /// until the person picks a side ([DocumentAutosaver.keepMine] or
  /// [DocumentAutosaver.adoptRemote]).
  conflict,
}

/// Owns the save loop of one open document body: the debounce, the order of
/// saves, the revision each one is based on, and what to do with a frame from
/// the server.
///
/// Saves run one at a time. Each is based on the revision the previous one
/// returned, so a body never races its own predecessor and the server's
/// "changed since your base" refusal only ever means someone else's edit.
///
/// The saver outlives the widget that made it: [close] sends what is still
/// unsaved after the save in flight (if any) has returned its revision, which
/// is the only base the last body can be saved on.
class DocumentAutosaver extends ChangeNotifier {
  /// Creates a saver for a body loaded as [content] at [revisionId].
  ///
  /// [baseline] is that same body as the editor writes it back, when the two
  /// differ: a canvas re-serializes what it loads, and opening a document
  /// must not count as editing it.
  DocumentAutosaver({
    required String content,
    required this._revisionId,
    required this.read,
    required this.save,
    required this.isConflict,
    String? baseline,
    this.debounce = const Duration(milliseconds: 650),
    this.onSaved,
  }) : _remoteContent = content,
       _savedContent = baseline ?? content;

  /// The body as the editor holds it now.
  final String Function() read;

  /// Sends a body to the server. Replaceable so a rebuilt widget's callback is
  /// the one used, and the last one set is the one [close] uses.
  DocumentBodySaver save;

  /// Whether a save's failure is the server's "changed since your base".
  final bool Function(Object error) isConflict;

  /// Quiet time after an edit before it is saved.
  final Duration debounce;

  /// Called after each save lands, with the head revision it produced.
  final void Function(String? revisionId, String content)? onSaved;

  static const List<Duration> _retryDelays = [
    Duration(seconds: 3),
    Duration(seconds: 8),
    Duration(seconds: 20),
  ];

  /// How many of this saver's own revisions are remembered, to tell a late
  /// frame of an earlier save from someone else's edit.
  static const int _ownRevisionMemory = 32;

  String _savedContent;
  String _remoteContent;
  String? _revisionId;
  final List<String> _ownRevisions = [];

  Timer? _timer;
  Future<void>? _draining;
  int _failures = 0;
  Object? _error;
  bool _conflict = false;
  bool _editable = true;
  bool _closed = false;
  String? _finalContent;

  /// The revision the next save is based on.
  String? get revisionId => _revisionId;

  /// The failure of the last save, while it stands.
  Object? get error => _error;

  /// Whether the editor holds edits the server does not.
  bool get isDirty => _current() != _savedContent;

  /// What to tell the person.
  DocumentSaveStatus get status {
    if (_conflict) {
      return DocumentSaveStatus.conflict;
    }
    if (_draining != null) {
      return DocumentSaveStatus.saving;
    }
    if (_error != null) {
      return DocumentSaveStatus.failed;
    }
    return isDirty ? DocumentSaveStatus.unsaved : DocumentSaveStatus.saved;
  }

  /// Whether the person may edit. A viewer's editor never saves.
  set editable(bool value) {
    _editable = value;
    if (!value) {
      _timer?.cancel();
    }
  }

  String _current() => _finalContent ?? read();

  /// Tells the saver the body may have changed. Starts the debounce when it
  /// has; clears a stale "unsaved" when an undo brought the body back.
  void edited() {
    if (_closed || !_editable) {
      return;
    }
    _timer?.cancel();
    if (_conflict) {
      // Held until the person picks a side; the bar is already showing.
      return;
    }
    if (isDirty) {
      _timer = Timer(debounce, () => unawaited(flush()));
    }
    notifyListeners();
  }

  /// Saves now what is unsaved, after any save already in flight.
  Future<void> flush() {
    _timer?.cancel();
    if (!_editable || _conflict) {
      return _draining ?? Future<void>.value();
    }
    return _draining ??= _drain().whenComplete(() {
      _draining = null;
      _notify();
    });
  }

  Future<void> _drain({bool overwrite = false}) async {
    var force = overwrite;
    while (true) {
      final snapshot = _current();
      if (!force && snapshot == _savedContent) {
        return;
      }
      _notify();
      try {
        final revision = await save(
          snapshot,
          force ? null : _revisionId,
          newRevision: force,
        );
        force = false;
        _savedContent = snapshot;
        _remoteContent = snapshot;
        if (revision != null) {
          _revisionId = revision;
          _ownRevisions.add(revision);
          if (_ownRevisions.length > _ownRevisionMemory) {
            _ownRevisions.removeAt(0);
          }
        }
        _error = null;
        _failures = 0;
        onSaved?.call(_revisionId, snapshot);
      } on Object catch (error) {
        _error = error;
        if (isConflict(error)) {
          if (_closed) {
            // Nobody is left to ask. Losing the person's text is the one
            // outcome with no way back, so it goes in as its own revision and
            // the version it replaces stays in the history.
            force = true;
            _error = null;
            continue;
          }
          _conflict = true;
        } else if (!_closed && _failures < _retryDelays.length) {
          _timer?.cancel();
          _timer = Timer(_retryDelays[_failures], () => unawaited(flush()));
          _failures++;
        }
        return;
      }
    }
  }

  /// Takes a frame of the document from the server. True when the editor must
  /// now show [content]: the saver has taken it as its new saved body.
  ///
  /// A frame is ignored when it is the echo of this saver's own save, when it
  /// carries the body the saver already has (a rename, a new icon: only the
  /// revision moves), and while there are edits it would wipe out: those meet
  /// the server's refusal on their next save and become a
  /// [DocumentSaveStatus.conflict].
  ///
  /// [baseline] is [content] as the editor writes it back, when the editor has
  /// to load it to know (see the constructor).
  bool offerRemote(
    String content,
    String? revisionId, {
    String Function()? baseline,
  }) {
    if (_closed || revisionId == _revisionId) {
      return false;
    }
    if (revisionId != null && _ownRevisions.contains(revisionId)) {
      // A late frame of an earlier save of ours; a newer one is already here.
      return false;
    }
    if (content == _remoteContent) {
      _revisionId = revisionId;
      return false;
    }
    if (_conflict || _draining != null || isDirty) {
      return false;
    }
    _remoteContent = content;
    _savedContent = content;
    _revisionId = revisionId;
    _error = null;
    _failures = 0;
    if (baseline != null) {
      _savedContent = baseline();
    }
    _notify();
    return true;
  }

  /// Corrects the saved body to [baseline] after the editor loaded a frame
  /// [offerRemote] accepted, for an editor that only knows its own form of a
  /// body once it holds it.
  void rebase(String baseline) {
    _savedContent = baseline;
    _notify();
  }

  /// Resolves a [DocumentSaveStatus.conflict] in favor of the editor: its
  /// body becomes the head, as a history entry of its own.
  Future<void> keepMine() {
    if (!_conflict) {
      return flush();
    }
    _conflict = false;
    _error = null;
    final previous = _draining;
    return _draining =
        (() async {
          await previous;
          await _drain(overwrite: true);
        })().whenComplete(() {
          _draining = null;
          _notify();
        });
  }

  /// Resolves a [DocumentSaveStatus.conflict] in favor of the server: the
  /// editor must now show [content], which the saver takes as saved.
  void adoptRemote(String content, String? revisionId, {String? baseline}) {
    _timer?.cancel();
    _conflict = false;
    _error = null;
    _failures = 0;
    _remoteContent = content;
    _savedContent = baseline ?? content;
    _revisionId = revisionId;
    _notify();
  }

  /// Ends the saver with the editor: saves what is unsaved, in order behind
  /// any save in flight, and stops listening to the editor.
  ///
  /// Reads the body one last time, so call it before the editor's controller
  /// is disposed. The returned future completes when nothing is left to send.
  Future<void> close() {
    if (_closed) {
      return _draining ?? Future<void>.value();
    }
    _timer?.cancel();
    _finalContent = _editable ? read() : _savedContent;
    _closed = true;
    if (_finalContent == _savedContent && _draining == null) {
      return Future<void>.value();
    }
    final wasConflict = _conflict;
    _conflict = false;
    final previous = _draining;
    return _draining = (() async {
      await previous;
      await _drain(overwrite: wasConflict);
    })().whenComplete(() => _draining = null);
  }

  void _notify() {
    if (!_closed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
