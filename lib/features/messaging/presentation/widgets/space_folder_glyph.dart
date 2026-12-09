import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart'
    show kDocumentIconCatalog;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Resolves a folder hue to a concrete colour. A picked colour is itself;
/// semantic presets come from tokens, and the presets with no token are the
/// same sanctioned categorical values project swatches use. A hue always sits
/// beside the folder's name.
Color spaceFolderColorValue(DesignSystemTokens t, SpaceFolderColor color) {
  final rgb = color.rgb;
  if (rgb != null) {
    return Color(0xFF000000 | rgb);
  }
  return switch (color.name) {
    'red' => t.fgErrorPrimary,
    'orange' => const Color(0xFFEF6820),
    'amber' => t.fgWarningPrimary,
    'green' => t.fgSuccessPrimary,
    'teal' => const Color(0xFF15B79E),
    // Not the brand token: the brand is rust, and it would read as red.
    'blue' => DesignSystemPalette.sky500,
    'purple' => const Color(0xFF7A5AF8),
    'pink' => const Color(0xFFEE46BC),
    _ => t.textSecondary,
  };
}

/// The fill of the open space's card inside a folder with a hue: a second,
/// stronger layer of that hue over the folder's wash, so the open space
/// stands out in whatever colour the person picked.
Color spaceFolderActiveFill(Color hue, {required bool dark}) =>
    hue.withValues(alpha: dark ? 0.22 : 0.16);

/// Tells the rows inside a folder block which hue the block is washed in.
class SpaceFolderHue extends InheritedWidget {
  /// Creates a [SpaceFolderHue] of [color] around [child].
  const SpaceFolderHue({super.key, required this.color, required super.child});

  /// The folder's resolved hue.
  final Color color;

  /// The hue of the folder block around [context], or null outside one.
  static Color? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SpaceFolderHue>()?.color;

  @override
  bool updateShouldNotify(SpaceFolderHue oldWidget) => oldWidget.color != color;
}

/// The soft wash of a folder's hue, drawn behind the folder and the spaces
/// it holds so the block reads as one. Faint enough that row text keeps its
/// contrast; the dark theme needs a little more to show at all. Null for a
/// folder nobody gave a hue: it stays as plain as the rest of the list.
Color? spaceFolderTint(
  DesignSystemTokens t,
  SpaceFolderColor color, {
  required bool dark,
}) => color == SpaceFolderColor.neutral
    ? null
    : spaceFolderColorValue(t, color).withValues(alpha: dark ? 0.14 : 0.08);

/// A folder and the spaces it holds. With a hue the block sits on one wash
/// of it, tells its rows the hue, and keeps a little air below so it stands
/// apart from the next; without one it is just its rows.
class SpaceFolderBlock extends StatelessWidget {
  /// Creates a [SpaceFolderBlock].
  const SpaceFolderBlock({super.key, required this.color, required this.child});

  /// The folder's hue.
  final SpaceFolderColor color;

  /// The folder row and its spaces.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final tint = spaceFolderTint(
      t,
      color,
      dark: context.ccTheme?.isDark ?? false,
    );
    if (tint == null) {
      return child;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: CustomPaint(
        painter: SpaceFolderWash(tint),
        child: SpaceFolderHue(
          color: spaceFolderColorValue(t, color),
          child: child,
        ),
      ),
    );
  }
}

/// Paints a folder block's wash edge to edge: the sidebar insets its rows,
/// and the wash runs past that inset to the sidebar's own edges.
class SpaceFolderWash extends CustomPainter {
  /// Creates a [SpaceFolderWash] of [color].
  const SpaceFolderWash(this.color);

  /// The wash.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawRect(
    Rect.fromLTRB(-AppSpacing.sm, 0, size.width + AppSpacing.sm, size.height),
    Paint()..color = color,
  );

  @override
  bool shouldRepaint(SpaceFolderWash oldDelegate) => oldDelegate.color != color;
}

/// The name of a folder hue in the person's language; a picked colour is
/// named by its hex code.
String spaceFolderColorLabel(AppLocalizations l10n, SpaceFolderColor color) =>
    switch (color.name) {
      'neutral' => l10n.spaceFolderColorNeutral,
      'red' => l10n.spaceFolderColorRed,
      'orange' => l10n.spaceFolderColorOrange,
      'amber' => l10n.spaceFolderColorAmber,
      'green' => l10n.spaceFolderColorGreen,
      'teal' => l10n.spaceFolderColorTeal,
      'blue' => l10n.spaceFolderColorBlue,
      'purple' => l10n.spaceFolderColorPurple,
      'pink' => l10n.spaceFolderColorPink,
      final hex => hex.toUpperCase(),
    };

/// What the server said about a refused folder change, in the person's
/// language. The server names the reason as `data.kind`.
String spaceFolderErrorMessage(AppLocalizations l10n, Object error) {
  final data = error is RemoteRpcException ? error.data : null;
  return switch (data is Map ? data['kind'] : null) {
    'space_folder_locked' => l10n.spaceFolderLocked,
    'space_folder_needs_share' ||
    'space_folder_needs_person' => l10n.spaceFolderNeedsShare,
    'space_folder_denied' => l10n.spaceFolderDenied,
    _ => l10n.spaceFolderActionFailed,
  };
}

/// Runs a folder change and reports a refusal as a toast.
Future<void> runSpaceFolderAction(
  BuildContext context,
  Future<void> Function() action,
) async {
  final toasts = CcToastScope.maybeOf(context);
  final l10n = AppLocalizations.of(context);
  try {
    await action();
  } on Object catch (error) {
    toasts?.show(
      spaceFolderErrorMessage(l10n, error),
      variant: CcToastVariant.danger,
    );
  }
}

/// A folder's mark: its own glyph, emoji or monogram in its hue, or the plain
/// folder icon when it has none.
class SpaceFolderGlyph extends StatelessWidget {
  /// Creates a [SpaceFolderGlyph].
  const SpaceFolderGlyph({
    super.key,
    required this.icon,
    required this.color,
    this.open = false,
    this.size = 16,
    this.neutralInk,
  });

  /// The folder's own glyph, or null for the plain folder icon.
  final SpaceFolderIcon? icon;

  /// Hue of the glyph.
  final SpaceFolderColor color;

  /// Whether the plain folder icon is drawn open.
  final bool open;

  /// Edge of the square the mark is drawn in.
  final double size;

  /// Ink of a folder with no hue, when the row supplies its own (so the mark
  /// follows the row's hover and selection). Defaults to secondary text.
  final Color? neutralInk;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final tint = color == SpaceFolderColor.neutral && neutralInk != null
        ? neutralInk!
        : spaceFolderColorValue(t, color);
    final custom = icon;
    final Widget mark = switch (custom?.kind) {
      null => Icon(
        open ? AppIcons.folderOpen : AppIcons.folder,
        size: size,
        color: tint,
      ),
      SpaceFolderIconKind.glyph => Icon(
        kDocumentIconCatalog[custom!.value] ?? AppIcons.folder,
        size: size,
        color: tint,
      ),
      SpaceFolderIconKind.emoji => Text(
        custom!.value,
        maxLines: 1,
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontSize: size * 0.85,
          height: 1,
          decoration: TextDecoration.none,
        ),
      ),
      SpaceFolderIconKind.monogram => Text(
        custom!.value.toUpperCase(),
        maxLines: 1,
        textScaler: TextScaler.noScaling,
        style: CcTypography.caption.copyWith(
          fontSize:
              size *
              switch (custom.value.runes.length) {
                1 => 0.78,
                2 => 0.6,
                _ => 0.46,
              },
          height: 1,
          fontWeight: FontWeight.w700,
          color: tint,
          decoration: TextDecoration.none,
        ),
      ),
    };
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: Center(
          child: OverflowBox(
            maxWidth: size * 1.5,
            maxHeight: size * 1.5,
            child: mark,
          ),
        ),
      ),
    );
  }
}
