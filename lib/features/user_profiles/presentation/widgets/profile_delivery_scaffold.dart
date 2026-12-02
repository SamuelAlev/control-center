import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// Identity card and PR table for a user or team profile.
///
/// The PR queue owns the [CustomScrollView]. This widget supplies the
/// identity card as the first sliver so the All / Open / Merged /
/// Closed control, repo rail and table header can pin while the rows scroll.
class ProfileDeliveryScaffold extends StatelessWidget {
  /// Creates the shared profile body.
  const ProfileDeliveryScaffold({
    super.key,
    required this.header,
    required this.queue,
  });

  /// Profile identity card.
  final Widget header;

  /// All-state PR browser. Reads [ProfileDeliveryLeading] and hosts the
  /// page [CustomScrollView] so the table chrome can pin.
  final Widget queue;

  @override
  Widget build(BuildContext context) {
    return ProfileDeliveryLeading(
      leading: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: header,
      ),
      child: queue,
    );
  }
}

/// Paints the profile identity card as the first sliver of the PR queue's
/// [CustomScrollView].
class ProfileDeliveryLeading extends InheritedWidget {
  /// Creates the leading-content scope.
  const ProfileDeliveryLeading({
    super.key,
    required this.leading,
    required super.child,
  });

  /// Identity card, already padded to the page gutter.
  final Widget leading;

  /// The leading content if this profile body is mounted, otherwise null
  /// (queue-only tests).
  static Widget? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProfileDeliveryLeading>()
        ?.leading;
  }

  @override
  bool updateShouldNotify(ProfileDeliveryLeading oldWidget) =>
      leading != oldWidget.leading;
}
