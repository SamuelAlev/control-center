import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';

/// A space memory source with no memory in any space: the runs a test
/// dispatches get no memory section.
class NoSpaceMemory implements SpaceMemoryPromptPort {
  /// Creates a [NoSpaceMemory].
  const NoSpaceMemory();

  @override
  Future<String?> promptSectionFor({
    required String workspaceId,
    required String conversationId,
    required String? actingUserId,
  }) async => null;
}
