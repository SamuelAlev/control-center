import 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_library_section.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_type_visuals.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Vertical, categorized, searchable list of [NodeType] entries the user can
/// drag onto the editor canvas. Each entry is a [Draggable] whose payload is
/// the [NodeType]. Icons come from [visualForNodeTypeId] so the palette and
/// the canvas tiles agree.
class NodeLibrarySidebar extends StatefulWidget {
  /// Creates a [NodeLibrarySidebar].
  const NodeLibrarySidebar({
    super.key,
    required this.library,
    required this.onBack,
  });

  /// The node type library providing palette entries.
  final NodeTypeLibrary library;

  /// Leaves the editor; the button sits above the title.
  final VoidCallback onBack;

  @override
  State<NodeLibrarySidebar> createState() => _NodeLibrarySidebarState();
}

class _NodeLibrarySidebarState extends State<NodeLibrarySidebar> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  /// Sections the user closed. Everything starts open.
  final _collapsed = <PipelineNodeCategory>{};

  // A search opens every section: a match must never sit behind a closed
  // header, and the headers stop toggling. The user's own choices come back
  // when the query is cleared.
  bool get _searching => _query.isNotEmpty;

  bool _isExpanded(PipelineNodeCategory category) =>
      _searching || !_collapsed.contains(category);

  void _toggle(PipelineNodeCategory category) {
    setState(() {
      if (!_collapsed.remove(category)) {
        _collapsed.add(category);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(
      () => setState(() => _query = _searchCtrl.text.trim().toLowerCase()),
    );
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final triggerEntries = filterTriggerEntries(
      triggerPaletteEntries(l10n),
      _query,
    );
    final grouped = groupNodeTypes(
      filterNodeTypes(widget.library.types, _query),
    );
    final empty = triggerEntries.isEmpty && grouped.isEmpty;

    return ColoredBox(
      color: tokens.bgPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 0),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: CcButton(
                onPressed: widget.onBack,
                icon: AppIcons.arrowLeft,
                size: CcButtonSize.sm,
                variant: CcButtonVariant.secondary,
                child: Text(l10n.back),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Text(
              l10n.nodeLibraryTitle,
              style: TextStyle(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              l10n.nodeLibraryHint,
              style: TextStyle(color: tokens.textTertiary, fontSize: 12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: CcTextField(
              controller: _searchCtrl,
              hintText: l10n.nodeLibrarySearchHint,
            ),
          ),
          const CcDivider(),
          Expanded(
            child: empty
                ? Center(
                    child: Text(
                      l10n.nodeLibraryNoMatches,
                      style: TextStyle(
                        color: tokens.textTertiary,
                        fontSize: 12,
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    children: [
                      if (triggerEntries.isNotEmpty)
                        NodeLibrarySection(
                          title: l10n.nodeCategoryTriggers,
                          expanded: _isExpanded(PipelineNodeCategory.triggers),
                          onToggle: _searching
                              ? null
                              : () => _toggle(PipelineNodeCategory.triggers),
                          children: [
                            for (final entry in triggerEntries)
                              NodeLibraryDraggable<TriggerPaletteEntry>(
                                data: entry,
                                icon: entry.icon,
                                title: entry.title,
                                description: entry.description,
                              ),
                          ],
                        ),
                      for (final (category, types) in grouped)
                        NodeLibrarySection(
                          title: pipelineNodeCategoryLabel(l10n, category),
                          expanded: _isExpanded(category),
                          onToggle: _searching ? null : () => _toggle(category),
                          children: [
                            for (final type in types)
                              NodeLibraryDraggable<NodeType>(
                                data: type,
                                icon: visualForNodeTypeId(type.id).icon,
                                title: type.displayName,
                                description: type.description,
                              ),
                          ],
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
