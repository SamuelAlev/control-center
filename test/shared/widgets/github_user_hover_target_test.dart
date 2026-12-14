import 'dart:async';

import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/core/domain/entities/github_user_profile.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:control_center/shared/widgets/github_user_hover_target.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The app frame a hover card renders in, answering profile lookups from
/// [profiles] (by login) and recording every login asked for in [fetched].
Widget _app(
  Widget child, {
  Map<String, GitHubUserProfile?> profiles = const {},
  List<String>? fetched,
}) => ProviderScope(
  overrides: [
    githubUserProfileProvider.overrideWith((ref, login) async {
      fetched?.add(login);
      return profiles[login];
    }),
  ],
  child: MaterialApp(
    localizationsDelegates: [
      ...appLocalizationsDelegates,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: CcTheme(
      data: CcThemeData.light(),
      child: Scaffold(body: Center(child: child)),
    ),
  ),
);

Future<void> _hover(WidgetTester tester, Finder target) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  await mouse.moveTo(tester.getCenter(target));
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump(const Duration(milliseconds: 200));
}

void main() {
  testWidgets('wraps a `[bot]` login in a hover region for its bot card', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: GitHubUserHoverTarget(
            login: 'renovate[bot]',
            child: Text('avatar'),
          ),
        ),
      ),
    );

    expect(find.byType(MouseRegion), findsOneWidget);
    expect(find.text('avatar'), findsOneWidget);
  });

  testWidgets('wraps a human login in a hover region', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: GitHubUserHoverTarget(login: 'octocat', child: Text('avatar')),
        ),
      ),
    );

    expect(find.byType(MouseRegion), findsOneWidget);
    expect(find.text('avatar'), findsOneWidget);
  });

  testWidgets('a bot card titles the App name, with the slug beneath', (
    tester,
  ) async {
    final fetched = <String>[];
    await tester.pumpWidget(
      _app(
        const GitHubUserHoverTarget(
          // GraphQL reports a bot by its bare app slug, no `[bot]`.
          login: 'review-helper',
          isBot: true,
          avatarUrl: 'https://avatars.example/app/1',
          child: Text('row'),
        ),
        fetched: fetched,
        profiles: {
          'review-helper[bot]': const GitHubUserProfile(
            login: 'review-helper',
            name: 'Review Helper',
            avatarUrl: 'https://avatars.example/app/other',
          ),
        },
      ),
    );
    await _hover(tester, find.text('row'));

    expect(find.text('Review Helper'), findsOneWidget);
    expect(find.text('review-helper'), findsOneWidget);
    expect(find.text('Bot'), findsOneWidget);
    expect(find.textContaining('@'), findsNothing);
    expect(find.textContaining('[bot]'), findsNothing);
    // The App is asked for under its one canonical key.
    expect(fetched, ['review-helper[bot]']);
    // The caller's avatar wins over the App's.
    final avatar = tester.widget<GitHubUserAvatar>(
      find.byType(GitHubUserAvatar),
    );
    expect(avatar.avatarUrl, 'https://avatars.example/app/1');
  });

  testWidgets('an unreadable App leaves the slug as the bot card title', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const GitHubUserHoverTarget(
          login: 'review-helper[bot]',
          child: Text('row'),
        ),
      ),
    );
    await _hover(tester, find.text('row'));

    expect(find.text('review-helper'), findsOneWidget);
    expect(find.text('Bot'), findsOneWidget);
    expect(find.textContaining('[bot]'), findsNothing);
  });

  // The card used to ask only once it was on screen, so the dwell was dead
  // time on top of the round trip.
  testWidgets('the profile is asked for when the pointer arrives', (
    tester,
  ) async {
    final fetched = <String>[];
    await tester.pumpWidget(
      _app(
        const GitHubUserHoverTarget(login: 'octocat', child: Text('row')),
        fetched: fetched,
        profiles: {
          'octocat': const GitHubUserProfile(
            login: 'octocat',
            name: 'Mona Lisa',
            avatarUrl: '',
          ),
        },
      ),
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(find.text('row')));
    await tester.pump(const Duration(milliseconds: 50));

    // Well inside the dwell: no card yet, the read already under way.
    expect(fetched, ['octocat']);
    expect(find.text('Mona Lisa'), findsNothing);

    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump(const Duration(milliseconds: 200));
    // The card opens filled in, on the read the dwell started.
    expect(find.text('Mona Lisa'), findsOneWidget);
    expect(fetched, ['octocat']);
  });

  testWidgets("the card draws the row's avatar before the profile answers", (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // A read that never answers: the card stays in its loading state.
          githubUserProfileProvider.overrideWith(
            (ref, login) => Completer<GitHubUserProfile?>().future,
          ),
        ],
        // Without a proxy every remote URL resolves to '' (never fetched
        // directly), which would make the preview and the image equal.
        child: MediaProxyScope(
          config: MediaProxyConfig(
            httpBase: Uri.parse('https://cc.example.com:9030'),
            deviceId: 'test-device',
            psk: 'test-psk',
          ),
          child: MaterialApp(
            localizationsDelegates: [
              ...appLocalizationsDelegates,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: CcTheme(
              data: CcThemeData.light(),
              child: const Scaffold(
                body: Center(
                  child: GitHubUserHoverTarget(
                    login: 'octocat',
                    avatarUrl: 'https://avatars.githubusercontent.com/u/1?v=4',
                    avatarSize: 20,
                    child: Text('row'),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await _hover(tester, find.text('row'));

    final avatar = tester.widget<GitHubUserAvatar>(
      find.byType(GitHubUserAvatar),
    );
    expect(avatar.avatarUrl, 'https://avatars.githubusercontent.com/u/1?v=4');
    // It blurs up from the picture the row already shows.
    expect(avatar.previewSize, 20);
    expect(avatar.size, 40);
    final disc = tester.widget<CcAvatar>(find.byType(CcAvatar));
    expect(disc.preview, isNotNull);
    expect(disc.preview, isNot(disc.image));
    // The network image fails under test; let its error settle here.
    tester.takeException();
  });

  test('a bot name drops the REST `[bot]` suffix', () {
    expect(githubBotDisplayName('renovate[bot]'), 'renovate');
    expect(githubBotDisplayName('review-helper'), 'review-helper');
    expect(githubBotLogin('review-helper'), 'review-helper[bot]');
    expect(githubBotLogin('review-helper[bot]'), 'review-helper[bot]');
  });
}
