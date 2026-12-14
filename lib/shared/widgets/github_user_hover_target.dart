import 'dart:async';

import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/core/domain/entities/github_user_profile.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:control_center/shared/widgets/github_login_label.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:control_center/shared/widgets/github_user_status_badge.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wraps [child] so hovering it for [showDelay] reveals a compact floating card
/// with the GitHub user's info (name, role, status, location, teams).
///
/// Mirrors [CcTooltip]'s hover mechanism (a [MouseRegion] + dwell [Timer]
/// driving a [CcOverlayAnchor]) but renders a light design-system card instead
/// of the dark tooltip ink. The profile is fetched lazily via
/// [githubUserProfileProvider], so idle rows cost nothing: the read starts when
/// the pointer arrives, so it runs during the dwell and the card usually opens
/// filled in. A person seen earlier this session opens from
/// [cachedGitHubUserProfile] at once. The card's avatar starts as a blurred
/// copy of the caller's own ([avatarUrl] at [avatarSize]) and sharpens. A bot/app — [isBot] from the forge's own account type, or a
/// `slug[bot]` login — gets a compact card instead: its App's display name
/// (resolved once per session, the slug until then), the slug beneath, a
/// "Bot" badge, and [avatarUrl] when the caller has one.
/// The card is informational (pointer events pass through it); leaving [child]
/// hides it.
class GitHubUserHoverTarget extends ConsumerStatefulWidget {
  /// Creates a [GitHubUserHoverTarget] for [login] wrapping [child].
  const GitHubUserHoverTarget({
    super.key,
    required this.login,
    required this.child,
    this.isBot = false,
    this.avatarUrl,
    this.avatarSize = 24,
    this.enabled = true,
    this.showDelay = const Duration(milliseconds: 450),
    this.targetAnchor = AlignmentDirectional.bottomStart,
    this.followerAnchor = AlignmentDirectional.topStart,
  });

  /// The GitHub login whose profile the card shows.
  final String login;

  /// The hover target.
  final Widget child;

  /// Whether [login] is a bot/app account, as the forge reported it. Shows
  /// the compact bot card instead of fetching a user profile.
  final bool isBot;

  /// The avatar the caller already shows for [login]. The card draws it from
  /// its first frame, without waiting for the profile.
  final String? avatarUrl;

  /// The size the caller shows [avatarUrl] at: the picture the card's larger
  /// avatar blurs up from.
  final double avatarSize;

  /// When false the card never shows (renders [child] verbatim).
  final bool enabled;

  /// Hover dwell before the card appears.
  final Duration showDelay;

  /// Point on the target the card aligns to.
  final AlignmentGeometry targetAnchor;

  /// Point on the card aligned to [targetAnchor].
  final AlignmentGeometry followerAnchor;

  @override
  ConsumerState<GitHubUserHoverTarget> createState() =>
      _GitHubUserHoverTargetState();
}

class _GitHubUserHoverTargetState extends ConsumerState<GitHubUserHoverTarget> {
  final CcOverlayController _controller = CcOverlayController();
  Timer? _timer;

  /// Keeps the profile read alive from pointer-enter until the pointer leaves,
  /// so the dwell is spent loading and the card joins the same read.
  ProviderSubscription<AsyncValue<GitHubUserProfile?>>? _prefetch;

  void _stopPrefetch() {
    _prefetch?.close();
    _prefetch = null;
  }

  @override
  void dispose() {
    _stopPrefetch();
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  bool get _active => widget.enabled && widget.login.isNotEmpty;

  bool get _isBot => githubAccountIsBot(widget.login, isBot: widget.isBot);

  void _onEnter() {
    if (!_active) {
      return;
    }
    _timer?.cancel();
    _timer = Timer(widget.showDelay, _show);
    _stopPrefetch();
    _prefetch = ref.listenManual(
      githubUserProfileProvider(
        _isBot ? githubBotLogin(widget.login) : widget.login,
      ),
      (_, _) {},
      // The card renders a failed read as the login alone.
      onError: (_, _) {},
    );
  }

  void _onExit() {
    _stopPrefetch();
    _timer?.cancel();
    _timer = null;
    _controller.hide();
  }

  void _show() {
    if (mounted) {
      _controller.show();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_active) {
      return widget.child;
    }
    return MouseRegion(
      onEnter: (_) => _onEnter(),
      onExit: (_) => _onExit(),
      child: CcOverlayAnchor(
        controller: _controller,
        targetAnchor: widget.targetAnchor,
        followerAnchor: widget.followerAnchor,
        offset: const Offset(0, 6),
        barrierDismissible: false,
        target: widget.child,
        overlayBuilder: (context, _) => _isBot
            ? _BotCardPanel(login: widget.login, avatarUrl: widget.avatarUrl)
            : _HoverCardPanel(
                login: widget.login,
                avatarUrl: widget.avatarUrl,
                avatarSize: widget.avatarSize,
              ),
      ),
    );
  }
}

/// The card frame shared by the profile and bot cards.
class _CardFrame extends StatelessWidget {
  const _CardFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return IgnorePointer(
      child: _FadeIn(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300, minWidth: 240),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: t.bgPrimary,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: t.borderSecondary),
              boxShadow: AppShadows.golden,
            ),
            child: Padding(padding: const EdgeInsets.all(14), child: child),
          ),
        ),
      ),
    );
  }
}

/// The compact card for a bot/app account: its avatar, its App's display name
/// with a "Bot" badge (no `@` handle framing, no `[bot]` suffix) and the slug
/// beneath. The App profile is asked for once per session; until it lands
/// (or when it cannot be read) the slug is the name.
class _BotCardPanel extends ConsumerWidget {
  const _BotCardPanel({required this.login, required this.avatarUrl});

  final String login;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final app = ref
        .watch(githubUserProfileProvider(githubBotLogin(login)))
        .value;
    final slug = githubBotDisplayName(login);
    final appName = app?.name.trim() ?? '';
    final name = appName.isNotEmpty ? appName : slug;
    final avatar = (avatarUrl?.isNotEmpty ?? false)
        ? avatarUrl
        : app?.avatarUrl;
    return _CardFrame(
      child: Row(
        children: [
          GitHubUserAvatar(
            login: slug,
            avatarUrl: avatar,
            size: 40,
            showHoverCard: false,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CcBadgedText(
                  name,
                  badge: l10n.githubBotAccount,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: t.textPrimary,
                  ),
                ),
                if (name != slug) ...[
                  const SizedBox(height: 2),
                  Text(
                    slug,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12.5, color: t.textTertiary),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The floating card body. A [ConsumerWidget] so it fetches the profile itself
/// (only mounted while the card is open, so the fetch is hover-scoped).
class _HoverCardPanel extends ConsumerWidget {
  const _HoverCardPanel({
    required this.login,
    required this.avatarUrl,
    required this.avatarSize,
  });

  final String login;
  final String? avatarUrl;
  final double avatarSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(githubUserProfileProvider(login));
    // Until this read answers (or when it fails) the card shows what the
    // session already knows about the person, not a bare login.
    final profile = async.value ?? cachedGitHubUserProfile(login);
    return _CardFrame(
      child: _Body(
        profile: profile,
        login: login,
        avatarUrl: avatarUrl,
        avatarSize: avatarSize,
      ),
    );
  }
}

/// The card contents, shared across loading/data (a null [profile] renders the
/// login-only fallback used while loading or on error).
class _Body extends StatelessWidget {
  const _Body({
    required this.profile,
    required this.login,
    required this.avatarUrl,
    required this.avatarSize,
  });

  final GitHubUserProfile? profile;
  final String login;

  /// The caller's own avatar for [login] and the size it shows it at.
  final String? avatarUrl;
  final double avatarSize;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);

    final name = (profile?.name.isNotEmpty ?? false)
        ? profile!.name
        : '@$login';
    final role = _role(profile);
    final subtitleParts = <String>[
      if (profile?.name.isNotEmpty ?? false) '@$login',
      ?role,
    ];
    final subtitle = subtitleParts.join(' · ');

    final status = profile?.status;
    final showStatus = status != null && statusHasContent(status);
    final location = profile?.location;
    final hasLocation = location != null && location.trim().isNotEmpty;
    final teams = profile?.orgTeams ?? const <String>[];
    final callerAvatar = avatarUrl?.isNotEmpty ?? false;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GitHubUserAvatar(
              login: login,
              // The caller's URL stays for the card's whole life: swapping to
              // the profile's spelling of the same picture would fade twice.
              avatarUrl: callerAvatar ? avatarUrl : profile?.avatarUrl,
              size: 40,
              previewSize: callerAvatar ? avatarSize : null,
              showHoverCard: false,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: t.textTertiary),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        if (showStatus) ...[
          const SizedBox(height: 12),
          GitHubUserStatusBadge(status: status),
        ],
        if (hasLocation) ...[
          const SizedBox(height: 12),
          _MetaRow(icon: AppIcons.mapPin, text: location.trim()),
        ],
        if (teams.isNotEmpty) ...[
          const SizedBox(height: 12),
          _TeamsSection(teams: teams, label: l10n.teamsSectionLabel),
        ],
      ],
    );
  }

  String? _role(GitHubUserProfile? profile) {
    if (profile == null) {
      return null;
    }
    final bio = profile.bio?.trim();
    if (bio != null && bio.isNotEmpty) {
      // Keep the card compact — first line only.
      final firstLine = bio.split('\n').first.trim();
      return firstLine.isEmpty ? null : firstLine;
    }
    final company = profile.company?.trim();
    if (company != null && company.isNotEmpty) {
      return company.startsWith('@') ? company.substring(1) : company;
    }
    return null;
  }
}

/// An icon + text metadata line (e.g. location).
class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 14, color: t.textTertiary),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.5, color: t.textSecondary),
          ),
        ),
      ],
    );
  }
}

/// A labelled wrap of team chips.
class _TeamsSection extends StatelessWidget {
  const _TeamsSection({required this.teams, required this.label});

  final List<String> teams;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Icon(AppIcons.users, size: 13, color: t.textTertiary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
                color: t.textTertiary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final team in teams)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: t.bgSecondary,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: t.borderSecondary),
                ),
                child: Text(
                  team,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: t.textSecondary,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Fades its child in on mount so the card animates each time it opens (the
/// [CcOverlayAnchor] rebuilds it fresh on show). Suppressed under reduced-motion.
class _FadeIn extends StatefulWidget {
  const _FadeIn({required this.child});

  final Widget child;

  @override
  State<_FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<_FadeIn> {
  bool _opaque = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _opaque = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final duration = CcMotion.resolve(context, CcMotion.fast);
    return AnimatedOpacity(
      opacity: _opaque ? 1 : 0,
      duration: duration,
      curve: CcMotion.standard,
      child: widget.child,
    );
  }
}
