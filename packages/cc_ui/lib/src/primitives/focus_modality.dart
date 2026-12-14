import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';

/// Tracks whether the user is currently driving the UI by keyboard or by
/// pointer, so focus rings can mimic the browser's `:focus-visible` — visible
/// for keyboard traversal, hidden for a mouse/touch interaction.
///
/// Flutter's `FocusManager.highlightMode` is no help here: on desktop it lumps
/// mouse and keyboard together as `FocusHighlightMode.traditional`, so it can't
/// tell a click from a Tab. We replicate the well-known `focus-visible`
/// polyfill heuristic instead — any key-down (without a Cmd/Ctrl/Alt modifier,
/// so app shortcuts like Cmd+S don't arm the ring) means "keyboard" and any
/// pointer-down means "pointer". A `FocusRing` samples this at the instant a
/// node gains focus.
class FocusModality {
  FocusModality._() {
    GestureBinding.instance.pointerRouter.addGlobalRoute(_handlePointer);
    HardwareKeyboard.instance.addHandler(_handleKey);
  }

  /// The process-wide tracker. Registers its global listeners on first use.
  static final FocusModality instance = FocusModality._();

  bool _keyboard = false;
  bool _anyKey = false;

  /// Starts a test from an idle tracker that still hears the keyboard.
  ///
  /// The test binding clears every keyboard handler after each test, so
  /// without this only the first test in a process can arm the tracker, and
  /// whatever it left behind leaks into the next one.
  @visibleForTesting
  static void debugResetForTest() {
    if (BindingBase.debugBindingType() == null) {
      return;
    }
    final modality = instance
      .._keyboard = false
      .._anyKey = false;
    HardwareKeyboard.instance
      ..removeHandler(modality._handleKey)
      ..addHandler(modality._handleKey);
  }

  /// Whether the most recent qualifying interaction came from the keyboard.
  bool get isKeyboard => _keyboard;

  /// Whether the most recent key-down or pointer-down was a key, counting
  /// Cmd/Ctrl/Alt chords that [isKeyboard] ignores. Motion uses this: a
  /// keyboard-driven state change (Enter on a header, a shortcut) snaps
  /// instead of animating.
  bool get lastInputWasKeyboard => _anyKey;

  void _handlePointer(PointerEvent event) {
    if (event is PointerDownEvent) {
      _keyboard = false;
      _anyKey = false;
    }
  }

  bool _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) {
      return false;
    }
    _anyKey = true;
    final keyboard = HardwareKeyboard.instance;
    // Cmd/Ctrl/Alt chords are app shortcuts, not focus traversal — pressing
    // Cmd+Enter to save shouldn't arm the focus ring. Shift is allowed so
    // Shift+Tab (reverse traversal) still counts as keyboard.
    if (keyboard.isMetaPressed ||
        keyboard.isControlPressed ||
        keyboard.isAltPressed) {
      return false;
    }
    _keyboard = true;
    return false; // Never consume the event.
  }
}
