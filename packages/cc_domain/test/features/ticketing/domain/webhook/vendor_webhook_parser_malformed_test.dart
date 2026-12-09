import 'package:cc_domain/features/ticketing/domain/webhook/vendor_webhook_payload.dart';
import 'package:test/test.dart';

/// A signed delivery can still carry a field of an unexpected type. The parser
/// promises an empty or partial result, never a throw out of the handler.
void main() {
  const parser = VendorWebhookParser();

  test('github: a wrong-typed id is not actionable', () {
    final result = parser.parse('github', {
      'action': 7,
      'issue': {'number': '12', 'title': 'x'},
    }, deliveryId: 'd1');
    expect(result.deltas, isEmpty);
    expect(result.eventType, isNull);
  });

  test('github: wrong-typed optional fields read as absent', () {
    final result = parser.parse('github', {
      'action': 'edited',
      'issue': {
        'number': 12,
        'title': 3,
        'body': {'type': 'doc'},
        'html_url': false,
        'state': 1,
        'labels': 'bug',
        'updated_at': 5,
      },
    });
    final delta = result.deltas.single;
    expect(delta.externalId, '12');
    expect(delta.title, isNull);
    expect(delta.description, isNull);
    expect(delta.url, isNull);
    expect(delta.rawStatus, 'open');
    expect(delta.labels, isEmpty);
  });

  test('linear: a wrong-typed id is not actionable', () {
    final result = parser.parse('linear', {
      'action': 'update',
      'data': {'id': 42},
    });
    expect(result.deltas, isEmpty);
  });

  test('linear: wrong-typed optional fields read as absent', () {
    final result = parser.parse('linear', {
      'action': 'update',
      'url': 9,
      'data': {
        'id': 'lin-1',
        'identifier': 1,
        'title': ['t'],
        'description': {'x': 1},
        'assigneeId': 2,
        'labels': {'name': 'x'},
      },
    });
    final delta = result.deltas.single;
    expect(delta.externalId, 'lin-1');
    expect(delta.externalKey, isNull);
    expect(delta.url, isNull);
    expect(delta.title, isNull);
    expect(delta.description, isNull);
    expect(delta.assigneeExternalId, isNull);
    expect(delta.labels, isEmpty);
  });

  test('jira: a numeric issue id is not actionable', () {
    final result = parser.parse('jira', {
      'webhookEvent': 'jira:issue_updated',
      'issue': {'id': 10001},
    });
    expect(result.deltas, isEmpty);
    expect(result.eventType, 'jira:issue_updated');
  });

  test('jira: an ADF description and odd field types read as absent', () {
    final result = parser.parse('jira', {
      'webhookEvent': 3,
      'issue': {
        'id': '10001',
        'key': 1,
        'fields': {
          'summary': 2,
          'description': {'type': 'doc', 'content': <Object?>[]},
          'labels': 'x',
        },
      },
    });
    final delta = result.deltas.single;
    expect(delta.externalId, '10001');
    expect(delta.externalKey, isNull);
    expect(delta.title, isNull);
    expect(delta.description, isNull);
    expect(delta.labels, isEmpty);
    expect(delta.deleted, isFalse);
    expect(result.eventType, isNull);
  });
}
