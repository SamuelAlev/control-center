import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_title_bar_menu_provider.dart';
import 'package:control_center/shared/widgets/secondary_press_region.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Makes the pull request's breadcrumb open its title bar menu on a
/// right-click, at the pointer: the same menu the "…" button after it opens.
///
/// Pointer only, so it adds nothing to semantics: the button is the menu's
/// accessible way in. The breadcrumb stays inert to the primary button, so
/// the window still drags from it.
class PrBreadcrumbMenuRegion extends ConsumerWidget {
  /// Creates a [PrBreadcrumbMenuRegion].
  const PrBreadcrumbMenuRegion({
    super.key,
    required this.prRef,
    required this.child,
  });

  /// The pull request the breadcrumb names.
  final PrRef prRef;

  /// The breadcrumb's content.
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Not a GestureDetector: the title bar would stop dragging the window
    // from the breadcrumb.
    return SecondaryPressRegion(
      onSecondaryPress: ref
          .read(prTitleBarMenuRequestProvider(prRef).notifier)
          .openAt,
      child: child,
    );
  }
}
