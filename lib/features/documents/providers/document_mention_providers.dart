import 'package:control_center/di/providers.dart';
import 'package:control_center/features/documents/providers/document_providers.dart'
    show DocumentRef;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the reader can open document `doc` right now, for a `@[doc:…]`
/// mention chip in a transcript.
///
/// One read, not a live watch: a transcript can hold many mentions, and a
/// subscription per chip would re-send each document on every autosave. False
/// while loading and whenever the read fails — the document is gone, in the
/// trash, or not the reader's to see — so the chip stays an inert title
/// rather than promising a page that opens on an error.
final documentOpenableProvider = FutureProvider.autoDispose
    .family<bool, DocumentRef>((ref, doc) async {
      try {
        await ref
            .watch(documentRepositoryProvider(doc.workspaceId))
            .getDetail(doc.documentId);
        return true;
      } on Object {
        return false;
      }
    });
