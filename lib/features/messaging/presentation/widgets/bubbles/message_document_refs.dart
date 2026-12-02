import 'package:cc_domain/core/domain/value_objects/document_reference.dart';
import 'package:control_center/features/documents/providers/document_mention_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/markdown/document_reference_chip.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Tells the `@[doc:…]` chips in [content] which documents the reader can
/// open, and opens them on the document's page.
///
/// A message with no document reference gets [child] untouched and costs no
/// lookup. A document that is gone or not the reader's to see is left out,
/// so its chip shows the title it was mentioned with and opens nothing.
class MessageDocumentRefs extends StatelessWidget {
  /// Creates a [MessageDocumentRefs] over [content].
  const MessageDocumentRefs({
    super.key,
    required this.content,
    required this.child,
  });

  /// The message text whose references are resolved.
  final String content;

  /// The rendered message.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ids = {for (final m in findDocRefs(content)) m.id};
    // No provider is touched for an ordinary message.
    return ids.isEmpty ? child : _DocRefsScope(ids: ids, child: child);
  }
}

class _DocRefsScope extends ConsumerWidget {
  const _DocRefsScope({required this.ids, required this.child});

  final Set<String> ids;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final openable = workspaceId == null
        ? const <String>{}
        : {
            for (final id in ids)
              if (ref
                      .watch(
                        documentOpenableProvider((
                          workspaceId: workspaceId,
                          documentId: id,
                        )),
                      )
                      .value ==
                  true)
                id,
          };
    return DocRefScope(
      openable: openable,
      onOpen: (id) {
        if (workspaceId != null) {
          context.go(documentDetailRoute(workspaceId, id));
        }
      },
      child: child,
    );
  }
}
