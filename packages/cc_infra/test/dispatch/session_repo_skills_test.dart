import 'dart:io';

import 'package:cc_domain/core/domain/ports/sandbox_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_backend.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_handle.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_spec.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_backend.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_scan_port.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';
import 'package:cc_infra/src/dispatch/dispatch_session.dart';
import 'package:cc_infra/src/dispatch/host_execution_gate.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../helpers/test_run_actor.dart';

class _Pass implements SkillScanPort {
  @override
  Future<SkillScanResult> scan(
    SkillBundle bundle, {
    required String workspaceId,
    SkillTrustTier trustTier = SkillTrustTier.community,
    bool runLlmReview = true,
  }) async => const SkillScanResult(
    verdict: SkillScanVerdict.pass,
    findings: [],
    manifest: SkillCapabilityManifest(),
    rulesVersion: 1,
  );
}

class _NoopSandbox implements SandboxPort {
  @override
  SandboxBackend get backend => SandboxBackend.none;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedRunLogRepo implements AgentRunLogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A run's repository skills follow its selection: the space's checkouts
/// offer only the `repo:<id>:<slug>` skills it names.
void main() {
  late Directory root;
  late String space;
  late String overlay;

  setUp(() {
    root = Directory.systemTemp.createTempSync('session_repo_skills_');
    space = p.join(root.path, 'ws-1', 'spaces', 'space-1');
    overlay = p.join(space, 'agents', 'main--conv-1');
    Directory(overlay).createSync(recursive: true);
    for (final (repo, slug) in [
      ('app', 'lint'),
      ('app', 'deploy'),
      ('web', 'fmt'),
    ]) {
      final dir = Directory(
        p.join(space, 'repos', repo, '.agents', 'skills', slug),
      )..createSync(recursive: true);
      File(p.join(dir.path, 'SKILL.md')).writeAsStringSync(
        '---\nname: $slug\ndescription: does $slug\n---\nBody.',
      );
    }
  });
  tearDown(() => root.deleteSync(recursive: true));

  DispatchSession session(List<String>? skills) => DispatchSession(
    actor: testRunActor(workspaceId: 'ws-1', skills: skills),
    deps: SandboxDispatchDeps(
      hostExecution: const HostExecutionGate(
        posture: HostExecutionPosture.offByOwner,
      ),
      sandbox: _NoopSandbox(),
      runLogRepo: _UnusedRunLogRepo(),
      eventBus: null,
      backendRegistry: BackendRegistry(const {}),
      skillScanner: _Pass(),
      repoCheckoutOf: (ws, spaceId, repoId) async => switch (repoId) {
        'r-app' => p.join(space, 'repos', 'app'),
        'r-web' => p.join(space, 'repos', 'web'),
        _ => null,
      },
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
    cliName: 'claude',
    prompt: 'go',
    agentDirHostPath: overlay,
    callerEnv: const {},
    spaceId: 'space-1',
    runLogId: 'run-1',
    requestedByUserId: 'olga',
    mode: Mode.chat,
    freshHistory: false,
  );

  List<String> linked() {
    final dir = Directory(p.join(overlay, '.claude', 'skills'));
    return dir.existsSync()
        ? ([
            for (final e in dir.listSync(followLinks: false))
              p.basename(e.path),
          ]..sort())
        : const [];
  }

  test('with no selection, every repository skill is offered', () async {
    await session(null).repoScopingForTesting();
    expect(linked(), ['deploy', 'fmt', 'lint']);
  });

  test('a selection offers only the repository skills it names', () async {
    await session(['review', 'repo:r-app:lint']).repoScopingForTesting();
    expect(linked(), ['lint']);
  });

  test('a repository whose checkout is unknown offers nothing', () async {
    await session(['repo:r-gone:lint']).repoScopingForTesting();
    expect(linked(), isEmpty);
  });
}
