import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/media/disk_cached_network_image.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/utils/github_avatar_url.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Displays a GitHub user's avatar with optional hover-card navigation.
class GitHubUserAvatar extends ConsumerStatefulWidget {
  /// Creates a [GitHubUserAvatar].
  const GitHubUserAvatar({
    super.key,
    required this.login,
    this.avatarUrl,
    this.size = 24,
    this.previewSize,
    this.showHoverCard = true,
  });

  /// The GitHub login (username) of the user.
  final String login;

  /// Optional URL to the user's avatar image.
  final String? avatarUrl;

  /// The size of the avatar in logical pixels.
  final double size;

  /// The size this same avatar is already shown at elsewhere on screen (the
  /// row a card opened from). Its small picture is then shown blurred until
  /// the one for [size] has loaded, instead of an empty disc.
  final double? previewSize;

  /// Whether the avatar is a button that opens the user's profile.
  final bool showHoverCard;

  @override
  ConsumerState<GitHubUserAvatar> createState() => _GitHubUserAvatarState();
}

class _GitHubUserAvatarState extends ConsumerState<GitHubUserAvatar> {
  void _navigateToProfile() {
    GoRouter.of(
      context,
    ).go(userProfileRoute(context.currentWorkspaceId!, widget.login));
  }

  @override
  Widget build(BuildContext context) {
    final initial = widget.login.isNotEmpty
        ? widget.login[0].toUpperCase()
        : '?';

    Widget avatar;
    if (widget.avatarUrl != null && widget.avatarUrl!.isNotEmpty) {
      final dpr = MediaQuery.devicePixelRatioOf(context);
      final sized = sizedGitHubAvatarUrl(widget.avatarUrl!, widget.size, dpr);
      final previewSize = widget.previewSize;
      final small = previewSize == null || previewSize >= widget.size
          ? sized
          : sizedGitHubAvatarUrl(widget.avatarUrl!, previewSize, dpr);
      avatar = CcAvatar(
        image: DiskCachedNetworkImage(MediaProxyScope.urlOf(context, sized)),
        // Same rung of the width ladder means the same picture, already
        // cached: nothing to blur up from.
        preview: small == sized
            ? null
            : DiskCachedNetworkImage(MediaProxyScope.urlOf(context, small)),
        size: widget.size,
        initials: initial,
      );
    } else {
      avatar = CcAvatar(size: widget.size, initials: initial);
    }

    if (!widget.showHoverCard || isGitHubBotLogin(widget.login)) {
      return avatar;
    }

    return CcTappable(
      onPressed: _navigateToProfile,
      semanticLabel: widget.login,
      borderRadius: BorderRadius.circular(widget.size / 2),
      // The button carries the name; the avatar's own initials node would
      // announce it a second time.
      builder: (context, _) => ExcludeSemantics(child: avatar),
    );
  }
}
