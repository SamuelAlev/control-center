import 'dart:ui';

import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One request to open a pull request's title bar menu at the pointer:
/// `position` is global, `serial` tells two requests at one spot apart.
typedef PrTitleBarMenuRequest = ({int serial, Offset position});

/// Carries a right-click on the pull request's breadcrumb to its title bar
/// menu. The two are siblings in the title bar, so the breadcrumb asks here
/// and the menu, which owns the rows and their gates, listens and opens.
class PrTitleBarMenuRequests extends Notifier<PrTitleBarMenuRequest?> {
  /// Creates the notifier for [pr].
  PrTitleBarMenuRequests(this.pr);

  /// The pull request whose menu is asked for.
  final PrRef pr;

  @override
  PrTitleBarMenuRequest? build() => null;

  /// Asks the menu to open at [position] (global).
  void openAt(Offset position) {
    state = (serial: (state?.serial ?? 0) + 1, position: position);
  }
}

/// The latest request to open the title bar menu of a pull request, or null
/// when none was made while its breadcrumb is on screen.
final prTitleBarMenuRequestProvider = NotifierProvider.family
    .autoDispose<PrTitleBarMenuRequests, PrTitleBarMenuRequest?, PrRef>(
      PrTitleBarMenuRequests.new,
    );
