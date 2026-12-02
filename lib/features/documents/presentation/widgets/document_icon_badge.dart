import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Named icon keys exposed by `DocumentIconPicker` mapped cleanly to bundled
/// `AppIcons` vector glyphs (never Unicode stand-ins).
const Map<String, IconData> kDocumentIconCatalog = {
  'fileText': AppIcons.fileText,
  'workflow': AppIcons.workflow,
  'rocket': AppIcons.rocket,
  'layers': AppIcons.layers,
  'code': AppIcons.code,
  'terminal': AppIcons.terminal,
  'cpu': AppIcons.cpu,
  'network': AppIcons.network,
  'bug': AppIcons.bug,
  'shield': AppIcons.shield,
  'keyRound': AppIcons.keyRound,
  'compass': AppIcons.compass,
  'bookMarked': AppIcons.bookMarked,
  'notebookText': AppIcons.notebookText,
  'lightbulb': AppIcons.lightbulb,
  'sparkles': AppIcons.sparkles,
  'bot': AppIcons.bot,
  'target': AppIcons.target,
  'flag': AppIcons.flag,
  'flame': AppIcons.flame,
  'trophy': AppIcons.trophy,
  'users': AppIcons.users,
  'folder': AppIcons.folder,
  'globe': AppIcons.globe,
};

/// The name of catalog icon [key] in the person's language: its tooltip and
/// what the picker's search matches.
String documentIconLabel(AppLocalizations l10n, String key) => switch (key) {
  'fileText' => l10n.documentIconFileText,
  'workflow' => l10n.documentIconWorkflow,
  'rocket' => l10n.documentIconRocket,
  'layers' => l10n.documentIconLayers,
  'code' => l10n.documentIconCode,
  'terminal' => l10n.documentIconTerminal,
  'cpu' => l10n.documentIconCpu,
  'network' => l10n.documentIconNetwork,
  'bug' => l10n.documentIconBug,
  'shield' => l10n.documentIconShield,
  'keyRound' => l10n.documentIconKeyRound,
  'compass' => l10n.documentIconCompass,
  'bookMarked' => l10n.documentIconBookMarked,
  'notebookText' => l10n.documentIconNotebookText,
  'lightbulb' => l10n.documentIconLightbulb,
  'sparkles' => l10n.documentIconSparkles,
  'bot' => l10n.documentIconBot,
  'target' => l10n.documentIconTarget,
  'flag' => l10n.documentIconFlag,
  'flame' => l10n.documentIconFlame,
  'trophy' => l10n.documentIconTrophy,
  'users' => l10n.documentIconUsers,
  'folder' => l10n.documentIconFolder,
  'globe' => l10n.documentIconGlobe,
  _ => key,
};

/// Color swatches matching Linear-inspired picker + DESIGN.md clarity.
const List<({String? key, Color swatch})> kDocumentIconSwatches = [
  (key: null, swatch: Color(0xFF71717A)),
  (key: '#64748B', swatch: Color(0xFF64748B)),
  (key: '#4F46E5', swatch: Color(0xFF4F46E5)),
  (key: '#0EA5E9', swatch: Color(0xFF0EA5E9)),
  (key: '#22C55E', swatch: Color(0xFF22C55E)),
  (key: '#EAB308', swatch: Color(0xFFEAB308)),
  (key: '#F97316', swatch: Color(0xFFF97316)),
  (key: '#EF4444', swatch: Color(0xFFEF4444)),
];

/// Parses a swatch `#RRGGBB` string or falls back to `t.textSecondary`.
Color resolveDocumentIconColor(String? colorKey, DesignSystemTokens t) {
  if (colorKey == null || colorKey.isEmpty) {
    return t.textSecondary;
  }
  final normalized = colorKey.startsWith('#') ? colorKey.substring(1) : colorKey;
  if (normalized.length == 6) {
    final parsed = int.tryParse('FF$normalized', radix: 16);
    if (parsed != null) {
      return Color(parsed);
    }
  }
  return t.textSecondary;
}

/// Renders a document's icon (custom vector icon, emoji, or kind default).
class DocumentIconBadge extends StatelessWidget {
  /// Creates a [DocumentIconBadge].
  const DocumentIconBadge({
    super.key,
    required this.icon,
    required this.kind,
    this.size = 18,
  });

  /// Custom icon metadata, if set.
  final DocumentIcon? icon;

  /// Fallback kind when [icon] is null.
  final DocumentKind kind;

  /// Icon square dimension in logical px.
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final custom = icon;
    if (custom != null && custom.type == 'emoji') {
      return SizedBox(
        width: size,
        height: size,
        child: Center(
          child: Text(
            custom.value,
            style: TextStyle(fontSize: size * 0.85, height: 1.0),
          ),
        ),
      );
    }
    final Color color = resolveDocumentIconColor(custom?.color, t);
    final IconData glyph = custom != null && custom.type == 'icon'
        ? (kDocumentIconCatalog[custom.value] ??
              (kind == DocumentKind.canvas
                  ? AppIcons.workflow
                  : AppIcons.fileText))
        : (kind == DocumentKind.canvas ? AppIcons.workflow : AppIcons.fileText);
    return Icon(glyph, size: size, color: color);
  }
}
