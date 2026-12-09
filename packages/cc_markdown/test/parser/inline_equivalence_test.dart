import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cc_markdown/cc_markdown.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins the parser's output on a corpus aimed at the inline scanner: angle
/// brackets, footnote and reference brackets, entities, bare autolinks and
/// emphasis runs, alone and mixed. The expectations were recorded from the
/// parser as it stood before the linear-time rework of those scanners, so any
/// change in the produced tree fails here.
///
/// Regenerate (only for an intended output change):
/// `CC_REGEN_INLINE_GOLDENS=1 fvm flutter test test/parser/inline_equivalence_test.dart`
void main() {
  test('the inline corpus parses to the pinned trees', () {
    final corpus = _corpus();
    final hashes = [for (final source in corpus) _hashOf(_encoded(source))];
    final fixture = File(_fixturePath);

    if (Platform.environment['CC_REGEN_INLINE_GOLDENS'] == '1') {
      fixture.writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(<String, Object>{'corpus': _hashOf(jsonEncode(corpus)), 'trees': hashes})}\n',
      );
      return;
    }

    final pinned = jsonDecode(fixture.readAsStringSync());
    if (pinned is! Map<String, Object?>) {
      fail('$_fixturePath is not a JSON object');
    }
    expect(
      pinned['corpus'],
      _hashOf(jsonEncode(corpus)),
      reason: 'The corpus itself changed; the pinned trees no longer apply.',
    );
    final trees = pinned['trees'];
    if (trees is! List<Object?>) {
      fail('$_fixturePath has no "trees" list');
    }
    expect(trees, hasLength(corpus.length));
    for (var i = 0; i < corpus.length; i++) {
      if (trees[i] != hashes[i]) {
        fail(
          'Tree changed for corpus entry $i:\n${jsonEncode(corpus[i])}\n'
          'now parses to:\n${_encoded(corpus[i])}',
        );
      }
    }
  });
}

const _fixturePath = 'test/parser/fixtures/inline_equivalence.json';

String _encoded(String source) =>
    jsonEncode(encodeCcDocument(const CcParser().parseDocument(source)));

/// FNV-1a (32-bit) over UTF-16 code units, as hex.
String _hashOf(String text) {
  var hash = 0x811c9dc5;
  for (var i = 0; i < text.length; i++) {
    hash ^= text.codeUnitAt(i);
    hash = (hash * 0x01000193) & 0xffffffff;
  }
  return hash.toRadixString(16).padLeft(8, '0');
}

/// Definitions some entries carry so reference links and footnote refs
/// resolve.
const _definitions =
    '\n\n[ref]: http://r.io "T"\n\n[Long  Label]: <http://l.io>\n\n'
    '[^1]: one\n\n[^2]: two *em*\n';

const _fragments = <String>[
  'a', 'b ', ' ', '  ', '\n', 'x\n', '*', '**', '***', '_', '__', '___', //
  '~~', '~', '`', '``', '[', ']', '(', ')', '![', '<', '>', '&', ';', //
  '&amp;', '&#65;', '&#x1F600;', '&bogus;', '&#0;', '&#99999999;', //
  'http://ex.com/a', 'https://x.y/(p)', 'www.z.org', 'www.nodot', '))', //
  'a;', '&lt;;', '<b>', '</b>', '<br>', '<br/>', '<BR />', '<!--', '-->', //
  '<!-- c -->', '<a href="https://h.io">', '<a href=u>', "<a href='q'>", //
  '<A HREF="x">', '</a>', '</A >', '<a>', '<http://auto.link>', //
  '<me@ex.com>', '<x:y>', '<span class="k">', '<img src="i.png"/>', //
  '[^1]', '[^2]', '[^nope]', '[^ 1]', '[ref]', '[ref][]', '[x][ref]', //
  '[long label]', '](http://u "t")', '](<a b>)', '](u)', '](u \'t\')', //
  ':smile:', ':+1:', '::', ':nope:', r'\*', r'\', r'\[', 'foo_bar', //
  '"', "'", '.', ',', '!', '?', '1*2', 'é', '中', '😀',
];

/// Patterns repeated a moderate number of times — the inputs the reworked
/// scanners are about, at a size the old code still parsed quickly.
const _repeated = <String>[
  '<b>x</b> ', '<', '[', ']', '[x] ', '&', 'a&b ', 'a* ', '*a* ', '_a_ ', //
  '**a** ', '~~a~~ ', 'dir/* ', '<a href="u">', '</a>', '<!--', ')', //
  '[^1]', '[ref]', '&amp;', ':smile:', 'http://a.b/(c) ', '`a` ',
];

List<String> _corpus() {
  final random = Random(20261208);
  final out = <String>[
    for (final fragment in _fragments) fragment,
    for (final fragment in _fragments) 'a $fragment b$_definitions',
    for (final pattern in _repeated) pattern * 64,
    for (final pattern in _repeated) '${pattern * 64}$_definitions',
    'http://x.io/${')' * 200}',
    'http://x.io/(a)${')' * 50}(b)',
    '${'[' * 120}ref${']' * 120}$_definitions',
    '${'[' * 120}${']' * 120}',
    '[${'a' * 1200}]\n\n[${'a' * 1200}]: http://too.long',
    '[${'a' * 900}]\n\n[${'a' * 900}]: http://fine',
    '&${'a' * 40};',
    '&${'#' * 3}65;',
    '${'a&b ' * 30};',
    '<a href="u">${'<a href="v">' * 40}deep</a>',
    '${'<!-- open ' * 20}end',
    '***a** b*',
    '*a **b** c*',
    '_a __b__ c_',
    '**a*b*c**',
    'a***b***c',
    '*a _b* c_',
    '~~a ~~b~~ c~~',
    '[a *b](u) c*',
    '*[a*](u)',
  ];
  for (var doc = 0; doc < 3000; doc++) {
    final length = 1 + random.nextInt(40);
    final buffer = StringBuffer();
    for (var i = 0; i < length; i++) {
      buffer.write(_fragments[random.nextInt(_fragments.length)]);
    }
    if (random.nextBool()) {
      buffer.write(_definitions);
    }
    out.add(buffer.toString());
  }
  return out;
}
