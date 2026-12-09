import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_feeds_section.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The feed list's header actions: refresh every feed, and add one.
///
/// Adding sits on the card it adds to. The page holds more than the
/// newsfeed, so a page-level button would not say what it adds.
class NewsfeedFeedsActions extends ConsumerWidget {
  /// Creates a [NewsfeedFeedsActions].
  const NewsfeedFeedsActions({super.key, required this.refreshing});

  /// Whether a refresh of every feed is running.
  final bool refreshing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isDemo = ref.watch(isDemoServerProvider);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CcButton(
          variant: CcButtonVariant.secondary,
          size: CcButtonSize.sm,
          loading: refreshing,
          icon: AppIcons.refreshCw,
          onPressed: refreshing
              ? null
              : () => ref
                    .read(newsfeedRefreshControllerProvider.notifier)
                    .refreshAll(),
          child: Text(l10n.refreshAll),
        ),
        const SizedBox(width: AppSpacing.sm),
        CcTooltip(
          // demo: real feeds, fixed list — `newsfeed.addFeed` is not exposed.
          message: isDemo ? l10n.demoUnavailableFeeds : '',
          child: CcButton(
            onPressed: isDemo ? null : () => showAddFeedDialog(context, ref),
            icon: AppIcons.plus,
            size: CcButtonSize.sm,
            child: Text(l10n.addFeed),
          ),
        ),
      ],
    );
  }
}
