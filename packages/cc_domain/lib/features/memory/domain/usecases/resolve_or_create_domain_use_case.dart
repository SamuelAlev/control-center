import 'package:cc_domain/features/memory/domain/entities/memory_domain.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/value_objects/memory_domain_scope.dart';
import 'package:uuid/uuid.dart';

/// Resolves a domain input string to an existing [MemoryDomain] or creates a
/// new one. Every run of the workspace may read and write every domain.
class ResolveOrCreateDomainUseCase {
  /// Creates a [ResolveOrCreateDomainUseCase].
  ResolveOrCreateDomainUseCase({required this._domainRepository});

  final MemoryDomainRepository _domainRepository;
  final _uuid = const Uuid();

  /// Resolves [domainInput] to an existing domain or creates a new one.
  ///
  /// When [repoSlug] is given the domain is scoped to that repo and stored
  /// under a `repo:<repoSlug>/<name>` slug; otherwise it is workspace-wide.
  /// The two are independent domains — recording into `architecture` for a repo
  /// never touches the workspace-wide `architecture`.
  ///
  /// [domainInput] may itself already be qualified (an agent echoing a slug
  /// back from `list_memory_domains`); its own scope is then replaced by
  /// [repoSlug], so the caller's repo always wins and a slug cannot accumulate
  /// two prefixes.
  ///
  /// Returns the resolved or created [MemoryDomain].
  Future<MemoryDomain> execute({
    required String workspaceId,
    required String domainInput,
    String? domainLabel,
    String? domainDescription,
    String? repoSlug,
  }) async {
    final effectiveRepo =
        repoSlug ?? MemoryDomainScope.parse(domainInput.trim()).repoSlug;
    final slug = MemoryDomainScope.qualify(
      domainInput: domainInput,
      repoSlug: effectiveRepo,
    );
    final existing = await _domainRepository.findByName(workspaceId, slug);
    if (existing != null) {
      return existing;
    }

    final now = DateTime.now();
    final domain = MemoryDomain(
      id: _uuid.v4(),
      workspaceId: workspaceId,
      name: slug,
      // The label stays the BARE human name; the repo is shown as its own chip
      // rather than baked into the text, so the same domain reads identically
      // whichever repo it belongs to.
      label: domainLabel ?? MemoryDomainScope.parse(domainInput.trim()).name,
      description: domainDescription,
      createdAt: now,
    );

    await _domainRepository.upsert(domain);
    return domain;
  }
}
