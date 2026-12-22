import 'package:cc_domain/features/memory/domain/usecases/promote_facts_to_policy_use_case.dart';
import 'package:cc_domain/testing/fake_memory_repositories.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PromoteFactsToPolicyUseCase', () {
    late FakeMemoryPolicyRepository policyRepo;
    late PromoteFactsToPolicyUseCase useCase;

    setUp(() {
      policyRepo = FakeMemoryPolicyRepository();
      useCase = PromoteFactsToPolicyUseCase(policyRepository: policyRepo);
    });

    test('creates an active policy from the facts', () async {
      final policy = await useCase.execute(
        workspaceId: 'ws1',
        domain: 'test',
        rule: 'Always use snake_case',
        sourceFactIds: ['f1', 'f2'],
      );

      expect(policy.workspaceId, 'ws1');
      expect(policy.domain, 'test');
      expect(policy.rule, 'Always use snake_case');
      expect(policy.sourceFactIds, ['f1', 'f2']);
      expect(policy.active, isTrue);
    });

    test('persists the policy', () async {
      final policy = await useCase.execute(
        workspaceId: 'ws1',
        domain: 'test',
        rule: 'Use descriptive names',
        sourceFactIds: ['f1'],
      );

      final stored = await policyRepo.getById('ws1', policy.id);
      expect(stored, isNotNull);
      expect(stored!.rule, 'Use descriptive names');
    });

    test('generates unique policy ids', () async {
      final p1 = await useCase.execute(
        workspaceId: 'ws1',
        domain: 'test',
        rule: 'Rule 1',
        sourceFactIds: [],
      );
      final p2 = await useCase.execute(
        workspaceId: 'ws1',
        domain: 'test',
        rule: 'Rule 2',
        sourceFactIds: [],
      );

      expect(p1.id, isNot(equals(p2.id)));
    });
  });
}
