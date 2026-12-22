import 'dart:async';

import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/identity_events.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/events/pr_events.dart';
import 'package:cc_domain/core/domain/events/ticketing_events.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_server_core/src/remote_event_forwarder.dart';
import 'package:test/test.dart';

/// Unit coverage for [RemoteEventForwarder]'s membership gate: a notification
/// whose `workspace_id` names a workspace the session user does NOT belong to
/// must never reach the wire, member workspaces must flow and a membership
/// change must invalidate the cached verdict within one event round-trip.
void main() {
  group('RemoteEventForwarder membership gate', () {
    late DomainEventBus bus;
    late _FakeChannel space;

    setUp(() {
      bus = DomainEventBus();
      space = _FakeChannel();
    });

    tearDown(() {
      bus.dispose();
    });

    RemoteEventForwarder forwarder({
      required Future<bool> Function(String workspaceId) isMember,
    }) {
      final f = RemoteEventForwarder(
        eventBus: bus,
        space: space,
        deviceId: 'phone-1',
        userId: 'user-1',
        isMember: isMember,
      );
      f.start();
      addTearDown(f.dispose);
      return f;
    }

    MessageReceived agentMessage(String workspaceId) => MessageReceived(
      spaceId: 'c1',
      messageId: 'm1',
      senderName: 'CEO',
      contentPreview: 'hi',
      isAgentMessage: true,
      workspaceId: workspaceId,
      occurredAt: DateTime(2026),
    );

    test('events for a non-member workspace are dropped', () async {
      forwarder(isMember: (_) async => false);
      bus.publish(agentMessage('ws-theirs'));
      bus.publish(
        TicketStatusChanged(
          ticketId: 't1',
          from: 'backlog',
          to: 'doing',
          workspaceId: 'ws-theirs',
          occurredAt: DateTime(2026),
        ),
      );
      await pumpEventQueue(times: 10);
      expect(space.sent, isEmpty);
    });

    test('events for a member workspace are forwarded', () async {
      forwarder(isMember: (ws) async => ws == 'ws-mine');
      bus.publish(agentMessage('ws-mine'));
      await pumpEventQueue(times: 10);
      expect(space.sent, hasLength(1));
      expect(space.sent.single['method'], 'notifications/message_received');
    });

    test(
      'frames without a workspace id pass through (user-targeted)',
      () async {
        forwarder(isMember: (_) async => false);
        // A human mention with no resolved workspace: no workspace_id in the
        // frame — user-targeted, matches the pre-gate behavior.
        bus.publish(
          MessageReceived(
            spaceId: 'c1',
            messageId: 'm2',
            senderName: 'Sam',
            contentPreview: 'ping',
            isAgentMessage: false,
            workspaceId: null,
            mentions: const [UserPrincipal('user-1')],
            occurredAt: DateTime(2026),
          ),
        );
        await pumpEventQueue(times: 10);
        expect(space.sent, hasLength(1));
      },
    );

    test(
      'a blocked action for a non-member workspace never reaches the wire',
      () async {
        forwarder(isMember: (_) async => false);
        bus.publish(
          AgentActionBlocked(
            workspaceId: 'ws-theirs',
            reason: 'Pushing to main is denied by workspace policy',
            occurredAt: DateTime(2026),
          ),
        );
        await pumpEventQueue(times: 10);
        expect(space.sent, isEmpty);
      },
    );

    test('a blocked action for a member workspace is forwarded', () async {
      forwarder(isMember: (ws) async => ws == 'ws-mine');
      bus.publish(
        AgentActionBlocked(
          workspaceId: 'ws-mine',
          reason: 'Pushing to main is denied by workspace policy',
          occurredAt: DateTime(2026),
        ),
      );
      await pumpEventQueue(times: 10);
      expect(space.sent, hasLength(1));
      expect(space.sent.single['method'], 'notifications/agent_action_blocked');
    });

    test('a membership removal invalidates the cached verdict', () async {
      var member = true;
      forwarder(isMember: (_) async => member);

      bus.publish(agentMessage('ws-x'));
      await pumpEventQueue(times: 10);
      expect(space.sent, hasLength(1));

      // Revoked: the cache entry must be dropped by the event and the next
      // check (now false) must suppress the notification.
      member = false;
      bus.publish(
        WorkspaceMemberRemoved(
          workspaceId: 'ws-x',
          userId: 'user-1',
          occurredAt: DateTime(2026),
        ),
      );
      await pumpEventQueue(times: 10);
      bus.publish(agentMessage('ws-x'));
      await pumpEventQueue(times: 10);
      expect(space.sent, hasLength(1));
    });

    test(
      'verdicts are cached per workspace (one check per workspace)',
      () async {
        var checks = 0;
        forwarder(
          isMember: (_) async {
            checks++;
            return true;
          },
        );
        bus.publish(agentMessage('ws-x'));
        bus.publish(agentMessage('ws-x'));
        await pumpEventQueue(times: 10);
        expect(checks, 1);
        expect(space.sent, hasLength(2));
      },
    );

    // The turn's MessageReceived is the completion notification; the run
    // event fires before the reply is persisted, so it never reaches the wire.
    test('a member gets a PR frame only for a repo they may see', () async {
      final asked = <(String, String, String)>[];
      final f = RemoteEventForwarder(
        eventBus: bus,
        space: space,
        deviceId: 'phone-1',
        userId: 'user-1',
        isMember: (_) async => true,
        // PR visibility: grant AND the user's own forge sign-in. Only
        // acme/api passes for this user.
        canView: (workspaceId, userId, method, params) async {
          asked.add((workspaceId, userId, method));
          return params['repo_name'] == 'api';
        },
      )..start();
      addTearDown(f.dispose);

      PrReviewRequested requested(String repo) => PrReviewRequested(
        workspaceId: 'ws-mine',
        repoOwner: 'acme',
        repoName: repo,
        prNumber: 7,
        prTitle: 'Secret plan',
        occurredAt: DateTime(2026),
      );
      bus
        ..publish(requested('vault'))
        ..publish(requested('api'));
      await pumpEventQueue(times: 10);

      expect(space.sent, hasLength(1));
      final params = space.sent.single['params'] as Map;
      expect(params['repo_name'], 'api');
      expect(space.sent.toString(), isNot(contains('vault')));
      expect(asked, [
        ('ws-mine', 'user-1', 'notifications/pr_review_requested'),
        ('ws-mine', 'user-1', 'notifications/pr_review_requested'),
      ]);
    });

    test('AgentRunCompleted is not forwarded, even to a member', () async {
      forwarder(isMember: (_) async => true);
      bus.publish(
        AgentRunCompleted(
          workspaceId: 'ws-mine',
          conversationId: 'conv1',
          role: RunRole.agent,
          occurredAt: DateTime(2026),
        ),
      );
      await pumpEventQueue(times: 10);
      expect(space.sent, isEmpty);
    });
  });
}

class _FakeChannel implements RemoteRpcChannelPort {
  final _incoming = StreamController<Map<String, dynamic>>.broadcast();
  final List<Map<String, dynamic>> sent = [];

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming.stream;

  @override
  Stream<RemoteChannelState> get state => const Stream.empty();

  @override
  bool get isOpen => true;

  @override
  Future<void> send(Map<String, dynamic> frame) async {
    sent.add(frame);
  }

  @override
  Future<void> close() async {
    await _incoming.close();
  }
}
