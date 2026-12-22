import 'package:cc_domain/core/domain/entities/memory_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 5, 22, 12, 0);

  group('MemoryPolicy', () {
    test('constructor creates with required fields', () {
      final policy = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'tech-stack',
        rule: 'Use Drift for all database operations',
        createdAt: now,
        updatedAt: now,
      );

      expect(policy.id, 'p-1');
      expect(policy.workspaceId, 'ws-1');
      expect(policy.domain, 'tech-stack');
      expect(policy.rule, 'Use Drift for all database operations');
      expect(policy.active, isTrue);
      expect(policy.sourceFactIds, isEmpty);
    });

    test('constructor rejects workspaceId not empty', () {
      expect(
        () => MemoryPolicy(
          id: 'p-1',
          workspaceId: '',
          domain: 'process',
          rule: 'test',
          createdAt: now,
          updatedAt: now,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('constructor rejects rule not empty', () {
      expect(
        () => MemoryPolicy(
          id: 'p-1',
          workspaceId: 'ws-1',
          domain: 'process',
          rule: '',
          createdAt: now,
          updatedAt: now,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('copyWith replaces fields', () {
      final policy = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'old rule',
        createdAt: now,
        updatedAt: now,
      );
      final updated = policy.copyWith(rule: 'new rule', active: false);
      expect(updated.rule, 'new rule');
      expect(updated.active, isFalse);
      expect(policy.rule, 'old rule');
    });

    test('equality works correctly', () {
      final a = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'strategy',
        rule: 'rule',
        active: true,
        createdAt: now,
        updatedAt: now,
      );
      final b = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'strategy',
        rule: 'rule',
        active: true,
        createdAt: now,
        updatedAt: now,
      );
      expect(a, equals(b));
    });

    test('hashCode is equal for equal policies', () {
      final a = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        active: true,
        createdAt: now,
        updatedAt: now,
      );
      final b = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        active: true,
        createdAt: now,
        updatedAt: now,
      );
      expect(a.hashCode, equals(b.hashCode));
    });

    test('hashCode differs when active differs', () {
      final a = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        active: true,
        createdAt: now,
        updatedAt: now,
      );
      final b = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        active: false,
        createdAt: now,
        updatedAt: now,
      );
      expect(a.hashCode, isNot(equals(b.hashCode)));
    });

    test('hashCode differs when sourceFactIds differ', () {
      final a = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        sourceFactIds: ['a'],
        createdAt: now,
        updatedAt: now,
      );
      final b = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        sourceFactIds: ['b'],
        createdAt: now,
        updatedAt: now,
      );
      expect(a.hashCode, isNot(equals(b.hashCode)));
    });

    test('equality compares sourceFactIds (list equality)', () {
      final a = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        sourceFactIds: ['a', 'b'],
        createdAt: now,
        updatedAt: now,
      );
      final b = MemoryPolicy(
        id: 'p-1',
        workspaceId: 'ws-1',
        domain: 'security',
        rule: 'rule',
        sourceFactIds: ['a', 'b'],
        createdAt: now,
        updatedAt: now,
      );
      expect(a, equals(b));
    });
  });
}
