import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/features/subscriptions/subscriptions.dart'
    show SubscriptionStatus, SubscriptionUsage;
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/cc_server_core.dart';
import 'package:test/test.dart';

import '../helpers/best_effort_delete.dart';
import '../helpers/native_staging.dart';

/// The headline demo test: boot the REAL server with demo wiring, walk in off
/// the street through `POST /invites/redeem`, and prove three things at once —
/// a visitor gets a furnished workspace, the execution surface is genuinely
/// unreachable, and two visitors never see each other.
///
/// It boots `runCcServer` itself rather than mocking anything, because the
/// claim being tested is about the composition: that passing `buildDemoWiring`
/// removes ops from the registry and swaps the agent lane wholesale.
void main() {
  if (!hostHasServerNatives) {
    test(
      'native libraries are staged for demo server boot',
      () {
        fail(
          'Native libraries not found — run scripts/natives/build_natives.sh.',
        );
      },
      skip: skipServerBootWithoutNatives(
        reason: 'Native libraries are not built on CI runners',
      ),
    );
    return;
  }

  /// Boots a demo server on an ephemeral loopback port.
  Future<CcServer> bootDemo(Directory tmp) async {
    await stageServerNatives(tmp.path);
    return runCcServer(
      args: [
        '--data-dir',
        tmp.path,
        '--port',
        '0',
        // Nothing to index and no repos; keeps the boot quick and quiet.
        '--code-index',
        'off',
      ],
      demoBuilder: buildDemoWiring,
    );
  }

  /// Redeems the public demo code with a client-held handoff recipient.
  Future<Map<String, dynamic>> redeem(int port, {String code = 'demo'}) async {
    final recipient = await CredentialSeal.newRecipient();
    final http = HttpClient();
    try {
      final req = await http.postUrl(
        Uri.parse('http://127.0.0.1:$port/invites/redeem'),
      );
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode({'code': code, 'handoff_key': recipient.publicKey}));
      final resp = await req.close();
      final wire = await resp.transform(utf8.decoder).join();
      if (resp.statusCode != HttpStatus.ok) {
        fail('redeem failed (${resp.statusCode}): $wire');
      }
      final body = jsonDecode(wire) as Map<String, dynamic>;
      return await CredentialSeal.open(
        recipientPrivateKey: recipient.privateKey,
        envelope: (body['box'] as Map).cast<String, dynamic>(),
        context: 'cc-public-demo-v1',
      );
    } finally {
      http.close(force: true);
    }
  }

  test(
    'a visitor redeems, lands in a furnished workspace, and cannot execute',
    () async {
      final tmp = Directory.systemTemp.createTempSync('cc_demo_e2e');
      addTearDown(() => deleteDirBestEffort(tmp));
      final tmpPath = tmp.path;
      final server = await bootDemo(tmp);
      addTearDown(server.shutdown);
      final port = server.rpc.boundPort;

      // ── The door ──
      final envelope = await redeem(port);
      final workspaceId = envelope['workspace_id'] as String;
      final deviceId = envelope['device_id'] as String;
      final psk = envelope['psk'] as String;

      expect(workspaceId, isNotEmpty);
      expect(psk, isNotEmpty);
      expect(envelope['role'], 'admin', reason: 'their own sandbox');
      expect(
        envelope['descriptor'],
        isA<Map<String, dynamic>>(),
        reason: 'the client prefers the descriptor over server_url',
      );
      expect((envelope['user'] as Map)['handle'], startsWith('guest-'));

      // ── The session ──
      final client = await connectRemoteRpc(
        uri: Uri.parse('ws://127.0.0.1:$port/rpc'),
        deviceId: deviceId,
        psk: psk,
      );
      addTearDown(client.close);
      await client.initialize();
      client.activeWorkspaceId = workspaceId;

      // ── Furnished: the pillars a visitor lands on are not empty states ──
      final spaces = await client.call('messaging.listSpaces', const {});
      expect(
        spaces['spaces'] as List,
        isNotEmpty,
        reason: 'the demo must never open on an empty space list',
      );
      final spaceNames = [
        for (final s in spaces['spaces'] as List) (s as Map)['name'],
      ];
      expect(spaceNames, contains('eval-review'));

      // Folders are workspace objects the visitor owns, and every filed id
      // must belong to a visible space in this workspace.
      final ownFolders = await client
          .subscribe('messaging.watchSpaceFolders', const {})
          .first
          .timeout(const Duration(seconds: 20));
      final folders = (ownFolders['folders'] as List)
          .cast<Map<String, dynamic>>();
      expect(folders.map((f) => f['name']), ['Evaluation', 'Planning']);
      final idsByName = {
        for (final s
            in (spaces['spaces'] as List).cast<Map<Object?, Object?>>())
          s['name']: s['id'],
      };
      expect(
        folders[0]['space_ids'],
        unorderedEquals([idsByName['eval-review'], idsByName['eval-progress']]),
      );
      expect(folders[1]['space_ids'], [idsByName['eval-reports']]);
      expect(folders.map((f) => f['can_delete']), everyElement(isTrue));
      expect(
        {for (final folder in folders) ...folder['space_ids'] as List},
        isNot(contains(idsByName['general'])),
        reason: 'general remains unfiled in the visitor sidebar',
      );

      final newSpace = await client.call('messaging.createSpace', {
        'name': 'Visitor notes',
      });
      final newSpaceId = (newSpace['space'] as Map)['id'] as String;
      expect(
        await client.call('messaging.getSpaceRepos', {'space_id': newSpaceId}),
        {'repo_ids': <String>[]},
        reason: 'omitting repo_ids must not select the four demo repos',
      );
      var ready = false;
      for (var attempt = 0; attempt < 40; attempt++) {
        final current = await client.call('messaging.listSpaces', const {});
        final visitorSpace = (current['spaces'] as List)
            .cast<Map<Object?, Object?>>()
            .firstWhere((space) => space['id'] == newSpaceId);
        if (visitorSpace['provisioning_status'] == 'ready') {
          ready = true;
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      expect(
        ready,
        isTrue,
        reason: 'demo rooms become ready without worktrees',
      );
      await expectLater(
        client.call('messaging.createSpace', {
          'name': 'Cannot check out a repo',
          'repo_ids': ['demo-repo-evalkit'],
        }),
        throwsA(isA<RemoteRpcException>()),
      );

      // Messages, in the space the review script is about.
      final reviewSpace =
          (spaces['spaces'] as List).firstWhere(
                (s) => (s as Map)['name'] == 'eval-review',
              )
              as Map;
      final messages = await client.call('messaging.getMessages', {
        'space_id': reviewSpace['space_id'] ?? reviewSpace['id'],
      });
      expect(
        messages['messages'] as List,
        isNotEmpty,
        reason: 'a seeded space with no history is an empty demo',
      );
      final reviewConversations = await client.call('conversation.list', {
        'space_id': reviewSpace['id'],
      });
      final conversations = (reviewConversations['conversations'] as List)
          .cast<Map<String, dynamic>>();
      expect(
        conversations.map((c) => c['title']),
        containsAll([
          'PR #412 · Budget review',
          'Release gate · Shared run groups',
          'Diego’s release timing',
        ]),
      );
      final releaseGate = conversations.firstWhere(
        (c) => c['title'] == 'Release gate · Shared run groups',
      );
      // Ravi, a child conversation of the release gate, asked.
      final ravi = conversations.firstWhere(
        (c) =>
            c['title'] == 'Ravi' &&
            c['parent_conversation_id'] == releaseGate['id'],
      );
      final approvalRunId = '$workspaceId:demo-run-push-approval';
      final gateMessages = await client.call('messaging.getMessages', {
        'space_id': reviewSpace['id'],
        'conversation_id': ravi['id'],
      });
      final waitingTurn = (gateMessages['messages'] as List)
          .cast<Map<Object?, Object?>>()
          .singleWhere((message) => message['id'] == approvalRunId);
      expect(waitingTurn['sender_id'], ravi['id']);
      final waitingSegments =
          ((waitingTurn['metadata'] as Map)['segments'] as List)
              .cast<Map<Object?, Object?>>();
      expect(
        (waitingSegments
                .where((segment) => segment['type'] == 'tool')
                .single['inputs']
            as Map)['command'],
        'git push origin feature/eval-budget-ledger',
      );
      expect(
        waitingSegments
            .where((segment) => segment['type'] == 'tool')
            .single['outputs'],
        contains('not executed'),
      );
      final waitingRun =
          (await client.call('agent_run_log.get', {'id': approvalRunId}))['log']
              as Map;
      expect(waitingRun['run_role'], 'agent');
      expect(waitingRun['space_id'], reviewSpace['id']);
      expect(waitingRun['conversation_id'], ravi['id']);
      expect(waitingRun['workspace_id'], workspaceId);
      expect(waitingRun['status'], 'running');
      expect(waitingRun['liveness'], 'blocked');
      final replay = await client.call('agent_run_log.getTranscript', {
        'run_id': approvalRunId,
      });
      expect(
        (replay['segments'] as List).cast<Map<Object?, Object?>>().where(
          (segment) => segment['type'] == 'tool',
        ),
        hasLength(1),
      );
      final followUp = conversations.firstWhere(
        (c) => c['title'] == 'Release gate · Shared run groups',
      );
      final followUpMessages = await client.call('messaging.getMessages', {
        'space_id': reviewSpace['id'],
        'conversation_id': followUp['id'],
      });
      expect(
        (followUpMessages['messages'] as List).map(
          (message) => (message as Map)['content'],
        ),
        containsAll([
          contains('parallel retries'),
          contains('cancellation path'),
        ]),
      );
      final thread = conversations.firstWhere(
        (c) => c['title'] == 'Diego’s release timing',
      );
      expect(
        (messages['messages'] as List).map((m) => (m as Map)['id']),
        contains(thread['anchor_message_id']),
        reason: 'the thread anchors to an actual standing-conversation message',
      );
      final threadMessages = await client.call('messaging.getMessages', {
        'space_id': reviewSpace['id'],
        'conversation_id': thread['id'],
      });
      expect(
        (threadMessages['messages'] as List).map(
          (message) => (message as Map)['content'],
        ),
        contains(contains('Wednesday')),
      );
      final threadSummaries = await client
          .subscribe('conversation.watchThreadSummaries', {
            'space_id': reviewSpace['id'],
          })
          .first
          .timeout(const Duration(seconds: 20));
      expect(
        (threadSummaries['threads'] as List).cast<Map<Object?, Object?>>().any(
          (summary) =>
              summary['thread_id'] == thread['id'] &&
              summary['anchor_message_id'] == thread['anchor_message_id'] &&
              summary['reply_count'] == 1,
        ),
        isTrue,
        reason:
            'the standing chat renders a visible reply badge for the thread',
      );
      final progressConversations = await client.call('conversation.list', {
        'space_id': idsByName['eval-progress'],
      });
      expect(
        (progressConversations['conversations'] as List)
            .cast<Map<Object?, Object?>>()
            .map((c) => c['title']),
        contains('Retriever #88 · Hybrid recall'),
      );

      final approvals = await client
          .subscribe('confirmation.watchPending', const {})
          .first
          .timeout(const Duration(seconds: 20));
      final pushApproval = (approvals['pending'] as List)
          .cast<Map<String, dynamic>>()
          .firstWhere((entry) => entry['space_id'] == reviewSpace['id']);
      expect(
        pushApproval['command'],
        'git push origin feature/eval-budget-ledger',
      );
      expect(
        await client.call('confirmation.respond', {
          'id': pushApproval['id'],
          'approved': true,
        }),
        {'ok': true},
        reason: 'the fictional approval resolves only a registry entry',
      );
      final remainingApprovals = await client
          .subscribe('confirmation.watchPending', const {})
          .first
          .timeout(const Duration(seconds: 20));
      expect(
        (remainingApprovals['pending'] as List).where(
          (entry) => (entry as Map)['id'] == pushApproval['id'],
        ),
        isEmpty,
        reason: 'approving an inert prompt cannot start a real push',
      );
      Map<String, dynamic>? resolvedRun;
      for (var attempt = 0; attempt < 40; attempt++) {
        resolvedRun =
            (await client.call('agent_run_log.get', {
                  'id': approvalRunId,
                }))['log']
                as Map<String, dynamic>;
        if (resolvedRun['status'] == 'completed') {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
      expect(resolvedRun!['status'], 'completed');

      // Chat on the PR page looks this up by repo + number rather than
      // calling `pr.ensureSpace` (which a demo refuses). Without this row
      // the tab is the red "Unknown op" the visitor used to see.
      final reviewSpaces = await client
          .subscribe('review_space.watchByWorkspace', const {})
          .first
          .timeout(const Duration(seconds: 20));
      final associations = (reviewSpaces['associations'] as List? ?? const [])
          .cast<Map<String, dynamic>>();
      expect(
        associations.any(
          (a) =>
              a['pr_number'] == 412 &&
              a['repo_full_name'] == 'helix/evalkit' &&
              a['space_id'] == (reviewSpace['space_id'] ?? reviewSpace['id']),
        ),
        isTrue,
        reason: 'PR #412 chat is the eval-review space, linked by association',
      );

      final tickets = await client.call('tickets.list', const {});
      final ticketList = (tickets['tickets'] as List)
          .cast<Map<String, dynamic>>();
      expect(ticketList, hasLength(16));
      expect(
        ticketList.map((t) => t['key']),
        contains('HX-118'),
        reason: 'the seeded triage ticket the demo script resolves',
      );

      expect(
        ticketList.map((t) => t['key']),
        containsAll(['HX-118', 'HX-124', 'HX-129', 'HX-145', 'HX-160']),
      );
      expect(
        ticketList.map((t) => t['status']).toSet().length,
        greaterThanOrEqualTo(5),
        reason: 'the board must show actual work moving between lanes',
      );
      // Linked repos + the open-PR snapshot the list and inbox both read.
      // The wire key is `prs` (not `pull_requests`): a snapshot that used the
      // wrong key decoded as empty groups, and the client skipped them, so
      // the PR list and Maya's inbox both rendered as a zero state.
      final linkedRepos = await client
          .subscribe('repos.watchAll', const {})
          .first
          .timeout(const Duration(seconds: 20));
      final repoRows = (linkedRepos['repos'] as List)
          .cast<Map<String, dynamic>>();
      expect(
        repoRows,
        hasLength(4),
        reason: 'Helix ships four linked data-science repos',
      );
      expect(
        {for (final r in repoRows) '${r['remote_owner']}/${r['remote_name']}'},
        {
          'helix/evalkit',
          'helix/retriever',
          'helix/features',
          'helix/finetune',
        },
      );

      final openPrs = await client
          .subscribe('pr.watchOpenForWorkspace', const {})
          .first
          .timeout(const Duration(seconds: 20));
      expect(
        openPrs['authenticated'],
        isTrue,
        reason: 'a demo visitor must not land on the signed-out PR empty state',
      );
      final groups = (openPrs['repos'] as List).cast<Map<String, dynamic>>();
      expect(groups, hasLength(4));
      final numbers = <int>{};
      for (final group in groups) {
        expect(
          group.containsKey('prs'),
          isTrue,
          reason: 'the list client reads `prs`, not `pull_requests`',
        );
        expect(group['repo_id'], isNotEmpty);
        final prs = (group['prs'] as List).cast<Map<String, dynamic>>();
        expect(
          prs,
          isNotEmpty,
          reason: '${group['repo_full_name']} would vanish from the list',
        );
        for (final pr in prs) {
          numbers.add((pr['number'] as num).toInt());
        }
      }
      expect(numbers, containsAll({412, 409, 88, 81, 54, 49, 23, 19}));

      // Calendar, meetings and memory: seeded pillars whose READS must stay
      // reachable. These families have their mutations denied wholesale, and
      // an over-broad prefix rule would silently hide the data that was just
      // seeded — an empty screen that looks like a bug rather than a lockdown.
      final meetings = await client.call('meeting.getByWorkspace', const {});
      final meetingList = (meetings['meetings'] as List)
          .cast<Map<String, dynamic>>();
      expect(meetingList, isNotEmpty);
      final segments = await client.call('meeting.getSegments', {
        'meeting_id':
            meetingList.first['id'] ?? meetingList.first['meeting_id'],
      });
      expect(
        segments['segments'] as List,
        isNotEmpty,
        reason: 'a meeting with no transcript is an empty meeting',
      );

      final accounts = await client.call('calendar.getAccounts', const {});
      expect(
        accounts['accounts'] as List,
        isNotEmpty,
        reason:
            'a calendar source and event both FK to an account — without one '
            'the whole calendar is unseedable',
      );

      // The client keeps only the caller's OWN accounts and offers the Google
      // connect prompt when there are none, so an ownerless seeded account
      // hides the whole seeded week behind that prompt.
      final watchedAccounts = await client
          .subscribe('calendar.watchAccounts', const {})
          .first
          .timeout(const Duration(seconds: 20));
      expect(
        [
          for (final a in watchedAccounts['accounts'] as List)
            (a as Map)['user_id'],
        ],
        contains((envelope['user'] as Map)['id']),
        reason: 'the seeded calendar account must belong to the visitor',
      );

      // Documents render through the subscription lane.
      final documents = await client
          .subscribe('documents.watchList', const {})
          .first
          .timeout(const Duration(seconds: 20));
      expect(documents['documents'], isA<List<dynamic>>());

      final facts = await client.call('memory_fact.getByWorkspace', const {});
      expect(facts['facts'] as List, isNotEmpty);
      final policies = await client.call(
        'memory_policy.getByWorkspace',
        const {},
      );
      expect(
        policies['policies'] as List,
        isNotEmpty,
        reason: 'facts without policies leaves half the memory surface empty',
      );

      // The whole `forge.*` family is absent, and that is deliberate even
      // though the client's onboarding gate reads it: the ops live behind the
      // `forgeCredentials` port, which the demo nulls, so making them answer
      // would mean wiring a CREDENTIAL port into a public server to improve a
      // settings message. The client copes instead — `onboardingGateProvider`
      // short-circuits to `complete` on a demo server before it ever asks
      // about a forge (see the demo group in test/router/router_test.dart).
      // Without that short-circuit a visitor was shown a sign-in screen for a
      // credential a demo cannot hold.
      for (final op in ['forge.listConnections', 'forge.capabilities']) {
        await expectLater(
          client.call(op, const {}),
          throwsA(
            isA<RemoteRpcException>().having(
              (e) => e.code,
              'code',
              RpcErrorCodes.opUnknown,
            ),
          ),
          reason: '$op rides the credential port the demo does not wire',
        );
      }

      // ── The mocked surfaces a demo exists to showcase ──

      // The curated pipelines, not the product's full catalogue —
      // and the boot reconcile must not re-add the rest. The built-ins are
      // written by the unawaited `WorkspaceCreated` listener and the shell
      // pipeline by the awaited seeder, so the first read polls briefly.
      List<Map<String, dynamic>> pipelineList = const [];
      for (var attempt = 0; attempt < 40; attempt++) {
        final pipelines = await client.call('pipeline.forWorkspace', const {});
        pipelineList = ((pipelines['pipelines'] as List?) ?? const [])
            .cast<Map<String, dynamic>>();
        final ids = pipelineList
            .map((t) => t['pipeline_id'] ?? t['id'])
            .toSet();
        if (ids.contains('release_checks')) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
      expect(
        pipelineList.map((t) => t['pipeline_id'] ?? t['id']).toSet(),
        {'pr_review', 'ticket_to_pr', 'release_checks'},
        reason: 'the demo keeps the tour pair plus the shell-and-gate pipeline',
      );

      // Authoring is a database write. A shell step is not: release_checks
      // is seeded with bash nodes, and saving that graph back must fail
      // before it can replace the fixture.
      final release = pipelineList.singleWhere(
        (t) => t['pipeline_id'] == 'release_checks',
      );
      final withBash = Map<String, dynamic>.from(release);
      withBash['is_built_in'] = false;
      await expectLater(
        client.call('pipeline.upsert', {'pipeline': withBash}),
        throwsA(
          isA<RemoteRpcException>()
              .having((e) => e.code, 'code', RpcErrorCodes.validation)
              .having((e) => e.message, 'message', contains('Bash')),
        ),
      );
      final authored = await client.call('pipeline.upsert', {
        'pipeline': {
          'pipeline_id': 'visitor_draft',
          'workspace_id': workspaceId,
          'name': 'Visitor draft',
          'steps': [
            {
              'id': 'start',
              'kind': 'trigger',
              'bodyKey': 'pipeline.trigger',
              'config': <String, dynamic>{},
            },
            {
              'id': 'ask',
              'kind': 'listen',
              'bodyKey': 'conversation.promptAgent',
              'triggers': [
                {
                  'sourceStepIds': ['start'],
                },
              ],
              'config': {
                // A step that asks an agent names the agent and what it
                // asks, or the save is refused.
                'agent': {'label': 'Triage', 'prompt': 'You triage changes.'},
                'prompt': 'Summarize what changed.',
                'extras': {'spaceId': reviewSpace['id']},
              },
            },
            {
              'id': 'end',
              'kind': 'terminal',
              'bodyKey': '_terminal',
              'triggers': [
                {
                  'sourceStepIds': ['ask'],
                },
              ],
              'config': <String, dynamic>{},
            },
          ],
          'inputs': <Map<String, dynamic>>[],
          'is_built_in': false,
          'is_enabled': true,
          'version': 1,
        },
      });
      expect(authored['ok'], isTrue);
      final saved = await client.call('pipeline.getById', {
        'pipeline_id': 'visitor_draft',
      });
      expect((saved['pipeline'] as Map)['name'], 'Visitor draft');
      final inserted = await client.call('pipeline_trigger.insert', {
        'trigger': {
          'id': 'visitor-manual',
          'event_type': 'manual',
          'pipeline_id': 'visitor_draft',
          'workspace_id': workspaceId,
          'enabled': true,
        },
      });
      expect(inserted['ok'], isTrue);

      // Finished (and failed) pipeline runs with real step rows.
      // Pipeline run ids are GLOBALLY routed through `workspace_routes`, so
      // the demo scopes them per workspace — a fixed id shared by every pooled
      // workspace pointed the route at whichever wrote it first.
      final runs = await client.call('pipeline_run.getRun', {
        'id': '$workspaceId:demo-pipeline-run-2',
      });
      expect(runs['run'], isNotNull, reason: 'a seeded pipeline run exists');

      // Work products (the artifacts surface) with revision history.
      final artifacts = await client.call(
        'workProduct.listForWorkspace',
        const {},
      );
      final artifactList =
          (artifacts['products'] as List? ??
                  artifacts['work_products'] as List? ??
                  const [])
              .cast<Map<String, dynamic>>();
      expect(
        artifactList,
        isNotEmpty,
        reason: 'the artifacts surface is furnished',
      );

      // The mock model list: the picker must not read as broken on a demo.
      // A few models from the providers the demo pretends are signed in —
      // Claude, GLM and Kimi — and nothing from a provider with no account.
      final models = await client.call('providers.listModels', const {});
      final modelIds = {
        for (final raw in (models['models'] as List?) ?? const [])
          (raw as Map)['id'],
      };
      expect(
        modelIds,
        containsAll([
          'anthropic/claude-sonnet-4-5',
          'zai-coding/glm-5.3',
          'kimi-code/kimi-for-coding',
        ]),
        reason: 'the demo answers the model list from static data',
      );
      expect(modelIds.where((id) => '$id'.startsWith('openai/')), isEmpty);

      final providers = await client.call('providers.list', const {});
      final byId = {
        for (final raw in providers['providers'] as List)
          (raw as Map)['id']: raw,
      };
      for (final id in ['anthropic', 'zai-coding', 'kimi-code']) {
        final provider = byId[id] as Map;
        expect(provider['has_credential'], isTrue, reason: id);
        expect(
          (provider['credentials'] as List).length,
          greaterThan(1),
          reason: '$id has more than one fictional account',
        );
      }
      expect((byId['openai'] as Map)['enabled_via'], 'disabled');
      expect(
        jsonEncode(providers),
        isNot(contains('not-a-real')),
        reason: 'a fake key must not cross the wire, even masked poorly',
      );

      final harness = await client.call('adapter.detectOne', {
        'adapter': {
          'id': 'cc-harness',
          'name': 'Control Center',
          'cli_name': 'cc-harness',
        },
      });
      expect(
        harness['status'],
        'found',
        reason: 'the built-in runner is the server',
      );
      final claudeRunner = await client.call('adapter.detectOne', {
        'adapter': {
          'id': 'claude-code',
          'name': 'Claude Code',
          'cli_name': 'claude',
        },
      });
      expect(claudeRunner['status'], 'found');
      final claudeModels = await client.call('acp.listModels', {
        'adapter_id': 'claude-code',
      });
      expect(claudeModels['models'] as List, isNotEmpty);

      final claudeAccounts = await client.call(
        'claude_accounts.list',
        const {},
      );
      final accountList = claudeAccounts['accounts'] as List;
      expect(accountList.length, greaterThan(1));
      expect(accountList.every((a) => (a as Map)['logged_in'] == true), isTrue);
      await expectLater(
        client.call('claude_accounts.create', const {}),
        throwsA(
          isA<RemoteRpcException>().having(
            (error) => error.code,
            'code',
            RpcErrorCodes.opUnknown,
          ),
        ),
        reason: 'a visitor cannot mint a Claude Code login',
      );

      // Same RPC and wire codec as the title-bar usage pill. Every provider
      // here is invented for the demo; the host must never consult a CLI,
      // credential store or provider endpoint to populate this snapshot.
      final usageResponse = await client.call('subscriptions.usage', const {});
      final usage = [
        for (final raw in usageResponse['providers'] as List)
          SubscriptionUsage.fromJson((raw as Map).cast<String, dynamic>()),
      ];
      expect(
        {for (final provider in usage) provider.providerId},
        {'claude', 'codex', 'cursor', 'zai', 'kimi-code'},
      );
      expect(
        usage.every(
          (provider) =>
              provider.status == SubscriptionStatus.ok &&
              provider.hasReading &&
              provider.displayName.contains('(demo)') &&
              provider.windows.every(
                (window) =>
                    window.usedFraction > 0 &&
                    window.usedFraction < 1 &&
                    window.resetsAt != null,
              ),
        ),
        isTrue,
        reason: 'the pill must render configured, explicitly fictional quotas',
      );
      expect(
        usage.every((provider) => provider.accountId == null),
        isTrue,
        reason: 'the demo cannot expose a machine account identity',
      );

      await expectLater(
        client.call('subscriptions.refresh', const {}),
        throwsA(
          isA<RemoteRpcException>().having(
            (error) => error.code,
            'code',
            RpcErrorCodes.opUnknown,
          ),
        ),
        reason: 'only the fictional quota read escapes the denied family',
      );

      // The newsfeed lane: real feeds, read-only (the management verbs are
      // denied, the article reads + state toggles are admitted).
      final articles = await client.call('newsfeed.listArticles', const {});
      expect(
        (articles['articles'] as List?) ?? const [],
        isNotEmpty,
        reason:
            'a visitor lands on a furnished newsfeed (fallback articles '
            'at minimum; real ones within seconds of the claim)',
      );

      // The workspace logo was seeded to disk — the file the signed
      // `/workspace/logo` route serves.
      expect(
        File('$tmpPath/$workspaceId/logo.png').existsSync(),
        isTrue,
        reason: 'the Helix logo is part of the furnished workspace',
      );

      // The workspace a visitor lands in IS Helix, branded, and the logo is
      // a real file the signed `/workspace/logo` route can serve — not a
      // remote URL, which would be the one thing that broke zero-egress.
      final logo = File('${tmp.path}/$workspaceId/logo.png');
      expect(
        logo.existsSync(),
        isTrue,
        reason: 'the Helix logo is written beside the workspace database',
      );
      expect(logo.lengthSync(), greaterThan(0));

      // ── Locked down: absent, not merely denied ──
      for (final op in [
        'terminal.spawn',
        'rig.open',
        'fs.writeString',
        'codeServer.ensure',
        'oauth.begin',
        'credentials.set',
        'worktree.commitAndPush',
        // The whole backup surface. `databaseBackup` is null on a demo, so
        // every operation is absent rather than denied: demo databases are
        // shared public fixtures, not a source for export or restore.
        'server.backupNow',
        'server.listBackups',
        'server.deleteBackup',
        'server.listOrphanedBackups',
        'server.deleteOrphanedBackup',
        'workspace.listBackups',
        'workspace.deleteBackup',
        'workspace.export',
        'workspace.import',
        'workspace.importHolds.list',
        'workspace.importHolds.resolve',
        'mcp.callTool',
        // Pipeline host-exec. `pipeline.start` is absent because the engine
        // port is null. Pipeline upsert and trigger rows are admitted;
        // a bash step is a validation error, not a way to `Process.start`.
        'pipeline.start',
        'pipeline.cancel',
        'pipeline.retry',
        'pipeline.killStep',
        'messaging.retrySpaceProvisioning',
        'messaging.cancelSpaceProvisioning',
        'review_hub.start',
      ]) {
        await expectLater(
          client.call(op, const {}),
          throwsA(
            isA<RemoteRpcException>().having(
              (e) => e.code,
              'code',
              RpcErrorCodes.opUnknown,
            ),
          ),
          reason:
              '$op must be UNKNOWN on a demo server, not merely refused — the '
              'port is null, so the op was never built into the registry',
        );
      }
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  test(
    'a visitor can replay Ravi and Juno collaborating without execution',
    () async {
      final tmp = Directory.systemTemp.createTempSync('cc_demo_story');
      addTearDown(() => deleteDirBestEffort(tmp));
      final server = await bootDemo(tmp);
      addTearDown(server.shutdown);
      final env = await redeem(server.rpc.boundPort);
      final client = await connectRemoteRpc(
        uri: Uri.parse('ws://127.0.0.1:${server.rpc.boundPort}/rpc'),
        deviceId: env['device_id'] as String,
        psk: env['psk'] as String,
      );
      addTearDown(client.close);
      await client.initialize();
      client.activeWorkspaceId = env['workspace_id'] as String;
      final spaces =
          (await client.call('messaging.listSpaces', const {}))['spaces']
              as List;
      final reviewSpace = spaces.cast<Map<Object?, Object?>>().singleWhere(
        (space) => space['name'] == 'eval-review',
      );
      final conversations =
          (await client.call('conversation.list', {
                'space_id': reviewSpace['id'],
              }))['conversations']
              as List;
      final walkthrough = conversations
          .cast<Map<Object?, Object?>>()
          .singleWhere(
            (conversation) =>
                conversation['title'] ==
                'HX-124 · Shared run-group walkthrough',
          );
      await client.call('dispatch.sendAndDispatch', {
        'space_id': reviewSpace['id'],
        'conversation_id': walkthrough['id'],
        'content': '@Ravi shared run-group walkthrough',
      });

      // Juno works in a child conversation of the walkthrough.
      final junoConversation = conversations
          .cast<Map<Object?, Object?>>()
          .singleWhere(
            (conversation) =>
                conversation['title'] == 'Juno' &&
                conversation['parent_conversation_id'] == walkthrough['id'],
          );
      Future<List<Map<Object?, Object?>>> messagesOf(
        Map<Object?, Object?> conversation,
      ) async {
        final response = await client.call('messaging.getMessages', {
          'space_id': reviewSpace['id'],
          'conversation_id': conversation['id'],
        });
        return (response['messages'] as List).cast<Map<Object?, Object?>>();
      }

      List<Map<Object?, Object?>> parent = const [];
      List<Map<Object?, Object?>> child = const [];
      for (var attempt = 0; attempt < 120; attempt++) {
        parent = await messagesOf(walkthrough);
        child = await messagesOf(junoConversation);
        if (child.any(
              (message) => (message['content'] as String).contains(
                'Nothing was written',
              ),
            ) &&
            parent.any(
              (message) =>
                  message['sender_id'] == walkthrough['id'] &&
                  (message['content'] as String).contains('Thanks, Juno'),
            )) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      // An agent's message names its conversation.
      final juno = child.singleWhere(
        (message) =>
            message['sender_id'] == junoConversation['id'] &&
            message['message_type'] == 'agentTurn',
      );
      final ravi = parent.singleWhere(
        (message) =>
            message['sender_id'] == walkthrough['id'] &&
            (message['content'] as String).contains('Thanks, Juno'),
      );
      expect(juno['conversation_id'], junoConversation['id']);
      expect(ravi['conversation_id'], walkthrough['id']);
      final segments = ((juno['metadata'] as Map)['segments'] as List)
          .cast<Map<Object?, Object?>>();
      expect(
        segments
            .where((segment) => segment['type'] == 'tool')
            .map((segment) => segment['toolName']),
        containsAllInOrder(['read', 'edit', 'bash']),
      );
      expect(
        segments
            .where((segment) => segment['toolName'] == 'edit')
            .single['outputs'],
        contains('no filesystem write'),
      );
      final run =
          (await client.call('agent_run_log.get', {'id': juno['id']}))['log']
              as Map;
      expect(run['run_role'], 'agent');
      expect(run['conversation_id'], junoConversation['id']);
      expect(run['status'], 'completed');
      final transcript = await client.call('agent_run_log.getTranscript', {
        'run_id': juno['id'],
      });
      expect(
        (transcript['segments'] as List).cast<Map<Object?, Object?>>().where(
          (segment) => segment['type'] == 'tool',
        ),
        hasLength(3),
      );
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  test(
    'two visitors get different workspaces and cannot reach each other\'s',
    () async {
      final tmp = Directory.systemTemp.createTempSync('cc_demo_isolation');
      addTearDown(() => deleteDirBestEffort(tmp));
      final server = await bootDemo(tmp);
      addTearDown(server.shutdown);
      final port = server.rpc.boundPort;

      final first = await redeem(port);
      final second = await redeem(port);

      expect(
        first['workspace_id'],
        isNot(second['workspace_id']),
        reason: 'each visitor gets their own sandbox',
      );
      expect(first['user'], isNot(second['user']));

      // Visitor two, naming visitor one's workspace.
      final client = await connectRemoteRpc(
        uri: Uri.parse('ws://127.0.0.1:$port/rpc'),
        deviceId: second['device_id'] as String,
        psk: second['psk'] as String,
      );
      addTearDown(client.close);
      await client.initialize();
      client.activeWorkspaceId = second['workspace_id'] as String;
      final ownFolders = await client
          .subscribe('messaging.watchSpaceFolders', const {})
          .first
          .timeout(const Duration(seconds: 20));
      final folders = (ownFolders['folders'] as List)
          .cast<Map<String, dynamic>>();
      expect(folders, hasLength(2));
      expect(
        folders.map((folder) => folder['workspace_id']),
        everyElement(second['workspace_id']),
        reason: 'another visitor’s folders are not a global fixture',
      );
      final ownSpaces = await client.call('messaging.listSpaces', const {});
      final ownSpaceIds = {
        for (final space
            in (ownSpaces['spaces'] as List).cast<Map<Object?, Object?>>())
          space['id'],
      };
      expect({
        for (final folder in folders) ...folder['space_ids'] as List,
      }, everyElement(isIn(ownSpaceIds)));
      final ownApproval = await client
          .subscribe('confirmation.watchPending', const {})
          .first
          .timeout(const Duration(seconds: 20));
      final pending = (ownApproval['pending'] as List)
          .cast<Map<Object?, Object?>>();
      expect(
        pending.map((request) => request['workspace_id']),
        everyElement(second['workspace_id']),
      );
      final denied = pending.singleWhere(
        (request) =>
            request['command'] == 'git push origin feature/eval-budget-ledger',
      );
      await client.call('confirmation.respond', {
        'id': denied['id'],
        'approved': false,
      });
      final ownRunId = '${second['workspace_id']}:demo-run-push-approval';
      Map<String, dynamic>? deniedRun;
      for (var attempt = 0; attempt < 40; attempt++) {
        deniedRun =
            (await client.call('agent_run_log.get', {'id': ownRunId}))['log']
                as Map<String, dynamic>;
        if (deniedRun['status'] == 'completed') {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
      expect(deniedRun!['status'], 'completed');
      expect(deniedRun['summary'], contains('denied'));
      expect(deniedRun['summary'], contains('not executed'));
      await expectLater(
        client.call('agent_run_log.getTranscript', {
          'run_id': '${first['workspace_id']}:demo-run-push-approval',
        }),
        throwsA(isA<RemoteRpcException>()),
        reason: 'a run transcript is scoped to its visitor workspace',
      );
      client.activeWorkspaceId = first['workspace_id'] as String;

      await expectLater(
        client.call('tickets.list', const {}),
        throwsA(
          isA<RemoteRpcException>().having(
            (e) => e.code,
            'code',
            RpcErrorCodes.unauthorized,
          ),
        ),
        reason: 'membership is the access boundary, not holding a demo code',
      );
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  test('one visitor cannot see another visitor in the user list', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_demo_users');
    addTearDown(() => deleteDirBestEffort(tmp));
    final server = await bootDemo(tmp);
    addTearDown(server.shutdown);
    final port = server.rpc.boundPort;

    final first = await redeem(port);
    final second = await redeem(port);

    final me = (second['user'] as Map)['id'] as String;
    final stranger = (first['user'] as Map)['id'] as String;

    final client = await connectRemoteRpc(
      uri: Uri.parse('ws://127.0.0.1:$port/rpc'),
      deviceId: second['device_id'] as String,
      psk: second['psk'] as String,
    );
    addTearDown(client.close);
    await client.initialize();
    client.activeWorkspaceId = second['workspace_id'] as String;

    // Identity is global — every visitor is a row in the same `users` table —
    // so the co-membership filter is the ONLY thing separating them. The watch
    // lane used to stream `getAll()` verbatim while the op lane filtered, which
    // made subscribing a way to enumerate every account on the server.
    final listed = await client.call('users.list', const {});
    final ids = {
      for (final u in (listed['users'] as List).cast<Map<String, dynamic>>())
        u['id'] as String,
    };
    expect(ids, contains(me), reason: 'a visitor sees themselves');
    expect(
      ids,
      isNot(contains(stranger)),
      reason: 'and not the stranger who redeemed the same public code',
    );

    final streamed = await client
        .subscribe('users.watchAll', const {})
        .first
        .timeout(const Duration(seconds: 20));
    final streamedIds = {
      for (final u in (streamed['users'] as List).cast<Map<String, dynamic>>())
        u['id'] as String,
    };
    expect(streamedIds, contains(me));
    expect(
      streamedIds,
      isNot(contains(stranger)),
      reason: 'the subscription lane applies the same rule as the op lane',
    );
  }, timeout: const Timeout(Duration(minutes: 3)));

  test('the seeded AI review reads back on the PR', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_demo_review');
    addTearDown(() => deleteDirBestEffort(tmp));
    final server = await bootDemo(tmp);
    addTearDown(server.shutdown);
    final port = server.rpc.boundPort;
    final env = await redeem(port);

    final client = await connectRemoteRpc(
      uri: Uri.parse('ws://127.0.0.1:$port/rpc'),
      deviceId: env['device_id'] as String,
      psk: env['psk'] as String,
    );
    addTearDown(client.close);
    await client.initialize();
    client.activeWorkspaceId = env['workspace_id'] as String;

    // The review surface reads through the SUBSCRIPTION lane, so seeding rows
    // the op lane can see proves nothing — `review_studio.*` ops are denied on
    // a demo and only the watches are admitted.
    final axes = await client
        .subscribe('review_studio.watchAxisResults', const {
          'owner': 'helix',
          'repo': 'evalkit',
          'pr_number': 412,
        })
        .first
        .timeout(const Duration(seconds: 20));
    final results = axes['axes'] as List;
    expect(
      results,
      isNotEmpty,
      reason: 'the review tab renders its empty state without these rows',
    );
    final verdicts = {
      for (final r in results.cast<Map<String, dynamic>>())
        r['axis'] as String: r['verdict'] as String,
    };
    expect(verdicts['correctness'], 'warn');
    expect(
      verdicts['visual'],
      'unavailable',
      reason: 'an all-green panel shows none of the triage it exists for',
    );

    final cohorts = await client
        .subscribe('review_studio.watchCohorts', const {
          'owner': 'helix',
          'repo': 'evalkit',
          'pr_number': 412,
        })
        .first
        .timeout(const Duration(seconds: 20));
    expect(cohorts['cohorts'] as List, isNotEmpty);
  }, timeout: const Timeout(Duration(minutes: 3)));

  test('a wrong invite code is refused', () async {
    final tmp = Directory.systemTemp.createTempSync('cc_demo_badcode');
    addTearDown(() => deleteDirBestEffort(tmp));
    final server = await bootDemo(tmp);
    addTearDown(server.shutdown);

    final recipient = await CredentialSeal.newRecipient();
    final http = HttpClient();
    addTearDown(() => http.close(force: true));
    final req = await http.postUrl(
      Uri.parse('http://127.0.0.1:${server.rpc.boundPort}/invites/redeem'),
    );
    req.headers.contentType = ContentType.json;
    req.write(
      jsonEncode({
        'code': 'not-the-demo-code',
        'handoff_key': recipient.publicKey,
      }),
    );
    final resp = await req.close();
    await resp.drain<void>();
    expect(resp.statusCode, HttpStatus.forbidden);
  }, timeout: const Timeout(Duration(minutes: 3)));
}
