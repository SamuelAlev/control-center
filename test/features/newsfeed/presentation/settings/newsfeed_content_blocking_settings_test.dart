import 'package:cc_domain/features/newsfeed/domain/filter_list_update_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_filter_list_section.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_reader_preferences_section.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_trusted_sites_section.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/newsfeed/providers/site_allowlist_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The content blocking switch and the two cards that depend on it: they stay
/// in view whatever the state, inert with a reason when they cannot be used.

const _needsBlockingFilters =
    'Turn on ad and tracker blocking to use filter lists.';
const _needsBlockingSites =
    'Turn on ad and tracker blocking to choose trusted sites.';
const _desktopOnly =
    "Content blocking works in the desktop app's built-in reader.";

const _noReader =
    'The built-in reader is not available here. Articles open in your browser.';

class _FixedFilterListState extends FilterListUpdateController {
  @override
  FilterListUpdateState build() => const FilterListUpdateState(
    isUpdating: false,
    errors: [],
    cookieHidingRules: 1,
    adHidingRules: 2,
    networkBlockRules: 3,
    removeParamsCount: 4,
  );
}

Future<void> _pump(
  WidgetTester tester,
  Widget card, {
  bool blocking = false,
  bool inBrowser = false,
  bool readerAvailable = true,
  Set<String> trustedSites = const {'example.com'},
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appPreferencesProvider.overrideWithValue(
          AppPreferences.inMemory({'newsfeed.blockContent': blocking}),
        ),
        runsInBrowserProvider.overrideWithValue(inBrowser),
        inAppReaderAvailableProvider.overrideWithValue(readerAvailable),
        filterListUpdateProvider.overrideWith(_FixedFilterListState.new),
        siteAllowlistProvider.overrideWith((ref) => Stream.value(trustedSites)),
      ],
      child: CcTheme(
        data: CcThemeData.light(),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SingleChildScrollView(child: card)),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

CcButton _button(WidgetTester tester, String label) => tester.widget<CcButton>(
  find.ancestor(of: find.text(label), matching: find.byType(CcButton)),
);

CcSwitch _blockSwitch(WidgetTester tester) => tester.widget<CcSwitch>(
  find.descendant(
    of: find.ancestor(
      of: find.text('Block ads, trackers & cookie banners'),
      matching: find.byType(Row),
    ),
    matching: find.byType(CcSwitch),
  ),
);

CcSwitch _openInAppSwitch(WidgetTester tester) => tester.widget<CcSwitch>(
  find.descendant(
    of: find.ancestor(
      of: find.text('Open articles in app'),
      matching: find.byType(Row),
    ),
    matching: find.byType(CcSwitch),
  ),
);

/// The inert layer [SettingsUnavailable] puts over [text].
Finder _dimmed(String text) => find.ancestor(
  of: find.text(text),
  matching: find.byWidgetPredicate((w) => w is Opacity && w.opacity == 0.5),
);

void main() {
  group('block ads switch', () {
    testWidgets('works in the desktop app, with no reason', (tester) async {
      await _pump(tester, const NewsfeedReaderPreferencesSection());

      expect(_blockSwitch(tester).onChanged, isNotNull);
      expect(find.text(_desktopOnly), findsNothing);
    });

    testWidgets('in the browser is disabled and says where it works', (
      tester,
    ) async {
      await _pump(
        tester,
        const NewsfeedReaderPreferencesSection(),
        blocking: true,
        inBrowser: true,
      );

      final toggle = _blockSwitch(tester);
      expect(toggle.onChanged, isNull);
      expect(toggle.value, isFalse);
      expect(find.text(_desktopOnly), findsOneWidget);
    });
  });

  group('open articles in app switch', () {
    testWidgets('works where the reader exists, with no reason', (
      tester,
    ) async {
      await _pump(tester, const NewsfeedReaderPreferencesSection());

      final toggle = _openInAppSwitch(tester);
      expect(toggle.onChanged, isNotNull);
      expect(toggle.value, isTrue);
      expect(find.text(_noReader), findsNothing);
    });

    testWidgets('without a reader is off, disabled and says why', (
      tester,
    ) async {
      await _pump(
        tester,
        const NewsfeedReaderPreferencesSection(),
        readerAvailable: false,
      );

      final toggle = _openInAppSwitch(tester);
      expect(toggle.onChanged, isNull);
      expect(toggle.value, isFalse);
      expect(find.text(_noReader), findsOneWidget);
    });
  });

  group('filter lists card', () {
    testWidgets('with blocking off it is inert and says to turn it on', (
      tester,
    ) async {
      await _pump(tester, const NewsfeedFilterListSection());

      expect(find.text('Filter lists'), findsOneWidget);
      expect(find.text(_needsBlockingFilters), findsOneWidget);
      expect(find.byType(SettingsUnavailable), findsOneWidget);
      expect(_button(tester, 'Check for updates').onPressed, isNull);
    });

    testWidgets('with blocking on it works, with no reason', (tester) async {
      await _pump(tester, const NewsfeedFilterListSection(), blocking: true);

      expect(find.byType(SettingsReason), findsNothing);
      expect(_button(tester, 'Check for updates').onPressed, isNotNull);
    });

    testWidgets('in the browser it says where blocking works', (tester) async {
      await _pump(
        tester,
        const NewsfeedFilterListSection(),
        blocking: true,
        inBrowser: true,
      );

      expect(find.text(_desktopOnly), findsOneWidget);
      expect(find.text(_needsBlockingFilters), findsNothing);
      expect(_button(tester, 'Check for updates').onPressed, isNull);
    });
  });

  group('trusted sites card', () {
    testWidgets('with blocking off it is inert and says to turn it on', (
      tester,
    ) async {
      await _pump(tester, const NewsfeedTrustedSitesSection());

      expect(find.text('example.com'), findsOneWidget);
      expect(find.text(_needsBlockingSites), findsOneWidget);
      expect(_button(tester, 'Add trusted site').onPressed, isNull);
      expect(_dimmed('example.com'), findsOneWidget);
    });

    testWidgets('with blocking on it works, with no reason', (tester) async {
      await _pump(tester, const NewsfeedTrustedSitesSection(), blocking: true);

      expect(find.byType(SettingsReason), findsNothing);
      expect(_dimmed('example.com'), findsNothing);
      expect(_button(tester, 'Add trusted site').onPressed, isNotNull);
    });

    testWidgets('in the browser it says where blocking works', (tester) async {
      await _pump(
        tester,
        const NewsfeedTrustedSitesSection(),
        blocking: true,
        inBrowser: true,
      );

      expect(find.text(_desktopOnly), findsOneWidget);
      expect(_button(tester, 'Add trusted site').onPressed, isNull);
    });
  });
}
