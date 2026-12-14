import 'package:cc_domain/cc_domain.dart' show RepoOpKind;
import 'package:cc_host/cc_host.dart' show RepoOp;

/// Reads [login]'s contribution calendar (a `GitHubContributionCalendar.toJson`
/// wire map, or null) on [actingUserId]'s own GitHub sign-in.
typedef GitHubContributionsReader =
    Future<Map<String, dynamic>?> Function(
      String login,
      String actingUserId, {
      required bool force,
    });

/// `github.userContributions {login, force?}`: the last year's contribution
/// calendar of a GitHub user, `{calendar}` (null for a bot, an organization,
/// an unknown login or a caller who is not signed in to GitHub).
///
/// Split from `github.userProfile` because it is the slow part: GitHub takes
/// well over a second to compute it, and only the profile page draws it.
/// Global data keyed by login, so not workspace-scoped, and read on the
/// CALLER's own credential like the profile.
List<RepoOp> buildGitHubContributionsOps(GitHubContributionsReader read) => [
  RepoOp(
    name: 'github.userContributions',
    kind: RepoOpKind.read,
    workspaceScoped: false,
    requiredArgs: ['login'],
    handler: (ctx) async => {
      'calendar': await read(
        ctx.args['login'] as String,
        ctx.userId,
        force: ctx.args['force'] == true,
      ),
    },
  ),
];
