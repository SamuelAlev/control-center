import 'package:control_center/core/keybindings/key_stroke.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// What the operating system lets "dictate anywhere" do: hold a key
/// combination that works while another app is in front, and put text where
/// that app's caret is.
///
/// The native implementation lives in `lib/app/`; features reach it through
/// `systemDictationHostProvider`, so web, tests and previews get
/// [UnsupportedSystemDictationHost] and need no platform checks.
abstract interface class SystemDictationHost {
  /// Whether this build can hold a system-wide key combination at all.
  bool get hotkeysSupported;

  /// Asks the system to hold [hotkey] and to call [onPressed] each time it is
  /// pressed, whichever app is in front. Whether it agreed is the
  /// registration's [SystemHotkeyRegistration.held].
  ///
  /// [description] names the shortcut where the desktop shows it to the
  /// person: a Wayland desktop asks them to confirm it in a dialog of its own.
  SystemHotkeyRegistration register(
    SystemHotkey hotkey,
    VoidCallback onPressed, {
    required String description,
  });

  /// Whether [paste] can type into other apps right now.
  Future<SystemPasteAccess> pasteAccess();

  /// Shows the system's own request for the permission [paste] needs. The
  /// answer is given in the system's settings, so read [pasteAccess] again
  /// when the app comes back to the front.
  Future<void> requestPasteAccess();

  /// Puts [text] at the caret of whichever app is in front: onto the
  /// clipboard, then the paste keystroke. Where the keystroke cannot be sent,
  /// the answer is [SystemPasteOutcome.copied] and the text is on the
  /// clipboard to paste by hand. Only macOS puts the clipboard's earlier
  /// content back afterwards: elsewhere a keystroke can be dropped without
  /// the sender being told, and the clipboard is then the only copy.
  Future<SystemPasteOutcome> paste(String text);
}

/// A system-wide key combination asked for; [dispose] gives it back.
abstract interface class SystemHotkeyRegistration {
  /// Whether the system took the combination: false when another app, or the
  /// system, already holds it. A Wayland desktop asks the person in a dialog
  /// of its own first, so this can take as long as they do.
  Future<bool> get held;

  /// Stops holding the combination, or withdraws the request for it.
  void dispose();
}

/// Whether text can be typed into other apps.
enum SystemPasteAccess {
  /// The paste keystroke can be sent.
  granted,

  /// The system wants the person's permission first (macOS Accessibility).
  needsPermission,

  /// This platform has no way to send the keystroke; text is copied instead.
  unsupported,
}

/// What [SystemDictationHost.paste] did with the text.
enum SystemPasteOutcome {
  /// Typed at the caret.
  pasted,

  /// Left on the clipboard for the person to paste.
  copied,
}

/// A key combination that can be held system-wide: one key plus modifiers.
///
/// Only keys every platform's hotkey table knows are accepted (letters,
/// digits, F1 to F20, Space), and anything but a function key needs a
/// modifier, so the combination cannot swallow ordinary typing.
///
/// A hotkey names a key twice: [stroke] is what the key types, for the label,
/// and the token is the key the system is asked for. They differ on macOS,
/// whose hot keys are positions on the keyboard: on a German layout the key
/// that types Z sits where a US keyboard has Y, and must be asked for as `y`.
@immutable
class SystemHotkey {
  const SystemHotkey._(this.stroke, this._keyToken);

  /// The combination as the person reads it, in the app's own shortcut terms
  /// ([KeyStroke.cmd] is the primary modifier: Command on macOS, Control
  /// elsewhere).
  final KeyStroke stroke;

  final String _keyToken;

  static final Map<LogicalKeyboardKey, String> _tokens = {
    for (var i = 0; i < 26; i++)
      LogicalKeyboardKey(LogicalKeyboardKey.keyA.keyId + i):
          String.fromCharCode(0x61 + i),
    for (var i = 0; i < 10; i++)
      LogicalKeyboardKey(LogicalKeyboardKey.digit0.keyId + i): '$i',
    for (var i = 0; i < 20; i++)
      LogicalKeyboardKey(LogicalKeyboardKey.f1.keyId + i): 'f${i + 1}',
    LogicalKeyboardKey.space: 'space',
  };

  /// Where each letter and digit sits on a US keyboard.
  static final Map<PhysicalKeyboardKey, String> _positions = {
    for (var i = 0; i < 26; i++)
      PhysicalKeyboardKey(PhysicalKeyboardKey.keyA.usbHidUsage + i):
          String.fromCharCode(0x61 + i),
    // The USB table runs 1 to 9, then 0.
    for (var i = 0; i < 10; i++)
      PhysicalKeyboardKey(PhysicalKeyboardKey.digit1.usbHidUsage + i):
          '${(i + 1) % 10}',
  };

  static bool _typing(KeyStroke stroke, String token) {
    final modified = stroke.cmd || stroke.ctrl || stroke.alt;
    final functionKey = token.length > 1 && token.startsWith('f');
    // Shift alone is still typing (a capital letter).
    return !modified && !functionKey;
  }

  /// Combinations the system or nearly every app already answers to, by
  /// platform, written the way [encode] writes them (`cmd` is the primary
  /// modifier: Command on macOS, Control elsewhere). A hotkey held
  /// system-wide takes the keys from every app, so recording one of these
  /// would cost the person their copy, paste or close-window.
  static final Set<String> _reservedMac = {
    for (final key in 'cvxzafghmnoprstwqbiu'.split('')) 'cmd+$key',
    'cmd+space',
    'cmd+0',
    'cmd+ctrl+f',
    for (final key in 'zrgtqf345'.split('')) 'cmd+shift+$key',
    for (final key in 'aek'.split('')) 'ctrl+$key',
    'f11',
    'f12',
  };
  static final Set<String> _reservedElsewhere = {
    for (final key in 'cvxzyrafgospntwkbiu'.split('')) 'cmd+$key',
    'cmd+0',
    'cmd+shift+r',
    'cmd+shift+t',
    'shift+f3',
    'alt+f4',
    'f5',
    'cmd+f5',
    'f11',
  };

  /// Whether the system or most apps on [platform] already use this
  /// combination, so that holding it system-wide would take it from them.
  bool isReservedOn(TargetPlatform platform) {
    final shown = _tokens[stroke.trigger];
    if (shown == null) {
      return false;
    }
    final combination = [
      if (stroke.cmd) 'cmd',
      if (stroke.ctrl) 'ctrl',
      if (stroke.alt) 'alt',
      if (stroke.shift) 'shift',
      shown,
    ].join('+');
    return (platform == TargetPlatform.macOS
            ? _reservedMac
            : _reservedElsewhere)
        .contains(combination);
  }

  /// The hotkey for [stroke], or null when it cannot be held system-wide.
  static SystemHotkey? fromStroke(KeyStroke stroke) {
    final token = _tokens[stroke.trigger];
    if (token == null || _typing(stroke, token)) {
      return null;
    }
    return SystemHotkey._(stroke, token);
  }

  /// The hotkey for a key press on [platform]: [stroke] is what was typed,
  /// [physical] the key that typed it. Null when it cannot be held.
  static SystemHotkey? fromPress(
    KeyStroke stroke,
    PhysicalKeyboardKey physical,
    TargetPlatform platform,
  ) {
    final position = platform == TargetPlatform.macOS
        ? _positions[physical]
        : null;
    if (position == null) {
      // Function keys and Space sit in one place on every layout, and off
      // macOS the system is asked for the key by what it types.
      return fromStroke(stroke);
    }
    if (_typing(stroke, position)) {
      return null;
    }
    return SystemHotkey._(stroke, position);
  }

  /// Reads what [encode] wrote; null for anything else.
  static SystemHotkey? decode(String? stored) {
    if (stored == null || stored.isEmpty) {
      return null;
    }
    final halves = stored.split('@');
    if (halves.length > 2) {
      return null;
    }
    final parts = halves.first.split('+');
    final token = parts.removeLast();
    LogicalKeyboardKey? key;
    for (final entry in _tokens.entries) {
      if (entry.value == token) {
        key = entry.key;
      }
    }
    const known = {'cmd', 'ctrl', 'alt', 'shift'};
    if (key == null || parts.any((p) => !known.contains(p))) {
      return null;
    }
    var shown = key;
    if (halves.length == 2) {
      final id = int.tryParse(halves.last, radix: 16);
      if (id == null) {
        return null;
      }
      shown = LogicalKeyboardKey(id);
    }
    final stroke = KeyStroke(
      shown,
      cmd: parts.contains('cmd'),
      ctrl: parts.contains('ctrl'),
      alt: parts.contains('alt'),
      shift: parts.contains('shift'),
    );
    return _typing(stroke, token) ? null : SystemHotkey._(stroke, token);
  }

  /// A stable form for device preferences: the modifiers and the key asked
  /// for, then `@` and the key shown when that is a different one.
  String encode() {
    final asked = [
      if (stroke.cmd) 'cmd',
      if (stroke.ctrl) 'ctrl',
      if (stroke.alt) 'alt',
      if (stroke.shift) 'shift',
      _keyToken,
    ].join('+');
    return _tokens[stroke.trigger] == _keyToken
        ? asked
        : '$asked@${stroke.trigger.keyId.toRadixString(16)}';
  }

  /// The combination in the native hotkey layer's grammar
  /// (`cmdorctrl+alt+d`).
  String get accelerator => [
    if (stroke.cmd) 'cmdorctrl',
    if (stroke.ctrl) 'ctrl',
    if (stroke.alt) 'alt',
    if (stroke.shift) 'shift',
    _keyToken,
  ].join('+');

  /// How the combination reads on [platform] (`⌃⌥D`, `Ctrl+Alt+D`).
  String label(TargetPlatform platform) => stroke.displayLabel(platform);

  @override
  bool operator ==(Object other) =>
      other is SystemHotkey && other.encode() == encode();

  @override
  int get hashCode => encode().hashCode;
}

/// The host of a build that cannot reach other apps: web, tests, previews.
class UnsupportedSystemDictationHost implements SystemDictationHost {
  /// Creates an [UnsupportedSystemDictationHost].
  const UnsupportedSystemDictationHost();

  @override
  bool get hotkeysSupported => false;

  @override
  SystemHotkeyRegistration register(
    SystemHotkey hotkey,
    VoidCallback onPressed, {
    required String description,
  }) => const _RefusedRegistration();

  @override
  Future<SystemPasteAccess> pasteAccess() async =>
      SystemPasteAccess.unsupported;

  @override
  Future<void> requestPasteAccess() async {}

  @override
  Future<SystemPasteOutcome> paste(String text) async =>
      SystemPasteOutcome.copied;
}

class _RefusedRegistration implements SystemHotkeyRegistration {
  const _RefusedRegistration();

  @override
  Future<bool> get held async => false;

  @override
  void dispose() {}
}
