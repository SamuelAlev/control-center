import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// The name a GitHub account is shown under on the phone: a person's login,
/// or a bot's slug (never `name[bot]`).
String githubAccountName(String login) => githubBotDisplayName(login);

/// A GitHub account's name. A bot/app — the forge's [isBot] flag or a
/// `slug[bot]` login — shows its slug and a compact "Bot" badge; the name
/// ellipsizes before the badge is pushed out, and a screen reader hears
/// "name, Bot".
class GitHubAccountLabel extends StatelessWidget {
  /// Creates a [GitHubAccountLabel].
  const GitHubAccountLabel(
    this.login, {
    super.key,
    this.isBot = false,
    this.style,
  });

  /// The account's login, as the forge reported it.
  final String login;

  /// The forge's own bot flag, for logins that carry no `[bot]` suffix.
  final bool isBot;

  /// The name style.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final bot = isBot || isGitHubBotLogin(login);
    return CcBadgedText(
      githubAccountName(login),
      badge: bot ? AppLocalizations.of(context).githubBotAccount : null,
      style: style,
    );
  }
}
