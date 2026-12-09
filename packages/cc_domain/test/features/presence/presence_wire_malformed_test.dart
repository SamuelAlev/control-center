import 'package:cc_domain/features/presence/domain/value_objects/participant_presence.dart';
import 'package:cc_domain/features/presence/domain/value_objects/presence_locus.dart';
import 'package:test/test.dart';

/// Presence arrives from clients at cursor cadence. A field of the wrong type
/// reads as absent, exactly like a missing one, instead of throwing.
void main() {
  group('PresenceLocus.fromWire', () {
    test('space: wrong-typed ids read as absent', () {
      expect(
        PresenceLocus.fromWire({'t': 'sp', 'c': 1, 'cv': 2}),
        const SpaceLocus(spaceId: ''),
      );
    });

    test('file: wrong-typed fields read as absent', () {
      expect(
        PresenceLocus.fromWire({'t': 'file', 'r': 1, 'p': 'a.dart', 'l': '3'}),
        const FileLocus(repoId: '', path: 'a.dart'),
      );
    });

    test('pr: a string number reads as absent', () {
      expect(
        PresenceLocus.fromWire({'t': 'pr', 'r': 'o/r', 'n': '7'}),
        const PrLocus(repoFullName: 'o/r', prNumber: 0),
      );
    });

    test('ticket and plan: wrong-typed ids read as absent', () {
      expect(
        PresenceLocus.fromWire({'t': 'tk', 'id': <Object?>[]}),
        const TicketLocus(ticketId: ''),
      );
      expect(
        PresenceLocus.fromWire({'t': 'plan', 'o': 'o1', 'n': 5}),
        const PlanNodeLocus(orchestrationId: 'o1', nodeId: ''),
      );
    });

    test('a wrong-typed tag is not a locus', () {
      expect(PresenceLocus.fromWire({'t': 1}), isNull);
    });
  });

  test('SoftClaim.fromWire reads wrong-typed fields as absent', () {
    expect(
      SoftClaim.fromWire({'t': 3, 'id': 'tk-1'}),
      const SoftClaim(entityType: '', entityId: 'tk-1'),
    );
  });
}
