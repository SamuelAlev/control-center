import 'dart:typed_data';

import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../cc_test_app.dart';

void main() {
  group('CcAvatar', () {
    testWidgets('falls back to uppercased initials', (tester) async {
      await tester.pumpWidget(ccTestApp(const CcAvatar(initials: 'sa')));

      expect(find.text('SA'), findsOneWidget);
      expect(find.byType(ClipOval), findsOneWidget);
    });

    testWidgets('falls back to an icon when no image or initials', (
      tester,
    ) async {
      await tester.pumpWidget(
        ccTestApp(const CcAvatar(icon: IconData(0x1, fontFamily: 'test'))),
      );

      expect(find.byType(Icon), findsOneWidget);
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('honors the requested size', (tester) async {
      await tester.pumpWidget(
        ccTestApp(const CcAvatar(size: 48, initials: 'AB')),
      );

      final box = tester.widget<SizedBox>(
        find
            .descendant(
              of: find.byType(CcAvatar),
              matching: find.byType(SizedBox),
            )
            .first,
      );
      expect(box.width, 48);
      expect(box.height, 48);
    });

    testWidgets('renders the image branch and falls back on load error', (
      tester,
    ) async {
      // A bogus MemoryImage triggers ImageFade's errorBuilder, exercising the
      // image decode path (ResizeImage + ImageFade) and the initials fallback.
      await tester.pumpWidget(
        ccTestApp(
          CcAvatar(size: 40, image: MemoryImage(_kBadBytes), initials: 'AB'),
        ),
      );
      // Pump through the image error: errorBuilder renders the initials disc.
      await tester.pumpAndSettle();
      expect(find.text('AB'), findsOneWidget);
    });

    testWidgets('a preview is shown blurred until the image arrives', (
      tester,
    ) async {
      await tester.pumpWidget(
        ccTestApp(
          Center(
            child: CcAvatar(
              size: 40,
              image: MemoryImage(_kBadBytes),
              preview: MemoryImage(Uint8List.fromList(_kBadBytes)),
              initials: 'AB',
            ),
          ),
        ),
      );
      // The small picture sits behind a blur, scaled to the disc.
      final blur = find.descendant(
        of: find.byType(CcAvatar),
        matching: find.byType(ImageFiltered),
      );
      expect(blur, findsOneWidget);
      expect(tester.getSize(blur), const Size(40, 40));

      // When the image fails the preview goes too: initials, not a blur.
      await tester.pumpAndSettle();
      expect(find.text('AB'), findsOneWidget);
      expect(
        tester
            .widget<Visibility>(
              find.ancestor(of: blur, matching: find.byType(Visibility)),
            )
            .visible,
        isFalse,
      );
    });

    testWidgets('without a preview nothing is blurred', (tester) async {
      await tester.pumpWidget(
        ccTestApp(CcAvatar(size: 40, image: MemoryImage(_kBadBytes))),
      );
      expect(find.byType(ImageFiltered), findsNothing);
    });

    testWidgets('with no initials/icon renders an empty tinted disc', (
      tester,
    ) async {
      await tester.pumpWidget(ccTestApp(const CcAvatar(size: 32)));
      // No text, no icon — just the colored disc + clip.
      expect(find.byType(Text), findsNothing);
      expect(find.byType(Icon), findsNothing);
      expect(find.byType(ColoredBox), findsOneWidget);
      expect(find.byType(ClipOval), findsOneWidget);
    });

    testWidgets('a custom background fills the disc', (tester) async {
      const bg = Color(0xFF123456);
      await tester.pumpWidget(
        ccTestApp(const CcAvatar(size: 24, background: bg)),
      );
      final disc = tester.widget<ColoredBox>(find.byType(ColoredBox));
      expect(disc.color, bg);
    });
    testWidgets('announces its semantic label, and image-ness', (tester) async {
      // An image-backed avatar used to announce NOTHING: the initials text only
      // exists on the fallback path, so a screen reader got a bare disc — in a
      // product where attribution (who said it, who ran it) is the point.
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        ccTestApp(
          const CcAvatar(
            image: AssetImage('nonexistent.png'),
            semanticLabel: 'Samuel Alev',
          ),
        ),
      );
      expect(find.bySemanticsLabel('Samuel Alev'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('falls back to initials as the accessible name', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(ccTestApp(const CcAvatar(initials: 'SA')));
      expect(find.bySemanticsLabel('SA'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('a decorative avatar is excluded, not announced', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        ccTestApp(const CcAvatar(icon: IconData(0x1, fontFamily: 'test'))),
      );
      // No identity to announce ⇒ nothing is announced, rather than an
      // unlabelled image node for a screen reader to stop on.
      expect(
        tester.getSemantics(find.byType(CcAvatar)).label,
        isEmpty,
        reason: 'a decorative avatar must contribute no accessible name',
      );
      handle.dispose();
    });
  });
}

// Empty byte buffer — guaranteed to fail image decode so errorBuilder runs.
final Uint8List _kBadBytes = Uint8List(0);
