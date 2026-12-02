import 'package:cc_markdown/cc_markdown.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/providers/document_mention_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/message_document_refs.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/mention/sources/document_mention_source.dart';
import 'package:control_center/shared/widgets/markdown/document_reference_chip.dart';
import 'package:control_center/shared/widgets/markdown/markdown_registries.dart';
import 'package:control_center/shared/widgets/markdown/markdown_style.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../helpers/active_workspace.dart';
import '../../helpers/test_wrap.dart';

void main() {
  List<CcInlineNode> inlinesOf(String source) {
    final first = CcParser(plugins: chatMarkdownPlugins).parse(source).first;
    return first is CcParagraph ? first.children : const [];
  }

  group('DocRefInlinePlugin', () {
    test('claims the token DocumentMentionSource writes as its own node', () {
      final source = DocumentMentionSource(const [
        DocumentMentionItem(id: 'doc-1', title: 'API: Spec [v2]', kind: 'text'),
      ]);
      final replacement = source
          .suggestSync(
            const MentionQuery(
              trigger: MentionTrigger.at,
              partial: 'api',
              start: 0,
              end: 4,
            ),
          )
          .single
          .replacement;
      final refs = inlinesOf(
        'read ${replacement.trim()} first',
      ).whereType<CcDocRefInline>();
      expect(refs.map((n) => (n.id, n.label)), [('doc-1', 'API  Spec [v2')]);
    });

    test(
      'leaves file references, agent mentions and unclosed tokens alone',
      () {
        expect(
          inlinesOf(
            '@[file:a.png] @engineer @[doc:oops',
          ).whereType<CcDocRefInline>(),
          isEmpty,
        );
      },
    );

    test('the node type matches the builder registration key', () {
      expect(const CcDocRefInline('d', 'T').nodeType, kDocRefNodeType);
    });
  });

  group('a sent message draws a document mention as its title', () {
    const message = 'please read @[doc:doc-1:API Spec] today';

    Widget bubble(BuildContext context) => MessageDocumentRefs(
      content: message,
      child: CcMarkdown(
        data: message,
        style: appMarkdownStyle(context),
        plugins: chatMarkdownPlugins,
        options: chatMarkdownOptions,
        builders: chatMarkdownBuilders,
      ),
    );

    GoRouter router() => GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (c, _) => Builder(builder: bubble),
        ),
        GoRoute(
          path: '/workspaces/:ws/documents/:id',
          builder: (_, s) => Text('page ${s.pathParameters['id']}'),
        ),
      ],
    );

    Future<void> pump(WidgetTester tester, {required bool openable}) async {
      CcMarkdownCache.clearCache();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride(),
            documentOpenableProvider.overrideWith((ref, doc) async => openable),
          ],
          child: testRouterWrap(router()),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('a chip with the title, never the bracket syntax', (
      tester,
    ) async {
      await pump(tester, openable: true);
      expect(find.text('API Spec'), findsOneWidget);
      expect(find.textContaining('@[doc:'), findsNothing);
    });

    testWidgets('a document the reader can open is a button that opens its '
        'page', (tester) async {
      await pump(tester, openable: true);
      final chip = find.ancestor(
        of: find.text('API Spec'),
        matching: find.byType(CcTappable),
      );
      expect(chip, findsOneWidget);
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(find.text('page doc-1'), findsOneWidget);
    });

    testWidgets('a document that is gone or unreadable keeps its stored title '
        'and opens nothing', (tester) async {
      await pump(tester, openable: false);
      expect(find.text('API Spec'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.text('API Spec'),
          matching: find.byType(CcTappable),
        ),
        findsNothing,
      );
    });

    testWidgets(
      'without a scope (an agent bubble) the chip is an inert title',
      (tester) async {
        CcMarkdownCache.clearCache();
        await tester.pumpWidget(
          testWrap(
            Builder(
              builder: (context) => CcMarkdown(
                data: message,
                style: appMarkdownStyle(context),
                plugins: chatMarkdownPlugins,
                options: chatMarkdownOptions,
                builders: chatMarkdownBuilders,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('API Spec'), findsOneWidget);
        expect(find.byType(CcTappable), findsNothing);
      },
    );
  });
}
