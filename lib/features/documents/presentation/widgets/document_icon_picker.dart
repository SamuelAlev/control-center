import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

const List<String> _kDocumentEmojis = [
  '📘',
  '📝',
  '📐',
  '🎨',
  '🚀',
  '⚡',
  '🧭',
  '🧩',
  '🛠️',
  '✅',
  '🔥',
  '💡',
  '🎯',
  '🤖',
  '🏗️',
  '📊',
  '🔒',
  '📌',
  '🗂️',
  '🌿',
  '💬',
  '🧠',
  '🔬',
  '⚙️',
];

/// Popover content allowing the user to pick a vector icon + color swatch or
/// an emoji for a document (Linear-inspired).
class DocumentIconPicker extends StatefulWidget {
  /// Creates a [DocumentIconPicker].
  const DocumentIconPicker({
    super.key,
    required this.current,
    required this.onSelected,
    required this.onRecolored,
  });

  /// Currently selected icon, if any.
  final DocumentIcon? current;

  /// Invoked when an icon/emoji is chosen or reset (`null`): the pick that
  /// ends the picker.
  final ValueChanged<DocumentIcon?> onSelected;

  /// Invoked when a swatch recolors the current icon. Not a pick: the person
  /// is likely to choose an icon in that color next, so the picker stays.
  final ValueChanged<DocumentIcon> onRecolored;

  @override
  State<DocumentIconPicker> createState() => _DocumentIconPickerState();
}

class _DocumentIconPickerState extends State<DocumentIconPicker> {
  late int _tabIndex; // 0 = Icons, 1 = Emojis
  String? _selectedColor;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.current?.type == 'emoji' ? 1 : 0;
    _selectedColor = widget.current?.color;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final q = _search.trim().toLowerCase();

    final icons = [
      for (final e in kDocumentIconCatalog.entries)
        if (q.isEmpty ||
            documentIconLabel(l10n, e.key).toLowerCase().contains(q) ||
            e.key.toLowerCase().contains(q))
          e,
    ];

    return Container(
      width: 360,
      constraints: const BoxConstraints(maxHeight: 340),
      color: t.panel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.sm,
              AppSpacing.xs,
              AppSpacing.sm,
              0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: CcTabs(
                    height: 32,
                    selectedIndex: _tabIndex,
                    onChanged: (i) => setState(() => _tabIndex = i),
                    tabs: [
                      CcTab(l10n.documentIconsTab),
                      CcTab(l10n.documentEmojisTab),
                    ],
                  ),
                ),
                CcButton(
                  size: CcButtonSize.sm,
                  variant: CcButtonVariant.ghost,
                  onPressed: () => widget.onSelected(null),
                  child: Text(l10n.documentRemoveIcon),
                ),
              ],
            ),
          ),
          if (_tabIndex == 0) ...[
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: t.borderSecondary)),
              ),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final s in kDocumentIconSwatches)
                    CcTappable(
                      onPressed: () {
                        setState(() => _selectedColor = s.key);
                        final cur = widget.current;
                        if (cur != null && cur.type == 'icon') {
                          widget.onRecolored(
                            DocumentIcon(
                              type: 'icon',
                              value: cur.value,
                              color: s.key,
                            ),
                          );
                        }
                      },
                      semanticSelected: _selectedColor == s.key,
                      builder: (context, _) => Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: s.swatch,
                          border: Border.all(
                            color: _selectedColor == s.key
                                ? t.textPrimary
                                : t.borderSecondary,
                            width: _selectedColor == s.key ? 2 : 1,
                          ),
                        ),
                        child: _selectedColor == s.key
                            ? const Center(
                                child: Icon(
                                  AppIcons.check,
                                  size: 12,
                                  color: Color(0xFFFFFFFF),
                                ),
                              )
                            : null,
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: CcTextField(
                size: CcTextFieldSize.sm,
                hintText: l10n.documentSearchIcons,
                onChanged: (v) => setState(() => _search = v),
              ),
            ),
          ],
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: _tabIndex == 0
                    ? [
                        for (final entry in icons)
                          _pickerCell(
                            t,
                            selected:
                                widget.current?.type == 'icon' &&
                                widget.current?.value == entry.key,
                            tooltip: documentIconLabel(l10n, entry.key),
                            onTap: () => widget.onSelected(
                              DocumentIcon(
                                type: 'icon',
                                value: entry.key,
                                color: _selectedColor,
                              ),
                            ),
                            child: Icon(
                              entry.value,
                              size: 18,
                              color: resolveDocumentIconColor(
                                _selectedColor,
                                t,
                              ),
                            ),
                          ),
                      ]
                    : [
                        for (final emoji in _kDocumentEmojis)
                          _pickerCell(
                            t,
                            selected:
                                widget.current?.type == 'emoji' &&
                                widget.current?.value == emoji,
                            tooltip: emoji,
                            onTap: () => widget.onSelected(
                              DocumentIcon(type: 'emoji', value: emoji),
                            ),
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 18, height: 1.0),
                            ),
                          ),
                      ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pickerCell(
    DesignSystemTokens t, {
    required bool selected,
    required String tooltip,
    required VoidCallback onTap,
    required Widget child,
  }) => CcTooltip(
    message: tooltip,
    child: CcTappable(
      onPressed: onTap,
      semanticLabel: tooltip,
      semanticSelected: selected,
      builder: (context, states) => Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: selected || states.contains(WidgetState.hovered)
              ? t.hoverStrong
              : t.surface,
          border: Border.all(color: selected ? t.accent : t.borderSecondary),
        ),
        child: Center(child: child),
      ),
    ),
  );
}
