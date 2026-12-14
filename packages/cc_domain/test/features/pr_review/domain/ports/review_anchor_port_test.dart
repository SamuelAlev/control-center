import 'package:cc_domain/features/pr_review/domain/ports/review_anchor_port.dart';
import 'package:test/test.dart';

void main() {
  group('reviewAnchorCandidates', () {
    List<String> of(String raw, {List<String> roots = const []}) =>
        reviewAnchorCandidates(raw, worktreeRoots: roots).candidates;

    test('a plain relative path is its own candidate', () {
      expect(of('lib/a.dart'), ['lib/a.dart']);
      expect(of('./lib/a.dart'), ['lib/a.dart']);
      expect(of('`lib/a.dart`'), ['lib/a.dart']);
    });

    test('a diff prefix is offered with and without', () {
      expect(of('b/lib/a.dart'), ['b/lib/a.dart', 'lib/a.dart']);
      expect(of('a/lib/a.dart'), ['a/lib/a.dart', 'lib/a.dart']);
    });

    test('a repos/<name>/ lead is offered with and without', () {
      expect(of('repos/shop-ui/lib/a.dart'), [
        'repos/shop-ui/lib/a.dart',
        'lib/a.dart',
      ]);
    });

    test('an absolute path under a known root is made relative first', () {
      expect(
        of(
          '/srv/space/repos/shop-ui/lib/a.dart',
          roots: ['/srv/space/repos/shop-ui'],
        ).first,
        'lib/a.dart',
      );
    });

    test('an absolute sandbox path is offered by its tails', () {
      final candidates = of('/work/repos/shop-ui/lib/a.dart');
      expect(candidates, contains('lib/a.dart'));
      expect(candidates, contains('a.dart'));
      expect(candidates.first, 'repos/shop-ui/lib/a.dart');
    });

    test('`path:line` carries its line', () {
      final parsed = reviewAnchorCandidates(
        'lib/a.dart:42',
        worktreeRoots: const [],
      );
      expect(parsed.candidates, ['lib/a.dart']);
      expect(parsed.line, 42);
      expect(
        reviewAnchorCandidates(
          'lib/a.dart:42-50',
          worktreeRoots: const [],
        ).line,
        42,
      );
    });

    test('a path that walks out of the root is never offered', () {
      expect(of('../secrets.txt'), isEmpty);
      expect(of('lib/../../etc/passwd'), isEmpty);
      expect(of(''), isEmpty);
    });
  });

  group('clampReviewAnchorLines', () {
    test('keeps lines inside the file', () {
      expect(clampReviewAnchorLines(lineNumber: 5, lineEnd: 8, lineCount: 20), (
        lineNumber: 5,
        lineEnd: 8,
      ));
    });

    test('moves a line past the end to the last line', () {
      expect(
        clampReviewAnchorLines(lineNumber: 99, lineEnd: 120, lineCount: 20),
        (lineNumber: 20, lineEnd: null),
      );
    });

    test('moves a line before the start to the first', () {
      expect(
        clampReviewAnchorLines(lineNumber: 0, lineEnd: null, lineCount: 20),
        (lineNumber: 1, lineEnd: null),
      );
    });

    test('drops a range that ends before it starts', () {
      expect(clampReviewAnchorLines(lineNumber: 9, lineEnd: 4, lineCount: 20), (
        lineNumber: 9,
        lineEnd: null,
      ));
    });

    test('a finding with no line stays without one', () {
      expect(
        clampReviewAnchorLines(lineNumber: null, lineEnd: 4, lineCount: 20),
        (lineNumber: null, lineEnd: null),
      );
    });
  });
}
