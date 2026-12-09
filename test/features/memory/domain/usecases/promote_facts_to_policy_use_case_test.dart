import 'package:cc_domain/core/domain/entities/memory_access_grant.dart';
import 'package:cc_domain/core/domain/services/memory_access_policy.dart';
import 'package:cc_domain/core/domain/value_objects/agent_role.dart';
import 'package:cc_domain/core/domain/value_objects/memory_permission.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_access_grant_repository.dart';
import 'package:cc_domain/features/memory/domain/usecases/promote_facts_to_policy_use_case.dart';
import 'package:cc_domain/testing/fake_memory_repositories.dart';
import 'package:flutter_test/flutter_test.dart';

/// Simple fake grant repository for testing.
class _FakeMemoryAccessGrantRepository implements MemoryAccessGrantRepository {
  final List<MemoryAccessGrant> _grants = [];

  void seed(List<MemoryAccessGrant> grants) => _grants.addAll(grants);

  @override
  Future<List<MemoryAccessGrant>> getByWorkspace(String workspaceId) async =>
      _grants.where((g) => g.workspaceId == workspaceId).toList();

  @override
  Stream<List<MemoryAccessGrant>> watchByWorkspace(String workspaceId) async* {
    yield _grants.where((g) => g.workspaceId == workspaceId).toList();
  }

  @override
  Future<void> upsert(MemoryAccessGrant grant) async {
    final idx = _grants.indexWhere(
      (g) =>
          g.workspaceId == grant.workspaceId &&
          g.agentRole == grant.agentRole &&
          g.memoryDomain == grant.memoryDomain,
    );
    if (idx >= 0) {
      _grants[idx] = grant;
    } else {
      _grants.add(grant);
    }
  }

  @override
  Future<void> upsertAll(List<MemoryAccessGrant> grants) async {
    for (final g in grants) {
      await upsert(g);
    }
  }
}

void main() {
  group('PromoteFactsToPolicyUseCase', () {
    late FakeMemoryPolicyRepository policyRepo;
    late _FakeMemoryAccessGrantRepository grantRepo;
    late MemoryAccessPolicy accessPolicy;
    late PromoteFactsToPolicyUseCase useCase;

    setUp(() {
      policyRepo = FakeMemoryPolicyRepository();
      grantRepo = _FakeMemoryAccessGrantRepository();
      accessPolicy = const MemoryAccessPolicy();
      useCase = PromoteFactsToPolicyUseCase(
        policyRepository: policyRepo,
        grantRepository: grantRepo,
        accessPolicy: accessPolicy,
      );
    });

    group('execute', () {
      test(
        'creates policy when author has write access',
        timeout: const Timeout.factor(2),
        () async {
          grantRepo.seed([
            MemoryAccessGrant(
              workspaceId: 'ws1',
              agentRole: AgentRole.coder,
              memoryDomain: 'test',
              permission: MemoryPermission.write,
            ),
          ]);

          final policy = await useCase.execute(
            workspaceId: 'ws1',
            domain: 'test',
            rule: 'Always use snake_case',
            sourceFactIds: ['f1', 'f2'],
            authorRole: AgentRole.coder,
          );

          expect(policy, isNotNull);
          expect(policy!.workspaceId, 'ws1');
          expect(policy.domain, 'test');
          expect(policy.rule, 'Always use snake_case');
          expect(policy.sourceFactIds, ['f1', 'f2']);
          expect(policy.requiredRole, AgentRole.coder);
          expect(policy.active, isTrue);
        },
      );

      test(
        'throws when author lacks write access',
        timeout: const Timeout.factor(2),
        () async {
          grantRepo.seed([
            MemoryAccessGrant(
              workspaceId: 'ws1',
              agentRole: AgentRole.coder,
              memoryDomain: 'test',
              permission: MemoryPermission.read,
            ),
          ]);

          expect(
            () => useCase.execute(
              workspaceId: 'ws1',
              domain: 'test',
              rule: 'rule',
              sourceFactIds: [],
              authorRole: AgentRole.coder,
            ),
            throwsA(isA<InsufficientMemoryPermission>()),
          );
        },
      );

      test(
        'throws when no grant exists for author',
        timeout: const Timeout.factor(2),
        () async {
          // No grants seeded
          expect(
            () => useCase.execute(
              workspaceId: 'ws1',
              domain: 'test',
              rule: 'rule',
              sourceFactIds: [],
              authorRole: AgentRole.coder,
            ),
            throwsA(isA<InsufficientMemoryPermission>()),
          );
        },
      );

      test(
        'persists policy to repository',
        timeout: const Timeout.factor(2),
        () async {
          grantRepo.seed([
            MemoryAccessGrant(
              workspaceId: 'ws1',
              agentRole: AgentRole.coder,
              memoryDomain: 'test',
              permission: MemoryPermission.write,
            ),
          ]);

          final policy = await useCase.execute(
            workspaceId: 'ws1',
            domain: 'test',
            rule: 'Use descriptive names',
            sourceFactIds: ['f1'],
            authorRole: AgentRole.coder,
          );

          final stored = await policyRepo.getById('ws1', policy!.id);
          expect(stored, isNotNull);
          expect(stored!.rule, 'Use descriptive names');
        },
      );

      test(
        'generates unique policy ids',
        timeout: const Timeout.factor(2),
        () async {
          grantRepo.seed([
            MemoryAccessGrant(
              workspaceId: 'ws1',
              agentRole: AgentRole.coder,
              memoryDomain: 'test',
              permission: MemoryPermission.write,
            ),
          ]);

          final p1 = await useCase.execute(
            workspaceId: 'ws1',
            domain: 'test',
            rule: 'Rule 1',
            sourceFactIds: [],
            authorRole: AgentRole.coder,
          );
          final p2 = await useCase.execute(
            workspaceId: 'ws1',
            domain: 'test',
            rule: 'Rule 2',
            sourceFactIds: [],
            authorRole: AgentRole.coder,
          );

          expect(p1!.id, isNot(equals(p2!.id)));
        },
      );
    });
  });
}
