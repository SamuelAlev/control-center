import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_create_button.dart';
import 'package:control_center/features/documents/presentation/widgets/document_menu_button.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:flutter/widgets.dart';

/// The Documents hub page frame: the standard page header (title, live
/// search, the `New` menu, overflow menu), the filter tabs
/// running edge to edge, and the grid below them.
class DocumentsHubPage extends StatelessWidget {
  /// Creates a [DocumentsHubPage].
  const DocumentsHubPage({
    super.key,
    required this.filter,
    required this.onFilterChanged,
    required this.onLeaveTrash,
    required this.onSearchChanged,
    required this.onCreateDocument,
    required this.child,
  });

  /// Currently selected list filter.
  final DocumentListFilter filter;

  /// Invoked when the user switches tabs or opens Recently Deleted.
  final ValueChanged<DocumentListFilter> onFilterChanged;

  /// Invoked by Recently Deleted's back button.
  final VoidCallback onLeaveTrash;

  /// Invoked when the search field value changes.
  final ValueChanged<String> onSearchChanged;

  /// Invoked when the user triggers `New document` or `New canvas`.
  final ValueChanged<DocumentKind> onCreateDocument;

  /// The document grid (or its loading, empty and error states).
  final Widget child;

  static const _tabs = [
    DocumentListFilter.recent,
    DocumentListFilter.mine,
    DocumentListFilter.shared,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isTrash = filter == DocumentListFilter.trash;
    return PageWrapper(
      title: isTrash ? null : l10n.documents,
      titleWidget: isTrash
          ? Row(
              children: [
                CcIconButton(
                  icon: AppIcons.arrowLeft,
                  size: CcButtonSize.sm,
                  tooltip: l10n.documents,
                  onPressed: onLeaveTrash,
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: PageHeaderText(title: l10n.documentsRecentlyDeleted),
                ),
              ],
            )
          : null,
      actions: [
        SizedBox(
          width: 220,
          child: CcTextField(
            size: CcTextFieldSize.sm,
            hintText: l10n.documentsSearchHint,
            onChanged: onSearchChanged,
          ),
        ),
        DocumentCreateButton(onCreate: onCreateDocument),
        if (!isTrash)
          DocumentMenuButton(
            items: [
              CcMenuItem(
                label: l10n.documentsViewRecentlyDeleted,
                icon: AppIcons.trash2,
                onSelected: () => onFilterChanged(DocumentListFilter.trash),
              ),
            ],
          ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // No gutter: the strip and its rule span the page.
          if (!isTrash)
            CcTabs(
              selectedIndex: _tabs.indexOf(filter).clamp(0, _tabs.length - 1),
              onChanged: (idx) => onFilterChanged(_tabs[idx]),
              tabs: [
                CcTab(l10n.documentsRecent),
                CcTab(l10n.documentsMine),
                CcTab(l10n.documentsSharedWithMe),
              ],
            ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
