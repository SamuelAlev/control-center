import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/src/harness/harness_tool_registry_builder.dart';
import 'package:test/test.dart';

/// The built-in harness lane for a tool that acts as the run's person: the
/// registry built for a run hands the tool the member the run acts for, both
/// when the tool describes its call for the approval card and when it runs,
/// and never from an argument.
void main() {
  HarnessTool build(_Tool tool, {String? person}) => buildHarnessToolRegistry(
    mode: Mode.chat,
    networkEnabled: false,
    env: const {},
    workspaceId: 'ws-own',
    runRole: RunRole.agent,
    conversationId: 'conv-1',
    spaceId: 'sp-1',
    runLogId: 'log-1',
    onBehalfOfUserId: person,
    fileSearch: _NoSearch(),
    mcpRegistry: McpToolRegistry([tool]),
  ).findByName('change_thing')!;

  const context = HarnessToolContext(
    workingDirectory: '.',
    workspaceId: 'ws-own',
    runRole: 'agent',
    conversationId: 'conv-1',
    spaceId: 'sp-1',
  );

  test(
    'the card text is written for the run\'s person and workspace',
    () async {
      final tool = _Tool();
      final card = await build(tool, person: 'alice').describeApproval(const {
        'workspace_id': 'ws-other',
        'acting_user_id': 'mallory',
      });
      expect(card?.title, 'Change the thing?');
      expect(card?.detail, 'for alice in ws-own');
    },
  );

  test('the call runs as the run\'s person', () async {
    final tool = _Tool();
    final result = await build(tool, person: 'alice').execute(const {
      'workspace_id': 'ws-other',
      'acting_user_id': 'mallory',
    }, context);
    expect(result.isError, isFalse, reason: result.content);
    expect(tool.scopes.single.actingUserId, 'alice');
    expect(tool.scopes.single.attested, isTrue);
    expect(tool.scopes.single.runLogId, 'log-1');
    expect(tool.arguments.single['workspace_id'], 'ws-own');
  });

  test('a run nobody started hands the tool no person', () async {
    final tool = _Tool();
    final harness = build(tool);
    await harness.execute(const {}, context);
    expect(tool.scopes.single.actingUserId, isNull);
    expect(
      (await harness.describeApproval(const {}))?.detail,
      'for null in ws-own',
    );
  });

  test('the tool keeps its classes on this lane', () {
    expect(build(_Tool()).actionClasses, {ActionClass.controlPlaneWrite});
  });
}

class _Tool extends McpTool {
  final scopes = <McpCallScope>[];
  final arguments = <Map<String, dynamic>>[];

  @override
  String get name => 'change_thing';

  @override
  String get description => 'Changes a thing.';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  Map<String, dynamic> get inputSchema => const {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string'},
    },
    'required': ['workspace_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async => ApprovalPayload(
    title: 'Change the thing?',
    detail: 'for ${scope?.actingUserId} in ${arguments['workspace_id']}',
  );

  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope? scope, {
    Future<void>? abandoned,
  }) async {
    scopes.add(scope!);
    this.arguments.add(arguments);
    return CallResult.success('done');
  }

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async =>
      CallResult.error('needs a run');
}

class _NoSearch implements FileSearchPort {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
