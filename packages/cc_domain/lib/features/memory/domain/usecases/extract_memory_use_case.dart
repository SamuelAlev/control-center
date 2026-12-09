import 'package:cc_domain/core/domain/value_objects/agent_role.dart';
import 'package:cc_domain/features/memory/domain/services/fact_extraction.dart';
import 'package:cc_domain/features/memory/domain/usecases/record_memory_fact_use_case.dart';
import 'package:cc_domain/features/memory/domain/value_objects/memory_type.dart';
import 'package:cc_domain/features/memory/domain/value_objects/memory_veracity.dart';

/// Passive fact extraction: turns free-text agent/user conversation into typed
/// memory facts without an explicit `propose_fact` call. Recorded through the shared writer so the
/// extracted facts get the same typing/veracity/conflict treatment.
class ExtractMemoryUseCase {
  /// Creates an [ExtractMemoryUseCase].
  const ExtractMemoryUseCase({
    required this._extractor,
    required this._recordFact,
  });

  final MemoryExtractor _extractor;
  final RecordMemoryFactUseCase _recordFact;

  /// Extracts and records facts from [text]. Returns the number of facts
  /// recorded (created or deduped). Best-effort: never throws.
  Future<int> extractAndRecord({
    required String workspaceId,
    required String text,
    String? authoredByAgentId,
    AgentRole authorRole = AgentRole.general,
  }) async {
    ExtractionResult result;
    try {
      result = await _extractor.extract(text);
    } on Object {
      return 0;
    }
    if (result.isEmpty) {
      return 0;
    }
    var recorded = 0;
    for (final item in result.toTypedItems()) {
      try {
        final outcome = await _recordFact.record(
          workspaceId: workspaceId,
          domain: _domainFor(item.type),
          topic: _topicFor(item.type),
          content: item.content,
          confidence: 0.7,
          authoredByAgentId: authoredByAgentId,
          authorRole: authorRole,
          memoryType: item.type,
          veracity: MemoryVeracity.inferred,
        );
        if (outcome != null) {
          recorded++;
        }
      } on Object {
        // Skip the individual item; keep extracting the rest.
      }
    }
    return recorded;
  }

  String _domainFor(MemoryType type) => switch (type) {
    MemoryType.preference => 'preferences',
    MemoryType.instruction => 'instructions',
    MemoryType.event => 'timeline',
    MemoryType.fact ||
    MemoryType.decision ||
    MemoryType.commitment ||
    MemoryType.goal ||
    MemoryType.relationship ||
    MemoryType.context ||
    MemoryType.learning ||
    MemoryType.observation ||
    MemoryType.error ||
    MemoryType.artifact ||
    MemoryType.request ||
    MemoryType.unknown => 'extracted',
  };

  String _topicFor(MemoryType type) => switch (type) {
    MemoryType.preference => 'user preferences',
    MemoryType.instruction => 'standing instructions',
    MemoryType.event => 'timeline',
    MemoryType.fact ||
    MemoryType.decision ||
    MemoryType.commitment ||
    MemoryType.goal ||
    MemoryType.relationship ||
    MemoryType.context ||
    MemoryType.learning ||
    MemoryType.observation ||
    MemoryType.error ||
    MemoryType.artifact ||
    MemoryType.request ||
    MemoryType.unknown => 'extracted facts',
  };
}
