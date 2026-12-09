import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// CLAUDE.md: "Navigation glyphs use `matchTextDirection: true`."
///
/// The app mirrors a glyph where it is declared, in the icon tables, so every
/// call site inherits it. A back/forward arrow or chevron declared without
/// the flag points the wrong way in a right-to-left locale. Physical glyphs
/// (text alignment, panel sides, diagonal arrows) are not navigation and are
/// left unmirrored, so only the plain horizontal arrow/chevron/caret names are
/// checked.
const _iconTables = [
  'lib/shared/icons/app_icons.dart',
  'apps/cc_remote/lib/app_icons.dart',
  'packages/cc_ui/lib/src/components/cc_icons.dart',
];

final _declaration = RegExp(
  r'static const IconData (\w+) = (IconData\(.*?\));',
  dotAll: true,
);
final _navigationName = RegExp(
  r'^(arrow|chevron|chevrons|caret|caretDouble)(Left|Right)$',
);

void main() {
  test('horizontal navigation glyphs mirror with the text direction', () {
    final unmirrored = <String>[];
    var glyphsChecked = 0;
    for (final path in _iconTables) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: 'Icon table moved: $path');
      final declarations = _declaration.allMatches(file.readAsStringSync());
      expect(
        declarations,
        isNotEmpty,
        reason: 'No IconData declarations parsed from $path; re-aim the scan.',
      );
      for (final match in declarations) {
        final name = match.group(1)!;
        if (!_navigationName.hasMatch(name)) {
          continue;
        }
        glyphsChecked++;
        if (!match.group(2)!.contains('matchTextDirection: true')) {
          unmirrored.add('$path: $name');
        }
      }
    }
    expect(glyphsChecked, greaterThan(0), reason: 'No navigation glyph found.');
    expect(
      unmirrored,
      isEmpty,
      reason:
          'Declare these with matchTextDirection: true so they flip in RTL:\n'
          '${unmirrored.join('\n')}',
    );
  });
}
