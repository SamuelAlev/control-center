import 'dart:async';

import 'package:cc_domain/features/settings/domain/repositories/harness_provider_repository.dart';
import 'package:cc_harness/provider.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/harness_provider_login.dart';
import 'package:control_center/features/settings/providers/harness_providers_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late _FakeHarnessProviderRepository repository;

  setUp(() {
    repository = _FakeHarnessProviderRepository();
  });

  Future<void> pumpPanel(
    WidgetTester tester,
    HarnessProviderInfo info, {
    VoidCallback? onConnected,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          harnessProviderRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: CcToastScope(
              child: Scaffold(
                // Scrollable, because that is the only context the panel ever
                // renders in: a CcDialog's content or a settings tile inside
                // the scrolling settings page. Pinned bare in an 800x600 body
                // it overflows as soon as a provider has more than one stored
                // credential — a failure of the harness, not of the panel.
                body: SingleChildScrollView(
                  child: HarnessProviderLoginPanel(
                    info: info,
                    onConnected: onConnected,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  group('HarnessProviderLoginPanel', () {
    testWidgets('shows an API-key row for key providers', (tester) async {
      await pumpPanel(tester, _FakeHarnessProviderRepository.anthropicKey);
      expect(find.byType(CcTextField), findsOneWidget);
      expect(find.widgetWithText(CcButton, 'Save'), findsOneWidget);
      // No OAuth method → no browser-login button.
      expect(find.text('Log in with browser'), findsNothing);
    });

    testWidgets('shows the browser-login button for OAuth providers', (
      tester,
    ) async {
      await pumpPanel(tester, _FakeHarnessProviderRepository.openaiOAuth);
      expect(find.text('Log in with browser'), findsOneWidget);
      // OAuth-only providers issue no key — no key box.
      expect(find.byType(CcTextField), findsNothing);
    });

    testWidgets('saving a key stores the credential and fires onConnected', (
      tester,
    ) async {
      var connected = false;
      await pumpPanel(
        tester,
        _FakeHarnessProviderRepository.anthropicKey,
        onConnected: () => connected = true,
      );

      await tester.enterText(find.byType(CcTextField), 'sk-test-key');
      await tester.pump();
      await tester.tap(find.widgetWithText(CcButton, 'Save'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        repository.savedKeys['anthropic'],
        'sk-test-key',
        reason: 'the trimmed key must reach the repository',
      );
      expect(connected, isTrue);
    });

    testWidgets('a refused key is said, not dropped', (tester) async {
      var connected = false;
      repository.saveError = StateError('key refused');
      await pumpPanel(
        tester,
        _FakeHarnessProviderRepository.anthropicKey,
        onConnected: () => connected = true,
      );

      await tester.enterText(find.byType(CcTextField), 'sk-bad-key');
      await tester.pump();
      await tester.tap(find.widgetWithText(CcButton, 'Save'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(tester.takeException(), isNull);
      expect(find.textContaining('key refused'), findsOneWidget);
      expect(connected, isFalse);
      await tester.pump(const Duration(seconds: 10));
    });

    testWidgets('an empty key never reaches the repository', (tester) async {
      var connected = false;
      await pumpPanel(
        tester,
        _FakeHarnessProviderRepository.anthropicKey,
        onConnected: () => connected = true,
      );

      await tester.tap(find.widgetWithText(CcButton, 'Save'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(repository.savedKeys, isEmpty);
      expect(connected, isFalse);
    });

    testWidgets('lists stored credentials with the active one marked', (
      tester,
    ) async {
      await pumpPanel(tester, _FakeHarnessProviderRepository.anthropicMultiKey);
      expect(find.text('Personal'), findsOneWidget);
      expect(find.text('…wxyz'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
      // The add row stays available so a third key can join the rotation.
      expect(find.byType(CcTextField), findsOneWidget);
    });

    testWidgets('removing a credential confirms, then passes its id', (
      tester,
    ) async {
      await pumpPanel(tester, _FakeHarnessProviderRepository.anthropicMultiKey);

      await tester.tap(find.byIcon(AppIcons.trash2).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.widgetWithText(CcButton, 'Remove'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(repository.removedCredentialIds, ['key:aaa111']);
    });

    testWidgets('a refused removal is said, not dropped', (tester) async {
      repository.removeError = StateError('removal refused');
      await pumpPanel(tester, _FakeHarnessProviderRepository.anthropicMultiKey);

      await tester.tap(find.byIcon(AppIcons.trash2).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.widgetWithText(CcButton, 'Remove'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(tester.takeException(), isNull);
      expect(find.textContaining('removal refused'), findsOneWidget);
      await tester.pump(const Duration(seconds: 10));
    });

    testWidgets(
      'an OAuth-connected provider still offers to add another account',
      (tester) async {
        await pumpPanel(
          tester,
          _FakeHarnessProviderRepository.kimiCodeSignedIn,
        );
        expect(find.text('Add another account'), findsOneWidget);
        expect(find.text('Sign-in expired'), findsNothing);
        expect(find.text('Sign in again'), findsNothing);
      },
    );

    testWidgets('a lapsed sign-in is marked and offers to sign in again', (
      tester,
    ) async {
      await pumpPanel(tester, _FakeHarnessProviderRepository.cursorExpired);
      expect(find.text('Sign-in expired'), findsOneWidget);
      // Still the account runs start from — the marker is not a demotion.
      expect(find.text('Active'), findsOneWidget);

      await tester.tap(find.widgetWithText(CcButton, 'Sign in again'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(repository.startedOAuth, ['cursor']);
    });
  });

  group('pollHarnessOAuthStatus', () {
    test('a slow status call is not stacked by later ticks', () {
      fakeAsync((async) {
        var calls = 0;
        var inFlight = 0;
        var maxInFlight = 0;
        final answer = Completer<HarnessOAuthStatus>();
        HarnessOAuthStatus? settled;
        final timer = pollHarnessOAuthStatus(
          status: () async {
            calls++;
            inFlight++;
            maxInFlight = inFlight > maxInFlight ? inFlight : maxInFlight;
            try {
              return await answer.future;
            } finally {
              inFlight--;
            }
          },
          onSettled: (status) => settled = status,
          onExpired: () {},
        );

        // Five ticks while the first answer is still out.
        async.elapse(const Duration(seconds: 10));
        expect(calls, 1);
        expect(maxInFlight, 1);

        answer.complete(
          const HarnessOAuthStatus(state: HarnessOAuthState.completed),
        );
        async.flushMicrotasks();
        expect(settled?.state, HarnessOAuthState.completed);
        expect(timer.isActive, isFalse);
      });
    });

    test('a pending answer polls again on the next tick', () {
      fakeAsync((async) {
        var calls = 0;
        final timer = pollHarnessOAuthStatus(
          status: () async {
            calls++;
            return const HarnessOAuthStatus(state: HarnessOAuthState.pending);
          },
          onSettled: (_) {},
          onExpired: () {},
        );
        async.elapse(const Duration(seconds: 6));
        expect(calls, 3);
        timer.cancel();
      });
    });

    test('gives up after its tick budget', () {
      fakeAsync((async) {
        var expired = false;
        pollHarnessOAuthStatus(
          status: () => Completer<HarnessOAuthStatus>().future,
          onSettled: (_) {},
          onExpired: () => expired = true,
          maxTicks: 3,
        );
        async.elapse(const Duration(seconds: 8));
        expect(expired, isTrue);
      });
    });
  });

  group('showHarnessProviderLoginDialog', () {
    Future<void> pumpOpener(WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            harnessProviderRepositoryProvider.overrideWithValue(repository),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: CcTheme(
              data: CcThemeData.light(),
              child: Scaffold(
                body: Builder(
                  builder: (context) => CcButton(
                    onPressed: () => showHarnessProviderLoginDialog(
                      context,
                      _FakeHarnessProviderRepository.anthropicKey,
                    ),
                    child: const Text('Open'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets('titles the dialog with the provider name', (tester) async {
      await pumpOpener(tester);
      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Log in to Anthropic'), findsOneWidget);
      expect(find.byType(CcTextField), findsOneWidget);
    });

    testWidgets('resolves true once the provider connects', (tester) async {
      await pumpOpener(tester);
      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.enterText(find.byType(CcTextField), 'sk-dialog-key');
      await tester.pump();
      await tester.tap(find.widgetWithText(CcButton, 'Save'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The dialog popped: its title and key field are gone.
      expect(find.text('Log in to Anthropic'), findsNothing);
      expect(repository.savedKeys['anthropic'], 'sk-dialog-key');
    });
  });
}

class _FakeHarnessProviderRepository implements HarnessProviderRepository {
  static const anthropicKey = HarnessProviderInfo(
    id: 'anthropic',
    displayName: 'Anthropic',
    authMethods: [HarnessAuthMethod.apiKey],
    enabled: HarnessProviderEnabled.disabled,
    hasCredential: false,
  );

  static const openaiOAuth = HarnessProviderInfo(
    id: 'openai',
    displayName: 'OpenAI',
    authMethods: [HarnessAuthMethod.oauth],
    enabled: HarnessProviderEnabled.disabled,
    hasCredential: false,
  );

  /// A provider mid-rotation: two stored keys, the first one active.
  static const anthropicMultiKey = HarnessProviderInfo(
    id: 'anthropic',
    displayName: 'Anthropic',
    authMethods: [HarnessAuthMethod.apiKey],
    enabled: HarnessProviderEnabled.account,
    hasCredential: true,
    credentials: [
      HarnessCredentialSummary(
        credentialId: 'key:aaa111',
        method: HarnessAuthMethod.apiKey,
        isActive: true,
        removable: true,
        expired: false,
        label: 'Personal',
      ),
      HarnessCredentialSummary(
        credentialId: 'key:bbb222',
        method: HarnessAuthMethod.apiKey,
        isActive: false,
        removable: true,
        expired: false,
        hint: '…wxyz',
      ),
    ],
  );

  /// An OAuth plan provider with one account connected.
  static const kimiCodeSignedIn = HarnessProviderInfo(
    id: 'kimi-code',
    displayName: 'Kimi Code',
    authMethods: [HarnessAuthMethod.oauth],
    enabled: HarnessProviderEnabled.oauth,
    hasCredential: true,
    credentials: [
      HarnessCredentialSummary(
        credentialId: 'oauth:dev@example.com',
        method: HarnessAuthMethod.oauth,
        isActive: true,
        removable: true,
        expired: false,
        label: 'dev@example.com',
      ),
    ],
  );

  /// An OAuth plan provider whose only sign-in lapsed and could not renew.
  static const cursorExpired = HarnessProviderInfo(
    id: 'cursor',
    displayName: 'Cursor',
    authMethods: [HarnessAuthMethod.oauth],
    enabled: HarnessProviderEnabled.oauth,
    hasCredential: true,
    credentials: [
      HarnessCredentialSummary(
        credentialId: 'oauth:google-oauth2|user_1',
        method: HarnessAuthMethod.oauth,
        isActive: true,
        removable: true,
        expired: true,
        label: 'Cursor',
      ),
    ],
  );

  final savedKeys = <String, String>{};

  /// Thrown by [saveApiKey] when set: the server refused the key.
  Object? saveError;

  /// Thrown by [removeCredential] when set: the server refused the removal.
  Object? removeError;
  final startedOAuth = <String>[];
  final removedCredentialIds = <String>[];

  @override
  Future<List<HarnessProviderInfo>> listProviders() async => const [];

  @override
  Future<List<HarnessModelInfo>> listModels({String? providerId}) async =>
      const [];

  @override
  Future<void> saveApiKey({
    required String providerId,
    required String apiKey,
    String? baseUrl,
    String? accountLabel,
  }) async {
    if (saveError case final error?) {
      throw error;
    }
    savedKeys[providerId] = apiKey;
  }

  @override
  Future<void> removeCredential({
    required String providerId,
    String? accountLabel,
    String? credentialId,
  }) async {
    if (removeError case final error?) {
      throw error;
    }
    if (credentialId != null) {
      removedCredentialIds.add(credentialId);
    }
  }

  @override
  Future<String> addCustomProvider({
    required String displayName,
    required CustomProviderDialect dialect,
    required String baseUrl,
    String? apiKey,
    Map<String, ProviderModelOverride>? models,
  }) async => 'custom-fake';

  @override
  Future<void> removeCustomProvider(String providerId) async {}

  @override
  Future<void> saveModelOverride({
    required String providerId,
    required String modelId,
    required ProviderModelOverride override,
  }) async {}

  @override
  Future<void> removeModelOverride({
    required String providerId,
    required String modelId,
  }) async {}

  @override
  Future<void> saveGenerationDefaults({
    required String providerId,
    int? maxTokens,
    double? temperature,
    double? topP,
    int? topK,
  }) async {}

  @override
  Future<HarnessOAuthStart> startOAuth(String providerId) async {
    startedOAuth.add(providerId);
    // Stop before the panel opens a browser; the recorded call is the point.
    throw UnimplementedError();
  }

  @override
  Future<HarnessOAuthStatus> oauthStatus(String flowId) =>
      throw UnimplementedError();

  @override
  Future<void> completeOAuth({
    required String flowId,
    required String code,
  }) async {}

  @override
  Future<void> cancelOAuth(String flowId) async {}
}
