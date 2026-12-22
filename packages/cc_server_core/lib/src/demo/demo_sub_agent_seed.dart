import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/repositories/dao_agent_message_repository.dart';
import 'package:cc_persistence/repositories/dao_conversation_repository.dart';

/// A demo sub-agent: the title of the child conversation it works in, and
/// the task it was spawned with.
typedef DemoAgent = ({String name, String task});

/// The three sub-agents the Helix conversations spawn: Ravi reviews, Juno
/// triages, Wren builds. Each is a child conversation of the conversation
/// whose agent spawned it, never a workspace-wide agent.
const List<DemoAgent> kDemoAgents = [
  (name: 'Ravi', task: 'Review the budget calculator change on #412.'),
  (name: 'Juno', task: 'Triage the grader progress reports on HX-118.'),
  (name: 'Wren', task: 'Build scheduled eval-score exports (HX-129).'),
];

/// What the seeded conversations and their children run on: the built-in
/// harness on a fictional model the demo runners answer for.
final RunSettings kDemoRunSettings = RunSettings(
  adapterId: 'cc-harness',
  modelId: 'anthropic/claude-sonnet-4-5',
);

/// The id of [agent]'s child conversation under [parentConversationId]:
/// stable, so a reseed finds the child it wrote before.
String demoChildId(String parentConversationId, DemoAgent agent) =>
    '$parentConversationId-${agent.name.toLowerCase()}';

/// Spawns [agents] as child conversations of [parent], as its agent did at
/// [at], each idle after its task. Returns the children by agent name; a
/// child a reseed already wrote is returned as it is.
Future<Map<String, Conversation>> seedDemoChildren(
  WorkspaceDatabaseManager dbs,
  String workspaceId, {
  required Conversation parent,
  required List<DemoAgent> agents,
  required String? requestedByUserId,
  required DateTime at,
}) async {
  final conversations = DaoConversationRepository(dbs);
  final children = <String, Conversation>{};
  for (final agent in agents) {
    final id = demoChildId(parent.id, agent);
    children[agent.name] =
        await conversations.getById(
          workspaceId: workspaceId,
          conversationId: id,
        ) ??
        await conversations.insertChildWithinCap(
          child: Conversation(
            id: id,
            workspaceId: workspaceId,
            spaceId: parent.spaceId,
            title: agent.name,
            mode: Mode.chat,
            runSettings: kDemoRunSettings,
            parentConversationId: parent.id,
            spawnDepth: 1,
            subAgentState: SubAgentState.idle,
            task: agent.task,
            requestedByUserId: requestedByUserId,
            createdAt: at,
            updatedAt: at,
          ),
          rootConversationId: parent.id,
          maxChildren: kDemoAgents.length,
        );
  }
  return children;
}

/// The walkthrough conversation's sub-agent traffic: its agent hands Ravi
/// the review and Juno the snapshot check, and both report back, so the
/// children and their messages have something to show.
Future<void> seedDemoWalkthroughBus(
  WorkspaceDatabaseManager dbs,
  String workspaceId, {
  required Conversation conversation,
  required String requestedByUserId,
  required DateTime at,
}) async {
  final ravi = kDemoAgents[0];
  final juno = kDemoAgents[1];
  final children = await seedDemoChildren(
    dbs,
    workspaceId,
    parent: conversation,
    agents: [ravi, juno],
    requestedByUserId: requestedByUserId,
    at: at,
  );
  final raviId = children[ravi.name]!.id;
  final junoId = children[juno.name]!.id;
  final parentId = conversation.id;
  final messages =
      <({String from, String to, AgentMessageKind kind, String body})>[
        (
          from: parentId,
          to: raviId,
          kind: AgentMessageKind.message,
          body:
              'Review the shared run-group change on #412. The ledger must '
              'be keyed by run-group id; flag anything that still reads '
              'the shared pool.',
        ),
        (
          from: parentId,
          to: junoId,
          kind: AgentMessageKind.message,
          body:
              'Check the evalkit budget snapshot: does a retry on one run '
              'group move another group\'s remaining tokens?',
        ),
        (
          from: junoId,
          to: parentId,
          kind: AgentMessageKind.report,
          body:
              'Reproduced on the snapshot: a retry on nightly-04 moved the '
              'remaining tokens of the ad-hoc group by 1,200. Keyed by '
              'run-group id the two stay apart.',
        ),
        (
          from: raviId,
          to: parentId,
          kind: AgentMessageKind.report,
          body:
              'Approved with one blocking comment: the retry path still '
              'reads `ledger.spent` before the key lookup. The cancellation '
              'test is Diego\'s.',
        ),
      ];
  final bus = DaoAgentMessageRepository(dbs);
  for (var i = 0; i < messages.length; i++) {
    final m = messages[i];
    final sentAt = at.add(Duration(minutes: 2 + i * 6));
    await bus.insert(
      AgentMessage(
        id: '$workspaceId:demo-bus-$i',
        workspaceId: workspaceId,
        fromConversationId: m.from,
        toConversationId: m.to,
        kind: m.kind,
        body: m.body,
        requestedByUserId: requestedByUserId,
        createdAt: sentAt,
        deliveredAt: sentAt.add(const Duration(seconds: 5)),
      ),
    );
  }
}
