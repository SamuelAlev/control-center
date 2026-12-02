import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_child_pages.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_picker.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Page header above the editor: clickable Icon/Emoji badge, inline title
/// editor, optional creator attribution, `+ Add page`, the
/// document's own actions, and clickable child sub-pages strip.
class DocumentTitleHeader extends StatefulWidget {
  /// Creates a [DocumentTitleHeader].
  const DocumentTitleHeader({
    super.key,
    required this.document,
    required this.canEdit,
    required this.showAuthorNames,
    required this.creatorDisplayName,
    required this.childrenDocs,
    required this.onTitleSubmitted,
    required this.onIconSelected,
    required this.onAddSubpage,
    required this.onSelectChild,
    required this.actions,
  });

  /// Document-level actions (Share, the overflow menu) closing the top row,
  /// at the page's top end.
  final List<Widget> actions;

  /// Active document metadata.
  final Document document;

  /// Whether the caller may edit the title, icon, or sub-pages.
  final bool canEdit;

  /// Whether creator attribution is displayed below the title.
  final bool showAuthorNames;

  /// Resolved creator display name shown when [showAuthorNames] is true.
  final String creatorDisplayName;

  /// Visible child sub-pages listed below the header.
  final List<DocumentSummary> childrenDocs;

  /// Invoked when the inline title is submitted or blurs with changes.
  final ValueChanged<String> onTitleSubmitted;

  /// Invoked when an icon, emoji, or reset (`null`) is chosen.
  final ValueChanged<DocumentIcon?> onIconSelected;

  /// Creates and navigates to a child sub-page.
  final VoidCallback onAddSubpage;

  /// Opens a child sub-page chip.
  final ValueChanged<String> onSelectChild;

  @override
  State<DocumentTitleHeader> createState() => DocumentTitleHeaderState();
}

/// Exposed state so the header `Rename...` menu action can focus the title.
class DocumentTitleHeaderState extends State<DocumentTitleHeader> {
  late final TextEditingController _titleController;
  final FocusNode _titleFocus = FocusNode();
  final CcOverlayController _iconPicker = CcOverlayController();

  /// Focuses and selects the inline document title field.
  void focusTitle() {
    _titleFocus.requestFocus();
    _titleController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _titleController.text.length,
    );
  }

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.document.title);
    _titleFocus.addListener(() {
      if (!_titleFocus.hasFocus && widget.canEdit) {
        _commitTitle();
      }
    });
  }

  @override
  void didUpdateWidget(DocumentTitleHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Someone else's rename shows up unless this field is being typed in.
    if (oldWidget.document.title != widget.document.title &&
        !_titleFocus.hasFocus &&
        widget.document.title != _titleController.text) {
      _titleController.text = widget.document.title;
    }
  }

  @override
  void dispose() {
    // Leaving through a link does not blur the field first, so a title still
    // being typed is committed here instead of being dropped.
    if (widget.canEdit) {
      final typed = _titleController.text.trim();
      if (typed.isNotEmpty && typed != widget.document.title) {
        widget.onTitleSubmitted(typed);
      }
    }
    _titleController.dispose();
    _titleFocus.dispose();
    _iconPicker.dispose();
    super.dispose();
  }

  void _commitTitle() {
    final trimmed = _titleController.text.trim();
    if (trimmed.isNotEmpty && trimmed != widget.document.title) {
      widget.onTitleSubmitted(trimmed);
    } else if (trimmed.isEmpty) {
      _titleController.text = widget.document.title;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final doc = widget.document;

    final titleStyle = CcTypography.display.copyWith(
      color: t.textPrimary,
      fontWeight: FontWeight.w600,
    );

    final iconWidget = Padding(
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: DocumentIconBadge(icon: doc.icon, kind: doc.kind, size: 28),
    );

    return LayoutBuilder(
      builder: (context, constraints) =>
          _header(t, l10n, titleStyle, iconWidget, constraints.maxWidth),
    );
  }

  /// The page width under which the header gives its room to the title.
  static const double _narrowWidth = 560;

  Widget _header(
    DesignSystemTokens t,
    AppLocalizations l10n,
    TextStyle titleStyle,
    Widget iconWidget,
    double width,
  ) {
    final doc = widget.document;
    // On a narrow page the title keeps the row: tighter gutters, and adding
    // a page is left to the overflow menu, which offers it too.
    final narrow = width < _narrowWidth;
    final gutter = narrow ? AppSpacing.md : AppSpacing.xl;
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(
        gutter,
        AppSpacing.md,
        gutter,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: t.canvas,
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (widget.canEdit)
                CcPopover(
                  // The target is inert, so the popover's own trigger toggles
                  // it; a pick closes it.
                  controller: _iconPicker,
                  target: iconWidget,
                  overlayBuilder: (_, _) => DocumentIconPicker(
                    current: doc.icon,
                    onSelected: (icon) {
                      _iconPicker.hide();
                      widget.onIconSelected(icon);
                    },
                    onRecolored: widget.onIconSelected,
                  ),
                )
              else
                iconWidget,
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: widget.canEdit
                    ? CcTextField(
                        controller: _titleController,
                        focusNode: _titleFocus,
                        chromeless: true,
                        textStyle: titleStyle,
                        hintText: l10n.documentsUntitled,
                        onSubmitted: (_) => _commitTitle(),
                      )
                    : Text(
                        doc.title,
                        style: titleStyle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (widget.canEdit && !narrow)
                CcButton(
                  size: CcButtonSize.sm,
                  variant: CcButtonVariant.ghost,
                  onPressed: widget.onAddSubpage,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(AppIcons.plus, size: 13),
                      const SizedBox(width: AppSpacing.xs),
                      Text(l10n.documentsAddPage),
                    ],
                  ),
                ),
              for (final action in widget.actions) ...[
                const SizedBox(width: AppSpacing.sm),
                action,
              ],
            ],
          ),
          if (widget.showAuthorNames) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.documentAuthorCreated(widget.creatorDisplayName),
              style: CcTypography.caption.copyWith(color: t.textTertiary),
            ),
          ],
          if (widget.childrenDocs.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            DocumentChildPages(
              pages: widget.childrenDocs,
              onOpen: widget.onSelectChild,
            ),
          ],
        ],
      ),
    );
  }
}
