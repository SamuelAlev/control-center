import 'dart:io';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/demo/demo_profile.dart';
import 'package:test/test.dart';

/// Demo lockdown ratchet: every client-reachable op is denied, allowed, or explicitly inventoried.
///
/// Prevents a new mutating op from shipping reachable on the public demo by accident.
List<File> _catalogSources() {
  for (final candidate in ['lib/src', 'packages/cc_server_core/lib/src']) {
    final dir = Directory(candidate);
    if (dir.existsSync()) {
      return dir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'))
          .toList();
    }
  }
  fail('cc_server_core sources not found from ${Directory.current.path}');
}

/// Every `RepoOp` literal in the catalog, as `name -> kind`.
Map<String, String> _catalogOps() {
  final ops = <String, String>{};
  for (final file in _catalogSources()) {
    final source = file.readAsStringSync();
    for (final match in RegExp(r'RepoOp\(').allMatches(source)) {
      final end = match.end;
      // 2000, not 700: an op literal can carry a long explanatory comment
      // between `RepoOp(` and its `kind:`, and a short window silently
      // SKIPPED those ops — `pr_review.setFindingStatus` sits 667 chars in.
      // A scan that quietly misses rows is worse than no scan.
      final segment = source.substring(
        end,
        end + 2000 > source.length ? source.length : end + 2000,
      );
      final name = RegExp(r"name:\s*'([^']+)'").firstMatch(segment);
      final kind = RegExp(r'kind:\s*RepoOpKind\.(\w+)').firstMatch(segment);
      if (name != null && kind != null) {
        ops[name.group(1)!] = kind.group(1)!;
      }
    }
  }
  return ops;
}

/// Every statically-nameable `WatchQuery` across the same sources.
Set<String> _catalogWatchQueries() {
  final names = <String>{};
  for (final file in _catalogSources()) {
    final source = file.readAsStringSync();
    for (final match in RegExp(r'WatchQuery\(').allMatches(source)) {
      final end = match.end;
      final segment = source.substring(
        end,
        end + 2000 > source.length ? source.length : end + 2000,
      );
      final name = RegExp(r"name:\s*'([^']+)'").firstMatch(segment);
      if (name != null && !name.group(1)!.contains(r'$')) {
        // Names built by string interpolation (the on-device model families'
        // `models.watch$capitalized`) cannot be enumerated statically; they
        // are workspace-scoped status streams for a subsystem whose OPS the
        // demo denies, so they are excluded rather than pinned one by one.
        names.add(name.group(1)!);
      }
    }
  }
  return names;
}

/// A bare [RepoOp] for admission checks — only the name and kind matter here.
RepoOp _op(String name, RepoOpKind kind) => RepoOp(
  name: name,
  kind: kind,
  handler: (_) async => const <String, dynamic>{},
);

void main() {
  const profile = DemoProfile();
  final ops = _catalogOps();

  test('the catalog parsed at all', () {
    // Guards the regex itself: a refactor that changed how ops are declared
    // would otherwise make every assertion below vacuously pass.
    expect(
      ops.length,
      greaterThan(400),
      reason: 'expected the full op catalog; the source scan probably broke',
    );
    expect(ops['terminal.spawn'], 'mutate');
    expect(ops['messaging.sendMessage'], 'mutate');
  });

  test(
    'every mutating op is classified — allowed or denied, never implicit',
    () {
      final unclassified = <String>[];
      for (final entry in ops.entries) {
        if (entry.value == 'read') {
          continue;
        }
        final name = entry.key;
        final classified =
            profile.allowedMutations.contains(name) ||
            profile.deniedMutations.contains(name) ||
            profile.deniedPrefixes.any(name.startsWith);
        if (!classified) {
          unclassified.add(name);
        }
      }
      expect(
        unclassified..sort(),
        isEmpty,
        reason:
            'These mutating ops are new to the catalog and nobody has decided '
            'whether a public demo visitor may call them. Add each to '
            'DemoProfile.defaultAllowedMutations or defaultDeniedMutations '
            '(or cover it with a denied prefix). Default-deny means they are '
            'unreachable until you do — this test just makes that a decision '
            'instead of an accident.',
      );
    },
  );

  test('allow and deny never overlap, and every name is real', () {
    expect(
      profile.allowedMutations.intersection(profile.deniedMutations),
      isEmpty,
    );
    // A name that matches nothing is inert — the same class of typo that once
    // shipped a resident tool list referring to a tool that did not exist.
    final unknownAllow = profile.allowedMutations
        .where((n) => !ops.containsKey(n))
        .toList();
    final unknownDeny = profile.deniedMutations
        .where((n) => !ops.containsKey(n))
        .toList();
    final unknownFetch = profile.deniedReads
        .where((n) => ops[n] != 'read')
        .toList();
    expect(unknownAllow..sort(), isEmpty, reason: 'allowlist names a dead op');
    expect(unknownDeny..sort(), isEmpty, reason: 'denylist names a dead op');
    expect(
      unknownFetch..sort(),
      isEmpty,
      reason: 'deniedReads names something that is not a read op',
    );
  });

  test('an allowed op is never also covered by a denied prefix', () {
    // Both would "work" (deny wins) but it means the two lists disagree about
    // intent, and the next person cannot tell which one is the mistake.
    final contradictory = profile.allowedMutations
        .where(
          (n) =>
              !profile.prefixExceptions.contains(n) &&
              profile.deniedPrefixes.any(n.startsWith),
        )
        .toList();
    expect(contradictory..sort(), isEmpty);
  });

  test('runner detection and fictional Claude accounts are reads only', () {
    RepoOp op(String name, RepoOpKind kind) => RepoOp(
      name: name,
      kind: kind,
      handler: (_) async => const <String, dynamic>{},
    );
    expect(profile.admits(op('adapter.detectOne', RepoOpKind.read)), isTrue);
    expect(profile.admits(op('adapter.detectAll', RepoOpKind.read)), isTrue);
    expect(profile.admits(op('acp.listModels', RepoOpKind.read)), isTrue);
    expect(profile.admits(op('claude_accounts.list', RepoOpKind.read)), isTrue);
    expect(
      profile.admits(op('claude_accounts.loginCommand', RepoOpKind.read)),
      isFalse,
      reason: 'loginCommand returns a claude auth argv',
    );
    expect(
      profile.admits(op('claude_accounts.signInStates', RepoOpKind.read)),
      isFalse,
      reason: 'signInStates reads the host keychain',
    );
    expect(
      profile.admits(op('claude_accounts.create', RepoOpKind.mutate)),
      isFalse,
    );
    expect(
      profile.admits(op('providers.saveApiKey', RepoOpKind.mutate)),
      isFalse,
    );
  });

  test('the schedule reads, including the cron preview, are admitted', () {
    RepoOp op(String name) => RepoOp(
      name: name,
      kind: RepoOpKind.read,
      handler: (_) async => const <String, dynamic>{},
    );
    // `wakeRules.previewCron` reads no row and runs nothing: it computes a
    // draft's next times from the server clock and zone rules.
    for (final name in [
      'wakeRules.get',
      'wakeRules.getLimits',
      'wakeRules.listRuns',
      'wakeRules.previewCron',
    ]) {
      expect(profile.admits(op(name)), isTrue, reason: name);
    }
  });

  test('only fictional usage read escapes the subscriptions prefix', () {
    RepoOp op(String name, RepoOpKind kind) => RepoOp(
      name: name,
      kind: kind,
      handler: (_) async => const <String, dynamic>{},
    );
    expect(profile.admits(op('subscriptions.usage', RepoOpKind.read)), isTrue);
    expect(
      profile.admits(op('subscriptions.usage', RepoOpKind.mutate)),
      isFalse,
    );
    expect(
      profile.admits(op('subscriptions.accounts', RepoOpKind.read)),
      isFalse,
    );
    expect(
      profile.admits(op('subscriptions.refresh', RepoOpKind.mutate)),
      isFalse,
    );
  });

  test('the execution surface is refused by name, not merely absent', () {
    // Layer 1 already removes these by passing null ports. This asserts the
    // belt: even if a port were wired by mistake, the profile still refuses.
    for (final name in [
      'terminal.spawn',
      'terminal.write',
      'terminal.kill',
      'process.killAgentShell',
      'fs.writeString',
      'fs.writeAgentFile',
      'rig.open',
      'codeServer.ensure',
      'mcp.callTool',
      // The server's MCP token.
      'mcp.token',
      'mcp.rotateToken',
      // Configured MCP servers: a stdio server is a host command, a remote
      // one a URL the server dials, and either can carry secrets. A demo
      // neither lists, adds, approves nor connects any.
      'mcpServers.list',
      'mcpServers.save',
      'mcpServers.approve',
      'mcpServers.delete',
      'mcpServers.reconnect',
      'mcpServers.authorize',
      'mcpServers.authorizeComplete',
      'mcp.client.setApprovalMode',
      'oauth.begin',
      'oauth.complete',
      'oauth.disconnect',
      // Chat: linking an identity and turning a draft into a ticket (which
      // fires ticket automations) are both refused with the whole family.
      'chat.confirmUserLink',
      'chat.confirmTicketDraft',
      'connect.configure',
      'connect.rotateKey',
      // Vouching for an address lets SSO and SCIM match it to a person.
      'users.vouchEmail',
      'github.manifest.begin',
      'github.install.begin',
      // GitLab/Bitbucket automation tokens: bot credentials, admin-only.
      'forge.listAutomationTokens',
      'forge.setAutomationToken',
      'forge.clearAutomationToken',
      'credentials.set',
      'providerApps.setGitHub',
      'workspaceProviderApps.list',
      'workspaceProviderApps.save',
      'workspaceConnect.set',
      'workspaceConnect.test',
      'workspaceConnect.confirmPins',
      'pairing.createInvite',
      'worktree.commitAndPush',
      'server.backupNow',
      'server.listBackups',
      'server.deleteBackup',
      'server.listOrphanedBackups',
      'server.deleteOrphanedBackup',
      // Damage findings about other people's workspaces.
      'server.notices',
      'workspace.listBackups',
      'workspace.deleteBackup',
      'workspace.export',
      'workspace.import',
      'workspace.importHolds.list',
      'workspace.importHolds.resolve',
      // Cross-workspace lookups: every visitor's rows sit behind them.
      'orchestration.approvedNeedingMaterialization',
      'orchestration.forPipelineRunAnyWorkspace',
      'isolated_repo.forSpaceAcrossWorkspaces',
      'isolated_repo.forTicketAcrossWorkspaces',
      'repos.add',
      'skills.install',
      // Pipeline host-exec: start a run by hand. Template upsert and trigger
      // rows are admitted (bash steps are refused in the handler). Plan/
      // orchestration approve and review hub are the same engine through
      // another door.
      'pipeline.start',
      'pipeline.cancel',
      'pipeline.retry',
      'pipeline.killStep',
      'playbook.run',
      'orchestration.approve',
      'orchestration.approveNodes',
      'orchestration.continueNode',
      'plan.approve',
      'review_hub.start',
      // Turning code mode on: scripts on the host's runner.
      'codeMode.setWorkspaceSetting',
      // Wakes start or feed agent runs.
      'wakes.cancel',
      'wakes.release',
      'wakes.deliverNow',
      // Cancelling an ask settles an agent's wait.
      'peerAsks.cancel',
      // Accepting writes memory, notes or a skill; a campaign spends money.
      'improvements.accept',
      'improvements.reject',
      'improvements.rollback',
      'improvements.startCampaign',
      // A raised cap lets a held run spend again.
      'orchestration.raiseCap',
      // Wake rules schedule agent runs.
      'wakeRules.create',
      'wakeRules.update',
      'wakeRules.pause',
      'wakeRules.resume',
      'wakeRules.delete',
      'wakeRules.setLimits',
      // A reminder is a durable row the server fires later.
      'prReminders.set',
      'prReminders.cancel',
    ]) {
      final kind = ops[name];
      if (kind == null) {
        // The op was renamed or removed; the prefix rules still cover its
        // family, so this is not a failure — but the list should be refreshed.
        continue;
      }
      expect(
        profile.admits(
          RepoOp(
            name: name,
            kind: kind == 'read' ? RepoOpKind.read : RepoOpKind.mutate,
            handler: (_) async => const <String, dynamic>{},
          ),
        ),
        isFalse,
        reason: '$name must be unreachable in the demo',
      );
    }
  });

  test('template authoring is admitted; only processSpawn is exempt', () {
    RepoOp op(String name, {Set<ActionClass> classes = const {}}) => RepoOp(
      name: name,
      kind: RepoOpKind.mutate,
      actionClasses: classes,
      handler: (_) async => const <String, dynamic>{},
    );
    expect(DemoProfile.executionClassExempt, {
      'pipeline_template.upsert',
      'pipeline_trigger.insert',
      'pipeline_trigger.update',
    });
    for (final name in DemoProfile.executionClassExempt) {
      expect(
        profile.admits(op(name, classes: const {ActionClass.processSpawn})),
        isTrue,
        reason: '$name is how the editor saves a graph',
      );
      expect(
        profile.admits(
          op(
            name,
            classes: const {ActionClass.processSpawn, ActionClass.gitPush},
          ),
        ),
        isFalse,
        reason: '$name must not smuggle another forbidden class',
      );
    }
    expect(
      profile.admits(
        op('pipeline.start', classes: const {ActionClass.processSpawn}),
      ),
      isFalse,
    );
  });

  test('a forbidden ActionClass is refused even if the name is allowed', () {
    // The second net: an allowed name that later declares, say, processSpawn
    // stops being reachable without anyone having to notice the name.
    final op = RepoOp(
      name: 'messaging.sendMessage',
      kind: RepoOpKind.mutate,
      handler: (_) async => const <String, dynamic>{},
      actionClasses: const {ActionClass.processSpawn},
    );
    expect(profile.admits(op), isFalse);
    expect(
      profile.admits(
        RepoOp(
          name: 'messaging.sendMessage',
          kind: RepoOpKind.mutate,
          handler: (_) async => const <String, dynamic>{},
        ),
      ),
      isTrue,
    );
  });

  test('an allowed mutation never declares a forbidden ActionClass', () {
    // The class net only helps if an allowed name that later grows, say,
    // processSpawn is also dropped from the allowlist. `review_hub.start`
    // sat allowed while declaring processSpawn until this existed.
    final leaking = <String>[];
    for (final file in _catalogSources()) {
      final source = file.readAsStringSync();
      for (final chunk in source.split('RepoOp(').skip(1)) {
        final handlerAt = chunk.indexOf('handler:');
        final head = handlerAt >= 0 ? chunk.substring(0, handlerAt) : chunk;
        final name = RegExp(r"name:\s*'([^']+)'").firstMatch(head)?.group(1);
        if (name == null || !profile.allowedMutations.contains(name)) {
          continue;
        }
        final classesMatch = RegExp(
          r'actionClasses:\s*const\s*\{([^}]*)\}',
        ).firstMatch(head);
        if (classesMatch == null) {
          continue;
        }
        final classes = RegExp(
          r'ActionClass\.(\w+)',
        ).allMatches(classesMatch.group(1)!).map((m) => m.group(1)!).toSet();
        if (classes.any(
          (c) => DemoProfile.forbiddenClasses.any((f) => f.name == c),
        )) {
          // Authoring ops keep processSpawn for a real host. The demo admits
          // them only because execution is unwired and bash bodies are
          // refused; any other forbidden class is still a leak.
          final shellAuthoring =
              classes.length == 1 &&
              classes.contains('processSpawn') &&
              DemoProfile.executionClassExempt.contains(name);
          if (!shellAuthoring) {
            leaking.add('$name declares $classes');
          }
        }
      }
    }
    expect(
      leaking..sort(),
      isEmpty,
      reason:
          'These allowed mutations declare a DemoProfile.forbiddenClasses '
          'member, so the class net would refuse them even if the name '
          'stayed allowed. Move each to defaultDeniedMutations.',
    );
  });

  test('workspaceMutation stays allowed — a visitor owns their workspace', () {
    expect(
      DemoProfile.forbiddenClasses.contains(ActionClass.workspaceMutation),
      isFalse,
    );
    // Every other class is forbidden; if a new one is added to the enum it must
    // be classified here too.
    final unclassified = ActionClass.values
        .where(
          (c) =>
              c != ActionClass.workspaceMutation &&
              !DemoProfile.forbiddenClasses.contains(c),
        )
        .toList();
    expect(
      unclassified,
      isEmpty,
      reason:
          'A new ActionClass must be added to DemoProfile.forbiddenClasses '
          '(or consciously exempted like workspaceMutation).',
    );
  });

  test('lockdown() removes refused ops from the registry entirely', () {
    RepoOp op(String name, RepoOpKind kind) => RepoOp(
      name: name,
      kind: kind,
      handler: (_) async => const <String, dynamic>{},
    );
    final registry = RepoOpRegistry([
      op('messaging.sendMessage', RepoOpKind.mutate),
      op('terminal.spawn', RepoOpKind.mutate),
      op('tickets.insert', RepoOpKind.mutate),
      op('agents.killProcesses', RepoOpKind.mutate),
      op('tickets.list', RepoOpKind.read),
      op('pr.listOpenForWorkspace', RepoOpKind.read),
    ], catalogVersion: 42);

    final locked = profile.lockdown(registry);
    final names = locked.ops.map((o) => o.name).toSet();

    expect(names, contains('messaging.sendMessage'));
    expect(names, contains('tickets.insert'));
    expect(names, contains('tickets.list'));
    // Absent, not filtered at call time: lookup returns null so the dispatcher
    // answers `opUnknown`, exactly as for an op that was never built.
    expect(locked.lookup('terminal.spawn'), isNull);
    expect(locked.lookup('agents.killProcesses'), isNull);
    expect(locked.lookup('pr.listOpenForWorkspace'), isNull);
    expect(locked.catalogVersion, 42);
  });

  test('every watch query is reviewed - a new one fails here', () {
    final watches = _catalogWatchQueries();
    // Guard the regex itself, same as the op parser above.
    expect(
      watches.length,
      greaterThan(80),
      reason: 'expected the full watch catalog; the scan probably broke',
    );

    final unreviewed =
        watches
            .where(
              (name) =>
                  !profile.reviewedWatchQueries.contains(name) &&
                  !profile.deniedWatchQueries.contains(name),
            )
            .toList()
          ..sort();
    expect(
      unreviewed,
      isEmpty,
      reason:
          'These watch queries are new to the catalog. A demo visitor '
          'can sub/subscribe to any of them, so each must be checked '
          '(workspace-scoped, DB-only or individually gated) and added to '
          'DemoProfile.defaultReviewedWatchQueries — or, if it must stay '
          'absent, defaultDeniedWatchQueries.',
    );

    // Dead entries are inert, same class of typo as a dead allowlist name.
    final dead =
        profile.reviewedWatchQueries
            .where((name) => !watches.contains(name))
            .toList()
          ..sort();
    expect(
      dead,
      isEmpty,
      reason: 'reviewedWatchQueries names a watch that does not exist',
    );
  });

  test('prefix exceptions lift a prefix without escaping the kind rules', () {
    for (final name in profile.prefixExceptions) {
      final kind = ops[name];
      // An exception naming nothing is inert.
      expect(
        kind,
        isNotNull,
        reason:
            'prefix exception names an op that does not exist: '
            '\${profile.prefixExceptions.lookup(name) ?? name}',
      );
      if (kind == 'read') {
        // A read exception must still not be one that dials out.
        expect(
          profile.admits(_op(name, RepoOpKind.read)),
          isTrue,
          reason:
              'was lifted from its prefix but is still refused - check '
              'deniedReads',
        );
      } else {
        // A mutating exception must ALSO sit in allowedMutations: lifting
        // the prefix is not permission to mutate.
        expect(
          profile.allowedMutations.contains(name),
          isTrue,
          reason:
              'lifts a denied prefix and mutates, but is not in '
              'allowedMutations',
        );
      }
    }
  });

  test('an unlisted mutating op is denied by default', () {
    expect(
      profile.admits(
        RepoOp(
          name: 'something.brandNew',
          kind: RepoOpKind.mutate,
          handler: (_) async => const <String, dynamic>{},
        ),
      ),
      isFalse,
    );
    // …while an unlisted plain read is fine: reads are the demo's whole point,
    // and the ones that dial out are named explicitly.
    expect(
      profile.admits(
        RepoOp(
          name: 'something.brandNew',
          kind: RepoOpKind.read,
          handler: (_) async => const <String, dynamic>{},
        ),
      ),
      isTrue,
    );
  });
}
