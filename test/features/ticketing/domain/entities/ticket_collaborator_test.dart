import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final ts = DateTime(2025, 1, 1);

  TicketCollaborator make({
    String id = 'c1',
    String ticketId = 't1',
    String userId = 'user-1',
    TicketCollaboratorRole role = TicketCollaboratorRole.collaborator,
  }) {
    return TicketCollaborator(
      id: id,
      ticketId: ticketId,
      userId: userId,
      role: role,
      joinedAt: ts,
    );
  }

  group('TicketCollaborator', () {
    test('creates with required fields', () {
      final c = make();
      expect(c.id, 'c1');
      expect(c.ticketId, 't1');
      expect(c.userId, 'user-1');
      expect(c.role, TicketCollaboratorRole.collaborator);
      expect(c.joinedAt, ts);
    });

    test('rejects an empty userId', () {
      expect(() => make(userId: ''), throwsA(isA<ArgumentError>()));
    });

    test('equality based on id, ticketId, userId, role', () {
      final a = make(
        id: 'x',
        ticketId: 't',
        userId: 'a',
        role: TicketCollaboratorRole.assignee,
      );
      final b = make(
        id: 'x',
        ticketId: 't',
        userId: 'a',
        role: TicketCollaboratorRole.assignee,
      );
      expect(a, equals(b));
    });

    test('inequality when fields differ', () {
      final base = make(id: 'x');
      expect(base, isNot(equals(make(id: 'y'))));
      expect(base, isNot(equals(make(ticketId: 'other'))));
      expect(base, isNot(equals(make(userId: 'other'))));
      expect(base, isNot(equals(make(role: TicketCollaboratorRole.reviewer))));
    });

    test('hashCode consistent with equality', () {
      final a = make(id: 'x', ticketId: 't', userId: 'a');
      final b = make(id: 'x', ticketId: 't', userId: 'a');
      expect(a.hashCode, b.hashCode);
    });

    test('joinedAt difference does not affect equality', () {
      final a = TicketCollaborator(
        id: 'c',
        ticketId: 't',
        userId: 'a',
        joinedAt: DateTime(2025, 1, 1),
      );
      final b = TicketCollaborator(
        id: 'c',
        ticketId: 't',
        userId: 'a',
        joinedAt: DateTime(2025, 12, 31),
      );
      expect(a, equals(b));
    });
  });

  group('TicketCollaboratorRole', () {
    test('has expected values', () {
      expect(TicketCollaboratorRole.values, [
        TicketCollaboratorRole.assignee,
        TicketCollaboratorRole.collaborator,
        TicketCollaboratorRole.reviewer,
      ]);
    });

    group('fromStorage', () {
      test('maps canonical names', () {
        for (final r in TicketCollaboratorRole.values) {
          expect(TicketCollaboratorRole.fromStorage(r.name), r);
        }
      });

      test('returns collaborator for null', () {
        expect(
          TicketCollaboratorRole.fromStorage(null),
          TicketCollaboratorRole.collaborator,
        );
      });

      test('throws on an unknown role string', () {
        // A corrupt role must surface, not silently downgrade to collaborator
        // (which could grant wrong permissions).
        expect(
          () => TicketCollaboratorRole.fromStorage('unknown'),
          throwsArgumentError,
        );
      });
    });

    group('toStorageString', () {
      test('returns enum name', () {
        expect(TicketCollaboratorRole.assignee.toStorageString(), 'assignee');
        expect(
          TicketCollaboratorRole.collaborator.toStorageString(),
          'collaborator',
        );
        expect(TicketCollaboratorRole.reviewer.toStorageString(), 'reviewer');
      });

      test('round-trips through fromStorage', () {
        for (final r in TicketCollaboratorRole.values) {
          expect(TicketCollaboratorRole.fromStorage(r.toStorageString()), r);
        }
      });
    });
  });
}
