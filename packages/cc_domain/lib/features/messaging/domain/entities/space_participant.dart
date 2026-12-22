/// A person taking part in a messaging space.
///
/// Each member keeps their own row per space; read state is per
/// conversation (`ConversationReadRepository`), not here. Agents are not
/// participants: each conversation has its own agent.
class SpaceParticipant {
  /// Creates a new [SpaceParticipant].
  SpaceParticipant({
    required this.id,
    required this.spaceId,
    required this.userId,
    required this.role,
    required this.joinedAt,
  }) {
    if (userId.isEmpty) {
      throw ArgumentError('SpaceParticipant userId must not be empty');
    }
  }

  /// Unique identifier.
  final String id;

  /// Parent space identifier.
  final String spaceId;

  /// The participating person.
  final String userId;

  /// Participant role.
  final String role;

  /// When the participant joined.
  final DateTime joinedAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceParticipant &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          spaceId == other.spaceId &&
          userId == other.userId &&
          role == other.role &&
          joinedAt == other.joinedAt;

  @override
  int get hashCode => Object.hash(id, spaceId, userId, role, joinedAt);

  /// Returns a copy with optional overrides.
  SpaceParticipant copyWith({
    String? id,
    String? spaceId,
    String? userId,
    String? role,
    DateTime? joinedAt,
  }) {
    return SpaceParticipant(
      id: id ?? this.id,
      spaceId: spaceId ?? this.spaceId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
