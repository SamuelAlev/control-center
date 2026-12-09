import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_color_picker.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_emoji_grid.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_icon_picker.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_field.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// A folder's name and appearance as the person left the dialog.
typedef SpaceFolderStyle = ({
  String name,
  SpaceFolderIcon? icon,
  SpaceFolderColor color,
});

/// Asks for a folder's name, glyph and hue. [folder] is the folder being
/// customized, or null for a new one. Returns null when cancelled.
Future<SpaceFolderStyle?> showSpaceFolderStyleDialog(
  BuildContext context, {
  required SpaceFolder? folder,
}) => showCcDialog<SpaceFolderStyle>(
  context: context,
  builder: (_) => _SpaceFolderStyleDialog(folder: folder),
);

class _SpaceFolderStyleDialog extends StatefulWidget {
  const _SpaceFolderStyleDialog({required this.folder});

  final SpaceFolder? folder;

  @override
  State<_SpaceFolderStyleDialog> createState() =>
      _SpaceFolderStyleDialogState();
}

class _SpaceFolderStyleDialogState extends State<_SpaceFolderStyleDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.folder?.name ?? '',
  );
  late final TextEditingController _emoji = TextEditingController(
    text: _initial(SpaceFolderIconKind.emoji),
  );
  late final TextEditingController _monogram = TextEditingController(
    text: _initial(SpaceFolderIconKind.monogram),
  );
  late SpaceFolderIconKind _kind =
      widget.folder?.icon?.kind ?? SpaceFolderIconKind.glyph;
  late String? _glyph = widget.folder?.icon?.kind == SpaceFolderIconKind.glyph
      ? widget.folder!.icon!.value
      : null;
  late SpaceFolderColor _color =
      widget.folder?.color ?? SpaceFolderColor.neutral;

  String _initial(SpaceFolderIconKind kind) =>
      widget.folder?.icon?.kind == kind ? widget.folder!.icon!.value : '';

  @override
  void initState() {
    super.initState();
    _name.addListener(_changed);
    _emoji.addListener(_keepOneEmoji);
    _monogram.addListener(_changed);
  }

  @override
  void dispose() {
    _name.dispose();
    _emoji.dispose();
    _monogram.dispose();
    super.dispose();
  }

  void _changed() => setState(() {});

  /// A field for one emoji: whatever is typed or pasted last replaces it.
  void _keepOneEmoji() {
    final typed = _emoji.text.trim().characters;
    if (typed.length > 1 || typed.string != _emoji.text) {
      final last = typed.isEmpty ? '' : typed.last;
      _emoji.value = TextEditingValue(
        text: last,
        selection: TextSelection.collapsed(offset: last.length),
      );
      return;
    }
    _changed();
  }

  /// The glyph the open tab describes, or null for the plain folder icon.
  SpaceFolderIcon? get _icon => switch (_kind) {
    SpaceFolderIconKind.glyph => SpaceFolderIcon.tryParse('glyph', _glyph),
    SpaceFolderIconKind.emoji => SpaceFolderIcon.tryParse('emoji', _emoji.text),
    SpaceFolderIconKind.monogram => SpaceFolderIcon.tryParse(
      'monogram',
      _monogram.text,
    ),
  };

  bool get _nameValid {
    final name = _name.text.trim();
    return name.isNotEmpty && name.length <= SpaceFolder.maxNameLength;
  }

  void _removeIcon() => setState(() {
    _glyph = null;
    _emoji.clear();
    _monogram.clear();
  });

  void _save() {
    if (_nameValid) {
      Navigator.of(
        context,
      ).pop((name: _name.text.trim(), icon: _icon, color: _color));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final icon = _icon;
    return CcDialog(
      title: widget.folder == null
          ? l10n.newSpaceFolder
          : l10n.spaceFolderCustomizeTitle,
      onClose: () => Navigator.of(context).pop(),
      maxWidth: 460,
      // The fields scroll when the window is too short for all three; the
      // title and the buttons stay put.
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: (MediaQuery.sizeOf(context).height - 240).clamp(
            160.0,
            double.infinity,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SettingsField(
                label: l10n.nameLabel,
                layout: SettingsFieldLayout.stacked,
                child: Row(
                  children: [
                    // The folder as the sidebar will draw it.
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: t.surface,
                        border: Border.all(color: t.borderSecondary),
                      ),
                      child: Center(
                        child: SpaceFolderGlyph(
                          icon: icon,
                          color: _color,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: CcTextField(
                        controller: _name,
                        autofocus: true,
                        hintText: l10n.folderName,
                        maxLength: SpaceFolder.maxNameLength,
                        onSubmitted: (_) => _save(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SettingsField(
                label: l10n.spaceFolderIconKindIcon,
                layout: SettingsFieldLayout.stacked,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CcSegmentedToggle<SpaceFolderIconKind>(
                      fullWidth: true,
                      value: _kind,
                      onChanged: (kind) => setState(() => _kind = kind),
                      segments: [
                        CcSegment(
                          value: SpaceFolderIconKind.glyph,
                          label: l10n.spaceFolderIconKindIcon,
                        ),
                        CcSegment(
                          value: SpaceFolderIconKind.emoji,
                          label: l10n.spaceFolderIconKindEmoji,
                        ),
                        CcSegment(
                          value: SpaceFolderIconKind.monogram,
                          label: l10n.spaceFolderIconKindMonogram,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    switch (_kind) {
                      SpaceFolderIconKind.glyph => SpaceFolderGlyphGrid(
                        value: _glyph,
                        color: _color,
                        onChanged: (key) => setState(() => _glyph = key),
                      ),
                      SpaceFolderIconKind.emoji => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CcTextField(
                            controller: _emoji,
                            size: CcTextFieldSize.sm,
                            hintText: l10n.spaceFolderEmojiHint,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          SpaceFolderEmojiGrid(
                            value: _emoji.text,
                            onChanged: (emoji) => _emoji.text = emoji,
                          ),
                        ],
                      ),
                      SpaceFolderIconKind.monogram => CcTextField(
                        controller: _monogram,
                        size: CcTextFieldSize.sm,
                        hintText: l10n.spaceFolderMonogramHint,
                        maxLength: SpaceFolderIcon.maxMonogramLetters,
                        onSubmitted: (_) => _save(),
                      ),
                    },
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Shown for an emoji too: the hue also washes the folder's block.
              SettingsField(
                label: l10n.spaceFolderColor,
                layout: SettingsFieldLayout.stacked,
                child: SpaceFolderColorPicker(
                  value: _color,
                  onChanged: (color) => setState(() => _color = color),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (icon != null)
          CcButton(
            variant: CcButtonVariant.ghost,
            onPressed: _removeIcon,
            child: Text(l10n.spaceFolderRemoveIcon),
          ),
        CcButton(
          variant: CcButtonVariant.secondary,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        CcButton(
          onPressed: _nameValid ? _save : null,
          child: Text(widget.folder == null ? l10n.create : l10n.save),
        ),
      ],
    );
  }
}
