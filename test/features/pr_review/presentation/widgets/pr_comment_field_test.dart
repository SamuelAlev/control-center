import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_comment_field.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_inline_comments/comment_composer_widget.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_inline_comments/suggestion_renderer.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/shared/syntax/shiki_tokenizers.dart';
import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/fake_rpc_client.dart';
import '../../../../helpers/test_wrap.dart';

/// The design system draws its own tooltip, so `find.byTooltip` (which looks
/// for Material's `Tooltip`) finds nothing — match the button's label instead.
Finder _action(String label) =>
    find.byWidgetPredicate((w) => w is CcIconButton && w.tooltip == label);

/// The rich-comment vocabulary every PR comment surface must offer. Named here
/// rather than inline so the "the diff composer has the same affordances as the
/// review body" test can assert against the same list.
const _affordances = ['Bold', 'Add emoji', 'Add GIF'];

Widget _host(Widget child) => ProviderScope(
  overrides: [
    assignableUsersProvider.overrideWith((ref) => Future.value(const [])),
  ],
  child: testWrap(SizedBox(width: 700, child: child)),
);

void main() {
  late TextEditingController controller;
  late FocusNode focusNode;

  setUp(() {
    controller = TextEditingController();
    focusNode = FocusNode(debugLabel: 'commentField');
  });

  tearDown(() {
    controller.dispose();
    focusNode.dispose();
  });

  Future<void> pumpField(
    WidgetTester tester, {
    Future<void> Function()? onAttachImage,
    WidgetBuilder? footer,
  }) async {
    await tester.pumpWidget(
      _host(
        PrCommentField(
          controller: controller,
          focusNode: focusNode,
          hintText: 'Leave a comment…',
          owner: 'octocat',
          repo: 'hello-world',
          onAttachImage: onAttachImage,
          footer: footer,
        ),
      ),
    );
    await tester.pump();
  }

  group('PrCommentField', () {
    testWidgets('offers formatting, emoji and GIF alongside the field', (
      tester,
    ) async {
      await pumpField(tester);

      for (final tooltip in _affordances) {
        expect(
          _action(tooltip),
          findsOneWidget,
          reason: 'missing the "$tooltip" affordance',
        );
      }
      expect(find.byType(CcTextField), findsOneWidget);
    });

    testWidgets('the image button appears only when the host can upload', (
      tester,
    ) async {
      await pumpField(tester);
      expect(_action('Attach image'), findsNothing);

      await pumpField(tester, onAttachImage: () async {});
      expect(_action('Attach image'), findsOneWidget);
    });

    testWidgets('Preview renders the markdown and keeps the footer', (
      tester,
    ) async {
      await pumpField(tester, footer: (context) => const Text('SUBMIT ROW'));
      controller.text = '**bold body**';
      await tester.pump();

      expect(find.text('SUBMIT ROW'), findsOneWidget);

      await tester.tap(find.text('Preview'));
      await tester.pumpAndSettle();

      // The write-mode field is gone, the rendered body is there, and the
      // host's submit row survived the switch — flipping to Preview must not
      // take away the button that posts the comment.
      expect(find.byType(CcTextField), findsNothing);
      expect(find.textContaining('bold body'), findsWidgets);
      expect(find.text('SUBMIT ROW'), findsOneWidget);
    });

    testWidgets('an empty body previews as a stated empty state', (
      tester,
    ) async {
      await pumpField(tester);
      await tester.tap(find.text('Preview'));
      await tester.pumpAndSettle();

      expect(find.text('Nothing to preview'), findsOneWidget);
    });

    testWidgets('a completed :shortcode: becomes its emoji as you type', (
      tester,
    ) async {
      await pumpField(tester);

      controller.text = 'ship it :rocket:';
      await tester.pump();

      expect(controller.text, 'ship it 🚀');
      // …and the caret lands after the emoji, not back at the start.
      expect(controller.selection.baseOffset, 'ship it 🚀'.length);
    });

    testWidgets('an unknown :shortcode: is left alone', (tester) async {
      await pumpField(tester);

      controller.text = 'see :not_an_emoji_name:';
      await tester.pump();

      expect(controller.text, 'see :not_an_emoji_name:');
    });

    testWidgets('tapping Add emoji opens the picker and inserts', (
      tester,
    ) async {
      await pumpField(tester);

      expect(find.text('Smileys'), findsNothing);

      await tester.tap(_action('Add emoji'));
      await tester.pumpAndSettle();

      expect(find.text('Smileys'), findsOneWidget);

      await tester.tap(find.text('😀'));
      await tester.pumpAndSettle();

      expect(controller.text, '😀');
      expect(find.text('Smileys'), findsNothing);
    });

    testWidgets('tapping Add GIF opens a picker next to the trigger', (
      tester,
    ) async {
      final host = FakeRpcHost()
        ..onCall = (op, args) => {'gifs': <Map<String, dynamic>>[]};
      await tester.pumpWidget(
        ProviderScope(
          overrides: [rpcClientProvider.overrideWithValue(host.client())],
          child: _host(
            PrCommentField(
              controller: controller,
              focusNode: focusNode,
              hintText: 'Leave a comment…',
              owner: 'octocat',
              repo: 'hello-world',
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('gif-picker-panel')), findsNothing);

      await tester.tap(_action('Add GIF'));
      await tester.pump();
      await tester.pump();

      expect(find.text('Search GIFs'), findsOneWidget);
      final trigger = tester.getRect(_action('Add GIF'));
      final panel = tester.getRect(find.byKey(const Key('gif-picker-panel')));
      expect(
        panel.top >= trigger.bottom - 8 || panel.bottom <= trigger.top + 8,
        isTrue,
        reason: 'GIF picker must sit beside its toolbar button',
      );
    });
  });

  group('PrCommentComposer', () {
    // The point of the unification: a comment written on the diff gets the same
    // vocabulary as one written in the review body. It used to be a bare text
    // field with a send button.
    testWidgets('the diff composer carries the same affordances', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          PrCommentComposer(
            prRef: null,
            autofocus: false,
            onSubmit: (_) {},
            onCancel: () {},
          ),
        ),
      );
      await tester.pump();

      for (final tooltip in _affordances) {
        expect(
          _action(tooltip),
          findsOneWidget,
          reason: 'the diff composer is missing "$tooltip"',
        );
      }
      expect(find.text('Preview'), findsOneWidget);
    });

    testWidgets('add a suggestion sits left of bold', (tester) async {
      await tester.pumpWidget(
        _host(
          PrCommentComposer(
            prRef: null,
            autofocus: false,
            originalCode: 'const x = 1;',
            onSubmit: (_) {},
            onSubmitBatched: (_) {},
            onCancel: () {},
          ),
        ),
      );
      await tester.pump();

      final suggestion = tester.getRect(find.text('Suggestion'));
      final bold = tester.getRect(_action('Bold'));
      expect(suggestion.right, lessThanOrEqualTo(bold.left));
      expect(suggestion.center.dy, closeTo(bold.center.dy, 1));
    });

    testWidgets(
      'Suggestion inserts a syntax-highlighted block and previews mini-diff',
      (tester) async {
        debugDisableShikiAsync = true;
        addTearDown(() => debugDisableShikiAsync = false);

        const original = "const isIp = (h: string): boolean => h.startsWith('[');";
        await tester.pumpWidget(
          _host(
            PrCommentComposer(
              prRef: null,
              autofocus: false,
              filePath: 'src/ip.ts',
              originalCode: original,
              originalStartLine: 12,
              onSubmit: (_) {},
              onCancel: () {},
            ),
          ),
        );
        await tester.pump();

        await tester.tap(find.text('Suggestion'));
        await tester.pump();
        await tester.pump();

        final field = tester.widget<CcTextField>(find.byType(CcTextField));
        final ctl = field.controller as ComposerTextController;
        expect(ctl.text, '```suggestion\n$original\n```');
        expect(ctl.selection.textInside(ctl.text), original);
        expect(ctl.suggestionLanguageId, 'typescript');

        final span = ctl.buildTextSpan(
          context: tester.element(find.byType(CcTextField)),
          style: const TextStyle(fontSize: 14),
          withComposing: false,
        );
        final colors = <Color>{};
        span.visitChildren((child) {
          if (child is TextSpan && child.style?.color != null) {
            colors.add(child.style!.color!);
          }
          return true;
        });
        expect(colors.length, greaterThan(1));

        await tester.tap(find.text('Preview'));
        await tester.pumpAndSettle();

        expect(find.byType(SuggestionAwareMarkdown), findsOneWidget);
        expect(find.text('Suggested change'), findsOneWidget);
      },
    );

    testWidgets('the submit row stays reachable from Preview', (tester) async {
      var submitted = '';
      await tester.pumpWidget(
        _host(
          PrCommentComposer(
            prRef: null,
            autofocus: false,
            onSubmit: (body) => submitted = body,
            onCancel: () {},
          ),
        ),
      );
      await tester.pump();
      await tester.enterText(find.byType(CcTextField), 'Great work!');
      await tester.tap(find.text('Preview'));
      await tester.pumpAndSettle();

      await tester.tap(_action('Send'));
      await tester.pump();
      expect(submitted, 'Great work!');
    });
  });
}
