import 'package:cc_domain/core/domain/entities/memory_policy.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_policy_repository.dart';
import 'package:uuid/uuid.dart';

/// Promotes a set of facts into a formal memory policy. A policy applies to
/// every run of the workspace.
class PromoteFactsToPolicyUseCase {
  /// Creates a [PromoteFactsToPolicyUseCase].
  PromoteFactsToPolicyUseCase({required this._policyRepository});

  final MemoryPolicyRepository _policyRepository;
  final _uuid = const Uuid();

  /// Promotes a group of facts into a single [MemoryPolicy] and returns it.
  Future<MemoryPolicy> execute({
    required String workspaceId,
    required String domain,
    required String rule,
    required List<String> sourceFactIds,
  }) async {
    final now = DateTime.now();
    final policy = MemoryPolicy(
      id: _uuid.v4(),
      workspaceId: workspaceId,
      domain: domain,
      rule: rule,
      sourceFactIds: sourceFactIds,
      active: true,
      createdAt: now,
      updatedAt: now,
    );

    await _policyRepository.upsert(policy);
    return policy;
  }
}
