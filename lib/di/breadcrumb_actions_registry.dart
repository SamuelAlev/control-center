import 'package:control_center/features/pr_review/presentation/breadcrumb_contributions.dart';
import 'package:control_center/features/shell/breadcrumbs/breadcrumb_actions.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The composition root for the title bar's trailing breadcrumb actions. A
/// feature decides what trails its routes' breadcrumbs in its own
/// `presentation/breadcrumb_contributions.dart`; this file only maps each to
/// its route. A provider so a widget test can pump the title bar with none.
final breadcrumbActionsProvider = Provider<BreadcrumbActionsRegistry>(
  (ref) => {pullRequestDetailRoutePattern: pullRequestBreadcrumbActions},
);
