import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/keybindings/key_stroke.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Why a pressed combination was not taken as the shortcut.
enum HotkeyRejection {
  /// It cannot be held system-wide at all (a bare letter, an unknown key).
  invalid,

  /// The system or most apps already use it.
  reserved,
}

/// Records a system-wide shortcut: press the button, then the combination.
///
/// While it listens, every key goes to it, so the combination being recorded
/// does not also run whatever it is bound to in the app. Escape stops
/// listening and keeps the shortcut as it was. A combination that cannot be
/// held system-wide (a bare letter, say) is not taken, and [onRejected] says
/// so.
class HotkeyRecorder extends StatefulWidget {
  /// Creates a [HotkeyRecorder].
  const HotkeyRecorder({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onRejected,
    this.enabled = true,
  });

  /// The recorded shortcut, or null.
  final SystemHotkey? value;

  /// The person recorded a shortcut, or removed it (null).
  final ValueChanged<SystemHotkey?> onChanged;

  /// Whether the last combination pressed was one that cannot be held
  /// (true), or a recording began or ended cleanly (false).
  final ValueChanged<HotkeyRejection?> onRejected;

  /// Whether a shortcut can be recorded at all.
  final bool enabled;

  @override
  State<HotkeyRecorder> createState() => _HotkeyRecorderState();
}

class _HotkeyRecorderState extends State<HotkeyRecorder> {
  final FocusNode _focus = FocusNode(debugLabel: 'hotkey-recorder');
  bool _recording = false;

  static final Set<LogicalKeyboardKey> _modifiers = {
    LogicalKeyboardKey.shiftLeft,
    LogicalKeyboardKey.shiftRight,
    LogicalKeyboardKey.shift,
    LogicalKeyboardKey.controlLeft,
    LogicalKeyboardKey.controlRight,
    LogicalKeyboardKey.control,
    LogicalKeyboardKey.altLeft,
    LogicalKeyboardKey.altRight,
    LogicalKeyboardKey.alt,
    LogicalKeyboardKey.metaLeft,
    LogicalKeyboardKey.metaRight,
    LogicalKeyboardKey.meta,
    LogicalKeyboardKey.capsLock,
    LogicalKeyboardKey.fn,
  };

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  @override
  void dispose() {
    _focus
      ..removeListener(_onFocus)
      ..dispose();
    super.dispose();
  }

  void _onFocus() {
    if (!_focus.hasFocus && _recording) {
      setState(() => _recording = false);
    }
  }

  void _begin() {
    widget.onRejected(null);
    setState(() => _recording = true);
    _focus.requestFocus();
  }

  void _end() {
    if (_recording) {
      setState(() => _recording = false);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (!_recording) {
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent || _modifiers.contains(event.logicalKey)) {
      // Swallowed all the same: nothing else acts while a shortcut is read.
      return KeyEventResult.handled;
    }
    final keys = HardwareKeyboard.instance;
    if (event.logicalKey == LogicalKeyboardKey.escape &&
        !keys.isControlPressed &&
        !keys.isAltPressed &&
        !keys.isMetaPressed) {
      _end();
      return KeyEventResult.handled;
    }
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    // Off macOS the Windows / Super key belongs to the desktop, and Control
    // is the app's primary modifier.
    final hotkey = (!isMac && keys.isMetaPressed)
        ? null
        : SystemHotkey.fromPress(
            KeyStroke(
              _unshifted(event.logicalKey),
              cmd: isMac ? keys.isMetaPressed : keys.isControlPressed,
              ctrl: isMac && keys.isControlPressed,
              alt: keys.isAltPressed,
              shift: keys.isShiftPressed,
            ),
            event.physicalKey,
            defaultTargetPlatform,
          );
    if (hotkey == null) {
      widget.onRejected(HotkeyRejection.invalid);
      return KeyEventResult.handled;
    }
    if (hotkey.isReservedOn(defaultTargetPlatform)) {
      // Still recording: the next combination pressed may be a free one.
      widget.onRejected(HotkeyRejection.reserved);
      return KeyEventResult.handled;
    }
    _end();
    widget.onRejected(null);
    widget.onChanged(hotkey);
    return KeyEventResult.handled;
  }

  /// The key itself when a modifier changed what it types: Shift+D arrives as
  /// `D`, and the shortcut is on `d`.
  static LogicalKeyboardKey _unshifted(LogicalKeyboardKey key) {
    final label = key.keyLabel;
    if (label.length == 1) {
      final lower = label.toLowerCase().codeUnitAt(0);
      if (lower >= 0x61 && lower <= 0x7a) {
        return LogicalKeyboardKey(lower);
      }
    }
    return key;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final value = widget.value;
    final label = _recording
        ? l10n.desktopDictationRecording
        : value?.label(defaultTargetPlatform) ?? l10n.desktopDictationRecord;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Focus(
            focusNode: _focus,
            onKeyEvent: _onKey,
            // The button below is the tab stop; this node only reads keys.
            skipTraversal: true,
            child: CcButton(
              variant: _recording
                  ? CcButtonVariant.primary
                  : CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              icon: value == null || _recording ? AppIcons.keyboard : null,
              onPressed: widget.enabled ? (_recording ? _end : _begin) : null,
              child: Text(label, overflow: TextOverflow.ellipsis),
            ),
          ),
        ),
        if (value != null && !_recording) ...[
          const SizedBox(width: AppSpacing.xs),
          CcIconButton(
            icon: AppIcons.x,
            size: CcButtonSize.sm,
            tooltip: l10n.desktopDictationClear,
            onPressed: () {
              widget.onRejected(null);
              widget.onChanged(null);
            },
          ),
        ],
      ],
    );
  }
}
