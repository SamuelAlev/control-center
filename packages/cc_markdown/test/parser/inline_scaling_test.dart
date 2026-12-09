import 'package:cc_markdown/src/parser/delimiter_stack.dart';
import 'package:cc_markdown/src/parser/parser.dart';
import 'package:flutter_test/flutter_test.dart';

/// The inline scanners stay linear in the paragraph on inputs that used to
/// make them rescan the rest of it per trigger character.
///
/// Work is counted, not timed: [debugInlineScanSteps] adds up the emphasis
/// opener candidates inspected and the code units walked by the close-tag
/// searches and the bounded entity, reference-label and autolink scans. Each
/// case parses one paragraph at a base size and at twice that size, and the
/// count may grow by at most 2.1x.
void main() {
  const definitions = '\n\n[ref]: http://r.io\n\n[^1]: one\n';
  final cases = <String, String Function(int n)>{
    'unclosed <a href>': (n) => '<a href="u">x ' * n,
    // Not at the start of the paragraph, which would make it an HTML block.
    'unclosed comments': (n) => 'x <!-- ' * n,
    'ampersands without a semicolon': (n) => 'a&b ' * n,
    'nested brackets': (n) => '${'[' * n}x${']' * n}',
    'nested brackets with references': (n) =>
        '${'[' * n}x${']' * n}$definitions',
    'close-only emphasis runs': (n) => 'a* ' * n,
    'mixed close-only runs': (n) => 'a* b_ c~~ ' * n,
    'paired emphasis': (n) => '*a* ' * n,
    'autolink closing parens': (n) => 'http://x.io/${')' * n}',
  };

  int stepsFor(String source) {
    debugInlineScanSteps = 0;
    const CcParser().parseDocument(source);
    return debugInlineScanSteps;
  }

  for (final MapEntry(key: name, value: build) in cases.entries) {
    test('$name scale linearly', () {
      const base = 2000;
      final small = stepsFor(build(base));
      final large = stepsFor(build(base * 2));

      expect(small, greaterThan(0), reason: 'the case exercises no scan');
      // Linear work doubles; the rescanning this replaced quadrupled.
      expect(
        large,
        lessThanOrEqualTo((small * 2.1).ceil()),
        reason: 'doubling the input took $small -> $large scan steps',
      );
    });
  }
}
