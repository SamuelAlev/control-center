import 'dart:convert';

import 'package:cc_domain/core/domain/entities/memory_policy.dart';
import 'package:cc_domain/features/memory/domain/entities/memory_domain.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_policy_repository.dart';
import 'package:cc_domain/features/memory/domain/services/memory_repo_scope_resolver.dart';
import 'package:cc_domain/features/memory/domain/usecases/promote_facts_to_policy_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/resolve_or_create_domain_use_case.dart';
import 'package:cc_domain/testing/fake_repo_repository.dart';
import 'package:cc_mcp/src/tools/propose_policy_tool.dart';
import 'package:test/test.dart';

// Dummy repos — never called, only satisfy constructor types.
class _P implements MemoryPolicyRepository {
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _M implements MemoryDomainRepository {
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _FakePromoteFactsToPolicyUseCase extends PromoteFactsToPolicyUseCase {
  _FakePromoteFactsToPolicyUseCase() : super(policyRepository: _P());

  MemoryPolicy? _nextResult;
  String? lastWorkspaceId;
  String? lastDomain;
  String? lastRule;
  List<String>? lastSourceFactIds;

  void stub(MemoryPolicy result) => _nextResult = result;

  @override
  Future<MemoryPolicy> execute({
    required String workspaceId,
    required String domain,
    required String rule,
    required List<String> sourceFactIds,
  }) async {
    lastWorkspaceId = workspaceId;
    lastDomain = domain;
    lastRule = rule;
    lastSourceFactIds = sourceFactIds;
    return _nextResult!;
  }
}

class _FakeResolveOrCreateDomainUseCase extends ResolveOrCreateDomainUseCase {
  _FakeResolveOrCreateDomainUseCase() : super(domainRepository: _M());

  MemoryDomain? _nextResult;
  String? lastWorkspaceId;
  String? lastDomainInput;
  String? lastDomainLabel;
  String? lastDomainDescription;
  String? lastRepoSlug;

  void stub(MemoryDomain result) => _nextResult = result;

  @override
  Future<MemoryDomain> execute({
    required String workspaceId,
    required String domainInput,
    String? domainLabel,
    String? domainDescription,
    String? repoSlug,
  }) async {
    lastWorkspaceId = workspaceId;
    lastDomainInput = domainInput;
    lastDomainLabel = domainLabel;
    lastDomainDescription = domainDescription;
    lastRepoSlug = repoSlug;
    return _nextResult!;
  }
}

MemoryPolicy _makePolicy({String id = 'pol_1', String domain = 'auth-flow'}) {
  final now = DateTime.now();
  return MemoryPolicy(
    id: id,
    workspaceId: 'ws_1',
    domain: domain,
    rule: 'All tokens MUST be rotated.',
    sourceFactIds: const ['fact_a', 'fact_b'],
    active: true,
    createdAt: now,
    updatedAt: now,
  );
}

MemoryDomain _makeDomain({String id = 'dom_1', String name = 'auth-flow'}) {
  return MemoryDomain(
    id: id,
    workspaceId: 'ws_1',
    name: name,
    label: 'Auth Flow',
    description: 'Authentication policies',
    createdAt: DateTime.now(),
  );
}

void main() {
  late _FakePromoteFactsToPolicyUseCase useCase;
  late _FakeResolveOrCreateDomainUseCase resolveDomainUseCase;
  late ProposePolicyTool tool;

  setUp(() {
    useCase = _FakePromoteFactsToPolicyUseCase();
    resolveDomainUseCase = _FakeResolveOrCreateDomainUseCase();
    tool = ProposePolicyTool(
      useCase: useCase,
      resolveDomainUseCase: resolveDomainUseCase,
      repoScope: MemoryRepoScopeResolver(FakeRepoRepository()),
    );
  });

  group('ProposePolicyTool', () {
    test('tool metadata', () {
      expect(tool.name, 'propose_policy');
      expect(tool.description, contains('Stores a policy'));
      expect(tool.inputSchema['type'], 'object');
      expect(tool.inputSchema['required'], ['workspace_id', 'domain', 'rule']);
    });

    group('argument validation', () {
      test('rejects missing workspace_id', () async {
        final result = await tool.run({'domain': 'auth', 'rule': 'Do X'});
        expect(result.isError, isTrue);
        expect(
          result.content.first.text,
          contains('Missing or invalid argument: workspace_id'),
        );
      });

      test('rejects workspace_id as non-string', () async {
        final result = await tool.run({
          'workspace_id': 123,
          'domain': 'auth',
          'rule': 'Do X',
        });
        expect(result.isError, isTrue);
        expect(
          result.content.first.text,
          contains('Missing or invalid argument: workspace_id'),
        );
      });

      test('rejects missing domain', () async {
        final result = await tool.run({'workspace_id': 'ws_1', 'rule': 'Do X'});
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('Missing domain'));
      });

      test('rejects empty domain string', () async {
        final result = await tool.run({
          'workspace_id': 'ws_1',
          'domain': '',
          'rule': 'Do X',
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('Missing domain'));
      });

      test('rejects domain as non-string', () async {
        final result = await tool.run({
          'workspace_id': 'ws_1',
          'domain': 42,
          'rule': 'Do X',
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('Missing domain'));
      });

      test('rejects missing rule', () async {
        final result = await tool.run({
          'workspace_id': 'ws_1',
          'domain': 'auth',
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('Missing rule'));
      });

      test('rejects rule as non-string', () async {
        final result = await tool.run({
          'workspace_id': 'ws_1',
          'domain': 'auth',
          'rule': 123,
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('Missing rule'));
      });
    });

    group('success', () {
      test('resolves domain, promotes policy, returns JSON', () async {
        final domain = _makeDomain(name: 'auth-flow');
        final policy = _makePolicy(id: 'pol_abc', domain: 'auth-flow');
        resolveDomainUseCase.stub(domain);
        useCase.stub(policy);

        final result = await tool.run({
          'workspace_id': 'ws_1',
          'domain': 'auth-flow',
          'rule': 'All tokens MUST be rotated.',
          'source_fact_ids': ['fact_a', 'fact_b'],
        });

        expect(result.isError, isFalse);
        final parsed =
            jsonDecode(result.content.first.text) as Map<String, dynamic>;
        expect(parsed['policy_id'], 'pol_abc');
        expect(parsed['domain'], 'auth-flow');
        expect(parsed['status'], 'created');
      });

      test('passes all fields to resolve domain use case', () async {
        final domain = _makeDomain();
        final policy = _makePolicy();
        resolveDomainUseCase.stub(domain);
        useCase.stub(policy);

        await tool.run({
          'workspace_id': 'ws_1',
          'domain': 'auth-flow',
          'domain_label': 'Auth Rules',
          'domain_description': 'All auth policies',
          'rule': 'All tokens MUST be rotated.',
        });

        expect(resolveDomainUseCase.lastWorkspaceId, 'ws_1');
        expect(resolveDomainUseCase.lastDomainInput, 'auth-flow');
        expect(resolveDomainUseCase.lastDomainLabel, 'Auth Rules');
        expect(resolveDomainUseCase.lastDomainDescription, 'All auth policies');
      });

      test('passes all fields to promote use case', () async {
        final domain = _makeDomain();
        final policy = _makePolicy();
        resolveDomainUseCase.stub(domain);
        useCase.stub(policy);

        await tool.run({
          'workspace_id': 'ws_1',
          'domain': 'auth-flow',
          'rule': 'All tokens MUST be rotated.',
          'source_fact_ids': ['fact_a'],
        });

        expect(useCase.lastWorkspaceId, 'ws_1');
        expect(useCase.lastDomain, domain.name);
        expect(useCase.lastRule, 'All tokens MUST be rotated.');
        expect(useCase.lastSourceFactIds, ['fact_a']);
      });

      test('defaults source_fact_ids to empty list when absent', () async {
        final domain = _makeDomain();
        final policy = _makePolicy();
        resolveDomainUseCase.stub(domain);
        useCase.stub(policy);

        await tool.run({
          'workspace_id': 'ws_1',
          'domain': 'auth-flow',
          'rule': 'All tokens MUST be rotated.',
        });

        expect(useCase.lastSourceFactIds, isEmpty);
      });
    });
  });
}
