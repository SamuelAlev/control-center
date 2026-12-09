import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/guardrails/domain/entities/action_policy_rule.dart';
import 'package:cc_domain/features/guardrails/domain/repositories/action_policy_repository.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_host/cc_host.dart';
import 'package:test/test.dart';

/// In-memory [ActionPolicyRepository] returning a fixed rule list.
class _FakePolicyRepo implements ActionPolicyRepository {
  _FakePolicyRepo(this._rules);
  final List<ActionPolicyRule> _rules;

  @override
  Future<List<ActionPolicyRule>> rules(String workspaceId) async =>
      _rules.where((r) => r.workspaceId == workspaceId).toList();

  @override
  Stream<List<ActionPolicyRule>> watchRules(String workspaceId) =>
      Stream.value(_rules);

  @override
  Future<List<ActionPolicyRule>> rulesForScope(
    String workspaceId,
    ActionScopeType scopeType,
    String scopeId,
  ) async => _rules
      .where((r) => r.scopeType == scopeType && r.scopeId == scopeId)
      .toList();

  @override
  Future<ActionPolicyRule?> ruleById(String workspaceId, String id) async =>
      _rules
          .where((r) => r.id == id)
          .cast<ActionPolicyRule?>()
          .firstWhere((r) => r != null, orElse: () => null);

  @override
  Future<void> upsertRule(ActionPolicyRule rule) async {}

  @override
  Future<void> deleteRule(String workspaceId, String id) async {}
}

/// A [ConfirmationPort] that answers every request with [answer] and records
/// how many prompts it surfaced.
class _RecordingPort implements ConfirmationPort {
  _RecordingPort({required this.answer});
  final bool answer;
  int prompts = 0;

  @override
  Future<bool> requestApproval(ConfirmationRequest request) async {
    prompts++;
    return answer;
  }
}

ActionPolicyRule _wsRule(ActionClass cls, ActionDecision decision) =>
    ActionPolicyRule(
      id: 'ws::${cls.wire}',
      workspaceId: 'ws-1',
      scopeType: ActionScopeType.workspace,
      scopeId: '',
      actionClass: cls,
      decision: decision,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

typedef _RpcDecision = ({
  String opName,
  bool allowed,
  String sourceScope,
  String? reason,
  String? ruleId,
});

void main() {
  const wsArgs = {'workspace_id': 'ws-1'};

  RepoOpDispatcher dispatcher({
    required List<ActionPolicyRule> rules,
    ConfirmationPort? port,
    Set<ActionClass> deleteClasses = const {ActionClass.fileDelete},
    List<GuardAudit>? guardAudits,
    List<_RpcDecision>? rpcDecisions,
  }) => RepoOpDispatcher(
    registry: RepoOpRegistry([
      RepoOp(
        name: 'thing.read',
        kind: RepoOpKind.read,
        handler: (ctx) async => {'ok': true},
      ),
      RepoOp(
        name: 'thing.plainMutate',
        kind: RepoOpKind.mutate,
        handler: (ctx) async => {'ok': true},
      ),
      RepoOp(
        name: 'thing.deleteFile',
        kind: RepoOpKind.mutate,
        actionClasses: deleteClasses,
        handler: (ctx) async => {'ok': true},
      ),
      RepoOp(
        name: 'thing.failingDelete',
        kind: RepoOpKind.mutate,
        actionClasses: const {ActionClass.fileDelete},
        handler: (ctx) async => throw StateError('disk went away'),
      ),
      RepoOp(
        name: 'thing.failingConditional',
        kind: RepoOpKind.mutate,
        actionClasses: const {ActionClass.processSpawn},
        auditWhen: (args, _) => true,
        handler: (ctx) async => throw StateError('pty is gone'),
      ),
      RepoOp(
        name: 'thing.failingPlain',
        kind: RepoOpKind.mutate,
        handler: (ctx) async => throw StateError('nope'),
      ),
      RepoOp(
        name: 'thing.highFreqFrame',
        kind: RepoOpKind.mutate,
        audited: false,
        actionClasses: const {ActionClass.enclosureControl},
        handler: (ctx) async => {'ok': true},
      ),
      RepoOp(
        name: 'thing.conditionalAudit',
        kind: RepoOpKind.mutate,
        actionClasses: const {ActionClass.processSpawn},
        auditWhen: (args, _) => args['commit'] == true,
        handler: (ctx) async => {'ok': true},
      ),
    ]),
    actionGuard: ActionGuardService(
      repository: _FakePolicyRepo(rules),
      confirmationPort: port,
      onAudit: guardAudits == null ? null : guardAudits.add,
    ),
    recordGuardDecision: rpcDecisions == null
        ? null
        : ({
            required String workspaceId,
            required String userId,
            required String deviceId,
            required String opName,
            required String permission,
            required bool allowed,
            required String sourceScope,
            String? reason,
            String? ruleId,
            String? ip,
            String? correlationId,
            List<String> actionClasses = const [],
          }) => rpcDecisions.add((
            opName: opName,
            allowed: allowed,
            sourceScope: sourceScope,
            reason: reason,
            ruleId: ruleId,
          )),
  );

  Future<Map<String, dynamic>> call(
    RepoOpDispatcher d,
    String op, {
    Map<String, dynamic> extraArgs = const {},
  }) => d.call(
    id: 1,
    params: {
      'op': op,
      'args': {...wsArgs, ...extraArgs},
    },
    deviceId: 'dev',
    userId: 'user',
    sessionCapability: SessionCapability.fullClient,
  );

  bool isError(Map<String, dynamic> r) => r.containsKey('error');

  group('repo-op ActionGuard effect net (PRD 24)', () {
    test(
      'a workspace deny rule blocks an op that declares that class',
      () async {
        final d = dispatcher(
          rules: [_wsRule(ActionClass.fileDelete, ActionDecision.deny)],
        );
        final r = await call(d, 'thing.deleteFile');
        expect(isError(r), isTrue, reason: 'deny policy must refuse the op');
        expect((r['error'] as Map)['message'], contains('action policy'));
      },
    );

    test('an effect-free op (empty actionClasses) skips the gate', () async {
      final d = dispatcher(
        rules: [_wsRule(ActionClass.fileDelete, ActionDecision.deny)],
      );
      // Even with a deny rule present, an op that declares no classes runs.
      expect(isError(await call(d, 'thing.plainMutate')), isFalse);
      expect(isError(await call(d, 'thing.read')), isFalse);
    });

    test('an allow rule lets the declared-class op through', () async {
      final d = dispatcher(
        rules: [_wsRule(ActionClass.fileDelete, ActionDecision.allow)],
      );
      expect(isError(await call(d, 'thing.deleteFile')), isFalse);
    });

    test(
      'a prompt decision runs without a confirmation — the operator asked',
      () async {
        final port = _RecordingPort(answer: true);
        final d = dispatcher(
          rules: [_wsRule(ActionClass.fileDelete, ActionDecision.prompt)],
          port: port,
        );
        expect(isError(await call(d, 'thing.deleteFile')), isFalse);
        expect(
          port.prompts,
          0,
          reason:
              'repo/call is the human clicking; approving your own click is '
              'not a control',
        );
      },
    );

    test('a prompt decision with no approver still runs', () async {
      final d = dispatcher(
        rules: [_wsRule(ActionClass.fileDelete, ActionDecision.prompt)],
      );
      final r = await call(d, 'thing.deleteFile');
      expect(
        isError(r),
        isFalse,
        reason: 'fail-closed guards an agent with nobody watching, not a click',
      );
    });

    test(
      'fileDelete defaults to prompt with no rule → the click runs it',
      () async {
        final d = dispatcher(rules: const []);
        expect(isError(await call(d, 'thing.deleteFile')), isFalse);
      },
    );

    test('a deny rule still refuses an operator-initiated op', () async {
      final port = _RecordingPort(answer: true);
      final d = dispatcher(
        rules: [_wsRule(ActionClass.fileDelete, ActionDecision.deny)],
        port: port,
      );
      final r = await call(d, 'thing.deleteFile');
      expect(isError(r), isTrue, reason: 'deny is not waived for a human');
      expect(port.prompts, 0, reason: 'a deny never offers an override');
    });

    test(
      'audited:false op with actionClasses writes 0 guard decisions on allow '
      'and 1 on deny',
      () async {
        final guardAudits = <GuardAudit>[];
        final rpcDecisions = <_RpcDecision>[];
        final allowDispatcher = dispatcher(
          rules: [_wsRule(ActionClass.enclosureControl, ActionDecision.allow)],
          guardAudits: guardAudits,
          rpcDecisions: rpcDecisions,
        );
        expect(isError(await call(allowDispatcher, 'thing.highFreqFrame')), isFalse);
        expect(guardAudits, isEmpty);
        expect(rpcDecisions, isEmpty);

        final denyDispatcher = dispatcher(
          rules: [_wsRule(ActionClass.enclosureControl, ActionDecision.deny)],
          guardAudits: guardAudits,
          rpcDecisions: rpcDecisions,
        );
        expect(isError(await call(denyDispatcher, 'thing.highFreqFrame')), isTrue);
        expect(guardAudits, isEmpty);
        expect(rpcDecisions, hasLength(1));
        expect(rpcDecisions.single.allowed, isFalse);
      },
    );

    test(
      'auditWhen false writes 0 guard decisions on allow and 1 when true',
      () async {
        final guardAudits = <GuardAudit>[];
        final rpcDecisions = <_RpcDecision>[];
        final d = dispatcher(
          rules: [_wsRule(ActionClass.processSpawn, ActionDecision.allow)],
          guardAudits: guardAudits,
          rpcDecisions: rpcDecisions,
        );
        expect(
          isError(
            await call(d, 'thing.conditionalAudit', extraArgs: {'commit': false}),
          ),
          isFalse,
        );
        expect(guardAudits, isEmpty);
        expect(rpcDecisions, isEmpty);

        expect(
          isError(
            await call(d, 'thing.conditionalAudit', extraArgs: {'commit': true}),
          ),
          isFalse,
        );
        expect(guardAudits, isEmpty);
        expect(rpcDecisions, hasLength(1));
        expect(rpcDecisions.single.allowed, isTrue);
      },
    );

    test(
      'audited:true op with actionClasses writes exactly 1 guard decision',
      () async {
        final guardAudits = <GuardAudit>[];
        final rpcDecisions = <_RpcDecision>[];
        final d = dispatcher(
          rules: [_wsRule(ActionClass.fileDelete, ActionDecision.allow)],
          guardAudits: guardAudits,
          rpcDecisions: rpcDecisions,
        );
        expect(isError(await call(d, 'thing.deleteFile')), isFalse);
        expect(guardAudits, isEmpty);
        expect(rpcDecisions, hasLength(1));
        expect(rpcDecisions.single.opName, 'thing.deleteFile');
        expect(rpcDecisions.single.allowed, isTrue);
        expect(rpcDecisions.single.sourceScope, 'workspace');
        expect(rpcDecisions.single.ruleId, 'ws::${ActionClass.fileDelete.wire}');
        expect(rpcDecisions.single.reason, isNull);
      },
    );

    test('a refusal names the rule that refused', () async {
      final rpcDecisions = <_RpcDecision>[];
      final d = dispatcher(
        rules: [_wsRule(ActionClass.fileDelete, ActionDecision.deny)],
        rpcDecisions: rpcDecisions,
      );
      expect(isError(await call(d, 'thing.deleteFile')), isTrue);
      expect(rpcDecisions.single.allowed, isFalse);
      expect(rpcDecisions.single.ruleId, 'ws::${ActionClass.fileDelete.wire}');
      expect(rpcDecisions.single.reason, isNotEmpty);
    });

    test(
      'an allowed call whose handler fails is still recorded, once',
      () async {
        final rpcDecisions = <_RpcDecision>[];
        final d = dispatcher(
          rules: [_wsRule(ActionClass.fileDelete, ActionDecision.allow)],
          rpcDecisions: rpcDecisions,
        );
        expect(isError(await call(d, 'thing.failingDelete')), isTrue);
        expect(rpcDecisions, hasLength(1));
        expect(rpcDecisions.single.opName, 'thing.failingDelete');
        expect(rpcDecisions.single.allowed, isTrue);
        expect(rpcDecisions.single.reason, kGuardedCallFailedReason);
        expect(
          rpcDecisions.single.ruleId,
          'ws::${ActionClass.fileDelete.wire}',
        );
      },
    );

    test(
      'a failed call records nothing when the op audits by its result or '
      'declares no effect',
      () async {
        final rpcDecisions = <_RpcDecision>[];
        final d = dispatcher(
          rules: [_wsRule(ActionClass.processSpawn, ActionDecision.allow)],
          rpcDecisions: rpcDecisions,
        );
        expect(isError(await call(d, 'thing.failingConditional')), isTrue);
        expect(isError(await call(d, 'thing.failingPlain')), isTrue);
        expect(rpcDecisions, isEmpty);
      },
    );
  });
}
