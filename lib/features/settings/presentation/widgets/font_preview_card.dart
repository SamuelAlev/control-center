import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/core/theme/system_font_loader.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_font_specimens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the preview is for an app (UI) font or a code (monospace) font.
enum FontContext {
  /// App/UI font context.
  app,

  /// Code/monospace font context.
  code,
}

/// The font picker's preview of the font under the pointer: the same
/// specimen the Appearance page shows, in a square hairline frame.
///
/// For system fonts this widget loads the font file into Flutter's engine the
/// first time it is shown, through the platform seam
/// ([loadSystemFontFromFile]), inert on web, which has no local font files.
class FontPreviewCard extends ConsumerStatefulWidget {
  /// Creates a new [FontPreviewCard].
  const FontPreviewCard({super.key, required this.font, required this.context});

  /// The font to preview.
  final FontSelection font;

  /// Whether to preview as app text or code.
  final FontContext context;

  @override
  ConsumerState<FontPreviewCard> createState() => _FontPreviewCardState();
}

class _FontPreviewCardState extends ConsumerState<FontPreviewCard> {
  bool _isLoading = false;
  bool _loaded = false;

  @override
  void didUpdateWidget(covariant FontPreviewCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.font != widget.font) {
      _loaded = false;
      _maybeLoadSystemFont();
    }
  }

  @override
  void initState() {
    super.initState();
    _maybeLoadSystemFont();
  }

  Future<void> _maybeLoadSystemFont() async {
    if (widget.font.source == FontSource.system &&
        widget.font.filePath != null &&
        !_loaded) {
      setState(() => _isLoading = true);
      // Through the conditional-import seam, never `dart:io` directly: this
      // widget also builds on web, where `File(...)` throws.
      await loadSystemFontFromFile(widget.font.family, widget.font.filePath!);
      if (mounted) {
        setState(() {
          _isLoading = false;
          _loaded = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final Widget content;
    if (_isLoading) {
      content = const Center(child: CcSpinner(size: 20));
    } else if (widget.context == FontContext.app) {
      content = AppFontSpecimen(font: widget.font);
    } else {
      content = CodeFontSpecimen(
        font: widget.font,
        ligatures: ref.watch(codeFontLigaturesProvider),
      );
    }
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        border: Border.all(color: tokens.borderSecondary),
      ),
      child: content,
    );
  }
}
