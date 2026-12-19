import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:control_center/shared/widgets/composer/voice/dictation_span.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ComposerTextController controller;
  late DictationSpan span;

  setUp(() {
    controller = ComposerTextController(text: 'Fix the bug')
      ..selection = const TextSelection.collapsed(offset: 11);
    span = DictationSpan(() => controller);
  });

  tearDown(() => controller.dispose());

  test('each update replaces the span in place and the caret follows', () {
    span.splice('and add');
    expect(controller.text, 'Fix the bug and add');
    span.splice('and add a test');
    expect(controller.text, 'Fix the bug and add a test');
    expect(controller.selection.baseOffset, controller.text.length);
    expect(controller.pendingRange, (start: 11, end: 26));
  });

  test('a caret the person moved elsewhere stays where they put it', () {
    span.splice('and add');
    controller.selection = const TextSelection.collapsed(offset: 3);
    span.splice('and add a test');
    expect(controller.selection.baseOffset, 3);
    expect(controller.text, 'Fix the bug and add a test');
  });

  test('text after the span keeps a caret placed in it', () {
    controller
      ..text = 'Fix  now'
      ..selection = const TextSelection.collapsed(offset: 4);
    span.splice('it');
    controller.selection = const TextSelection.collapsed(offset: 8);
    span.splice('it properly');
    expect(controller.text, 'Fix it properly now');
    // Still between the same two letters of "now".
    expect(controller.selection.baseOffset, 17);
  });

  test('an empty update withdraws the words, and reset lets go', () {
    span.splice('and add');
    span.splice('');
    expect(controller.text, 'Fix the bug');
    expect(span.isActive, isTrue);
    span.splice('and ship');
    span.reset();
    expect(span.isActive, isFalse);
    expect(controller.pendingRange, isNull);
    expect(controller.text, 'Fix the bug and ship');
  });
}
