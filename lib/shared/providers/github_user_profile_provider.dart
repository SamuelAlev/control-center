import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/core/domain/entities/github_user_profile.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';

import 'package:control_center/di/demo_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Fetches a GitHub user's profile (name, bio, status, organizations, teams).
///
/// Resolved SERVER-SIDE over RPC (the thin client holds no GitHub token); a
/// public profile is global data keyed only by login, so the op is not
/// workspace-scoped. Auto-disposed when no widgets are listening.
/// A GitHub App bot (`slug[bot]`, see [githubBotLogin]) resolves to its App's
/// public profile (display name, avatar; `GET /apps/{slug}` on the server).
/// A bot is asked about once per session: its answer, or its miss, is kept in
/// [cachedGitHubUserProfile] and a failed read is a quiet null, so a bot shown
/// on every row neither refetches on each mount nor retries in a loop.
///
/// Every resolution seeds [cachedGitHubUserProfile], which is what lets a
/// surface render the display name on its FIRST frame instead of swapping it in
/// a round trip later — see [cachedGitHubUserProfile] for why that matters.
final Set<String> _pendingForceUserProfiles = <String>{};

/// Forces a fresh server fetch of [login]'s GitHub profile.
Future<GitHubUserProfile?> refreshGitHubUserProfile(
  WidgetRef ref,
  String login,
) {
  final normalized = login.trim().toLowerCase();
  if (normalized.isNotEmpty) {
    _pendingForceUserProfiles.add(normalized);
  }
  return ref.refresh(githubUserProfileProvider(login).future);
}

/// Fetches a GitHub user's profile (name, bio, status, organizations, teams).
///
/// Resolved SERVER-SIDE over RPC (the thin client holds no GitHub token); a
/// public profile is global data keyed only by login, so the op is not
/// workspace-scoped. Auto-disposed when no widgets are listening.
/// A GitHub App bot (`slug[bot]`, see [githubBotLogin]) resolves to its App's
/// public profile (display name, avatar; `GET /apps/{slug}` on the server).
/// A bot is asked about once per session: its answer, or its miss, is kept in
/// [cachedGitHubUserProfile] and a failed read is a quiet null, so a bot shown
/// on every row neither refetches on each mount nor retries in a loop.
///
/// Every resolution seeds [cachedGitHubUserProfile], which is what lets a
/// surface render the display name on its FIRST frame instead of swapping it in
/// a round trip later — see [cachedGitHubUserProfile] for why that matters.
final githubUserProfileProvider = FutureProvider.autoDispose
    .family<GitHubUserProfile?, String>((ref, login) async {
      if (login.isEmpty) {
        return null;
      }
      // A demo server holds no forge credential and `github.*` is absent from
      // its op registry. The hovercard appears all over the PR surface, so an
      // ungated call put "Unknown op" under every avatar; a null profile is
      // the same state as a login GitHub has never heard of, which the card
      // already renders as plain initials.
      if (ref.watch(isDemoServerProvider)) {
        return null;
      }
      final force = _pendingForceUserProfiles.remove(
        login.trim().toLowerCase(),
      );
      final isBot = isGitHubBotLogin(login);
      if (isBot && !force && _profileMemo.containsKey(login.toLowerCase())) {
        return _profileMemo[login.toLowerCase()];
      }
      final Map<String, dynamic> data;
      try {
        data = await ref.watch(rpcClientProvider).call('github.userProfile', {
          'login': login,
          if (force) 'force': true,
        });
      } on Object {
        if (!isBot) {
          rethrow;
        }
        // The bot keeps its slug; asking again is the next session's job.
        _rememberProfile(login, null);
        return null;
      }
      final profile = data['profile'];
      if (profile is! Map) {
        _rememberProfile(login, null);
        return null;
      }
      final parsed = GitHubUserProfile.fromWire(
        profile.cast<String, dynamic>(),
      );
      _rememberProfile(login, parsed);
      return parsed;
    });

/// Profiles resolved earlier in this session, keyed by lower-cased login.
/// The provider is `autoDispose`, so leaving a screen throws its result away and the next
/// screen showing the same person starts from nothing again.
/// For anything rendered INLINE it is a layout shift on every visit: the PR meta strip has
/// only `@login` to draw until the profile lands, then swaps in a name-plus-handle pair
/// roughly twice as wide, which re-wraps the strip and moves the whole description down the
/// page.
final Map<String, GitHubUserProfile?> _profileMemo = {};
const int _maxMemoEntries = 256;

void _rememberProfile(String login, GitHubUserProfile? profile) {
  final key = login.toLowerCase();
  _profileMemo
    ..remove(key)
    ..[key] = profile;
  while (_profileMemo.length > _maxMemoEntries) {
    _profileMemo.remove(_profileMemo.keys.first);
  }
}

/// The profile for [login] if this session already resolved one, else null.
///
/// Read it to seed a first frame, then watch [githubUserProfileProvider] for
/// the authoritative value. A null answer means "not known yet", not "no such
/// user" — a login that genuinely has no profile memoizes as a null entry and
/// still reads back as null, which is the same rendering decision either way.
GitHubUserProfile? cachedGitHubUserProfile(String login) =>
    _profileMemo[login.toLowerCase()];

final Set<String> _pendingForceUserContributions = <String>{};

/// Forces a fresh server fetch of [login]'s contribution calendar.
Future<GitHubContributionCalendar?> refreshGitHubUserContributions(
  WidgetRef ref,
  String login,
) {
  final normalized = login.trim().toLowerCase();
  if (normalized.isNotEmpty) {
    _pendingForceUserContributions.add(normalized);
  }
  return ref.refresh(githubUserContributionsProvider(login).future);
}

/// The last year's contribution calendar of a GitHub user, or null (a bot, an
/// organization, an unknown login, not signed in to GitHub).
///
/// Its own read, apart from [githubUserProfileProvider]: GitHub takes well
/// over a second to compute it, about three times the rest of the profile, and
/// only the profile page draws it. Bundled, every hover card waited for a
/// heatmap it never showed.
final githubUserContributionsProvider = FutureProvider.autoDispose
    .family<GitHubContributionCalendar?, String>((ref, login) async {
      if (login.isEmpty || isGitHubBotLogin(login)) {
        return null;
      }
      // Same reason as the profile: a demo server has no forge credential.
      if (ref.watch(isDemoServerProvider)) {
        return null;
      }
      final force = _pendingForceUserContributions.remove(
        login.trim().toLowerCase(),
      );
      final data = await ref.watch(rpcClientProvider).call(
        'github.userContributions',
        {'login': login, if (force) 'force': true},
      );
      final calendar = data['calendar'];
      return calendar is Map
          ? GitHubContributionCalendar.fromWire(
              calendar.cast<String, dynamic>(),
            )
          : null;
    });
