/// A conversation's working memory (its notes, `get_my_notes` /
/// `update_my_notes`), serialized as a string blob.
class AgentWorkingMemory {
  /// Creates a new [AgentWorkingMemory].
  AgentWorkingMemory({
    required this.id,
    required this.workspaceId,
    required this.conversationId,
    required this.content,
    required this.updatedAt,
  }) {
    if (conversationId.isEmpty) {
      throw ArgumentError(
        'AgentWorkingMemory conversationId must not be empty',
      );
    }
    if (workspaceId.isEmpty) {
      throw ArgumentError('AgentWorkingMemory workspaceId must not be empty');
    }
  }

  /// Unique identifier.
  final String id;

  /// Id of the workspace this memory belongs to.
  final String workspaceId;

  /// Id of the conversation this memory belongs to.
  final String conversationId;

  /// Serialized working memory content blob.
  final String content;

  /// When the content was last updated.
  final DateTime updatedAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AgentWorkingMemory &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          conversationId == other.conversationId &&
          content == other.content &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      Object.hash(id, workspaceId, conversationId, content, updatedAt);

  /// Returns a copy with optional field overrides.
  AgentWorkingMemory copyWith({
    String? id,
    String? workspaceId,
    String? conversationId,
    String? content,
    DateTime? updatedAt,
  }) {
    return AgentWorkingMemory(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      conversationId: conversationId ?? this.conversationId,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
