import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Builds the controls that trail a route's title-bar breadcrumb, right after
/// its last crumb: a record's own menu, for instance. Returns null to show
/// none for this state of the route.
///
/// The shell owns where they sit; the feature that owns the route decides
/// what they are. Builders run inside the title bar's build, so `ref` and
/// `context` are live.
typedef BreadcrumbActionsBuilder =
    Widget? Function(WidgetRef ref, BuildContext context, GoRouterState state);

/// Route `fullPath` pattern (the breadcrumb registry's keys) → the actions
/// trailing that route's breadcrumb.
///
/// Composed in `lib/di/breadcrumb_actions_registry.dart` from what each
/// feature contributes, so the shell never imports a feature's presentation.
typedef BreadcrumbActionsRegistry = Map<String, BreadcrumbActionsBuilder>;
