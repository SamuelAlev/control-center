import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/providers/pr_code_owners_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart'
    show PrRef;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Hands the viewer's code ownership of a pull request's files to the diff
/// below it, so a file header can mark itself without the diff view carrying
/// the answer through every layer. Absent (or null) means no marks.
class PrCodeOwnershipScope extends InheritedWidget {
  /// Creates the scope.
  const PrCodeOwnershipScope({
    super.key,
    required this.ownership,
    required super.child,
  });

  /// The viewer's ownership; null while unknown or when there is none.
  final PrViewerCodeOwnership? ownership;

  /// The viewer's ownership from the nearest scope, or null when there is
  /// none. Rebuilds the caller when it arrives.
  static PrViewerCodeOwnership? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<PrCodeOwnershipScope>()
      ?.ownership;

  /// Whether the viewer is a code owner of [path], as far as the nearest
  /// scope knows. Rebuilds the caller when the answer arrives.
  static bool owns(BuildContext context, String path) =>
      maybeOf(context)?.owns(path) ?? false;

  @override
  bool updateShouldNotify(PrCodeOwnershipScope oldWidget) =>
      !identical(oldWidget.ownership, ownership);
}

/// Puts this pull request's [PrCodeOwnershipScope] above [child]: the file
/// tree and the diff both read it.
class PrCodeOwnershipHost extends ConsumerWidget {
  /// Creates the host.
  const PrCodeOwnershipHost({
    super.key,
    required this.prRef,
    required this.child,
  });

  /// The pull request.
  final PrRef prRef;

  /// The subtree that marks owned files.
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => PrCodeOwnershipScope(
    ownership: ref.watch(prViewerCodeOwnershipProvider(prRef)),
    child: child,
  );
}

/// The small shield that marks a file the viewer is a code owner of.
class PrCodeOwnerShield extends StatelessWidget {
  /// Creates the shield.
  const PrCodeOwnerShield({super.key, this.size = 14});

  /// Icon size.
  final double size;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return CcTooltip(
      message: AppLocalizations.of(context).codeOwnerOfFile,
      child: Icon(AppIcons.shield, size: size, color: tokens.textTertiary),
    );
  }
}
