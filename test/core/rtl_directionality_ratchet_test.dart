import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../helpers/source_files.dart';

/// RTL ratchet: physical-edge geometry must not grow (shrinking allowlist).
/// Files need logical geometry or an `// RTL carve-out:` comment. Fixing means
/// removing from the allowlist. Regen:
/// `CC_REGEN_RTL_ALLOWLIST=1 fvm flutter test test/core/rtl_directionality_ratchet_test.dart --concurrency=1`
void main() {
  test('physical-edge geometry does not grow (RTL ratchet)', () {
    final allowlistFile = File(_allowlistPath);
    final allow = _readAllowlist(allowlistFile);
    final stale = <String>{...allow};
    final offenders = <String>[];
    final current = <String>[];

    for (final file in dartSourceFiles(roots: _scanRoots)) {
      final rel = file.path.replaceAll(r'\', '/');
      if (rel.endsWith('.g.dart') || rel.endsWith('.freezed.dart')) {
        continue;
      }
      // TEMPORARY: another session owns cc_multi_select*.dart while this is
      // written; remove this skip once that work lands.
      if (rel.startsWith(_multiSelectPrefix)) {
        continue;
      }
      final content = file.readAsStringSync();
      if (!_flagged(content, positioned: rel.startsWith('packages/cc_ui/'))) {
        continue;
      }
      current.add(rel);
      stale.remove(rel);
      if (!allow.contains(rel)) {
        offenders.add(rel);
      }
    }

    if (Platform.environment['CC_REGEN_RTL_ALLOWLIST'] == '1') {
      current.sort();
      allowlistFile.writeAsStringSync(
        '$_allowlistHeader${current.join('\n')}\n',
      );
      return;
    }

    offenders.sort();
    final staleList = stale.toList()..sort();
    expect(
      offenders,
      isEmpty,
      reason:
          'New physical-edge geometry outside the RTL allowlist '
          '($_allowlistPath). Use EdgeInsetsDirectional / AlignmentDirectional '
          '/ TextAlign.start|end so the surface mirrors under RTL, or mark a '
          'deliberate LTR surface with "$_carveOutMarker <reason>" (see "RTL & '
          'directionality" in AGENTS.md):\n${offenders.join('\n')}',
    );
    expect(
      staleList,
      isEmpty,
      reason:
          'Stale RTL allowlist entries (no longer use physical-edge geometry — '
          'remove from $_allowlistPath):\n${staleList.join('\n')}',
    );
  });

  group('the scan', () {
    const flagged = {
      'a comment with a paren before left:': '''
EdgeInsets.only(
  // Aligns with the twistie (16) above.
  left: 16,
)''',
      'a nested call before right:':
          'EdgeInsets.only(top: max(a, b), right: 4)',
      'asymmetric fromLTRB': 'EdgeInsets.fromLTRB(12, 6, 6, 6)',
      'one rounded corner': 'BorderRadius.only(topLeft: r)',
      'a one-sided Border': 'Border(left: side)',
      'a one-sided horizontal radius': 'BorderRadius.horizontal(right: r)',
      'a physical alignment': 'Alignment.centerLeft',
      'a physical text align': 'TextAlign.right',
    };
    const clean = {
      'symmetric fromLTRB': 'EdgeInsets.fromLTRB(8, 4, 8, 2)',
      'a Positioned at a viewport offset': 'Positioned(left: offset.dx)',
      'a two-sided Border': 'Border(left: side, right: side)',
      'mirrored corners': 'BorderRadius.only(topLeft: r, topRight: r)',
      'a left: inside a nested call': 'EdgeInsets.only(top: f(left: 1))',
      'a pattern inside a line comment': '// EdgeInsets.only(left: 4)',
      'a pattern inside a block comment': '/* TextAlign.left */',
      'a URL before the code': "f('https://x'); EdgeInsets.only(top: 4)",
      'the directional forms':
          'EdgeInsetsDirectional.only(start: 4); '
          'PositionedDirectional(end: 0, child: c); '
          'AlignmentDirectional.centerStart; TextAlign.start',
    };
    for (final MapEntry(:key, :value) in flagged.entries) {
      test('flags $key', () => expect(_usesPhysicalGeometry(value), isTrue));
    }
    for (final MapEntry(:key, :value) in clean.entries) {
      test('passes $key', () => expect(_usesPhysicalGeometry(value), isFalse));
    }

    test('flags a one-sided Positioned in cc_ui', () {
      expect(
        _flagged('Positioned(left: 4, child: c)', positioned: true),
        isTrue,
      );
    });
    test('passes a one-sided Positioned in a carve-out', () {
      const source = '''
// RTL carve-out: painter coordinates.
Positioned(left: offset.dx, child: c)''';
      expect(_flagged(source, positioned: true), isFalse);
    });
    test('passes a two-sided Positioned in cc_ui', () {
      expect(
        _flagged('Positioned(left: 0, right: 0, child: c)', positioned: true),
        isFalse,
      );
    });
  });
}

/// The UI production trees the ratchet polices. Server-side packages hold no
/// widgets and the gallery's use-cases are previews, not product surfaces.
const _scanRoots = [
  'lib',
  'packages/cc_ui/lib',
  'packages/cc_markdown/lib',
  'apps/cc_remote/lib',
];

/// Marker comment exempting a file as a deliberate LTR carve-out.
const _carveOutMarker = '// RTL carve-out:';

const _multiSelectPrefix = 'packages/cc_ui/lib/src/components/cc_multi_select';

const _allowlistPath =
    'test/core/migration_allowlists/rtl_physical_geometry.txt';

const _allowlistHeader =
    '# Enforced by rtl_directionality_ratchet_test.dart. Shrinking allowlist:\n'
    '# files still using physical-edge geometry (EdgeInsets.only(left/right:),\n'
    '# asymmetric EdgeInsets.fromLTRB, one-sided Border and\n'
    '# BorderRadius.only/horizontal, Alignment.*Left/Right,\n'
    '# TextAlign.left/right; in cc_ui also one-sided Positioned) that should\n'
    '# mirror under RTL. Migrate to the\n'
    '# Directional counterparts and REMOVE the entry, or mark a deliberate LTR\n'
    '# surface with an "// RTL carve-out:" comment.\n'
    '# One repo-relative path per line; blank lines and # comments ignored.\n';

/// Physical alignments that never mirror, wherever they appear in code.
final _physicalConstants = RegExp(
  r'\bAlignment\.(?:center|top|bottom)(?:Left|Right)\b'
  r'|\bTextAlign\.(?:left|right)\b',
);

/// Calls whose arguments can name a physical side. `Positioned` is not one
/// in the app: its `left`/`top` are mostly viewport and painter coordinates
/// (overlays at an anchor, canvas nodes), which stay physical by rule. cc_ui's
/// components are layout, so there it is checked ([_positionedCall]).
final _sidedCall = RegExp(
  r'\b(EdgeInsets\.only|EdgeInsets\.fromLTRB|BorderRadius\.only'
  r'|BorderRadius\.horizontal|Border)\(',
);

final _positionedCall = RegExp(r'\b(?:Animated)?Positioned(?:\.fill)?\(');

final _namedArgument = RegExp(r'^(\w+):(.*)$', dotAll: true);

final _whitespace = RegExp(r'\s+');

final _identifierChar = RegExp(r'[\w$]');

/// Whether [source] is an offender: it uses physical-edge geometry and is not
/// a deliberate LTR surface. With [positioned], a one-sided `Positioned`
/// counts too.
bool _flagged(String source, {required bool positioned}) {
  if (source.contains(_carveOutMarker)) {
    // A deliberate LTR surface; physical geometry is the point there.
    return false;
  }
  if (_usesPhysicalGeometry(source)) {
    return true;
  }
  if (!positioned) {
    return false;
  }
  final code = _codeOnly(source);
  return _positionedCall.allMatches(code).any((call) {
    final named = _named(_arguments(code, call.end) ?? const []);
    return named['left'] != named['right'];
  });
}

/// Whether [source] uses physical-edge geometry that does not mirror.
///
/// Comments are dropped and string literals emptied first, so prose never
/// matches and a `)` in a comment never ends an argument list. Arguments are
/// read with balanced brackets and only top-level ones count. A call is
/// one-sided when its left and right arguments differ (an absent one differs
/// from a present one): symmetric `EdgeInsets.fromLTRB`, `Border(left: s,
/// right: s)` and mirrored corners stay legal. `EdgeInsets.only` is flagged
/// for any `left:`/`right:`, as it always was. The ratchet is a net, not a
/// proof.
bool _usesPhysicalGeometry(String source) {
  final code = _codeOnly(source);
  if (_physicalConstants.hasMatch(code)) {
    return true;
  }
  for (final call in _sidedCall.allMatches(code)) {
    final args = _arguments(code, call.end);
    if (args == null) {
      continue;
    }
    final named = _named(args);
    final oneSided = switch (call[1]!) {
      'EdgeInsets.only' =>
        named.containsKey('left') || named.containsKey('right'),
      'EdgeInsets.fromLTRB' => args.length == 4 && args[0] != args[2],
      'BorderRadius.only' =>
        named['topLeft'] != named['topRight'] ||
            named['bottomLeft'] != named['bottomRight'],
      _ => named['left'] != named['right'],
    };
    if (oneSided) {
      return true;
    }
  }
  return false;
}

/// The named arguments among [args], name to value.
Map<String, String> _named(List<String> args) => {
  for (final arg in args)
    if (_namedArgument.firstMatch(arg) case final match?) match[1]!: match[2]!,
};

/// The top-level arguments, whitespace removed, of the call whose argument
/// list starts at [start]; null when the list never closes.
List<String>? _arguments(String code, int start) {
  final args = <String>[];
  var depth = 0;
  var from = start;
  for (var i = start; i < code.length; i++) {
    switch (code[i]) {
      case '(' || '[' || '{':
        depth++;
      case ')' || ']' || '}' when depth > 0:
        depth--;
      case ',' when depth == 0:
        args.add(code.substring(from, i));
        from = i + 1;
      case ')':
        args.add(code.substring(from, i));
        return [
          for (final arg in args)
            if (arg.replaceAll(_whitespace, '') case final bare
                when bare.isNotEmpty)
              bare,
        ];
    }
  }
  return null;
}

/// [source] with comments dropped and every string literal emptied.
String _codeOnly(String source) {
  final out = StringBuffer();
  _copyCode(source, 0, out, interpolation: false);
  return out.toString();
}

/// Copies code from [start] into [out], skipping comments and string
/// contents. Inside an [interpolation] it stops after the closing `}`.
/// Returns the index it stopped at.
int _copyCode(
  String s,
  int start,
  StringBuffer out, {
  required bool interpolation,
}) {
  var i = start;
  var braces = 0;
  while (i < s.length) {
    final c = s[i];
    if (s.startsWith('//', i)) {
      final end = s.indexOf('\n', i);
      i = end < 0 ? s.length : end;
    } else if (s.startsWith('/*', i)) {
      i = _skipBlockComment(s, i);
      out.write(' ');
    } else if (c == "'" || c == '"') {
      i = _skipString(s, i);
      out.write("''");
    } else {
      if (interpolation && c == '{') {
        braces++;
      } else if (interpolation && c == '}' && braces-- == 0) {
        return i + 1;
      }
      out.write(c);
      i++;
    }
  }
  return i;
}

/// The index after the (nesting) block comment that opens at [start].
int _skipBlockComment(String s, int start) {
  var i = start;
  var depth = 0;
  do {
    if (s.startsWith('/*', i)) {
      depth++;
      i += 2;
    } else if (s.startsWith('*/', i)) {
      depth--;
      i += 2;
    } else {
      i++;
    }
  } while (depth > 0 && i < s.length);
  return i;
}

/// The index after the string literal whose quote is at [start].
int _skipString(String s, int start) {
  final raw =
      start > 0 &&
      s[start - 1] == 'r' &&
      (start < 2 || !_identifierChar.hasMatch(s[start - 2]));
  final quote = s.startsWith(s[start] * 3, start) ? s[start] * 3 : s[start];
  var i = start + quote.length;
  while (i < s.length) {
    if (s.startsWith(quote, i)) {
      return i + quote.length;
    }
    if (quote.length == 1 && s[i] == '\n') {
      return i;
    }
    if (!raw && s[i] == r'\') {
      i += 2;
    } else if (!raw && s.startsWith(r'${', i)) {
      i = _copyCode(s, i + 2, StringBuffer(), interpolation: true);
    } else {
      i++;
    }
  }
  return i;
}

Set<String> _readAllowlist(File file) {
  if (!file.existsSync()) {
    return const {};
  }
  return file
      .readAsLinesSync()
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty && !line.startsWith('#'))
      .toSet();
}
