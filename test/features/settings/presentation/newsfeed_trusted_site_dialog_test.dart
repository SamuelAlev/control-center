import 'dart:async';

import 'package:cc_domain/features/newsfeed/domain/repositories/site_allowlist_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_trusted_sites_section.dart';
import 'package:control_center/features/newsfeed/providers/site_allowlist_providers.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The add-trusted-site dialog under Settings → You → Newsfeed. Lives here,
/// not under test/features/newsfeed, because the settings pass owns the
/// feature's settings sections.
void main() {
  Future<void> openDialog(
    WidgetTester tester,
    SiteAllowlistRepository repo,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appPreferencesProvider.overrideWithValue(
            AppPreferences.inMemory({'newsfeed.blockContent': true}),
          ),
          runsInBrowserProvider.overrideWithValue(false),
          siteAllowlistRepositoryProvider.overrideWithValue(repo),
          siteAllowlistProvider.overrideWith(
            (ref) => Stream.value(const <String>{}),
          ),
        ],
        child: CcTheme(
          data: CcThemeData.light(),
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: CcButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const Scaffold(
                          body: SingleChildScrollView(
                            child: NewsfeedTrustedSitesSection(),
                          ),
                        ),
                      ),
                    ),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(CcButton, 'Add trusted site'));
    await tester.pumpAndSettle();
  }

  testWidgets('a second submit while the first saves adds once and closes '
      'only the dialog', (tester) async {
    final repo = _SlowAllowlistRepository();
    await openDialog(tester, repo);

    await tester.enterText(find.byType(EditableText), 'example.com');
    // Enter, then the Add button, before the first save has finished.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.tap(find.widgetWithText(CcButton, 'Add trusted site').last);
    await tester.pump();

    repo.release.complete();
    await tester.pumpAndSettle();

    expect(repo.added, ['example.com']);
    expect(find.byType(NewsfeedTrustedSitesSection), findsOneWidget);
  });

  testWidgets('a save that lands while the dismissed dialog fades out '
      'leaves the settings page open', (tester) async {
    final repo = _SlowAllowlistRepository();
    await openDialog(tester, repo);

    await tester.enterText(find.byType(EditableText), 'example.com');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    // Dismissed while the save is still out; the exit transition starts.
    await tester.tap(find.widgetWithText(CcButton, 'Cancel'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));

    repo.release.complete();
    await tester.pumpAndSettle();

    expect(repo.added, ['example.com']);
    expect(find.byType(NewsfeedTrustedSitesSection), findsOneWidget);
  });

  testWidgets('the dialog lets go of its text field once it closes', (
    tester,
  ) async {
    await openDialog(tester, _SlowAllowlistRepository());
    final controller = tester
        .widget<EditableText>(find.byType(EditableText))
        .controller;

    await tester.tap(find.widgetWithText(CcButton, 'Cancel'));
    await tester.pumpAndSettle();

    // A disposed notifier refuses listeners (debug builds).
    expect(() => controller.addListener(() {}), throwsFlutterError);
  });
}

class _SlowAllowlistRepository implements SiteAllowlistRepository {
  final Completer<void> release = Completer<void>();
  final List<String> added = [];

  @override
  Future<void> add(String domain) async {
    added.add(domain);
    await release.future;
  }

  @override
  String normalizeDomain(String input) => input.trim().toLowerCase();

  @override
  Future<Set<String>> read() async => const {};

  @override
  Future<void> remove(String domain) async {}

  @override
  bool isAllowedUrl(String url, Set<String> allowedDomains) => false;

  @override
  String hostOf(String url) => url;

  @override
  Stream<Set<String>> watch() => Stream.value(const {});
}
