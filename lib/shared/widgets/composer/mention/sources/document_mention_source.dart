import 'package:cc_domain/core/domain/value_objects/document_reference.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_source.dart';
import 'package:flutter/widgets.dart';

/// A workspace document (Text or Canvas) eligible for `@<document>` mention
/// inside the chat composer or another document.
class DocumentMentionItem {
  /// Creates a [DocumentMentionItem].
  const DocumentMentionItem({
    required this.id,
    required this.title,
    required this.kind,
    this.token,
  });

  /// Document identifier.
  final String id;

  /// Human title displayed in the mention list and chip.
  final String title;

  /// Document kind (`'text'`, `'canvas'`).
  final String kind;

  /// Short URL-safe token for pill display; defaults to sanitized [title].
  final String? token;
}

/// Autocomplete source triggered by `@` for mentioning Text or Canvas documents
/// in a conversation (attaches context — or PNG screenshot for vision agents).
class DocumentMentionSource extends SyncMentionSource {
  /// Creates a [DocumentMentionSource].
  DocumentMentionSource(this.items);

  /// Accessible workspace documents.
  final List<DocumentMentionItem> items;

  @override
  String? sectionLabel(BuildContext context) =>
      AppLocalizations.of(context).documents;

  @override
  Set<MentionTrigger> get triggers => {MentionTrigger.at};

  @override
  String get kind => 'document';

  @override
  List<MentionSuggestion> suggestSync(MentionQuery query) {
    if (query.trigger != MentionTrigger.at) {
      return const [];
    }
    final q = query.partial.trim().toLowerCase();
    return items
        .where(
          (d) =>
              q.isEmpty ||
              d.title.toLowerCase().contains(q) ||
              d.kind.toLowerCase().contains(q),
        )
        .take(20)
        .map((d) {
          // The shared grammar: every client draws this token as a chip and
          // the server reads it back to hand the agent the document.
          final replacement = '${docRefToken(d.id, d.title)} ';
          return MentionSuggestion(
            id: 'document:${d.id}',
            kind: kind,
            label: d.title,
            icon: d.kind == 'canvas' ? AppIcons.workflow : AppIcons.fileText,
            replacement: replacement,
            payload: {
              'documentId': d.id,
              'label': d.title,
              'documentKind': d.kind,
            },
          );
        })
        .toList(growable: false);
  }
}
