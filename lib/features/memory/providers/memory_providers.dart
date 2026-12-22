import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_domain/core/domain/entities/memory_fact.dart';
import 'package:cc_domain/core/domain/entities/memory_policy.dart';
import 'package:cc_domain/features/memory/domain/entities/memory_domain.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Streams memory facts for a given workspace.
final memoryFactsProvider = StreamProvider.family<List<MemoryFact>, String>((
  ref,
  workspaceId,
) {
  final repo = ref.watch(memoryFactRepositoryProvider);
  return repo.watchByWorkspace(workspaceId);
});

/// Streams memory policies for a given workspace.
final memoryPoliciesProvider =
    StreamProvider.family<List<MemoryPolicy>, String>((ref, workspaceId) {
      final repo = ref.watch(memoryPolicyRepositoryProvider);
      return repo.watchByWorkspace(workspaceId);
    });

/// Streams memory domains for a given workspace.
final memoryDomainsProvider = StreamProvider.family<List<MemoryDomain>, String>(
  (ref, workspaceId) {
    final repo = ref.watch(memoryDomainRepositoryProvider);
    return repo.watchByWorkspace(workspaceId);
  },
);

/// Which kind of record a [MemoryRecordRef] points at.
enum MemoryRecordKind {
  /// A memory fact.
  fact,

  /// A memory policy.
  policy,

  /// An improvement proposal.
  improvement,
}

/// The record a Memory URL has open.
typedef MemoryRecordRef = ({
  String workspaceId,
  MemoryRecordKind kind,
  String id,
});

/// Streams the working memory of one conversation: the notes its runs keep
/// between turns, or null before any were written.
final conversationWorkingMemoryProvider =
    StreamProvider.family<
      AgentWorkingMemory?,
      ({String workspaceId, String conversationId})
    >(
      (ref, key) => ref
          .watch(agentWorkingMemoryRepositoryProvider)
          .watchByConversation(key.workspaceId, key.conversationId),
    );
