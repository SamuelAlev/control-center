import 'package:cc_domain/features/newsfeed/domain/entities/rss_article.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/newsfeed/presentation/widgets/article_grid.dart';
import 'package:control_center/features/newsfeed/presentation/widgets/save_toggle_button.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/fake_rpc_newsfeed_repository.dart';

/// Refuses every read and bookmark write, like a dropped connection.
class _RefusingRepository extends FakeRpcNewsfeedRepository {
  _RefusingRepository();

  @override
  Future<void> setArticleRead(String articleId, {required bool read}) =>
      Future.error(StateError('refused'));

  @override
  Future<void> setArticleSaved(String articleId, {required bool saved}) =>
      Future.error(StateError('refused'));
}

class _ListLayout extends NewsfeedLayoutController {
  @override
  NewsfeedLayout build() => NewsfeedLayout.list;
}

class _InApp extends ArticleOpenModeController {
  @override
  ArticleOpenMode build() => ArticleOpenMode.inApp;
}

RssArticle _article(String id) => RssArticle(
  id: id,
  feedId: 'feed',
  guid: 'guid-$id',
  title: 'Article $id',
  link: 'https://example.com/$id',
  createdAt: DateTime(2026),
);

/// The grid on the newsfeed route, with the reader route beside it, over a
/// repository that refuses every write.
Future<void> _pumpGrid(
  WidgetTester tester,
  ValueNotifier<List<RssArticle>> articles,
) async {
  final router = GoRouter(
    initialLocation: '/workspaces/ws1/newsfeed',
    routes: [
      GoRoute(
        path: '/workspaces/:workspaceId/newsfeed',
        builder: (context, state) => ValueListenableBuilder(
          valueListenable: articles,
          builder: (context, value, _) => ArticleGrid(
            articles: value,
            emptyTitle: 'No articles',
            emptyBody: 'No articles',
          ),
        ),
      ),
      GoRoute(
        path: '/workspaces/:workspaceId/newsfeed/article/:articleId',
        builder: (context, state) =>
            Text('reader ${state.pathParameters['articleId']}'),
      ),
    ],
  );
  addTearDown(router.dispose);
  final container = ProviderContainer(
    overrides: [
      newsfeedRepositoryProvider.overrideWith((ref) => _RefusingRepository()),
      newsfeedLayoutProvider.overrideWith(_ListLayout.new),
      articleOpenModeProvider.overrideWith(_InApp.new),
      feedsProvider.overrideWith((ref) => const Stream.empty()),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // The toast scope sits in its own overlay above the router, as in
        // production.
        builder: (context, child) => CcTheme(
          data: CcThemeData.light(),
          child: Overlay(
            initialEntries: [
              OverlayEntry(builder: (context) => CcToastScope(child: child!)),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

/// Records the article focus nodes disposed while the test runs.
List<String> _recordDisposedArticleNodes() {
  final disposed = <String>[];
  void listener(ObjectEvent event) {
    final object = event.object;
    if (event is ObjectDisposed &&
        object is FocusNode &&
        (object.debugLabel?.startsWith('article:') ?? false)) {
      disposed.add(object.debugLabel!);
    }
  }

  FlutterMemoryAllocations.instance.addListener(listener);
  addTearDown(() => FlutterMemoryAllocations.instance.removeListener(listener));
  return disposed;
}

void main() {
  testWidgets('an article opens even when marking it read is refused', (
    tester,
  ) async {
    final articles = ValueNotifier([_article('a')]);
    addTearDown(articles.dispose);
    await _pumpGrid(tester, articles);

    await tester.tap(find.text('Article a'));
    await tester.pumpAndSettle();

    expect(find.text('reader a'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a refused bookmark shows the save failure, not an unhandled '
      'error', (tester) async {
    final articles = ValueNotifier([_article('a')]);
    addTearDown(articles.dispose);
    await _pumpGrid(tester, articles);

    await tester.tap(find.byType(SaveToggleButton));
    await tester.pump();
    await tester.pump();

    expect(find.text("Couldn't save"), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('focus nodes of articles that left the list are disposed', (
    tester,
  ) async {
    final disposed = _recordDisposedArticleNodes();
    final articles = ValueNotifier([
      _article('a'),
      _article('b'),
      _article('c'),
    ]);
    addTearDown(articles.dispose);
    await _pumpGrid(tester, articles);

    articles.value = [_article('c')];
    await tester.pump();
    await tester.pump();

    expect(disposed, unorderedEquals(['article:a', 'article:b']));
  });
}
