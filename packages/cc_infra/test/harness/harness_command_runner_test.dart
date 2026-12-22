@TestOn('!windows')
library;

import 'dart:io';

import 'package:cc_domain/core/domain/entities/agent_shell_output.dart';
import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/sandbox_spec.dart';
import 'package:cc_domain/features/guardrails/domain/entities/action_policy_rule.dart';
import 'package:cc_domain/features/guardrails/domain/repositories/action_policy_repository.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_domain/features/pr_review/domain/ports/agent_pull_request_comment_port.dart';
import 'package:cc_domain/features/pr_review/domain/ports/agent_pull_request_port.dart';
import 'package:cc_domain/features/sandboxing/domain/sandbox_config.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/src/harness/harness_command_runner.dart';
import 'package:cc_infra/src/process/agent_shell_file_output.dart';
import 'package:cc_infra/src/process/agent_shell_process_service.dart';
import 'package:cc_infra/src/sandboxing/sandbox_manager.dart';
import 'package:cc_infra/src/sandboxing/tool_process_launcher.dart';
import 'package:test/test.dart';

/// Exercises [SandboxedHarnessCommandRunner] along its no-sandbox fallback
/// path (env sanitization only) — the path used when no native sandbox is
/// available. Covers: command policy allow/deny/prompt, the confirmation flow
/// (approved / user-denied / no-approver), real process exec + output capture,
/// timeout, cancellation and bounded-output truncation with a spill file.
///
/// POSIX-only: every path here ends in `bash -lc`, and on the GitHub Windows
/// runner the PATH `bash` is the WSL stub with no distro installed (exit 1,
/// UTF-16 "Windows Subsystem for Linux has no installed distributions").
/// The policy engine itself is platform-neutral and covered by unit tests.
void main() {
  late Directory cwd;

  setUp(() => cwd = Directory.systemTemp.createTempSync('harness_cmd_'));
  tearDown(() => cwd.deleteSync(recursive: true));

  SandboxedHarnessCommandRunner runner({
    ConfirmationPort? confirmationPort,
    ActionGuardService? actionGuard,
    SandboxManager? sandboxManager,
    ToolProcessLauncher? hostProcesses = const HostToolProcessLauncher(),
    Future<List<String>> Function()? execGrantRootsResolver,
    Future<SandboxSpec> Function(String sessionId)? sandboxSpec,
    Map<String, String> baseEnv = const {},
    int maxOutputChars = 16000,
  }) => SandboxedHarnessCommandRunner(
    mode: Mode.chat,
    networkEnabled: false,
    confirmationPort: confirmationPort,
    actionGuard: actionGuard,
    sandboxManager: sandboxManager,
    hostProcesses: hostProcesses,
    execGrantRootsResolver: execGrantRootsResolver,
    sandboxSpec: sandboxSpec,
    workspaceId: 'ws',
    runRole: RunRole.agent,
    conversationId: 'conv-1',
    spaceId: 'space-1',
    baseEnv: baseEnv,
    maxOutputChars: maxOutputChars,
  );

  group('SandboxedHarnessCommandRunner — command policy', () {
    test('allow path runs the command and returns exit 0 + stdout', () async {
      final res = await runner().run('echo hello', workdir: cwd.path);
      expect(res.denied, isFalse);
      expect(res.exitCode, 0);
      expect(res.stdout.trim(), 'hello');
    });

    test('with no sandbox and no host launcher, nothing runs', () async {
      final marker = File('${cwd.path}/ran');
      final res = await runner(
        hostProcesses: null,
      ).run('touch ${marker.path}', workdir: cwd.path);
      expect(res.denied, isTrue);
      expect(res.stderr, contains('No sandbox is available'));
      expect(marker.existsSync(), isFalse);
    });

    test('deny path blocks a dangerous command before exec', () async {
      final res = await runner().run('rm -rf /', workdir: cwd.path);
      expect(res.denied, isTrue);
      expect(res.exitCode, 126);
      expect(res.denyReason, contains('denied by policy'));
    });

    test('prompt with no approver connected is denied', () async {
      final res = await runner(
        confirmationPort: null,
      ).run('npm publish', workdir: cwd.path);
      expect(res.denied, isTrue);
      expect(res.denyReason, contains('no approver'));
    });

    test('prompt approved by the approver runs the command', () async {
      final res = await runner(
        confirmationPort: _Approver(approve: true),
      ).run('npm publish', workdir: cwd.path);
      // git push with no repo fails the git binary, but the runner must NOT
      // have denied it — proving the approval gate passed.
      expect(res.denied, isFalse);
    });

    test('prompt denied by the approver is denied', () async {
      final res = await runner(
        confirmationPort: _Approver(approve: false),
      ).run('npm publish', workdir: cwd.path);
      expect(res.denied, isTrue);
      expect(res.denyReason, contains('denied by user'));
    });

    test('the wait for a confirmation is reported as a person wait', () async {
      final approver = _Approver(approve: false);
      // How many questions had been asked at each report.
      final reports = <(bool, int)>[];
      final res = await runner(confirmationPort: approver).run(
        'npm publish',
        workdir: cwd.path,
        personWait: (waiting) =>
            reports.add((waiting, approver.requests.length)),
      );
      expect(res.denied, isTrue);
      expect(reports, [(true, 0), (false, 1)]);
    });

    test('a command nobody is asked about reports no wait', () async {
      final reports = <bool>[];
      final res = await runner().run(
        'echo hello',
        workdir: cwd.path,
        personWait: reports.add,
      );
      expect(res.exitCode, 0);
      expect(reports, isEmpty);
    });

    test('a space-level deny blocks bash and records that space', () async {
      final target = File('${cwd.path}/should-not-exist');
      final now = DateTime.now();
      final audits = <GuardAudit>[];
      final guard = ActionGuardService(
        repository: _Rules([
          ActionPolicyRule(
            id: 'workspace-allow',
            workspaceId: 'ws',
            scopeType: ActionScopeType.workspace,
            scopeId: '',
            actionClass: ActionClass.processSpawn,
            decision: ActionDecision.allow,
            createdAt: now,
            updatedAt: now,
          ),
          ActionPolicyRule(
            id: 'space-deny',
            workspaceId: 'ws',
            scopeType: ActionScopeType.space,
            scopeId: 'space-1',
            actionClass: ActionClass.processSpawn,
            decision: ActionDecision.deny,
            createdAt: now,
            updatedAt: now,
          ),
        ]),
        onAudit: audits.add,
      );

      final result = await runner(
        actionGuard: guard,
      ).run('touch ${target.path}', workdir: cwd.path);
      expect(result.denied, isTrue);
      expect(target.existsSync(), isFalse);
      expect(audits.single.ruleId, 'space-deny');
      expect(audits.single.spaceId, 'space-1');
      expect(audits.single.decision, ActionDecision.deny);
    });

    test(
      'a shell `gh pr create` is refused with directions to the server tool',
      () async {
        final audits = <GuardAudit>[];
        final approver = _Approver(approve: true);
        final guard = ActionGuardService(
          repository: _Rules([]),
          confirmationPort: approver,
          onAudit: audits.add,
        );

        final result = await runner(
          actionGuard: guard,
          confirmationPort: approver,
        ).run('git add -A && gh pr create --fill', workdir: cwd.path);
        expect(result.denied, isTrue);
        expect(result.denyReason, kAgentShellPrCreateRefusal);
        expect(result.denyReason, contains('open_pull_request'));
        // Refused before any rule is consulted: nobody is asked to approve a
        // command that cannot work.
        expect(approver.requests, isEmpty);
        expect(audits, isEmpty);
      },
    );

    for (final command in [
      'gh pr comment 12 --body done',
      'gh pr review 12 --approve',
      'gh pr edit 12 --body done',
      'gh issue comment 3 --body hi',
      'gh api repos/acme/app/issues/12/comments -f body=hi',
    ]) {
      test(
        'a shell GitHub write is refused with directions: $command',
        () async {
          final audits = <GuardAudit>[];
          final approver = _Approver(approve: true);
          final guard = ActionGuardService(
            repository: _Rules([]),
            confirmationPort: approver,
            onAudit: audits.add,
          );
          final marker = File('${cwd.path}/started');

          final result = await runner(
            actionGuard: guard,
            confirmationPort: approver,
          ).run('printf started > started; $command', workdir: cwd.path);
          expect(result.denied, isTrue);
          expect(result.denyReason, kAgentShellGitHubWriteRefusal);
          expect(marker.existsSync(), isFalse);
          expect(approver.requests, isEmpty);
          expect(audits, isEmpty);
        },
      );
    }
  });

  group('effectful shell commands stop before the first side effect', () {
    final effects = <ActionClass, String>{
      ActionClass.gitPush:
          'git push https://example.invalid/repo.git HEAD:main',
      ActionClass.fileDelete: 'rm victim',
    };

    for (final entry in effects.entries) {
      test(
        '${entry.key.wire}: refused and unanswered prompts never run',
        () async {
          for (final answer in <bool?>[false, null]) {
            final marker = File('${cwd.path}/started');
            final victim = File('${cwd.path}/victim')
              ..writeAsStringSync('keep');
            final approver = answer == null ? null : _Approver(approve: answer);
            final audits = <GuardAudit>[];
            final guard = ActionGuardService(
              repository: _Rules([]),
              confirmationPort: approver,
              onAudit: audits.add,
            );

            final res =
                await runner(
                  actionGuard: guard,
                  confirmationPort: approver,
                ).run(
                  'printf started > started; ${entry.value}',
                  workdir: cwd.path,
                );

            expect(res.denied, isTrue);
            expect(
              marker.existsSync(),
              isFalse,
              reason: '${entry.key.wire} began before approval',
            );
            expect(victim.readAsStringSync(), 'keep');
            expect(audits, hasLength(1));
            expect(audits.single.decision, ActionDecision.deny);
            expect(audits.single.actionClasses, contains(entry.key.wire));
            expect(audits.single.prompted, answer != null);
            if (approver != null) {
              expect(approver.requests, hasLength(1));
            }
          }
        },
      );

      test('${entry.key.wire}: explicit deny never runs the prefix', () async {
        final marker = File('${cwd.path}/started');
        final victim = File('${cwd.path}/victim')..writeAsStringSync('keep');
        final now = DateTime.now();
        final audits = <GuardAudit>[];
        final approver = _Approver(approve: true);
        final guard = ActionGuardService(
          repository: _Rules([
            ActionPolicyRule(
              id: 'deny-effect',
              workspaceId: 'ws',
              scopeType: ActionScopeType.space,
              scopeId: 'space-1',
              actionClass: entry.key,
              decision: ActionDecision.deny,
              createdAt: now,
              updatedAt: now,
            ),
          ]),
          confirmationPort: approver,
          onAudit: audits.add,
        );

        final res = await runner(
          actionGuard: guard,
          confirmationPort: approver,
        ).run('printf started > started; ${entry.value}', workdir: cwd.path);

        expect(res.denied, isTrue);
        expect(marker.existsSync(), isFalse);
        expect(victim.readAsStringSync(), 'keep');
        expect(approver.requests, isEmpty);
        expect(audits.single.ruleId, 'deny-effect');
        expect(audits.single.decision, ActionDecision.deny);
      });
    }

    test(
      'approved deletion resumes the real command after confirmation',
      () async {
        final marker = File('${cwd.path}/started');
        final victim = File('${cwd.path}/victim')..writeAsStringSync('remove');
        final approver = _Approver(approve: true);
        final audits = <GuardAudit>[];
        final guard = ActionGuardService(
          repository: _Rules([]),
          confirmationPort: approver,
          onAudit: audits.add,
        );

        final res = await runner(
          actionGuard: guard,
          confirmationPort: approver,
        ).run('printf started > started; rm victim', workdir: cwd.path);

        expect(res.denied, isFalse);
        expect(res.exitCode, 0);
        expect(marker.readAsStringSync(), 'started');
        expect(victim.existsSync(), isFalse);
        expect(approver.requests, hasLength(1));
        expect(audits.single.decision, ActionDecision.allow);
        expect(audits.single.prompted, isTrue);
        expect(audits.single.actionClasses, contains('fileDelete'));
      },
    );
  });

  group('SandboxedHarnessCommandRunner — env + output', () {
    test('base env is exposed to the child', () async {
      final res = await runner(
        baseEnv: {'CC_TEST_VAR': 'envval'},
      ).run(r'echo "$CC_TEST_VAR"', workdir: cwd.path);
      expect(res.stdout.trim(), 'envval');
    });

    test(
      'dangerous env vars (LD_PRELOAD) are stripped from the child',
      () async {
        final res = await runner().run(
          r'echo "${LD_PRELOAD:-unset}"',
          workdir: cwd.path,
        );
        expect(res.stdout.trim(), 'unset');
      },
    );

    test('per-call env overrides base env', () async {
      final res = await runner(baseEnv: {'CC_TEST_VAR': 'base'}).run(
        r'echo "$CC_TEST_VAR"',
        workdir: cwd.path,
        env: {'CC_TEST_VAR': 'override'},
      );
      expect(res.stdout.trim(), 'override');
    });

    test('a non-zero exit is reported without denial', () async {
      final res = await runner().run('exit 7', workdir: cwd.path);
      expect(res.exitCode, 7);
      expect(res.denied, isFalse);
      expect(res.ok, isFalse);
    });

    test('stderr is captured separately from stdout', () async {
      final res = await runner().run(
        'echo to-stdout; echo to-stderr 1>&2',
        workdir: cwd.path,
      );
      expect(res.stdout, contains('to-stdout'));
      expect(res.stderr, contains('to-stderr'));
    });
    test(
      'publishes bounded live stdout and stderr and retains final snapshot',
      () async {
        final registry = HarnessShellRegistry();
        final command = SandboxedHarnessCommandRunner(
          mode: Mode.chat,
          networkEnabled: false,
          workspaceId: 'ws',
          spaceId: 'space-1',
          runRole: RunRole.agent,
          hostProcesses: const HostToolProcessLauncher(),
          shellRegistry: registry,
        );
        final pending = command.run(
          'echo live-out; echo live-err >&2; sleep 1; echo completed',
          workdir: cwd.path,
        );
        String? id;
        for (var attempt = 0; attempt < 100; attempt++) {
          final active = registry.forSpace('ws', 'space-1');
          if (active.isNotEmpty) {
            id = active.single.outputId;
            final snapshot = registry.readOutput('ws', 'space-1', id);
            if (snapshot!.output.contains('live-err') &&
                snapshot.output.contains('live-out')) {
              expect(snapshot.state, AgentShellOutputState.running);
              break;
            }
          }
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
        expect(id, isNotNull);
        final outputId = id!;
        expect(registry.readOutput('elsewhere', 'space-1', outputId), isNull);
        expect(registry.readOutput('ws', 'other', outputId), isNull);
        await pending;
        expect(registry.forSpace('ws', 'space-1'), isEmpty);
        final finalOutput = registry.readOutput('ws', 'space-1', outputId)!;
        expect(finalOutput.state, AgentShellOutputState.exited);
        expect(finalOutput.output, contains('completed'));
        expect(finalOutput.output, contains('live-err'));
      },
    );

    test('redacts a secret split across harness output chunks', () {
      final registry = HarnessShellRegistry();
      String? id;
      final close = registry.register(
        pid: 42,
        workspaceId: 'ws',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        runRole: RunRole.agent,
        command: 'echo token',
        onRegistered: (value) => id = value,
      );
      final outputId = id!;
      registry.append(outputId, 'request started\nAuthorization: Bea');
      registry.append(outputId, 'rer sensitive-value\nrequest finished');
      final output = registry.readOutput('ws', 'space-1', outputId)!.output;
      expect(output, isNot(contains('sensitive-value')));
      expect(output, contains('request started'));
      expect(output, contains('request finished'));
      close();
    });
    test('bounds the harness snapshot independently of tool output', () {
      final registry = HarnessShellRegistry();
      String? id;
      final close = registry.register(
        pid: 43,
        workspaceId: 'ws',
        spaceId: 'space-1',
        conversationId: 'conv-1',
        runRole: RunRole.agent,
        command: 'output flood',
        onRegistered: (value) => id = value,
      );
      final outputId = id!;
      registry.append(outputId, 'x' * (AgentShellFileOutput.maxBytes + 1024));
      final snapshot = registry.readOutput('ws', 'space-1', outputId)!;
      expect(snapshot.truncated, isTrue);
      expect(snapshot.output.length, AgentShellFileOutput.maxBytes);
      close();
    });
  });

  group('SandboxedHarnessCommandRunner — bounded output + spill', () {
    test('truncates oversized stdout and keeps a spill file', () async {
      // Emit more than the cap; the spill file should be retained.
      final res = await runner(maxOutputChars: 200).run(
        r'for i in $(seq 1 100); do echo "line $i"; done',
        workdir: cwd.path,
      );
      expect(res.stdout, contains('truncated'));
      // The spill pointer is appended when stdout was truncated.
      expect(res.stdout, contains('full stdout saved to'));
      // Spill dir exists under the workspace.
      final spillDir = Directory('${cwd.path}/.cc-runs/bash-output');
      expect(spillDir.existsSync(), isTrue);
      expect(spillDir.listSync().whereType<File>(), isNotEmpty);
    });

    test('does not keep a spill file when output fits inline', () async {
      await runner(maxOutputChars: 10000).run('echo small', workdir: cwd.path);
      final spillDir = Directory('${cwd.path}/.cc-runs/bash-output');
      if (spillDir.existsSync()) {
        expect(spillDir.listSync().whereType<File>(), isEmpty);
      }
    });
  });

  group('SandboxedHarnessCommandRunner — exec-grant roots', () {
    test(
      'the run\'s server roots go into the profile, not the command cwd',
      () async {
        final manager = _CapturingSandboxManager();
        const root = '/nonexistent/cc/managed/space';
        var resolves = 0;
        final r = runner(
          sandboxManager: manager,
          execGrantRootsResolver: () async {
            resolves++;
            return const [root];
          },
        );

        final outer = await r.run('echo one', workdir: cwd.path);
        expect(outer.exitCode, 0);
        // The SAME roots for a command in a subdirectory: the model's cwd never
        // becomes a candidate, so a `cd` cannot re-ask or widen.
        final subdir = Directory('${cwd.path}/pkg')..createSync();
        final inner = await r.run('echo two', workdir: subdir.path);
        expect(inner.exitCode, 0);

        expect(
          resolves,
          2,
          reason:
              'the profile is rebuilt per command, so the answer can land '
              'on the next one',
        );
        expect(manager.lastConfig?.allowedExecRoots, contains(root));
        expect(manager.lastConfig?.policy?.execGrantRoots, contains(root));
      },
    );

    test('a run\'s own sandbox spec is what a command runs under, whatever '
        'its cwd', () async {
      final manager = _CapturingSandboxManager();
      final profile = Directory('${cwd.path}/profile')..createSync();
      final tools = Directory('${cwd.path}/.cc-runs/d1/bin')
        ..createSync(recursive: true);
      final sessions = <String>[];
      final r = runner(
        sandboxManager: manager,
        sandboxSpec: (sessionId) async {
          sessions.add(sessionId);
          return SandboxSpec(
            sessionId: sessionId,
            workspaceId: 'ws',
            guestWorkdir: cwd.path,
            bindMounts: [
              SandboxBindMount(hostPath: cwd.path, guestPath: cwd.path),
              SandboxBindMount(
                hostPath: profile.path,
                guestPath: profile.path,
                readOnly: true,
              ),
            ],
            toolDirs: [tools.path],
          );
        },
      );
      final sub = Directory('${cwd.path}/sub')..createSync();

      final res = await r.run('echo hi', workdir: sub.path);

      expect(res.exitCode, 0);
      expect(sessions, ['harness-agent::conv-1']);
      final policy = manager.lastConfig!.policy!;
      expect(policy.readOnlyMounts, contains(profile.path));
      expect(policy.toolDirs, contains(tools.path));
      expect(
        manager.lastConfig!.filesystem.allowWrite,
        isNot(contains(sub.path)),
      );
    });

    test('with no resolver wired the exec block stays closed', () async {
      final manager = _CapturingSandboxManager();
      final r = runner(sandboxManager: manager);
      final res = await r.run('echo hi', workdir: cwd.path);
      expect(res.exitCode, 0);
      expect(manager.lastConfig?.allowedExecRoots, isEmpty);
    });

    test('a failing resolver falls back to the pre-grant rules', () async {
      final manager = _CapturingSandboxManager();
      final r = runner(
        sandboxManager: manager,
        execGrantRootsResolver: () async => throw StateError('lookup down'),
      );
      final res = await r.run('echo hi', workdir: cwd.path);

      expect(res.denied, isFalse);
      expect(res.exitCode, 0);
      expect(manager.lastConfig?.allowedExecRoots, isEmpty);
    });
  });

  group('SandboxedHarnessCommandRunner — timeout + cancellation', () {
    test('a command exceeding timeoutSeconds is killed (exit 124)', () async {
      final res = await runner().run(
        'sleep 30',
        workdir: cwd.path,
        timeoutSeconds: 1,
      );
      expect(res.timedOut, isTrue);
      expect(res.exitCode, 124);
    });

    test(
      'a pre-cancelled token kills the command and marks the result',
      () async {
        final source = CancellationTokenSource()..cancel();
        final res = await runner().run(
          'sleep 30',
          workdir: cwd.path,
          cancel: source.token,
        );
        expect(res.stderr, contains('cancelled'));
      },
    );
  });
}

class _Approver implements ConfirmationPort {
  _Approver({required this.approve});
  final bool approve;
  final requests = <ConfirmationRequest>[];

  @override
  Future<bool> requestApproval(ConfirmationRequest request) async {
    requests.add(request);
    return approve;
  }
}

/// Records the [SandboxConfig] the runner would have wrapped, then spawns the
/// command unchanged — so a test can read exactly which exec roots reached the
/// profile without a real Seatbelt/bwrap layer.
class _CapturingSandboxManager extends SandboxManager {
  _CapturingSandboxManager() : super(hiddenPaths: const []);

  SandboxConfig? lastConfig;

  @override
  Future<SandboxWrapResult> wrap({
    required SandboxConfig config,
    required List<String> argv,
    String? workingDirectory,
  }) async {
    lastConfig = config;
    return SandboxWrapResult(
      executable: argv.first,
      argv: argv.skip(1).toList(),
      environment: const {},
    );
  }
}

class _Rules implements ActionPolicyRepository {
  _Rules(this.values);

  final List<ActionPolicyRule> values;

  @override
  Future<List<ActionPolicyRule>> rules(String workspaceId) async => values;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
