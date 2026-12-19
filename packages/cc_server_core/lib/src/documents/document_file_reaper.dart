import 'dart:async';

import 'package:cc_domain/core/domain/events/document_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/file_catalog_repository.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_host/cc_host.dart' show CcHostLog;
import 'package:cc_infra/cc_infra.dart' show BlobStore, blobHashOf;

/// Deletes a stored file once no document shows it any more.
///
/// A picture, video or PDF dropped on a board (or a picture put in a text)
/// is an upload nobody claims: the document's body names it, and that is
/// all that holds it. When a save takes the last mention out, or the
/// document is deleted for good, the file would stay for ever.
///
/// It does not go at once. A delete can be undone, and a node that was cut
/// can be pasted on another board, so a dropped file is looked at again
/// after [grace]: if the body of any document of the workspace names it by
/// then (one in the trash counts, a revision does not), it stays. Otherwise
/// its unclaimed uploads are let go of, and its bytes are deleted unless the
/// catalog still knows a holder (a message it is attached to, an artifact).
///
/// What waits is held in memory: a server restarted inside [grace] keeps
/// the file. That is the safe side of the two.
class DocumentFileReaper {
  /// Creates a [DocumentFileReaper].
  DocumentFileReaper({
    required this._documents,
    required this._catalog,
    required this._blobs,
    this.grace = const Duration(minutes: 30),
    this.settle = const Duration(minutes: 10),
  });

  /// Builds the server's own reaper and starts it on [bus].
  static DocumentFileReaper start(
    DomainEventBus bus,
    DocumentRepository documents,
    FileCatalogRepository catalog,
    BlobStore blobs,
  ) =>
      DocumentFileReaper(documents: documents, catalog: catalog, blobs: blobs)
        ..listen(bus);

  /// How many files may wait at once. One more is left where it is.
  static const maxWaiting = 4096;

  final DocumentRepository _documents;
  final FileCatalogRepository _catalog;
  final BlobStore _blobs;

  /// How long a dropped file is kept for an undo or a paste elsewhere.
  final Duration grace;

  /// How old an upload must be to be let go of: a newer one of the same
  /// bytes may belong to a document that is not saved yet.
  final Duration settle;

  final _waiting = <String, Timer>{};
  StreamSubscription<DocumentFilesDropped>? _dropped;

  /// How many files wait to be looked at.
  int get waiting => _waiting.length;

  /// Starts following the documents of [bus].
  void listen(DomainEventBus bus) {
    _dropped = bus.on<DocumentFilesDropped>().listen((event) {
      for (final ref in event.refs) {
        _wait(event.workspaceId, ref);
      }
    });
  }

  void _wait(String workspaceId, String ref) {
    final key = '$workspaceId\n$ref';
    // Dropped again: its time starts over.
    _waiting.remove(key)?.cancel();
    if (_waiting.length >= maxWaiting) {
      CcHostLog.warning('too many dropped document files wait to be released');
      return;
    }
    _waiting[key] = Timer(grace, () {
      _waiting.remove(key);
      unawaited(release(workspaceId, ref));
    });
  }

  /// Deletes [ref] from [workspaceId] if nothing holds it. Returns whether
  /// its bytes were deleted. Never throws.
  Future<bool> release(String workspaceId, String ref) async {
    final hash = blobHashOf(ref);
    if (hash == null) {
      return false;
    }
    try {
      if (await _documents.anyBodyContains(workspaceId, ref)) {
        return false;
      }
      // Under the lock an upload of the same bytes takes: it either
      // registered before this looks, and is seen, or it writes the bytes
      // again after.
      return await _blobs.withHashLock(workspaceId, hash, () async {
        if (await _documents.anyBodyContains(workspaceId, ref)) {
          return false;
        }
        await _catalog.releaseDrafts(
          workspaceId,
          ref,
          uploadedBefore: DateTime.now().subtract(settle),
        );
        if (_blobs.fileFor(workspaceId, hash) == null ||
            !await _catalog.canReclaim(workspaceId, ref)) {
          return false;
        }
        await _blobs.deleteHash(workspaceId, hash);
        return true;
      });
    } on Object catch (e) {
      CcHostLog.warning('release of a dropped document file failed: $e');
      return false;
    }
  }

  /// Stops following and forgets what waits.
  Future<void> dispose() async {
    for (final timer in _waiting.values) {
      timer.cancel();
    }
    _waiting.clear();
    await _dropped?.cancel();
  }
}
