import 'package:control_center/features/pr_review/presentation/widgets/pr_inline_comments/suggestion_blocks.dart';
import 'package:flutter/services.dart' show TextEditingValue, TextSelection;
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('insertSuggestionBlock', () {
    test('inserts into empty text and selects the code inside the fence', () {
      const code = 'const x = 1;';
      final result = insertSuggestionBlock(TextEditingValue.empty, code);

      expect(result.text, '```suggestion\nconst x = 1;\n```');
      expect(result.selection.textInside(result.text), code);
    });

    test('pads with a blank line after prose', () {
      const code = 'final y = 2;';
      final result = insertSuggestionBlock(
        const TextEditingValue(
          text: 'Please rename:',
          selection: TextSelection.collapsed(offset: 14),
        ),
        code,
      );

      expect(result.text, 'Please rename:\n\n```suggestion\nfinal y = 2;\n```');
      expect(result.selection.textInside(result.text), code);
    });

    test('does not double blank lines when prose already ends with newlines', () {
      const code = 'final y = 2;';
      final singleNewline = insertSuggestionBlock(
        const TextEditingValue(
          text: 'Please rename:\n',
          selection: TextSelection.collapsed(offset: 15),
        ),
        code,
      );
      expect(
        singleNewline.text,
        'Please rename:\n\n```suggestion\nfinal y = 2;\n```',
      );

      final doubleNewline = insertSuggestionBlock(
        const TextEditingValue(
          text: 'Please rename:\n\n',
          selection: TextSelection.collapsed(offset: 16),
        ),
        code,
      );
      expect(
        doubleNewline.text,
        'Please rename:\n\n```suggestion\nfinal y = 2;\n```',
      );
    });

    test(
      'appends cleanly after an existing suggestion block when caret is inside it',
      () {
        const first = '```suggestion\nfirst();\n```';
        final result = insertSuggestionBlock(
          const TextEditingValue(
            text: first,
            selection: TextSelection(baseOffset: 14, extentOffset: 22),
          ),
          'second();',
        );

        expect(
          result.text,
          '```suggestion\nfirst();\n```\n\n```suggestion\nsecond();\n```',
        );
        expect(result.selection.textInside(result.text), 'second();');
      },
    );

    test('inserts mid-text with blank lines on both sides', () {
      final result = insertSuggestionBlock(
        const TextEditingValue(
          text: 'BeforeAfter',
          selection: TextSelection.collapsed(offset: 6),
        ),
        'mid();',
      );

      expect(result.text, 'Before\n\n```suggestion\nmid();\n```\n\nAfter');
      expect(result.selection.textInside(result.text), 'mid();');
    });

    test('supports empty code and preserves leading indentation', () {
      final emptyCode = insertSuggestionBlock(TextEditingValue.empty, '');
      expect(emptyCode.text, '```suggestion\n\n```');
      expect(emptyCode.selection.isCollapsed, isTrue);
      expect(emptyCode.selection.start, '```suggestion\n'.length);

      const indented = '  return null;';
      final indentedResult = insertSuggestionBlock(
        TextEditingValue.empty,
        indented,
      );
      expect(indentedResult.text, '```suggestion\n  return null;\n```');
      expect(indentedResult.selection.textInside(indentedResult.text), indented);
    });
  });
}
