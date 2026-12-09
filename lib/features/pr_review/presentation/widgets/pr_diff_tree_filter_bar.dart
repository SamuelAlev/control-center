import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_palette.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_filter_controls.dart';
import 'package:control_center/features/pr_review/providers/pr_code_owners_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show NumberFormat;

/// Horizontal inset of the file-tree filter field. The Diff toolbar uses the
/// same value so the Tree chip left-aligns with the input below it.
const double kPrDiffTreeFilterInset = 6;

/// The bar above the changed-files tree: the path filter, with a menu that
/// narrows the tree to one status and to the files the viewer owns.
class PrDiffTreeFilterBar extends StatefulWidget {
  /// Creates the bar.
  const PrDiffTreeFilterBar({
    super.key,
    required this.roots,
    required this.onChanged,
    required this.statusFilter,
    required this.onStatusFilterChanged,
    required this.ownership,
    required this.ownedOnly,
    required this.onOwnedOnlyChanged,
    this.onOpenSearch,
  });

  /// The unfiltered tree, counted per status for the menu rows.
  final List<DiffTreeNode> roots;

  /// Invoked with the path filter's text.
  final ValueChanged<String> onChanged;

  /// The applied status, or null for all.
  final PrFileStatus? statusFilter;

  /// Invoked with the chosen status, or null for all.
  final ValueChanged<PrFileStatus?> onStatusFilterChanged;

  /// The viewer's code ownership. Null hides the owned-only row.
  final PrViewerCodeOwnership? ownership;

  /// Whether only the viewer's owned files are shown.
  final bool ownedOnly;

  /// Invoked when the owned-only row is toggled.
  final ValueChanged<bool> onOwnedOnlyChanged;

  /// Switches the sidebar to search in files. Null hides the button.
  final VoidCallback? onOpenSearch;

  @override
  State<PrDiffTreeFilterBar> createState() => _PrDiffTreeFilterBarState();
}

class _PrDiffTreeFilterBarState extends State<PrDiffTreeFilterBar> {
  final _ctrl = TextEditingController();

  /// Drives the menu from the in-field trigger (itself a button, so the menu
  /// must not wrap it in a second tappable).
  final _menu = CcOverlayController();

  /// File counts, recounted only when the tree or the ownership changes.
  Map<PrFileStatus, int>? _statusCounts;
  int _ownedCount = 0;
  List<DiffTreeNode>? _countsRoots;
  PrViewerCodeOwnership? _countsOwnership;

  @override
  void dispose() {
    _menu.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  Map<PrFileStatus, int> _counts() {
    final roots = widget.roots;
    final ownership = widget.ownership;
    final cached = _statusCounts;
    if (cached != null &&
        identical(_countsRoots, roots) &&
        identical(_countsOwnership, ownership)) {
      return cached;
    }
    final counts = <PrFileStatus, int>{};
    var owned = 0;
    void walk(List<DiffTreeNode> nodes) {
      for (final node in nodes) {
        final status = node.status;
        if (status == null) {
          walk(node.children);
        } else {
          counts[status] = (counts[status] ?? 0) + 1;
          if (ownership?.owns(node.path) ?? false) {
            owned++;
          }
        }
      }
    }

    walk(roots);
    _countsRoots = roots;
    _countsOwnership = ownership;
    _ownedCount = owned;
    return _statusCounts = counts;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final palette = DiffPalette.of(context);
    final counts = _counts();
    final number = NumberFormat.decimalPattern(l10n.localeName);
    final selected = widget.statusFilter;
    final ownedOnly = widget.ownedOnly && widget.ownership != null;

    CcMenuItem statusItem(PrFileStatus status, String label, Color dot) {
      final count = counts[status] ?? 0;
      // A status with no files filters to nothing; it stays reachable only
      // while it is the applied one, so it can still be seen and cleared.
      final enabled = count > 0 || selected == status;
      return CcMenuItem(
        label: label,
        selected: selected == status,
        enabled: enabled,
        trailing: number.format(count),
        marker: _StatusDot(color: enabled ? dot : dot.withValues(alpha: 0.38)),
        onSelected: () => widget.onStatusFilterChanged(status),
      );
    }

    final ownedEnabled = _ownedCount > 0 || ownedOnly;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        kPrDiffTreeFilterInset,
        6,
        kPrDiffTreeFilterInset,
        5,
      ),
      child: Row(
        children: [
          Expanded(
            child: CcTextField(
              controller: _ctrl,
              size: CcTextFieldSize.sm,
              hintText: l10n.filterFilesHint,
              onChanged: widget.onChanged,
              prefix: Icon(
                AppIcons.listFilter,
                size: 13,
                color: tokens.textTertiary,
              ),
              suffix: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PrFieldClearButton(
                    controller: _ctrl,
                    onCleared: () => widget.onChanged(''),
                  ),
                  CcMenu(
                    controller: _menu,
                    toggleOnTargetTap: false,
                    targetAnchor: AlignmentDirectional.bottomEnd,
                    followerAnchor: AlignmentDirectional.topEnd,
                    minWidth: 200,
                    semanticLabel: l10n.prFilterCategoryStatus,
                    items: [
                      CcMenuItem(
                        label: l10n.all,
                        selected: selected == null,
                        trailing: number.format(
                          counts.values.fold<int>(0, (a, b) => a + b),
                        ),
                        onSelected: () => widget.onStatusFilterChanged(null),
                      ),
                      const CcMenuItem.divider(),
                      statusItem(
                        PrFileStatus.added,
                        l10n.added,
                        palette.additionAccent,
                      ),
                      statusItem(
                        PrFileStatus.modified,
                        l10n.modified,
                        palette.modifiedAccent,
                      ),
                      statusItem(
                        PrFileStatus.removed,
                        l10n.removed,
                        palette.deletionAccent,
                      ),
                      statusItem(
                        PrFileStatus.renamed,
                        l10n.renamed,
                        tokens.textTertiary,
                      ),
                      if (widget.ownership != null) ...[
                        const CcMenuItem.divider(),
                        CcMenuItem(
                          label: l10n.prFilterOwnedFilesOnly,
                          selected: ownedOnly,
                          enabled: ownedEnabled,
                          trailing: number.format(_ownedCount),
                          marker: Icon(
                            AppIcons.shield,
                            size: 14,
                            color: ownedEnabled
                                ? tokens.textTertiary
                                : tokens.textDisabled,
                          ),
                          onSelected: () =>
                              widget.onOwnedOnlyChanged(!ownedOnly),
                        ),
                      ],
                    ],
                    target: ListenableBuilder(
                      listenable: _menu,
                      builder: (context, _) => PrSuffixIconButton(
                        icon: AppIcons.slidersHorizontal,
                        tooltip: l10n.prFilterCategoryStatus,
                        // Lit while a filter is applied, so one hidden behind
                        // the closed menu still shows it is on.
                        active: selected != null || ownedOnly || _menu.isOpen,
                        badged: selected != null || ownedOnly,
                        onPressed: _menu.toggle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (widget.onOpenSearch != null) ...[
            const SizedBox(width: 4),
            CcIconButton(
              size: CcButtonSize.sm,
              icon: AppIcons.search,
              tooltip: l10n.searchInFiles,
              onPressed: widget.onOpenSearch,
            ),
          ],
        ],
      ),
    );
  }
}

/// The status dot in a status row's check gutter: the same accent as the tree
/// rows' dots.
class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
