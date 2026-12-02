import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The open document's parents, outermost first, for the title-bar trail.
///
/// Stops at the first parent the caller cannot see, so the trail never names
/// a document outside their access. Empty while the document is loading and
/// for a top-level document.
final documentAncestorsProvider = Provider.autoDispose
    .family<List<Document>, DocumentRef>((ref, doc) {
      final current = ref
          .watch(documentDetailProvider(doc))
          .value
          ?.detail
          ?.document;
      if (current == null || current.parentId == null) {
        return const [];
      }
      final summaries =
          ref
              .watch(
                documentsListProvider((
                  workspaceId: doc.workspaceId,
                  filter: DocumentListFilter.recent,
                  search: '',
                )),
              )
              .value ??
          const <DocumentSummary>[];
      final byId = {for (final s in summaries) s.document.id: s.document};
      final chain = <Document>[];
      // The visited set ends the walk on a parent cycle.
      final visited = <String>{current.id};
      var cursor = current.parentId;
      while (cursor != null && visited.add(cursor)) {
        final parent = byId[cursor];
        if (parent == null) {
          break;
        }
        chain.insert(0, parent);
        cursor = parent.parentId;
      }
      return chain;
    });
