import 'package:cc_domain/cc_domain.dart';
import 'package:cc_remote/retryable_turns.dart';
import 'package:flutter_test/flutter_test.dart';

MessageDto _message(
  String id, {
  String senderId = 'c1',
  String senderType = 'agent',
  String messageType = 'agent_turn',
  Object? metadata,
}) => MessageDto(
  id: id,
  content: '',
  senderId: senderId,
  senderType: senderType,
  messageType: messageType,
  metadata: metadata,
);

void main() {
  const failed = {'error': true};

  test("Retry is offered on the agent's newest turn, when it failed", () {
    expect(
      retryableTurnIds([
        _message('older-failure', metadata: failed),
        _message('newest-failure', metadata: failed),
      ]),
      {'newest-failure'},
    );
  });

  test("the checker's newest failed turn is retried on its own, beside the "
      "agent's", () {
    expect(
      retryableTurnIds([
        _message('agent-failure', metadata: failed),
        _message(
          'checker-failure',
          metadata: const {'error': true, 'run_role': 'checker'},
        ),
      ]),
      {'agent-failure', 'checker-failure'},
    );
  });

  test("a newer checker turn does not replace the agent's failure", () {
    expect(
      retryableTurnIds([
        _message('agent-failure', metadata: failed),
        _message('checker-ok', metadata: const {'run_role': 'checker'}),
      ]),
      {'agent-failure'},
    );
  });

  test('not while the agent is working on a newer turn', () {
    expect(
      retryableTurnIds([
        _message('failure', metadata: failed),
        _message('working', metadata: const {'streamComplete': false}),
      ]),
      isEmpty,
    );
  });

  test('not once the failure was retried', () {
    expect(
      retryableTurnIds([
        _message('failure', metadata: const {'error': true, 'retried': true}),
      ]),
      isEmpty,
    );
  });

  test('what a person says after a failure replaces nothing', () {
    expect(
      retryableTurnIds([
        _message('failure', metadata: failed),
        _message(
          'reply',
          senderId: 'user-1',
          senderType: 'user',
          messageType: 'text',
        ),
      ]),
      {'failure'},
    );
  });
}
