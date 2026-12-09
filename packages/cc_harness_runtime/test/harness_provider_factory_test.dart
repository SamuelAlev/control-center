import 'package:cc_harness/provider.dart';
import 'package:cc_harness_runtime/src/env_provider_credential_store.dart';
import 'package:cc_harness_runtime/src/harness_provider_factory.dart';
import 'package:cc_harness_runtime/src/oauth/harness_oauth_broker.dart';
import 'package:cc_harness_runtime/src/oauth/kimi_oauth.dart';
import 'package:cc_harness_runtime/src/providers/anthropic_provider.dart';
import 'package:cc_harness_runtime/src/providers/codex_provider.dart';
import 'package:cc_harness_runtime/src/providers/cursor/cursor_provider.dart';
import 'package:cc_harness_runtime/src/providers/openai_provider.dart';
import 'package:test/test.dart';

void main() {
  const factory = HarnessProviderFactory();

  test('parseModel splits provider/model and defaults to anthropic', () {
    expect(
      factory.parseModel('anthropic/claude-opus-4-8').providerId,
      'anthropic',
    );
    expect(
      factory.parseModel('anthropic/claude-opus-4-8').model,
      'claude-opus-4-8',
    );
    expect(factory.parseModel('gpt-4o').providerId, 'anthropic');
    expect(factory.parseModel('openai/gpt-4o').providerId, 'openai');
    expect(factory.parseModel(null).providerId, 'anthropic');
  });

  test('builds every catalog provider (all runnable)', () {
    for (final id in harnessSupportedProviderIds) {
      final meta = harnessProviderMetas[id]!;
      final provider = factory.create(
        supportsImageInput: false,
        providerId: id,
        credential: ProviderCredential(
          providerId: id,
          method: meta.supportsApiKey
              ? HarnessAuthMethod.apiKey
              : HarnessAuthMethod.oauth,
          apiKey: meta.supportsApiKey ? 'k' : null,
          accessToken: meta.supportsApiKey ? null : 'tok',
        ),
      );
      expect(provider, isNotNull, reason: id);
    }
  });

  test('anthropic OAuth credential builds an Anthropic provider', () {
    final provider = factory.create(
      supportsImageInput: false,
      providerId: 'anthropic',
      credential: const ProviderCredential(
        providerId: 'anthropic',
        method: HarnessAuthMethod.oauth,
        accessToken: 'oauth-token',
      ),
    );
    expect(provider, isA<AnthropicProvider>());
    expect(provider.displayName, 'Anthropic');
  });

  test('openai-compatible providers reuse OpenAiProvider with their name', () {
    expect(
      factory
          .create(providerId: 'openrouter', supportsImageInput: false)
          .displayName,
      'OpenRouter',
    );
    expect(
      factory.create(providerId: 'deepseek', supportsImageInput: false),
      isA<OpenAiProvider>(),
    );
  });

  test('moonshotai is the metered open platform, keyed by an API key', () {
    final provider = factory.create(
      supportsImageInput: false,
      providerId: 'moonshotai',
      credential: const ProviderCredential(
        providerId: 'moonshotai',
        method: HarnessAuthMethod.apiKey,
        apiKey: 'sk-k',
      ),
    );
    expect(provider, isA<OpenAiProvider>());
    expect(provider.displayName, 'Moonshot (Kimi API)');
    expect(provider.defaultModel, 'kimi-k3');
    // The id matches models.dev so the catalog can price the model.
    expect(factory.parseModel('moonshotai/kimi-k3').providerId, 'moonshotai');
  });

  group('z.ai', () {
    test('the plain lane is the pay-as-you-go open platform', () {
      final provider = factory.create(
        supportsImageInput: false,
        providerId: 'zai',
        credential: const ProviderCredential(
          providerId: 'zai',
          method: HarnessAuthMethod.apiKey,
          apiKey: 'k',
        ),
      );
      expect(provider.displayName, 'z.ai');
      expect(provider.defaultModel, 'glm-5.2');
    });

    test('the coding plan is a separate provider on its own host', () {
      // Same account key, different wallet. z.ai bills the subscription only
      // from `/api/coding/paas/v4`; the pay-as-you-go host answers a plan-only
      // account `429 {"code":"1113"}`, so the lanes cannot share one entry.
      final provider = factory.create(
        supportsImageInput: false,
        providerId: 'zai-coding',
        credential: const ProviderCredential(
          providerId: 'zai-coding',
          method: HarnessAuthMethod.apiKey,
          apiKey: 'k',
        ),
      );
      expect(provider, isA<OpenAiProvider>());
      expect(provider.displayName, 'z.ai GLM Coding Plan');
      expect(provider.defaultModel, 'glm-5.3');
    });

    test('both lanes price against the same models.dev catalog', () {
      expect(harnessProviderMetas['zai']!.catalogProviderId, 'zhipuai');
      expect(harnessProviderMetas['zai-coding']!.catalogProviderId, 'zhipuai');
    });
  });

  group('kimi-code', () {
    const oauth = ProviderCredential(
      providerId: 'kimi-code',
      method: HarnessAuthMethod.oauth,
      accessToken: 'plan-token',
      baseUrl: KimiOAuth.apiBaseUrl,
      accountId: 'device-abc',
    );

    test('runs the plan host on the OAuth access token', () {
      final provider = factory.create(
        supportsImageInput: false,
        providerId: 'kimi-code',
        credential: oauth,
      );
      expect(provider, isA<OpenAiProvider>());
      expect(provider.displayName, 'Kimi Code');
      expect(provider.defaultModel, 'kimi-for-coding');
    });

    test('replays the device identity the token was issued to', () {
      // Kimi binds the token to the device that requested it, so the API call
      // has to send back the same device id the login did.
      final headers = KimiOAuth.headersFor('device-abc');
      expect(headers['X-Msh-Device-Id'], 'device-abc');
      expect(headers['X-Msh-Platform'], 'kimi_cli');
    });

    test('device headers stay printable ASCII', () {
      // A hostname with an accent or an emoji would otherwise fail at the
      // transport layer, taking every Kimi request with it.
      final headers = KimiOAuth.headersFor('dev-é-🙂-id');
      for (final value in headers.values) {
        expect(
          RegExp(r'^[\x20-\x7E]*$').hasMatch(value),
          isTrue,
          reason: value,
        );
      }
    });

    test('an explicit model wins over the plan default', () {
      expect(
        factory
            .create(
              providerId: 'kimi-code',
              model: 'k3',
              credential: oauth,
              supportsImageInput: false,
            )
            .defaultModel,
        'k3',
      );
    });
  });

  test('custom openai-dialect credential builds an OpenAiProvider', () {
    final provider = factory.create(
      supportsImageInput: false,
      providerId: 'custom-ollama',
      credential: const ProviderCredential(
        providerId: 'custom-ollama',
        method: HarnessAuthMethod.none,
        baseUrl: 'http://localhost:11434/v1',
        dialect: CustomProviderDialect.openai,
        displayName: 'Ollama',
      ),
    );
    expect(provider, isA<OpenAiProvider>());
    expect(provider.displayName, 'Ollama');
  });

  test('custom anthropic-dialect credential builds an AnthropicProvider', () {
    final provider = factory.create(
      supportsImageInput: false,
      providerId: 'custom-proxy',
      credential: const ProviderCredential(
        providerId: 'custom-proxy',
        method: HarnessAuthMethod.apiKey,
        apiKey: 'sk-priv',
        baseUrl: 'https://llm.internal.example',
        dialect: CustomProviderDialect.anthropic,
        displayName: 'Internal proxy',
      ),
    );
    expect(provider, isA<AnthropicProvider>());
  });

  test('custom credential without a base URL still throws', () {
    expect(
      () => factory.create(
        supportsImageInput: false,
        providerId: 'custom-broken',
        credential: const ProviderCredential(
          providerId: 'custom-broken',
          method: HarnessAuthMethod.none,
          dialect: CustomProviderDialect.openai,
        ),
      ),
      throwsA(isA<UnsupportedError>()),
    );
  });

  test('unknown provider throws', () {
    expect(
      () => factory.create(providerId: 'nope', supportsImageInput: false),
      throwsA(isA<UnsupportedError>()),
    );
  });

  test('cursor builds CursorProvider on an OAuth token', () {
    final provider = factory.create(
      supportsImageInput: false,
      providerId: 'cursor',
      credential: const ProviderCredential(
        providerId: 'cursor',
        method: HarnessAuthMethod.oauth,
        accessToken: 'cursor-tok',
      ),
    );
    expect(provider, isA<CursorProvider>());
    expect(provider.displayName, 'Cursor');
    expect(provider.defaultModel, 'auto');
  });

  group('one provider registry', () {
    // The built-in provider set is declared once, in `harnessProviderMetas`;
    // these pin every other surface that names providers to it.
    test('env keys exist exactly for the API-key providers', () {
      for (final meta in harnessProviderMetas.values) {
        expect(
          EnvProviderCredentialStore.envKeys.containsKey(meta.id),
          meta.supportsApiKey,
          reason: meta.id,
        );
      }
      expect(
        EnvProviderCredentialStore.envKeys.keys,
        everyElement(isIn(harnessProviderMetas.keys)),
      );
    });

    test('the OAuth broker logs in exactly the OAuth providers', () {
      final broker = HarnessOAuthBroker(
        store: EnvProviderCredentialStore(environment: const {}),
      );
      for (final meta in harnessProviderMetas.values) {
        expect(broker.supports(meta.id), meta.supportsOAuth, reason: meta.id);
      }
    });

    test('an unknown id without a custom definition is refused', () {
      expect(
        () => factory.create(
          providerId: 'not-a-provider',
          supportsImageInput: false,
        ),
        throwsUnsupportedError,
      );
    });
  });

  test('dialectOf names the wire create builds', () {
    HarnessWireDialect wireOf(LlmProviderPort provider) => switch (provider) {
      AnthropicProvider() => HarnessWireDialect.anthropicMessages,
      OpenAiProvider() => HarnessWireDialect.openAiChat,
      CodexProvider() => HarnessWireDialect.codexResponses,
      CursorProvider() => HarnessWireDialect.cursorAgent,
      _ => throw StateError('no wire for ${provider.displayName}'),
    };
    for (final id in harnessSupportedProviderIds) {
      expect(
        factory.dialectOf(providerId: id, credential: null),
        wireOf(factory.create(providerId: id, supportsImageInput: false)),
        reason: id,
      );
    }
    for (final dialect in CustomProviderDialect.values) {
      final credential = ProviderCredential(
        providerId: 'custom-box',
        method: HarnessAuthMethod.none,
        baseUrl: 'http://127.0.0.1:1',
        dialect: dialect,
      );
      expect(
        factory.dialectOf(providerId: 'custom-box', credential: credential),
        wireOf(
          factory.create(
            providerId: 'custom-box',
            credential: credential,
            supportsImageInput: false,
          ),
        ),
        reason: dialect.name,
      );
    }
    expect(
      () => factory.dialectOf(providerId: 'nope', credential: null),
      throwsUnsupportedError,
    );
  });
}
