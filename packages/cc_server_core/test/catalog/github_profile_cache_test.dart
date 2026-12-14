import 'dart:async';

import 'package:cc_domain/core/domain/entities/github_team_profile.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/github_profile_activity.dart';
import 'package:cc_server_core/src/catalog/github_profile_cache.dart';
import 'package:test/test.dart';

Repo _repo(String id, String owner, String name) => Repo(
  id: id,
  name: '$owner/$name',
  path: '/repos/$owner/$name',
  remoteOwner: owner,
  remoteName: name,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

GitHubProfileActivity _activity(int id) => GitHubProfileActivity(
  repos: [GitHubProfileRepoPullRequests(repoId: 'r$id', prs: const [])],
);

GitHubTeamProfile _team(String slug) => GitHubTeamProfile(
  organization: 'acme',
  slug: slug,
  name: slug,
  avatarUrl: '',
  url: '',
  members: [GitHubTeamMember(login: 'ada', name: 'Ada', avatarUrl: '')],
);

void main() {
  group('GitHubProfileCache', () {
    test('returns cached entry within TTL and reloads after expiry', () async {
      var now = DateTime.utc(2026, 1, 1, 12, 0, 0);
      final cache = GitHubProfileCache(
        userProfileTtl: const Duration(minutes: 5),
        now: () => now,
      );
      var loads = 0;

      final first = await cache.getUserProfile(
        actingUserId: 'u1',
        login: 'Ada',
        load: () async {
          loads++;
          return {'login': 'ada', 'call': loads};
        },
      );
      now = now.add(const Duration(minutes: 4));
      final second = await cache.getUserProfile(
        actingUserId: 'u1',
        login: 'ada',
        load: () async {
          loads++;
          return {'login': 'ada', 'call': loads};
        },
      );
      expect(loads, 1);
      expect(second, same(first));

      now = now.add(const Duration(minutes: 2));
      final third = await cache.getUserProfile(
        actingUserId: 'u1',
        login: 'ada',
        load: () async {
          loads++;
          return {'login': 'ada', 'call': loads};
        },
      );
      expect(loads, 2);
      expect(third?['call'], 2);
    });

    test('coalesces concurrent calls for the same key', () async {
      final cache = GitHubProfileCache();
      final completer = Completer<GitHubTeamProfile?>();
      var loads = 0;

      final f1 = cache.getTeamProfile(
        actingUserId: 'u1',
        organization: 'acme',
        slug: 'core',
        load: () {
          loads++;
          return completer.future;
        },
      );
      final f2 = cache.getTeamProfile(
        actingUserId: 'u1',
        organization: 'ACME',
        slug: 'CORE',
        load: () {
          loads++;
          return completer.future;
        },
      );

      expect(loads, 1);
      completer.complete(_team('core'));
      final results = await Future.wait([f1, f2]);
      expect(results[0]?.slug, 'core');
      expect(results[1]?.slug, 'core');
    });

    test('force: true bypasses cache and overwrites stored value', () async {
      final cache = GitHubProfileCache();
      var loads = 0;

      final first = await cache.getProfileActivity(
        workspaceId: 'ws-1',
        actingUserId: 'u1',
        targetKey: 'user:ada',
        visibleRepos: [_repo('r1', 'acme', 'app')],
        load: () async => _activity(++loads),
      );
      final forced = await cache.getProfileActivity(
        workspaceId: 'ws-1',
        actingUserId: 'u1',
        targetKey: 'user:ada',
        visibleRepos: [_repo('r1', 'acme', 'app')],
        force: true,
        load: () async => _activity(++loads),
      );
      final after = await cache.getProfileActivity(
        workspaceId: 'ws-1',
        actingUserId: 'u1',
        targetKey: 'user:ada',
        visibleRepos: [_repo('r1', 'acme', 'app')],
        load: () async => _activity(++loads),
      );

      expect(loads, 2);
      expect(first.repos.single.repoId, 'r1');
      expect(forced.repos.single.repoId, 'r2');
      expect(after.repos.single.repoId, 'r2');
    });

    test(
      'isolates entries by actingUserId, workspaceId, and visibleRepos',
      () async {
        final cache = GitHubProfileCache();
        var loads = 0;
        final repoA = _repo('r1', 'acme', 'app');
        final repoB = _repo('r2', 'acme', 'api');

        await cache.getProfileActivity(
          workspaceId: 'ws-1',
          actingUserId: 'u1',
          targetKey: 'user:ada',
          visibleRepos: [repoA],
          load: () async => _activity(++loads),
        );
        await cache.getProfileActivity(
          workspaceId: 'ws-1',
          actingUserId: 'u2',
          targetKey: 'user:ada',
          visibleRepos: [repoA],
          load: () async => _activity(++loads),
        );
        await cache.getProfileActivity(
          workspaceId: 'ws-2',
          actingUserId: 'u1',
          targetKey: 'user:ada',
          visibleRepos: [repoA],
          load: () async => _activity(++loads),
        );
        await cache.getProfileActivity(
          workspaceId: 'ws-1',
          actingUserId: 'u1',
          targetKey: 'user:ada',
          visibleRepos: [repoA, repoB],
          load: () async => _activity(++loads),
        );
        // Same repo set in a different order hits the existing entry.
        await cache.getProfileActivity(
          workspaceId: 'ws-1',
          actingUserId: 'u1',
          targetKey: 'user:ada',
          visibleRepos: [repoB, repoA],
          load: () async => _activity(++loads),
        );

        expect(loads, 4);
      },
    );

    test(
      'invalidateUser drops entries and stops pre-invalidation in-flight write',
      () async {
        final cache = GitHubProfileCache();
        final staleCompleter = Completer<GitHubProfileActivity>();
        var loads = 0;

        final staleFuture = cache.getProfileActivity(
          workspaceId: 'ws-1',
          actingUserId: 'u1',
          targetKey: 'user:ada',
          visibleRepos: [_repo('r1', 'acme', 'app')],
          load: () {
            loads++;
            return staleCompleter.future;
          },
        );

        cache.invalidateUser('u1', workspaceId: 'ws-1');
        staleCompleter.complete(_activity(1));
        await staleFuture;

        final fresh = await cache.getProfileActivity(
          workspaceId: 'ws-1',
          actingUserId: 'u1',
          targetKey: 'user:ada',
          visibleRepos: [_repo('r1', 'acme', 'app')],
          load: () async {
            loads++;
            return _activity(9);
          },
        );

        expect(loads, 2);
        expect(fresh.repos.single.repoId, 'r9');
      },
    );

    test('does not cache errors or null profiles', () async {
      final cache = GitHubProfileCache();
      var errorLoads = 0;

      await expectLater(
        cache.getUserProfile(
          actingUserId: 'u1',
          login: 'ada',
          load: () async {
            errorLoads++;
            throw StateError('boom');
          },
        ),
        throwsStateError,
      );

      final nullResult = await cache.getUserProfile(
        actingUserId: 'u1',
        login: 'ada',
        load: () async {
          errorLoads++;
          return null;
        },
      );
      expect(nullResult, isNull);

      final realResult = await cache.getUserProfile(
        actingUserId: 'u1',
        login: 'ada',
        load: () async {
          errorLoads++;
          return {'login': 'ada'};
        },
      );
      expect(errorLoads, 3);
      expect(realResult?['login'], 'ada');
    });
  });

  group('GitHubProfileCache app profiles', () {
    Map<String, dynamic> app(String name) => {
      'login': 'review-helper',
      'name': name,
      'avatarUrl': 'https://avatars.githubusercontent.com/in/7?v=4',
    };

    test('a resolved App name is kept for the long TTL', () async {
      var now = DateTime.utc(2026, 1, 1, 12);
      final cache = GitHubProfileCache(now: () => now);
      var loads = 0;
      Future<Map<String, dynamic>?> read() => cache.getAppProfile(
        actingUserId: 'u1',
        login: 'Review-Helper[bot]',
        load: () async {
          loads++;
          return app('Review Helper');
        },
      );

      expect((await read())?['name'], 'Review Helper');
      now = now.add(const Duration(hours: 11));
      expect((await read())?['name'], 'Review Helper');
      expect(loads, 1);

      now = now.add(const Duration(hours: 2));
      await read();
      expect(loads, 2);
    });

    test('a forbidden or failed read is a cached miss, not an error', () async {
      var now = DateTime.utc(2026, 1, 1, 12);
      final cache = GitHubProfileCache(now: () => now);
      var loads = 0;
      Future<Map<String, dynamic>?> read() => cache.getAppProfile(
        actingUserId: 'u1',
        login: 'review-helper[bot]',
        load: () async {
          loads++;
          throw StateError('403 Resource not accessible');
        },
      );

      expect(await read(), isNull);
      expect(await read(), isNull);
      expect(loads, 1, reason: 'a miss is not retried on every render');

      now = now.add(const Duration(minutes: 31));
      expect(await read(), isNull);
      expect(loads, 2, reason: 'a miss expires sooner than a hit');
    });

    test('an App profile is keyed per acting person', () async {
      final cache = GitHubProfileCache();
      final seen = <String>[];
      Future<Map<String, dynamic>?> read(String userId) => cache.getAppProfile(
        actingUserId: userId,
        login: 'review-helper[bot]',
        load: () async {
          seen.add(userId);
          return userId == 'u1' ? app('Review Helper') : null;
        },
      );

      expect((await read('u1'))?['name'], 'Review Helper');
      expect(await read('u2'), isNull);
      expect(seen, ['u1', 'u2']);
    });

    // The profile and the contribution calendar share a (person, login) key
    // shape. Sharing a lane too would hand a hover card's light answer to the
    // profile page, or make the card wait on the slow calendar read.
    test(
      'the contribution calendar has a lane apart from the profile',
      () async {
        final cache = GitHubProfileCache();
        final slowCalendar = Completer<Map<String, dynamic>?>();
        var calendarLoads = 0;
        Future<Map<String, dynamic>?> calendar() => cache.getUserContributions(
          actingUserId: 'u1',
          login: 'Sam',
          load: () {
            calendarLoads++;
            return slowCalendar.future;
          },
        );

        final pending = calendar();
        // The profile answers while the calendar is still in flight.
        final profile = await cache.getUserProfile(
          actingUserId: 'u1',
          login: 'sam',
          load: () async => {'login': 'sam'},
        );
        expect(profile, {'login': 'sam'});

        slowCalendar.complete({'totalContributions': 9});
        expect(await pending, {'totalContributions': 9});
        // Cached, case-insensitively, and still not the profile.
        expect(await calendar(), {'totalContributions': 9});
        expect(calendarLoads, 1);

        cache.invalidateUser('u1');
        final reloading = calendar();
        expect(calendarLoads, 2);
        expect(await reloading, {'totalContributions': 9});
      },
    );

    test('invalidating a person drops their App profiles', () async {
      final cache = GitHubProfileCache();
      var loads = 0;
      Future<Map<String, dynamic>?> read() => cache.getAppProfile(
        actingUserId: 'u1',
        login: 'review-helper[bot]',
        load: () async {
          loads++;
          return app('Review Helper');
        },
      );
      await read();
      cache.invalidateUser('u1');
      await read();
      expect(loads, 2);
    });
  });
}
