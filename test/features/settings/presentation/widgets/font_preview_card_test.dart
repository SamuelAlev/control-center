import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/settings/presentation/widgets/font_preview_card.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return ProviderScope(
    child: CcTheme(
      data: CcThemeData.light(),
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    ),
  );
}

void main() {
  setUp(TestWidgetsFlutterBinding.ensureInitialized);

  group('FontPreviewCard', () {
    testWidgets('renders app font preview', (tester) async {
      tester.view.physicalSize = const Size(400, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const font = FontSelection(family: 'Inter');
      await tester.pumpWidget(
        _wrap(const FontPreviewCard(font: font, context: FontContext.app)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Pull request ready for review'), findsOneWidget);
    });

    testWidgets('renders code font preview', (tester) async {
      tester.view.physicalSize = const Size(400, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const font = FontSelection(family: 'Fira Code');
      await tester.pumpWidget(
        _wrap(const FontPreviewCard(font: font, context: FontContext.code)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(
        find.textContaining('pr.checks', findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets('renders the body, caption and digits in app preview', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 250);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const font = FontSelection(family: 'Roboto');
      await tester.pumpWidget(
        _wrap(const FontPreviewCard(font: font, context: FontContext.app)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(
        find.text('Two agents finished their changes and every check passed.'),
        findsOneWidget,
      );
      expect(find.text('Waiting on one reviewer'), findsOneWidget);
      expect(find.text('0123456789'), findsOneWidget);
    });

    testWidgets('renders the ligature pairs in code preview', (tester) async {
      tester.view.physicalSize = const Size(400, 250);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const font = FontSelection(family: 'Fira Code');
      await tester.pumpWidget(
        _wrap(const FontPreviewCard(font: font, context: FontContext.code)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      for (final pair in ['=>', '>=', '!=', '->']) {
        expect(find.textContaining(pair, findRichText: true), findsWidgets);
      }
    });

    testWidgets('renders with system font source', (tester) async {
      tester.view.physicalSize = const Size(400, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const font = FontSelection(
        family: 'System Font',
        source: FontSource.system,
        filePath: '/tmp/nonexistent.ttf',
      );
      await tester.pumpWidget(
        _wrap(const FontPreviewCard(font: font, context: FontContext.app)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Pull request ready for review'), findsOneWidget);
    });

    testWidgets('renders with Google Font source', (tester) async {
      tester.view.physicalSize = const Size(400, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const font = FontSelection(family: 'Roboto', source: FontSource.google);
      await tester.pumpWidget(
        _wrap(const FontPreviewCard(font: font, context: FontContext.app)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Pull request ready for review'), findsOneWidget);
    });
  });

  group('FontContext enum', () {
    test('has two values', () {
      expect(FontContext.values, hasLength(2));
    });

    test('app and code are distinct', () {
      expect(FontContext.app, isNot(FontContext.code));
    });
  });
}
