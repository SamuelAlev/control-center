import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:flutter/widgets.dart';

/// Whether a GitHub account is a bot/app: the forge's own flag when the caller
/// has one ([isBot], e.g. a GraphQL `Bot` reviewer), else the REST `[bot]`
/// login suffix.
bool githubAccountIsBot(String login, {bool isBot = false}) =>
    isBot || isGitHubBotLogin(login);

/// The name a GitHub account is shown under, as plain text (tooltips, menu
/// labels, semantic labels, sentence placeholders).
///
/// A person: [login]. A bot: its App's display name when this session has
/// already resolved it, else its slug — never the `[bot]` suffix. Pair it with
/// the "Bot" badge ([GitHubLoginLabel]) or [githubAccountSemanticsLabel] so
/// the kind is not lost.
String githubAccountName(String login, {bool isBot = false}) {
  if (!githubAccountIsBot(login, isBot: isBot)) {
    return login;
  }
  return _appName(cachedGitHubUserProfile(githubBotLogin(login))?.name) ??
      githubBotDisplayName(login);
}

/// What a screen reader hears for a GitHub account: the name, then "Bot" for
/// a bot ("Review Helper, Bot").
String githubAccountSemanticsLabel(
  BuildContext context,
  String login, {
  bool isBot = false,
}) => CcBadgedText.semanticsLabel(
  githubAccountName(login, isBot: isBot),
  githubAccountIsBot(login, isBot: isBot)
      ? AppLocalizations.of(context).githubBotAccount
      : null,
);

String? _appName(String? name) {
  final trimmed = name?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

/// The one way a GitHub login is rendered as a name.
///
/// A person shows `[prefix][login]` (e.g. `@ada`). A bot/app shows its name —
/// the App's display name when known, else the slug, never `name[bot]` — and a
/// compact neutral "Bot" badge after it. The name ellipsizes before the badge
/// is pushed out, and a screen reader hears "name, Bot".
///
/// It never fetches: a bot's App name is used once this session resolved it
/// (the reviewers rail, the bot hover card and the PR author line ask for
/// it), so list and inline surfaces cost no request and never reflow a
/// sentence when a name lands.
///
/// Sizes to its content; in a bounded row wrap it in [Flexible] or
/// [Expanded] like the [Text] it replaces.
class GitHubLoginLabel extends StatelessWidget {
  /// Creates a [GitHubLoginLabel].
  const GitHubLoginLabel({
    super.key,
    required this.login,
    this.isBot = false,
    this.style,
    this.prefix = '',
  });

  /// The account's login, as the forge reported it (`slug[bot]` included).
  final String login;

  /// The forge's own bot flag, for logins that carry no `[bot]` suffix.
  final bool isBot;

  /// The name style; the ambient [DefaultTextStyle] when null.
  final TextStyle? style;

  /// Put before a person's login (`@`). A bot's name is not a handle and
  /// takes none.
  final String prefix;

  @override
  Widget build(BuildContext context) {
    if (!githubAccountIsBot(login, isBot: isBot)) {
      return Text(
        '$prefix$login',
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        style: style,
      );
    }
    return CcBadgedText(
      githubAccountName(login, isBot: true),
      badge: AppLocalizations.of(context).githubBotAccount,
      style: style,
    );
  }
}
