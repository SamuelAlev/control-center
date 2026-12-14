import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The editors installed on the server host, the remembered one first, then
/// in [kPreferredIdeIds] order. Empty for anyone who may not use the host:
/// an editor opens on the host's display.
List<IdeEditor> orderedInstalledEditors(
  List<IdeEditor> editors,
  String? selectedId,
) {
  final installed = [
    for (final e in editors)
      if (e.installed) e,
  ];
  int rank(IdeEditor e) {
    if (e.id == selectedId) {
      return -1;
    }
    final i = kPreferredIdeIds.indexOf(e.id);
    return i < 0 ? kPreferredIdeIds.length : i;
  }

  return installed..sort((a, b) => rank(a).compareTo(rank(b)));
}

/// Opens [pr]'s branch in [editor] on the server host and remembers [editor]
/// as the default. The host materializes the pull request's worktree (the
/// one the in-app workbench edits) and launches the editor there; the client
/// never shells out. A failure toasts.
Future<void> openPullRequestInEditor({
  required WidgetRef ref,
  required CcToastHandle? toaster,
  required AppLocalizations l10n,
  required PullRequest pr,
  required Repo repo,
  required IdeEditor editor,
}) async {
  final ide = ref.read(prWorktreeRpcProvider);
  final remember = ref.read(selectedIdeProvider.notifier).set(editor.id);
  try {
    await ide.openPrInEditor(
      repoFullName: pr.repoFullName,
      prNumber: pr.number,
      prExternalId: pr.externalId,
      editorId: editor.id,
      repoId: repo.id,
      title: pr.title,
    );
  } on AppException catch (e) {
    toaster?.show(
      l10n.failedToOpenInIde(editor.displayName, e.message),
      variant: CcToastVariant.danger,
    );
  } on Object catch (e) {
    toaster?.show(
      l10n.failedToOpenInIde(editor.displayName, '$e'),
      variant: CcToastVariant.danger,
    );
  }
  await remember;
}

/// Brand logos that are a single flat color and so must be tinted to the theme
/// foreground to read in both light and dark mode. Full-color logos (VS Code,
/// IntelliJ, …) are left untouched.
const Set<String> _monochromeLogos = {'cursor', 'zed', 'windsurf'};

/// An editor's brand logo from `assets/ide_logos/`, honoring whichever format
/// ships for it: a vector `.svg` (preferred) or a raster `.png`. [bundled] is
/// the set of bundled logo paths ([ideLogoAssetsProvider]); until it loads the
/// `.svg` path is assumed and the renderer's own error fallback covers a miss.
/// Monochrome logos take [color]; full-color logos keep their palette. Falls
/// back to an [AppIcons] glyph in [color].
class IdeLogo extends StatelessWidget {
  /// Creates an [IdeLogo].
  const IdeLogo({
    super.key,
    required this.editorId,
    required this.color,
    required this.bundled,
    this.size = 16,
  });

  /// The editor's id (`cursor`, `vscode`, …).
  final String editorId;

  /// The tint for monochrome logos and the fallback glyph.
  final Color color;

  /// The bundled logo asset paths.
  final Set<String> bundled;

  /// The logo's edge length.
  final double size;

  @override
  Widget build(BuildContext context) =>
      // A fixed square, so each row's label starts where an icon row's does.
      SizedBox.square(
        dimension: size,
        child: Center(child: _logo()),
      );

  Widget _logo() {
    final svgPath = 'assets/ide_logos/$editorId.svg';
    final pngPath = 'assets/ide_logos/$editorId.png';
    final monochrome = _monochromeLogos.contains(editorId);
    final fallback = Icon(
      editorId == 'warp' ? AppIcons.terminal : AppIcons.code,
      size: size,
      color: color,
    );
    if (!bundled.contains(svgPath) && bundled.contains(pngPath)) {
      return Image.asset(
        pngPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
        color: monochrome ? color : null,
        colorBlendMode: monochrome ? BlendMode.srcIn : null,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }
    return SvgPicture.asset(
      svgPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      colorFilter: monochrome ? ColorFilter.mode(color, BlendMode.srcIn) : null,
      placeholderBuilder: (_) => SizedBox(width: size, height: size),
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}
