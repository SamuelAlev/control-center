import 'package:cc_harness/provider.dart';
import 'package:cc_harness_runtime/src/oauth/codex_oauth.dart';
import 'package:cc_harness_runtime/src/oauth/cursor_oauth.dart';
import 'package:cc_harness_runtime/src/oauth/kimi_oauth.dart';
import 'package:cc_harness_runtime/src/providers/anthropic_provider.dart';
import 'package:cc_harness_runtime/src/providers/codex_provider.dart';
import 'package:cc_harness_runtime/src/providers/cursor/cursor_provider.dart';
import 'package:cc_harness_runtime/src/providers/openai_provider.dart';

/// A provider id plus its (optional) model name, parsed from a qualified model
/// string like `anthropic/claude-opus-4-8`.
class ParsedModel {
  /// Creates a [ParsedModel].
  const ParsedModel(this.providerId, this.model);

  /// Provider id (e.g. `anthropic`, `openai`, `custom-<slug>`).
  final String providerId;

  /// Model name, or null to use the provider default.
  final String? model;
}

/// The wire a provider speaks, as [HarnessProviderFactory.dialectOf] names it.
enum HarnessWireDialect {
  /// Anthropic Messages: Anthropic and custom Anthropic-compatible endpoints.
  anthropicMessages,

  /// Chat Completions: OpenAI, the OpenAI-compatible family and custom
  /// OpenAI-compatible endpoints.
  openAiChat,

  /// The Codex Responses API.
  codexResponses,

  /// Cursor's AgentService.
  cursorAgent;

  /// Whether a model the catalog does not know takes a user turn's images:
  /// what this wire did with them before the per-model gate. Chat Completions
  /// sent the turn's text only; the other wires sent its images.
  bool get unknownModelImageInput => switch (this) {
    HarnessWireDialect.openAiChat => false,
    HarnessWireDialect.anthropicMessages ||
    HarnessWireDialect.codexResponses ||
    HarnessWireDialect.cursorAgent => true,
  };
}

/// Builds an [LlmProviderPort] for a provider id + model + credential.
///
/// New providers plug in here; the agent loop stays provider-agnostic:
/// Anthropic (native, API key or OAuth), OpenAI (native, API key or OAuth),
/// the OpenAI-compatible family (OpenRouter, Google Gemini compat,
/// DeepSeek, Mistral, xAI, z.ai, the GLM Coding Plan, Kimi), Cursor
/// (subscription, HTTP/2 AgentService), plus user-defined **custom
/// providers** — any OpenAI- or Anthropic-compatible endpoint whose
/// credential carries a [ProviderCredential.dialect] and base URL (Ollama,
/// LM Studio, vLLM, private deployments, …), with an optional API key.
class HarnessProviderFactory {
  /// Creates a [HarnessProviderFactory].
  const HarnessProviderFactory();

  /// Parses a qualified model id (`provider/model`) into its parts. When no
  /// provider prefix is present, the whole string is treated as the model and
  /// the provider defaults to `anthropic`.
  ParsedModel parseModel(
    String? modelId, {
    String defaultProvider = 'anthropic',
  }) {
    if (modelId == null || modelId.isEmpty) {
      return ParsedModel(defaultProvider, null);
    }
    final slash = modelId.indexOf('/');
    if (slash == -1) {
      return ParsedModel(defaultProvider, modelId);
    }
    final provider = modelId.substring(0, slash);
    final model = modelId.substring(slash + 1);
    return ParsedModel(provider, model.isEmpty ? null : model);
  }

  /// The wire [create] builds for [providerId] and [credential]. Throws
  /// [UnsupportedError] for an unknown provider id, as [create] does.
  HarnessWireDialect dialectOf({
    required String providerId,
    required ProviderCredential? credential,
  }) {
    switch (providerId) {
      case 'anthropic':
        return HarnessWireDialect.anthropicMessages;
      case 'codex':
        return HarnessWireDialect.codexResponses;
      case 'cursor':
        return HarnessWireDialect.cursorAgent;
      case 'openai' ||
          'openrouter' ||
          'google' ||
          'deepseek' ||
          'mistral' ||
          'xai' ||
          'zai' ||
          'zai-coding' ||
          'moonshotai' ||
          'kimi-code':
        return HarnessWireDialect.openAiChat;
      default:
        final dialect = credential?.dialect;
        final baseUrl = credential?.baseUrl;
        if (dialect != null && baseUrl != null && baseUrl.isNotEmpty) {
          return switch (dialect) {
            CustomProviderDialect.anthropic =>
              HarnessWireDialect.anthropicMessages,
            CustomProviderDialect.openai => HarnessWireDialect.openAiChat,
          };
        }
        throw UnsupportedError('Unknown harness provider: $providerId');
    }
  }

  /// Builds a provider for [providerId] using [credential] (its auth method,
  /// secret and optional base-URL override). A null credential builds an
  /// unauthenticated provider (valid only for local providers). Throws
  /// [UnsupportedError] for an unknown provider id.
  ///
  /// [tokenResolver] makes the bearer late-bound: an OAuth access token expires
  /// while the run that captured it is still going (a Kimi Code token lives ~15
  /// minutes), so the provider asks for the token per request instead of
  /// holding the one that was current at build time. Omit it for API keys.
  ///
  /// [supportsImageInput] says whether [model] takes image input; a Chat
  /// Completions provider sends a user turn's images only when it does.
  LlmProviderPort create({
    required String providerId,
    String? model,
    ProviderCredential? credential,
    ProviderTokenResolver? tokenResolver,
    required bool supportsImageInput,
  }) {
    final isOAuth = credential?.method == HarnessAuthMethod.oauth;
    final apiKey = credential?.method == HarnessAuthMethod.apiKey
        ? credential?.apiKey
        : null;
    final oauthToken = isOAuth ? credential?.accessToken : null;
    final baseUrl = credential?.baseUrl;

    switch (providerId) {
      case 'anthropic':
        // API key only — see [AnthropicProvider]. A stored OAuth credential
        // from before that policy yields a null key and a provider that 401s
        // with the "update the API key" remedy, which is the honest outcome:
        // silently running on it is the thing that is not allowed.
        return AnthropicProvider(
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.anthropic.com',
          defaultModel: model ?? 'claude-opus-4-8',
        );
      case 'openai':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey ?? oauthToken,
          tokenResolver: isOAuth ? tokenResolver : null,
          baseUrl: baseUrl ?? 'https://api.openai.com/v1',
          defaultModel: model ?? 'gpt-4o',
          supportsReasoningEffort: true,
          supportsPromptCacheKey: true,
          extraHeaders: {
            if (isOAuth && credential?.accountId != null)
              'chatgpt-account-id': credential!.accountId!,
          },
        );
      case 'codex':
        return CodexProvider(
          apiKey: apiKey ?? oauthToken,
          tokenResolver: isOAuth ? tokenResolver : null,
          accountId: credential?.accountId,
          baseUrl:
              baseUrl ??
              (isOAuth ? CodexOAuth.backendApi : CodexOAuth.apiKeyBase),
          chatgpt: isOAuth,
          defaultModel: model ?? 'gpt-5.5',
        );
      case 'cursor':
        return CursorProvider(
          accessToken: oauthToken ?? apiKey,
          tokenResolver: isOAuth ? tokenResolver : null,
          baseUrl: baseUrl ?? CursorOAuth.defaultApiBase,
          defaultModel: model ?? 'auto',
          idleTimeout: CursorProvider.streamIdleTimeout,
        );
      case 'openrouter':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://openrouter.ai/api/v1',
          defaultModel: model ?? 'openai/gpt-4o',
          providerName: 'OpenRouter',
          supportsReasoningEffort: true,
          supportsPromptCacheKey: true,
        );
      case 'google':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl:
              baseUrl ??
              'https://generativelanguage.googleapis.com/v1beta/openai',
          defaultModel: model ?? 'gemini-3.5-flash',
          providerName: 'Google Gemini',
        );
      case 'deepseek':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.deepseek.com/v1',
          defaultModel: model ?? 'deepseek-chat',
          providerName: 'DeepSeek',
          extractThinkTags: true,
        );
      case 'mistral':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.mistral.ai/v1',
          defaultModel: model ?? 'mistral-large-latest',
          providerName: 'Mistral',
        );
      case 'xai':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.x.ai/v1',
          defaultModel: model ?? 'grok-2-latest',
          providerName: 'xAI',
          supportsReasoningEffort: true,
        );
      // The z.ai open platform, billed per token against the account balance.
      case 'zai':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.z.ai/api/paas/v4',
          defaultModel: model ?? 'glm-5.2',
          providerName: 'z.ai',
          extractThinkTags: true,
        );
      // The GLM Coding Plan. Same key as `zai`, different host: the plan is
      // served ONLY from `/api/coding/paas/v4` and the pay-as-you-go endpoint
      // refuses a plan-only account with `429 {"code":"1113"}`. The plan
      // serves GLM-5.3 and GLM-5.3-Flash — the host accepts any listed id and
      // answers as `glm-5.3` — so the default names what actually replies.
      case 'zai-coding':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.z.ai/api/coding/paas/v4',
          defaultModel: model ?? 'glm-5.3',
          providerName: 'z.ai GLM Coding Plan',
          extractThinkTags: true,
          // `/models` is byte-identical on both z.ai hosts — the coding host
          // reports the whole account catalogue and then answers as `glm-5.3`
          // whatever else you ask for. Listing the other eight would offer a
          // choice the endpoint silently overrides.
          servesOnlyModels: const {'glm-5.3', 'glm-5.3-flash'},
        );
      // The Moonshot open platform, billed per token against an API key.
      case 'moonshotai':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: apiKey,
          baseUrl: baseUrl ?? 'https://api.moonshot.ai/v1',
          defaultModel: model ?? 'kimi-k3',
          providerName: 'Moonshot (Kimi API)',
          extractThinkTags: true,
        );
      // The Kimi Code plan. OAuth-only: the bearer is a device-grant access
      // token and Kimi ties that token to the device that requested it, so the
      // same `X-Msh-*` identity headers the login sent must ride on every API
      // call too. Serves plan-only ids (`kimi-for-coding`, `k3`) on its own
      // host and the credential's base URL is written by the OAuth flow.
      case 'kimi-code':
        return OpenAiProvider(
          supportsImageInput: supportsImageInput,
          apiKey: oauthToken ?? apiKey,
          tokenResolver: isOAuth ? tokenResolver : null,
          baseUrl: baseUrl ?? KimiOAuth.apiBaseUrl,
          defaultModel: model ?? 'kimi-for-coding',
          providerName: 'Kimi Code',
          extractThinkTags: true,
          extraHeaders: credential?.accountId == null
              ? const {}
              : KimiOAuth.headersFor(credential!.accountId!),
        );
      default:
        // Custom providers: the credential IS the definition — dialect +
        // base URL + optional key. No hard-coded id list to extend.
        final dialect = credential?.dialect;
        if (dialect != null && baseUrl != null && baseUrl.isNotEmpty) {
          switch (dialect) {
            case CustomProviderDialect.anthropic:
              return AnthropicProvider(
                apiKey: apiKey,
                baseUrl: baseUrl,
                defaultModel: model ?? '',
                // A user-defined Anthropic-compatible endpoint accepts the
                // Messages shape, not tool search. Keeping `defer_loading` off
                // avoids a request such an endpoint rejects outright.
                nativeToolSearch: false,
              );
            case CustomProviderDialect.openai:
              return OpenAiProvider(
                supportsImageInput: supportsImageInput,
                apiKey: apiKey,
                baseUrl: baseUrl,
                defaultModel: model ?? '',
                providerName: credential?.displayName ?? providerId,
                extractThinkTags: true,
              );
          }
        }
        throw UnsupportedError('Unknown harness provider: $providerId');
    }
  }
}
