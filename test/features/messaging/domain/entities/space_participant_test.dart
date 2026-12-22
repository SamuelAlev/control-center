import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2025, 1, 15);

  SpaceParticipant createParticipant({
    String id = 'cp-1',
    String spaceId = 'ch-1',
    String userId = 'user-1',
    String role = 'member',
    DateTime? joinedAt,
  }) {
    return SpaceParticipant(
      id: id,
      spaceId: spaceId,
      userId: userId,
      role: role,
      joinedAt: joinedAt ?? now,
    );
  }

  group('SpaceParticipant constructor', () {
    test('creates participant with required fields', () {
      final p = createParticipant();
      expect(p.id, 'cp-1');
      expect(p.spaceId, 'ch-1');
      expect(p.userId, 'user-1');
      expect(p.role, 'member');
      expect(p.joinedAt, now);
    });

    test('throws ArgumentError for an empty userId', () {
      expect(
        () => SpaceParticipant(
          id: '1',
          spaceId: 'ch-1',
          userId: '',
          role: 'member',
          joinedAt: now,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('SpaceParticipant == and hashCode', () {
    test('identical participants are equal', () {
      final a = createParticipant();
      final b = createParticipant();
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('different id makes unequal', () {
      expect(createParticipant(id: 'a'), isNot(equals(createParticipant())));
    });

    test('different spaceId makes unequal', () {
      expect(
        createParticipant(spaceId: 'ch-2'),
        isNot(equals(createParticipant())),
      );
    });

    test('different userId makes unequal', () {
      expect(
        createParticipant(userId: 'user-2'),
        isNot(equals(createParticipant())),
      );
    });

    test('different role makes unequal', () {
      expect(
        createParticipant(role: 'admin'),
        isNot(equals(createParticipant())),
      );
    });
  });

  group('SpaceParticipant copyWith', () {
    test('returns new instance with updated role', () {
      final updated = createParticipant().copyWith(role: 'admin');
      expect(updated.role, 'admin');
      expect(updated.id, 'cp-1');
    });

    test('returns new instance with updated userId', () {
      final updated = createParticipant().copyWith(userId: 'user-2');
      expect(updated.userId, 'user-2');
    });

    test('copyWith without changes returns equal participant', () {
      final p = createParticipant();
      expect(p.copyWith(), equals(p));
    });
  });
}
