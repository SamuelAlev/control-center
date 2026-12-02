import 'package:control_center/features/pr_review/presentation/utils/review_finding_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('reviewFindingHeadline', () {
    test('extracts first non-empty line without markdown syntax', () {
      expect(
        reviewFindingHeadline('\n## **Null dereference** in `foo.dart`\nBody'),
        'Null dereference in foo.dart',
      );
      expect(
        reviewFindingHeadline('- Bullet title\nSecond line'),
        'Bullet title',
      );
      expect(reviewFindingHeadline('  \n\n'), '');
    });
  });

  group('reviewFindingBodyWithoutHeadline', () {
    test('strips matching bold or heading first line when body follows', () {
      const content =
          '## **Validate input bounds**\n\nMissing check on `offset` before slicing.';
      final headline = reviewFindingHeadline(content);
      expect(headline, 'Validate input bounds');
      expect(
        reviewFindingBodyWithoutHeadline(content, headline),
        'Missing check on `offset` before slicing.',
      );
    });

    test('preserves single-line findings so body is never left empty', () {
      const content = 'Single sentence finding';
      final headline = reviewFindingHeadline(content);
      expect(reviewFindingBodyWithoutHeadline(content, headline), content);
    });

    test('preserves body when first line does not match headline', () {
      const content = 'Line A\nLine B';
      expect(
        reviewFindingBodyWithoutHeadline(content, 'Something else'),
        content,
      );
    });
  });
}
