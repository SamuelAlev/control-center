import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/ports/sandbox_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_backend.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_event.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_handle.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_spec.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_backend.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_commit_identity.dart';
import 'package:cc_domain/features/model_routing/domain/entities/model_info.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_harness/loop.dart';
import 'package:cc_harness/messages.dart';
import 'package:cc_harness/provider.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart';
import 'package:cc_infra/src/blobs/blob_store.dart';
import 'package:cc_infra/src/dispatch/backends/harness_backend.dart';
import 'package:cc_infra/src/dispatch/dispatch_session.dart';
import 'package:cc_infra/src/dispatch/host_execution_gate.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../helpers/windows_safe_delete.dart';

/// Images attached to the prompt reach the loop only for a model that takes
/// image input. A text-only model on an OpenAI-compatible endpoint can answer
/// 400 to an image part. A model the catalog does not know keeps what its
/// provider's wire did before the gate.
void main() {
  late Directory root;
  late BlobStore store;
  late String imageRef;

  setUp(() async {
    root = Directory.systemTemp.createTempSync('cc_prompt_images_');
    addTearDown(() => deleteDirBestEffort(root));
    store = BlobStore(workspaceDir: (id) => p.join(root.path, id));
    final blob = await store.put(
      'ws-1',
      Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 1, 2, 3]),
      mediaType: 'image/png',
      catalogArtifact: false,
    );
    imageRef = blob!.ref;
  });

  Future<List<HarnessImageBlock>> imagesHandedToLoop({
    required ModelInfo? Function(String)? modelResolver,
    String modelId = 'openai/test-model',
  }) async {
    final loop = _RecordingLoop();
    final session = _session(
      root: root,
      store: store,
      loop: loop,
      imageRefs: [imageRef],
      modelResolver: modelResolver,
      modelId: modelId,
    );
    await session.run();
    return loop.userImages.single;
  }

  test('a vision model gets the prompt images', () async {
    final images = await imagesHandedToLoop(
      modelResolver: (id) => ModelInfo(
        id: id,
        providerId: 'openai',
        name: id,
        inputModalities: const [ModelModality.text, ModelModality.image],
      ),
    );
    expect(images, hasLength(1));
    expect(images.single.mediaType, 'image/png');
  });

  test('a text-only model gets no prompt images', () async {
    final images = await imagesHandedToLoop(
      modelResolver: (id) => ModelInfo(id: id, providerId: 'openai', name: id),
    );
    expect(images, isEmpty);
  });

  // A model the catalog does not know keeps what its provider's wire did with
  // prompt images before the gate: Chat Completions sent the text only, the
  // other wires sent the images. No catalog at all is the same case.
  for (final (modelId, sent) in [
    ('openai/unlisted-model', false),
    ('deepseek/unlisted-model', false),
    ('anthropic/unlisted-model', true),
    ('codex/unlisted-model', true),
    ('cursor/unlisted-model', true),
  ]) {
    test(
      'an unlisted $modelId gets ${sent ? 'the' : 'no'} prompt images',
      () async {
        final images = await imagesHandedToLoop(
          modelResolver: (_) => null,
          modelId: modelId,
        );
        expect(images, hasLength(sent ? 1 : 0));
      },
    );

    test(
      '$modelId with no catalog gets ${sent ? 'the' : 'no'} prompt images',
      () async {
        final images = await imagesHandedToLoop(
          modelResolver: null,
          modelId: modelId,
        );
        expect(images, hasLength(sent ? 1 : 0));
      },
    );
  }

  test('a text-only model the catalog knows gets none on any wire', () async {
    final images = await imagesHandedToLoop(
      modelResolver: (id) =>
          ModelInfo(id: id, providerId: 'anthropic', name: id),
      modelId: 'anthropic/text-model',
    );
    expect(images, isEmpty);
  });

  // A row synthesised from an override that states no input modalities is
  // not an answer about images: the wire's default still applies.
  for (final (modelId, sent) in [
    ('anthropic/claude-new', true),
    ('openai/new-model', false),
  ]) {
    test('$modelId with a context-only override gets '
        '${sent ? 'the' : 'no'} prompt images', () async {
      final images = await imagesHandedToLoop(
        modelResolver: (id) => OverrideOnlyModelInfo(
          id: id,
          providerId: id.split('/').first,
          name: id,
          limits: const ModelLimits(context: 1000000),
          inputModalitiesStated: false,
        ),
        modelId: modelId,
      );
      expect(images, hasLength(sent ? 1 : 0));
    });
  }

  test('an override that states text-only input gets none', () async {
    final images = await imagesHandedToLoop(
      modelResolver: (id) => OverrideOnlyModelInfo(
        id: id,
        providerId: 'anthropic',
        name: id,
        inputModalitiesStated: true,
      ),
      modelId: 'anthropic/claude-new',
    );
    expect(images, isEmpty);
  });

  // Each provider of the chain is built with its own model's answer: a
  // text-only fallback behind a vision primary gets the plain-string turn.
  test('each fallback provider is built for its own model', () async {
    final loop = _RecordingLoop();
    final factory = _RecordingFactory();
    final session = _session(
      root: root,
      store: store,
      loop: loop,
      imageRefs: [imageRef],
      modelResolver: (id) => ModelInfo(
        id: id,
        providerId: id.split('/').first,
        name: id,
        inputModalities: id.contains('vision')
            ? const [ModelModality.text, ModelModality.image]
            : const [ModelModality.text],
      ),
      modelId: 'openai/vision-model|deepseek/text-model',
      factory: factory,
    );
    await session.run();
    // The fallback entry is built when the primary gives up.
    await loop.provider!
        .complete(messages: [HarnessMessage.user('hi')])
        .drain<void>();
    expect(factory.built, [
      (providerId: 'openai', supportsImageInput: true),
      (providerId: 'deepseek', supportsImageInput: false),
    ]);
  });
}

DispatchSession _session({
  required Directory root,
  required BlobStore store,
  required _RecordingLoop loop,
  required List<String> imageRefs,
  required ModelInfo? Function(String)? modelResolver,
  required String modelId,
  HarnessProviderFactory factory = const HarnessProviderFactory(),
}) {
  final agentDir = Directory(p.join(root.path, 'agent'))..createSync();
  return DispatchSession(
    freshHistory: false,
    readOnly: false,
    deps: SandboxDispatchDeps(
      hostExecution: const HostExecutionGate(
        posture: HostExecutionPosture.offByOwner,
      ),
      sandbox: _NoopSandbox(),
      agentRepo: _UnusedAgentRepo(),
      runLogRepo: _UnusedRunLogRepo(),
      eventBus: null,
      resolveCommitIdentity: (_, {workspaceId, runLogId, forge}) async =>
          AgentCommitIdentity.person((
            name: 'Test User',
            email: 'test@example.test',
          )),
      backendRegistry: BackendRegistry({'cc-harness': const HarnessBackend()}),
      harnessCredentialStore: _KeylessStore(),
      harnessProviderFactory: factory,
      blobStore: store,
      modelResolver: modelResolver,
      agentLoop: loop,
    ),
    onResolveHandle:
        ({
          required String sessionId,
          required SandboxSpec spec,
          required void Function(AgentProcessEvent) emit,
        }) async => SandboxHandle(
          sessionId: sessionId,
          backend: SandboxBackend.none,
          state: SandboxState.warm,
        ),
    onScheduleCooldown: (_) {},
    dispatchId: 'd1',
    cliName: 'cc-harness',
    prompt: 'what is in this screenshot?',
    promptImageRefs: imageRefs,
    agentDirHostPath: agentDir.path,
    modelId: modelId,
    callerEnv: const {},
    agentId: 'agent-1',
    workspaceId: 'ws-1',
    conversationId: 'conv-1',
    runLogId: 'run-1',
    mode: Mode.chat,
  );
}

/// Records the images each loop run was handed, then ends the run.
class _RecordingLoop implements AgentLoop {
  final List<List<HarnessImageBlock>> userImages = [];
  LlmProviderPort? provider;

  @override
  Stream<AgentLoopEvent> run({
    required List<HarnessMessage> history,
    required String userMessage,
    required List<HarnessTool> tools,
    List<HarnessTool> deferredTools = const [],
    List<HarnessTool> scriptTools = const [],
    required LlmProviderPort provider,
    HarnessToolContext? context,
    AgentLoopConfig config = const AgentLoopConfig(),
    CancellationToken? cancel,
    List<HarnessImageBlock> userImages = const [],
  }) {
    this.userImages.add(userImages);
    this.provider = provider;
    return Stream.fromIterable(const [LoopDone(LoopDoneReason.completed)]);
  }
}

class _NoopSandbox implements SandboxPort {
  @override
  SandboxBackend get backend => SandboxBackend.none;

  @override
  Stream<SandboxEvent> events(SandboxHandle handle) =>
      const Stream<SandboxEvent>.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedAgentRepo implements AgentRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedRunLogRepo implements AgentRunLogRepository {
  @override
  Future<void> upsert(AgentRunLog log) async {}

  @override
  Future<bool> updateRuntime(
    String workspaceId,
    String runId, {
    int? pid,
    bool markRunning = false,
    String? logPath,
    String? contextSnapshotJson,
    DateTime? lastOutputAt,
    RunLiveness? liveness,
    RunErrorFamily? errorFamily,
    String? summary,
    String? modelId,
    String? effort,
    String? taskFamily,
  }) async => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Keyless credential so the harness path clears its auth gate without a secret.
class _KeylessStore implements ProviderCredentialStore {
  @override
  Future<ProviderCredential?> activeCredential(String providerId) async =>
      ProviderCredential(
        providerId: providerId,
        method: HarnessAuthMethod.none,
        baseUrl: 'http://127.0.0.1:1',
      );

  @override
  Future<List<ProviderCredential>> credentialsFor(String providerId) async => [
    (await activeCredential(providerId))!,
  ];

  @override
  Future<void> save(ProviderCredential credential) async {}

  @override
  Future<void> remove(
    String providerId, {
    String? accountLabel,
    String? credentialId,
  }) async {}
}

/// Records the image answer each provider was built with. The `openai`
/// primary gives up at once, so the chain builds its fallback.
class _RecordingFactory extends HarnessProviderFactory {
  final List<({String providerId, bool supportsImageInput})> built = [];

  @override
  LlmProviderPort create({
    required String providerId,
    String? model,
    ProviderCredential? credential,
    ProviderTokenResolver? tokenResolver,
    required bool supportsImageInput,
  }) {
    built.add((providerId: providerId, supportsImageInput: supportsImageInput));
    if (providerId == 'openai') {
      return _GivesUp();
    }
    return super.create(
      providerId: providerId,
      model: model,
      credential: credential,
      tokenResolver: tokenResolver,
      supportsImageInput: supportsImageInput,
    );
  }
}

/// Fails every call with an auth error, which the fallback chain moves past.
class _GivesUp extends LlmProviderPort {
  @override
  String get displayName => 'gives up';

  @override
  String get defaultModel => 'vision-model';

  @override
  Stream<LlmEvent> complete({
    required List<HarnessMessage> messages,
    List<LlmToolSchema> tools = const [],
    LlmCompleteConfig config = const LlmCompleteConfig(),
  }) => Stream.value(const LlmError('gave up', kind: LlmErrorKind.auth));

  @override
  Future<List<ProviderModel>> listModels() async => const [];
}
