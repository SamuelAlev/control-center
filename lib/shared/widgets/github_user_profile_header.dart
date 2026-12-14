import 'package:cc_domain/core/domain/entities/github_user_profile.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/shared/widgets/charts/activity_heatmap.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:control_center/shared/widgets/github_user_status_badge.dart';
import 'package:flutter/widgets.dart';

/// Renders a GitHub user's avatar, name, @login, bio and optionally a
/// contribution heatmap. Shared between the hover card and the profile page.
class GitHubUserProfileHeader extends StatelessWidget {
  /// Creates a [GitHubUserProfileHeader].
  const GitHubUserProfileHeader({
    super.key,
    required this.profile,
    this.contributions,
    this.avatarSize = 56,
    this.avatarPreviewSize,
    this.heatmapWeeks = 26,
    this.showHeatmap = true,
    // When true the heatmap sits beside the avatar/info block instead of
    // below it — suits wide layouts like the full profile page.
    this.heatmapInline = false,
    // Optional widget appended at the bottom of the name/bio column.
    this.infoFooter,
  });

  /// The GitHub user profile data to display.
  final GitHubUserProfile profile;

  /// The contribution calendar behind the heatmap. It is read apart from
  /// [profile] and lands later; the heatmap fades in when it does.
  final GitHubContributionCalendar? contributions;

  /// The size of the avatar in logical pixels.
  final double avatarSize;

  /// The size this avatar was last shown at before this header opened (a row,
  /// a hover card). That small picture is shown blurred until the one for
  /// [avatarSize] has loaded.
  final double? avatarPreviewSize;

  /// Number of weeks to show in the contribution heatmap.
  final int heatmapWeeks;

  /// Whether to show the contribution heatmap.
  final bool showHeatmap;

  /// When true, the heatmap sits beside the avatar/info block instead of below it.
  final bool heatmapInline;

  /// Optional widget appended at the bottom of the name/bio column.
  final Widget? infoFooter;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem!;
    final isDark = context.ccTheme?.isDark ?? false;

    final Widget avatarDisc = GitHubUserAvatar(
      login: profile.login,
      avatarUrl: profile.avatarUrl,
      size: avatarSize,
      previewSize: avatarPreviewSize,
      showHoverCard: false,
    );

    // The status rides the avatar as a badge instead of sitting beside the
    // name: a long status overflowed the header row on the profile page.
    final status = profile.status;
    final avatar = status != null && statusHasContent(status)
        ? GitHubUserStatusAvatarBadge(
            status: status,
            avatarSize: avatarSize,
            child: avatarDisc,
          )
        : avatarDisc;

    final infoBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (profile.name.isNotEmpty)
          Text(
            profile.name,
            style: CcTypography.body.copyWith(
              fontWeight: FontWeight.w700,
              color: tokens.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        Text(
          '@${profile.login}',
          style: CcTypography.caption.copyWith(
            color: tokens.textTertiary,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (profile.bio != null && profile.bio!.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            profile.bio!,
            style: CcTypography.caption.copyWith(color: tokens.textSecondary),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        if (infoFooter != null) ...[const SizedBox(height: 10), infoFooter!],
      ],
    );

    final calendar = contributions;
    final heatmap = showHeatmap && calendar != null
        ? _HeatmapFadeIn(child: _buildHeatmap(tokens, isDark, calendar))
        : null;

    if (heatmapInline && heatmap != null) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          avatar,
          const SizedBox(width: 16),
          Expanded(child: infoBlock),
          const SizedBox(width: 20),
          heatmap,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            avatar,
            const SizedBox(width: 12),
            Expanded(child: infoBlock),
          ],
        ),
        if (heatmap != null) ...[const SizedBox(height: 14), heatmap],
      ],
    );
  }

  Widget _buildHeatmap(
    DesignSystemTokens tokens,
    bool isDark,
    GitHubContributionCalendar calendar,
  ) {
    final data = <DateTime, ActivityCell>{};
    for (final week in calendar.weeks) {
      for (final day in week.contributionDays) {
        final key = DateTime(day.date.year, day.date.month, day.date.day);
        data[key] = ActivityCell(runsCompleted: day.contributionCount);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ActivityHeatmap(
          data: data,
          weeks: heatmapWeeks,
          cellSize: 10,
          cellGap: 2,
          cellRadius: 2,
          showLegend: false,
          palette: isDark ? _brandBlueDark : _brandBlueLight,
          tooltipBuilder: _contributionTooltip,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${_formatNumber(calendar.totalContributions)} contributions in the last year',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: tokens.textTertiary,
          ),
        ),
      ],
    );
  }

  static const _brandBlueLight = [
    DesignSystemPalette.gray100,
    DesignSystemPalette.brand100,
    DesignSystemPalette.brand300,
    DesignSystemPalette.brand500,
    DesignSystemPalette.brand600,
  ];

  static const _brandBlueDark = [
    DesignSystemPalette.gray800,
    DesignSystemPalette.brand950,
    DesignSystemPalette.brand700,
    DesignSystemPalette.brand500,
    DesignSystemPalette.brand400,
  ];

  static String _formatNumber(int n) {
    if (n >= 1000) {
      final k = n / 1000;
      return '${k.toStringAsFixed(k < 10 ? 1 : 0)}k';
    }
    return n.toString();
  }

  static String _contributionTooltip(DateTime date, ActivityCell cell) {
    final count = cell.runsCompleted;
    final formatted = _formatLongDate(date);
    if (count == 0) {
      return 'No contributions on $formatted';
    }
    return '$count ${count == 1 ? 'contribution' : 'contributions'} on $formatted';
  }

  static String _formatLongDate(DateTime d) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }
}

/// Fades the heatmap in when its calendar lands after the rest of the header.
class _HeatmapFadeIn extends StatefulWidget {
  const _HeatmapFadeIn({required this.child});

  final Widget child;

  @override
  State<_HeatmapFadeIn> createState() => _HeatmapFadeInState();
}

class _HeatmapFadeInState extends State<_HeatmapFadeIn> {
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _shown = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: _shown ? 1 : 0,
    duration: CcMotion.resolveFade(context, CcMotion.moderate),
    curve: CcMotion.standard,
    child: widget.child,
  );
}
