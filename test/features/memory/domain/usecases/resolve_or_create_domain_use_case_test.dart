import 'dart:async';

import 'package:cc_domain/features/memory/domain/entities/memory_domain.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/usecases/resolve_or_create_domain_use_case.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeMemoryDomainRepository implements MemoryDomainRepository {
  final List<MemoryDomain> _domains = [];

  void seed(List<MemoryDomain> domains) => _domains.addAll(domains);

  @override
  Stream<List<MemoryDomain>> watchByWorkspace(String workspaceId) async* {
    yield _domains.where((d) => d.workspaceId == workspaceId).toList();
  }

  @override
  Future<List<MemoryDomain>> getByWorkspace(String workspaceId) async =>
      _domains.where((d) => d.workspaceId == workspaceId).toList();

  @override
  Future<MemoryDomain?> findByName(String workspaceId, String name) async =>
      _domains
          .where((d) => d.workspaceId == workspaceId && d.name == name)
          .firstOrNull;

  @override
  Future<void> upsert(MemoryDomain domain) async {
    final idx = _domains.indexWhere((d) => d.id == domain.id);
    if (idx >= 0) {
      _domains[idx] = domain;
    } else {
      _domains.add(domain);
    }
  }
}

void main() {
  group('ResolveOrCreateDomainUseCase', () {
    late _FakeMemoryDomainRepository domainRepo;
    late ResolveOrCreateDomainUseCase useCase;

    setUp(() {
      domainRepo = _FakeMemoryDomainRepository();
      useCase = ResolveOrCreateDomainUseCase(domainRepository: domainRepo);
    });

    test(
      'returns existing domain when slug matches',
      timeout: const Timeout.factor(2),
      () async {
        final existing = MemoryDomain(
          id: 'd1',
          workspaceId: 'ws1',
          name: 'codebase',
          label: 'Codebase',
          createdAt: DateTime(2025),
        );
        domainRepo.seed([existing]);

        final result = await useCase.execute(
          workspaceId: 'ws1',
          domainInput: 'codebase',
        );

        expect(result.id, 'd1');
        expect(result.name, 'codebase');
      },
    );

    test(
      'returns existing domain regardless of input casing',
      timeout: const Timeout.factor(2),
      () async {
        final existing = MemoryDomain(
          id: 'd1',
          workspaceId: 'ws1',
          name: 'codebase',
          label: 'Codebase',
          createdAt: DateTime(2025),
        );
        domainRepo.seed([existing]);

        final result = await useCase.execute(
          workspaceId: 'ws1',
          domainInput: 'CODEBASE',
        );

        expect(result.id, 'd1');
      },
    );

    test(
      'creates new domain when none exists',
      timeout: const Timeout.factor(2),
      () async {
        final result = await useCase.execute(
          workspaceId: 'ws1',
          domainInput: 'Preferences',
          domainLabel: 'User Preferences',
          domainDescription: 'User preference settings',
        );

        expect(result.workspaceId, 'ws1');
        expect(result.name, 'preferences');
        expect(result.label, 'User Preferences');
        expect(result.description, 'User preference settings');
      },
    );

    test(
      'slugifies domain input for name',
      timeout: const Timeout.factor(2),
      () async {
        final result = await useCase.execute(
          workspaceId: 'ws1',
          domainInput: '  My Custom Domain!  ',
        );

        expect(result.name, 'my-custom-domain');
      },
    );

    test(
      'uses domain input as label when no label provided',
      timeout: const Timeout.factor(2),
      () async {
        final result = await useCase.execute(
          workspaceId: 'ws1',
          domainInput: 'My Domain',
        );

        expect(result.label, 'My Domain');
      },
    );

    test(
      'persists new domain to repository',
      timeout: const Timeout.factor(2),
      () async {
        await useCase.execute(workspaceId: 'ws1', domainInput: 'test-domain');

        final found = await domainRepo.findByName('ws1', 'test-domain');
        expect(found, isNotNull);
        expect(found!.name, 'test-domain');
      },
    );

    group('_slugify', () {
      test('lowercases input', timeout: const Timeout.factor(2), () async {
        final result = await useCase.execute(
          workspaceId: 'ws1',
          domainInput: 'CODEBASE',
        );
        expect(result.name, 'codebase');
      });

      test(
        'replaces spaces with hyphens',
        timeout: const Timeout.factor(2),
        () async {
          final result = await useCase.execute(
            workspaceId: 'ws1',
            domainInput: 'my code domain',
          );
          expect(result.name, 'my-code-domain');
        },
      );

      test(
        'removes underscores from input',
        timeout: const Timeout.factor(2),
        () async {
          final result = await useCase.execute(
            workspaceId: 'ws1',
            domainInput: 'my_code_domain',
          );
          // Underscores are removed in the first sanitization step before
          // the whitespace-to-hyphen step runs.
          expect(result.name, 'mycodedomain');
        },
      );

      test(
        'removes special characters',
        timeout: const Timeout.factor(2),
        () async {
          final result = await useCase.execute(
            workspaceId: 'ws1',
            domainInput: 'domain@#\$!',
          );
          expect(result.name, 'domain');
        },
      );

      test(
        'collapses multiple hyphens',
        timeout: const Timeout.factor(2),
        () async {
          final result = await useCase.execute(
            workspaceId: 'ws1',
            domainInput: 'a---b',
          );
          expect(result.name, 'a-b');
        },
      );

      test(
        'strips leading and trailing hyphens',
        timeout: const Timeout.factor(2),
        () async {
          final result = await useCase.execute(
            workspaceId: 'ws1',
            domainInput: ' -hello- ',
          );
          expect(result.name, 'hello');
        },
      );

      test(
        'handles already-slugified input',
        timeout: const Timeout.factor(2),
        () async {
          final result = await useCase.execute(
            workspaceId: 'ws1',
            domainInput: 'my-code-base',
          );
          expect(result.name, 'my-code-base');
        },
      );
    });
  });
}
