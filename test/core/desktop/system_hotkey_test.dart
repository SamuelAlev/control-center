import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/keybindings/key_stroke.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a modified letter is a hotkey, and reads in the native grammar', () {
    final hotkey = SystemHotkey.fromStroke(
      const KeyStroke(LogicalKeyboardKey.keyD, ctrl: true, alt: true),
    )!;
    expect(hotkey.accelerator, 'ctrl+alt+d');
    expect(hotkey.encode(), 'ctrl+alt+d');
    expect(hotkey.label(TargetPlatform.macOS), '⌃⌥D');
    expect(hotkey.label(TargetPlatform.windows), 'Ctrl+Alt+D');
  });

  test('the primary modifier is Command or Control by platform', () {
    final hotkey = SystemHotkey.fromStroke(
      const KeyStroke(LogicalKeyboardKey.space, cmd: true, shift: true),
    )!;
    expect(hotkey.accelerator, 'cmdorctrl+shift+space');
  });

  test('typing is never a hotkey: a bare or shifted key is refused', () {
    expect(
      SystemHotkey.fromStroke(const KeyStroke(LogicalKeyboardKey.keyD)),
      isNull,
    );
    expect(
      SystemHotkey.fromStroke(
        const KeyStroke(LogicalKeyboardKey.keyD, shift: true),
      ),
      isNull,
    );
    expect(
      SystemHotkey.fromStroke(
        const KeyStroke(LogicalKeyboardKey.enter, cmd: true),
      ),
      isNull,
      reason: 'not in every platform\'s hotkey table',
    );
  });

  test('a function key stands on its own', () {
    final hotkey = SystemHotkey.fromStroke(
      const KeyStroke(LogicalKeyboardKey.f13),
    )!;
    expect(hotkey.accelerator, 'f13');
  });

  test('what is stored reads back as the same hotkey', () {
    for (final stroke in const [
      KeyStroke(LogicalKeyboardKey.keyZ, cmd: true, alt: true, shift: true),
      KeyStroke(LogicalKeyboardKey.digit7, ctrl: true),
      KeyStroke(LogicalKeyboardKey.f20, shift: true),
      KeyStroke(LogicalKeyboardKey.space, alt: true),
    ]) {
      final hotkey = SystemHotkey.fromStroke(stroke)!;
      expect(SystemHotkey.decode(hotkey.encode()), hotkey);
    }
  });

  group('macOS hot keys are positions on the keyboard', () {
    // A German keyboard: the key that types Z sits where a US one has Y.
    const typed = KeyStroke(LogicalKeyboardKey.keyZ, ctrl: true, alt: true);

    test('the key asked for is the position, the label what it types', () {
      final hotkey = SystemHotkey.fromPress(
        typed,
        PhysicalKeyboardKey.keyY,
        TargetPlatform.macOS,
      )!;
      expect(hotkey.accelerator, 'ctrl+alt+y');
      expect(hotkey.label(TargetPlatform.macOS), '⌃⌥Z');
      final stored = hotkey.encode();
      expect(stored, 'ctrl+alt+y@7a');
      final read = SystemHotkey.decode(stored)!;
      expect(read, hotkey);
      expect(read.accelerator, 'ctrl+alt+y');
      expect(read.label(TargetPlatform.macOS), '⌃⌥Z');
    });

    test('a key no hotkey table names is still held by its position', () {
      // AZERTY types é on the key a US keyboard labels 2.
      final hotkey = SystemHotkey.fromPress(
        const KeyStroke(LogicalKeyboardKey(0xe9), cmd: true),
        PhysicalKeyboardKey.digit2,
        TargetPlatform.macOS,
      )!;
      expect(hotkey.accelerator, 'cmdorctrl+2');
      expect(SystemHotkey.decode(hotkey.encode()), hotkey);
    });

    test('digits follow the USB order, which ends in 0', () {
      for (final (physical, token) in [
        (PhysicalKeyboardKey.digit1, '1'),
        (PhysicalKeyboardKey.digit9, '9'),
        (PhysicalKeyboardKey.digit0, '0'),
      ]) {
        final hotkey = SystemHotkey.fromPress(
          const KeyStroke(LogicalKeyboardKey.digit5, alt: true),
          physical,
          TargetPlatform.macOS,
        )!;
        expect(hotkey.accelerator, 'alt+$token');
      }
    });

    test('Windows and Linux are asked for the key by what it types', () {
      for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
        final hotkey = SystemHotkey.fromPress(
          typed,
          PhysicalKeyboardKey.keyY,
          platform,
        )!;
        expect(hotkey.accelerator, 'ctrl+alt+z');
        expect(hotkey.encode(), 'ctrl+alt+z');
      }
    });

    test('a bare key is refused whichever way it is read', () {
      expect(
        SystemHotkey.fromPress(
          const KeyStroke(LogicalKeyboardKey.keyZ, shift: true),
          PhysicalKeyboardKey.keyY,
          TargetPlatform.macOS,
        ),
        isNull,
      );
      expect(SystemHotkey.decode('y@7a'), isNull);
      expect(SystemHotkey.decode('ctrl+y@zz'), isNull);
    });
  });

  group('combinations the system or most apps already use', () {
    bool reserved(String stored, TargetPlatform platform) =>
        SystemHotkey.decode(stored)!.isReservedOn(platform);

    test('macOS: the editing and window shortcuts, Spotlight, screenshots', () {
      for (final stored in [
        'cmd+c',
        'cmd+v',
        'cmd+q',
        'cmd+w',
        'cmd+space',
        'cmd+ctrl+f',
        'cmd+shift+4',
        'cmd+shift+z',
        'ctrl+a',
        'f11',
      ]) {
        expect(reserved(stored, TargetPlatform.macOS), isTrue, reason: stored);
      }
    });

    test('macOS: a combination nothing claims stays free', () {
      for (final stored in [
        'cmd+e',
        'ctrl+alt+d',
        'cmd+alt+space',
        'cmd+alt+d',
        'cmd+shift+d',
        'f6',
      ]) {
        expect(reserved(stored, TargetPlatform.macOS), isFalse, reason: stored);
      }
    });

    test('Windows and Linux: Control is the editing modifier', () {
      for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
        for (final stored in [
          'cmd+c',
          'cmd+y',
          'cmd+shift+t',
          'alt+f4',
          'f5',
          'shift+f3',
        ]) {
          expect(reserved(stored, platform), isTrue, reason: stored);
        }
        for (final stored in ['cmd+alt+d', 'cmd+shift+space', 'f8', 'alt+d']) {
          expect(reserved(stored, platform), isFalse, reason: stored);
        }
      }
    });

    test('it is what the key types that counts, not where it sits', () {
      // A German keyboard: Command with the key that types Z is undo, even
      // though the hot key is asked for at the position of Y.
      final hotkey = SystemHotkey.fromPress(
        const KeyStroke(LogicalKeyboardKey.keyZ, cmd: true),
        PhysicalKeyboardKey.keyY,
        TargetPlatform.macOS,
      )!;
      expect(hotkey.isReservedOn(TargetPlatform.macOS), isTrue);
    });
  });

  test('a stored value this build does not understand is no hotkey', () {
    expect(SystemHotkey.decode(null), isNull);
    expect(SystemHotkey.decode(''), isNull);
    expect(SystemHotkey.decode('hyper+d'), isNull);
    expect(SystemHotkey.decode('ctrl+enter'), isNull);
    expect(SystemHotkey.decode('d'), isNull);
  });
}
