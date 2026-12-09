import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:test/test.dart';

void main() {
  test('a preset is its name and carries no colour of its own', () {
    expect(SpaceFolderColor.tryParse('teal'), SpaceFolderColor.teal);
    expect(SpaceFolderColor.teal.name, 'teal');
    expect(SpaceFolderColor.teal.rgb, isNull);
    expect(SpaceFolderColor.presets.first, SpaceFolderColor.neutral);
    expect(
      {for (final preset in SpaceFolderColor.presets) preset.name},
      {
        'neutral',
        'red',
        'orange',
        'amber',
        'green',
        'teal',
        'blue',
        'purple',
        'pink',
      },
    );
  });

  test('a picked colour is stored as lower-case #rrggbb', () {
    final picked = SpaceFolderColor.custom(0x3366CC);
    expect(picked.name, '#3366cc');
    expect(picked.rgb, 0x3366CC);
    expect(SpaceFolderColor.tryParse('#3366CC'), picked);
    expect(SpaceFolderColor.tryParse('#3366cc'), picked);
    expect(picked.hashCode, SpaceFolderColor.tryParse('#3366CC').hashCode);
    // Only 24 bits: an alpha byte is dropped, short values are padded.
    expect(SpaceFolderColor.custom(0xFF000A0B).name, '#000a0b');
  });

  test('anything else is not a colour', () {
    for (final value in <Object?>[
      null,
      7,
      '',
      'Teal',
      'chartreuse',
      '#36c',
      '3366cc',
      '#3366cg',
      '#3366cc00',
      ' #3366cc',
    ]) {
      expect(SpaceFolderColor.tryParse(value), isNull, reason: '$value');
    }
  });
}
