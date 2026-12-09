import 'package:cc_domain/features/newsfeed/domain/entities/rss_feed.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_add_feed_form.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_feeds_actions.dart';
import 'package:control_center/features/newsfeed/presentation/widgets/feed_favicon.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_hover_reveal.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Settings → You → General, under Newsfeed: the signed-in user's feed registry — enable,
/// remove and add feeds, and refresh them all. The list is per-user; another user's feeds
/// are never visible here.
class NewsfeedFeedsSection extends ConsumerWidget {
  /// Creates a [NewsfeedFeedsSection].
  const NewsfeedFeedsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final feedsAsync = ref.watch(feedsProvider);
    final refreshing = ref.watch(newsfeedRefreshControllerProvider);

    return feedsAsync.when(
      data: (feeds) => _FeedsCard(feeds: feeds, refreshing: refreshing),
      loading: () => const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CcSpinner()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(24),
        child: Text(l10n.failedToLoadFeeds('$e')),
      ),
    );
  }
}

class _FeedsCard extends ConsumerWidget {
  const _FeedsCard({required this.feeds, required this.refreshing});

  final List<RssFeed> feeds;
  final bool refreshing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = context.designSystem;
    final l10n = AppLocalizations.of(context);
    return SectionCard(
      label: l10n.feedsCount(feeds.length),
      padding: const EdgeInsets.only(top: AppSpacing.md),
      headerPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 8, 0),
      headerAlignment: CrossAxisAlignment.center,
      trailing: NewsfeedFeedsActions(refreshing: refreshing),
      child: feeds.isEmpty
          ? Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                l10n.noFeedsYet,
                style: CcTypography.caption.copyWith(
                  color:
                      tokens?.textTertiary ??
                      theme.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: feeds.length,
              separatorBuilder: (_, _) => const CcDivider(),
              itemBuilder: (_, i) => _FeedRow(feed: feeds[i]),
            ),
    );
  }
}

/// One feed. Its enable switch and delete stay hidden until the row is
/// hovered or focused ([SettingsHoverReveal]); the status dot on the favicon
/// and the dimmed row carry the enabled state at rest.
class _FeedRow extends ConsumerStatefulWidget {
  const _FeedRow({required this.feed});

  final RssFeed feed;

  @override
  ConsumerState<_FeedRow> createState() => _FeedRowState();
}

class _FeedRowState extends ConsumerState<_FeedRow> {
  bool _hovered = false;

  RssFeed get feed => widget.feed;

  String _subtitle(AppLocalizations l10n) {
    if (feed.hasError) {
      return feed.lastError!;
    }
    final fetched = _relativeUpdatedLabel(l10n, feed.lastFetchedAt);
    if (feed.description.isNotEmpty) {
      return fetched == null
          ? feed.description
          : '${feed.description}  ·  $fetched';
    }
    return fetched ?? feed.url;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tokens = context.designSystem;
    final l10n = AppLocalizations.of(context);
    final isDemo = ref.watch(isDemoServerProvider);
    final dimmed = !feed.enabled && !feed.hasError;
    // Demo rows are a fixture: their disabled controls stay in view to carry
    // the reason in a tooltip.
    final active = isDemo || _hovered;
    final row = Opacity(
      opacity: dimmed ? 0.6 : 1,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 8, 10),
        child: Row(
          children: [
            _FaviconBadge(feed: feed),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    feed.name,
                    style: CcTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: tokens?.textPrimary ?? colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _subtitle(l10n),
                    style: CcTypography.caption.copyWith(
                      color: feed.hasError
                          ? (tokens?.textWarningPrimary ??
                                Colors.amber.shade800)
                          : (tokens?.textTertiary ?? colors.onSurfaceVariant),
                      height: 1.4,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SettingsHoverReveal(
              active: active,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.sm,
                children: [
                  CcSwitch(
                    value: feed.enabled,
                    // demo: the subscription list is fixed. Every one of these
                    // is a `newsfeed.*` management op the demo server does not
                    // expose, so an enabled control could only ever raise a
                    // toast.
                    onChanged: isDemo
                        ? null
                        : (v) => ref
                              .read(newsfeedRepositoryProvider)
                              .setFeedEnabled(feed.id, enabled: v),
                  ),
                  CcIconButton(
                    variant: CcButtonVariant.ghostDestructive,
                    icon: AppIcons.trash2,
                    size: CcButtonSize.sm,
                    tooltip: isDemo ? l10n.demoUnavailableFeeds : l10n.delete,
                    semanticLabel: l10n.delete,
                    onPressed: isDemo ? null : () => _confirmDelete(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: row,
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCcDialog<bool>(
      context: context,
      builder: (dialogContext) => CcDialog(
        title: l10n.deleteFeedConfirm(feed.name),
        content: Text(l10n.deleteFeedBody),
        actions: [
          CcButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            variant: CcButtonVariant.secondary,
            child: Text(l10n.cancel),
          ),
          CcButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            variant: CcButtonVariant.destructive,
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(newsfeedRepositoryProvider).deleteFeed(feed.id);
    }
  }
}

/// Favicon with a small status dot overlay (error / disabled / active).
class _FaviconBadge extends StatelessWidget {
  const _FaviconBadge({required this.feed});

  final RssFeed feed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem;
    final colors = Theme.of(context).colorScheme;
    final dotColor = feed.hasError
        ? (tokens?.fgWarningPrimary ?? Colors.amber)
        : feed.enabled
        ? (tokens?.fgSuccessPrimary ?? Colors.green)
        : (tokens?.fgDisabled ?? colors.onSurfaceVariant);
    final ringColor = tokens?.bgPrimary ?? colors.surface;
    return SizedBox(
      width: 32,
      height: 32,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(child: FeedFavicon(feed: feed, size: 28)),
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
                border: Border.all(color: ringColor, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Formats a feed's last-fetched timestamp as a relative "Updated …" label,
/// or null when it has never been fetched.
String? _relativeUpdatedLabel(AppLocalizations l10n, DateTime? when) {
  if (when == null) {
    return null;
  }
  final ago = DateTime.now().difference(when);
  if (ago.inDays > 0) {
    return l10n.updatedDaysAgo(ago.inDays);
  } else if (ago.inHours > 0) {
    return l10n.updatedHoursAgo(ago.inHours);
  } else if (ago.inMinutes > 0) {
    return l10n.updatedMinutesAgo(ago.inMinutes);
  }
  return l10n.updatedJustNow;
}

/// Opens the add-feed dialog and, on submit, registers the feed host-side and
/// fetches it once so the list shows content immediately.
Future<void> showAddFeedDialog(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final existingFeeds = await ref.read(feedsProvider.future);
  if (!context.mounted) {
    return;
  }
  final result = await showCcDialog<NewsfeedAddFeedResult?>(
    context: context,
    builder: (dialogContext) => CcDialog(
      title: l10n.addFeed,
      content: SizedBox(
        width: 420,
        child: NewsfeedAddFeedForm(
          existingFeeds: existingFeeds,
          onSubmit: (r) => Navigator.pop(dialogContext, r),
          onCancel: () => Navigator.pop(dialogContext),
        ),
      ),
    ),
  );

  if (result == null) {
    return;
  }

  final repo = ref.read(newsfeedRepositoryProvider);
  final feed = await repo.addFeed(
    name: result.name,
    url: result.url,
    userAgent: result.userAgent,
  );
  await repo.refreshFeed(feed.id);
}
