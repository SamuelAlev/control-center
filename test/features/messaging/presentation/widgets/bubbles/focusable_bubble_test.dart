import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/focusable_bubble.dart';
import 'package:control_center/features/messaging/providers/space_reactions_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The wrapped bubble content, big enough to hover unambiguously.
const Key _bubbleKey = Key('bubble-content');

class _ActiveWorkspace extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';
}

/// [teammates] is whether the workspace has another human in it: the rail
/// offers reactions only then.
Widget _host(Widget child, {bool teammates = true}) => ProviderScope(
  overrides: [
    activeWorkspaceIdProvider.overrideWith(_ActiveWorkspace.new),
    workspaceHasTeammatesProvider('ws-1').overrideWithValue(teammates),
  ],
  child: MaterialApp(
    localizationsDelegates: appLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: CcTheme(
        data: CcThemeData.light(),
        // A bounded column so the bubble row gets real constraints, as the feed
        // gives it.
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(width: 300, child: child),
        ),
      ),
    ),
  ),
);

/// Moves a mouse pointer onto [target] and settles.
Future<TestGesture> _hover(WidgetTester tester, Finder target) async {
  final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await gesture.addPointer(location: Offset.zero);
  addTearDown(gesture.removePointer);
  await gesture.moveTo(tester.getCenter(target));
  await tester.pumpAndSettle();
  return gesture;
}

/// The rail's current opacity. The rail's BOX is always mounted — that is what
/// reserves its space — and its icons are built on the first reveal and kept,
/// so once a rail has shown, "is it showing" is a question about opacity, not
/// about whether the icons are in the tree.
double _railOpacity(WidgetTester tester, {Finder? of}) {
  final fade = find.ancestor(
    of: of ?? find.byIcon(AppIcons.trash2),
    matching: find.byType(FadeTransition),
  );
  return tester.widget<FadeTransition>(fade.first).opacity.value;
}

/// The background painted behind a rail action's glyph.
Color? _washOf(WidgetTester tester, IconData icon) {
  final box = find.ancestor(
    of: find.byIcon(icon),
    matching: find.byType(AnimatedContainer),
  );
  final decoration = tester.widget<AnimatedContainer>(box.first).decoration;
  return (decoration! as BoxDecoration).color;
}

void main() {
  group('FocusableBubble action rail', () {
    testWidgets('the rail reserves its space, so revealing it shifts nothing', (
      tester,
    ) async {
      // The point of moving the rail under the message: hovering must not
      // change a single box in the feed. The strip is laid out whether or not
      // the icons are painted, so the bubble's rect is identical before and
      // after — and so is the height of the whole row.
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onEdit: () {},
            onDelete: () {},
            child: const SizedBox(
              key: _bubbleKey,
              width: double.infinity,
              height: 40,
            ),
          ),
        ),
      );

      final bubbleBefore = tester.getRect(find.byKey(_bubbleKey));
      final rowBefore = tester.getSize(find.byType(FocusableBubble));
      expect(bubbleBefore.width, 300);
      // Never revealed: the strip's box is laid out, its icons are not built.
      expect(find.byIcon(AppIcons.trash2), findsNothing);

      final gesture = await _hover(tester, find.byKey(_bubbleKey));

      expect(_railOpacity(tester), 1);
      expect(tester.getRect(find.byKey(_bubbleKey)), bubbleBefore);
      expect(tester.getSize(find.byType(FocusableBubble)), rowBefore);
      final railShown = tester.getRect(find.byIcon(AppIcons.trash2));

      // Hidden again, the built icons stay put and so does every box.
      await gesture.moveTo(const Offset(400, 400));
      await tester.pumpAndSettle();
      expect(_railOpacity(tester), 0);
      expect(tester.getRect(find.byIcon(AppIcons.trash2)), railShown);
      expect(tester.getSize(find.byType(FocusableBubble)), rowBefore);
    });

    testWidgets('the first reveal fades the icons in', (tester) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onDelete: () {},
            child: const SizedBox(key: _bubbleKey, width: 200, height: 40),
          ),
        ),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(find.byKey(_bubbleKey)));
      await tester.pump();

      // Laid down transparent on the frame they are built…
      expect(_railOpacity(tester), 0);
      await tester.pumpAndSettle();
      // …then animated in, exactly like a later reveal.
      expect(_railOpacity(tester), 1);
    });

    testWidgets('the rail sits under the message, in one horizontal row', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onEdit: () {},
            onDelete: () {},
            child: const SizedBox(key: _bubbleKey, width: 200, height: 80),
          ),
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));

      final bubble = tester.getRect(find.byKey(_bubbleKey));
      final firstIcon = tester.getRect(find.byIcon(AppIcons.pencil));
      final lastIcon = tester.getRect(find.byIcon(AppIcons.trash2));

      // Below the message, never beside it.
      expect(firstIcon.top, greaterThanOrEqualTo(bubble.bottom));
      // Horizontal: the second action sits after the first, on the same line.
      expect(lastIcon.left, greaterThan(firstIcon.left));
      expect(lastIcon.top, firstIcon.top);
      // …and it stays inside the message's own column.
      expect(lastIcon.right, lessThanOrEqualTo(bubble.right));
    });

    testWidgets('the rail is left-aligned with the message body', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onEdit: () {},
            child: const SizedBox(
              key: _bubbleKey,
              width: double.infinity,
              height: 40,
            ),
          ),
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));

      final bubble = tester.getRect(find.byKey(_bubbleKey));
      final icon = tester.getRect(find.byIcon(AppIcons.pencil));
      // The glyph carries 4px of its button's padding; anything more would read
      // as an indent.
      expect(icon.left - bubble.left, lessThanOrEqualTo(4));
    });

    testWidgets('a right-aligned bubble puts its rail on the right', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          Align(
            alignment: Alignment.topRight,
            child: FocusableBubble(
              alignRight: true,
              onEdit: () {},
              onDelete: () {},
              child: const SizedBox(key: _bubbleKey, width: 200, height: 40),
            ),
          ),
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));

      final bubble = tester.getRect(find.byKey(_bubbleKey));
      expect(
        bubble.right - tester.getRect(find.byIcon(AppIcons.trash2)).right,
        lessThanOrEqualTo(4),
      );
    });

    testWidgets('the rail is reachable and its actions fire', (tester) async {
      var edited = false;

      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onEdit: () => edited = true,
            child: const SizedBox(key: _bubbleKey, width: 200, height: 40),
          ),
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));
      await tester.tap(find.byIcon(AppIcons.pencil));
      await tester.pumpAndSettle();

      expect(edited, isTrue);
    });

    testWidgets('the cursor can travel from the message onto the icons', (
      tester,
    ) async {
      // In flow and inside the message's own hover region, the trip to the
      // icons never leaves that region — which is what let the old overlay rail
      // vanish from under the pointer and forced a grace timer.
      var deleted = false;

      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onEdit: () {},
            onDelete: () => deleted = true,
            child: const SizedBox(key: _bubbleKey, width: 200, height: 120),
          ),
        ),
      );

      final gesture = await _hover(tester, find.byKey(_bubbleKey));
      final icon = tester.getCenter(find.byIcon(AppIcons.trash2));

      // Step through the gap between the message's bottom edge and the rail.
      final bubble = tester.getRect(find.byKey(_bubbleKey));
      await gesture.moveTo(Offset(icon.dx, bubble.bottom + 1));
      await tester.pumpAndSettle();
      expect(_railOpacity(tester), 1);

      await gesture.moveTo(icon);
      await tester.pumpAndSettle();
      expect(_railOpacity(tester), 1);

      await tester.tap(find.byIcon(AppIcons.trash2));
      await tester.pumpAndSettle();

      expect(deleted, isTrue);
    });

    testWidgets('a hidden rail is inert: no clicks, no tab stops', (
      tester,
    ) async {
      // Once built, the rail stays mounted, so it has to be actively
      // neutralised while invisible — otherwise every message would contribute
      // a handful of invisible buttons to the pointer and focus trees.
      var deleted = false;

      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onDelete: () => deleted = true,
            child: const SizedBox(key: _bubbleKey, width: 200, height: 40),
          ),
        ),
      );

      // Never revealed: nothing is built to click or focus.
      expect(find.byIcon(AppIcons.trash2), findsNothing);

      // Reveal once (building the icons), then hide again.
      final away = await _hover(tester, find.byKey(_bubbleKey));
      await away.moveTo(const Offset(400, 400));
      await tester.pumpAndSettle();
      expect(_railOpacity(tester), 0);

      // `FocusNode.canRequestFocus` folds in every ancestor's
      // `descendantsAreFocusable`, so this is the button's real traversal
      // status, not just the flag on its own node.
      bool buttonIsFocusable() => Focus.of(
        tester.element(find.byIcon(AppIcons.trash2)),
      ).canRequestFocus;

      expect(
        buttonIsFocusable(),
        isFalse,
        reason: 'a hidden action must not be a tab stop',
      );

      // A tap where the icon sits must fall through to whatever is behind it.
      await tester.tapAt(tester.getCenter(find.byIcon(AppIcons.trash2)));
      await tester.pumpAndSettle();
      expect(deleted, isFalse);

      // Revealed, it is a real control again.
      await away.moveTo(tester.getCenter(find.byKey(_bubbleKey)));
      await tester.pumpAndSettle();
      expect(buttonIsFocusable(), isTrue);
      await tester.tap(find.byIcon(AppIcons.trash2));
      await tester.pumpAndSettle();
      expect(deleted, isTrue);
    });

    testWidgets('the rail hides once the pointer settles elsewhere', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            onDelete: () {},
            child: const SizedBox(key: _bubbleKey, width: 200, height: 120),
          ),
        ),
      );

      final gesture = await _hover(tester, find.byKey(_bubbleKey));
      expect(_railOpacity(tester), 1);

      await gesture.moveTo(const Offset(400, 400));
      await tester.pumpAndSettle();

      expect(_railOpacity(tester), 0);
    });

    testWidgets('exactly one rail shows at a time while moving down the feed', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          Column(
            children: [
              FocusableBubble(
                onDelete: () {},
                child: const SizedBox(
                  key: Key('first'),
                  width: double.infinity,
                  height: 80,
                ),
              ),
              FocusableBubble(
                onDelete: () {},
                child: const SizedBox(
                  key: Key('second'),
                  width: double.infinity,
                  height: 80,
                ),
              ),
            ],
          ),
        ),
      );

      Finder railOf(String key) => find.descendant(
        of: find.ancestor(
          of: find.byKey(Key(key)),
          matching: find.byType(FocusableBubble),
        ),
        matching: find.byIcon(AppIcons.trash2),
      );

      final gesture = await _hover(tester, find.byKey(const Key('first')));
      expect(_railOpacity(tester, of: railOf('first')), 1);
      // Never revealed yet, so its rail is not even built.
      expect(railOf('second'), findsNothing);

      await gesture.moveTo(tester.getCenter(find.byKey(const Key('second'))));
      await tester.pumpAndSettle();

      expect(_railOpacity(tester, of: railOf('first')), 0);
      expect(_railOpacity(tester, of: railOf('second')), 1);
    });

    testWidgets('every action fits on one line under a one-line bubble', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            messageId: 'm-1',
            spaceId: 'ch-1',
            copyText: 'hello',
            canRevert: true,
            onEdit: () {},
            onDelete: () {},
            child: const SizedBox(key: _bubbleKey, width: 200, height: 28),
          ),
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));

      expect(tester.takeException(), isNull);
      for (final icon in [
        AppIcons.copy,
        AppIcons.link,
        AppIcons.smile,
        AppIcons.rotateCcw,
        AppIcons.pencil,
        AppIcons.trash2,
      ]) {
        expect(find.byIcon(icon), findsOneWidget);
      }

      // One row: six 22px actions side by side, all on the same baseline.
      final rail = find.ancestor(
        of: find.byIcon(AppIcons.pencil),
        matching: find.byType(RepaintBoundary),
      );
      final size = tester.getSize(rail.first);
      expect(size.height, closeTo(22, 1));
      expect(size.width, closeTo(22 * 6, 1));
      expect(
        tester.getRect(find.byIcon(AppIcons.copy)).top,
        tester.getRect(find.byIcon(AppIcons.trash2)).top,
      );
    });

    testWidgets('every action shows the same wash and glyph on hover', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            messageId: 'm-1',
            spaceId: 'ch-1',
            copyText: 'hello',
            canRevert: true,
            onEdit: () {},
            onDelete: () {},
            onStartThread: () {},
            child: const SizedBox(key: _bubbleKey, width: 200, height: 28),
          ),
        ),
      );

      final gesture = await _hover(tester, find.byKey(_bubbleKey));
      final tokens = CcThemeData.light().tokens;

      for (final icon in [
        AppIcons.copy,
        AppIcons.link,
        AppIcons.gitBranch,
        AppIcons.smile,
        AppIcons.rotateCcw,
        AppIcons.pencil,
        AppIcons.trash2,
      ]) {
        await gesture.moveTo(tester.getCenter(find.byIcon(icon)));
        await tester.pumpAndSettle();

        expect(_washOf(tester, icon), tokens.hover, reason: '$icon wash');
        expect(
          tester.widget<Icon>(find.byIcon(icon)).color,
          tokens.fg,
          reason: '$icon glyph',
        );
      }
    });

    testWidgets('the reaction button opens the emoji palette', (tester) async {
      await tester.pumpWidget(
        _host(
          const FocusableBubble(
            messageId: 'm-1',
            spaceId: 'ch-1',
            child: SizedBox(key: _bubbleKey, width: 200, height: 28),
          ),
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));
      expect(find.text(kReactionPalette.first), findsNothing);

      await tester.tap(find.byIcon(AppIcons.smile));
      await tester.pumpAndSettle();

      expect(find.text(kReactionPalette.first), findsOneWidget);
    });

    testWidgets('alone in the workspace, the rail offers no reaction', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          const FocusableBubble(
            messageId: 'm-1',
            spaceId: 'ch-1',
            copyText: 'hello',
            child: SizedBox(key: _bubbleKey, width: 200, height: 28),
          ),
          teammates: false,
        ),
      );

      await _hover(tester, find.byKey(_bubbleKey));

      expect(find.byIcon(AppIcons.copy), findsOneWidget);
      expect(find.byIcon(AppIcons.smile), findsNothing);
    });

    testWidgets('an action names itself the moment the pointer lands', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          const FocusableBubble(
            copyText: 'hello',
            child: SizedBox(key: _bubbleKey, width: 200, height: 28),
          ),
        ),
      );
      final gesture = await _hover(tester, find.byKey(_bubbleKey));
      expect(find.text('Copy'), findsNothing);

      await gesture.moveTo(tester.getCenter(find.byIcon(AppIcons.copy)));
      // No dwell: one frame for the zero-length timer, one for the overlay.
      await tester.pump();
      await tester.pump();

      expect(find.text('Copy'), findsOneWidget);
    });

    testWidgets('an inline rail sits where the child puts it, at full width '
        'before it shows', (tester) async {
      await tester.pumpWidget(
        _host(
          FocusableBubble(
            copyText: 'hello',
            onEdit: () {},
            inlineRail: true,
            child: const Row(
              key: _bubbleKey,
              children: [
                SizedBox(width: 100, height: 28),
                BubbleRailSlot(key: Key('slot')),
              ],
            ),
          ),
        ),
      );

      // Two actions' worth of width is held before any reveal, and nothing
      // is laid out under the child.
      final slotBefore = tester.getRect(find.byKey(const Key('slot')));
      expect(slotBefore.width, 44);
      expect(
        tester.getSize(find.byType(FocusableBubble)).height,
        tester.getSize(find.byKey(_bubbleKey)).height,
      );

      await _hover(tester, find.byKey(_bubbleKey));

      expect(tester.getRect(find.byKey(const Key('slot'))), slotBefore);
      final copy = tester.getRect(find.byIcon(AppIcons.copy));
      expect(slotBefore.contains(copy.center), isTrue);
    });
  });
}
