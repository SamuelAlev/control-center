import 'dart:async';

import 'package:cc_domain/features/settings/domain/model_control.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/constants/keybindings.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/core/infrastructure/speech/voice_model_control.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/voice/voice_level_bars.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The command id of the push-to-talk keybinding (registered in
/// [KeybindingRegistry.messaging], owned by this widget's own hardware-keyboard
/// handler — no central dispatcher handler, so the dispatcher never consumes it).
const String dictationPushToTalkCommandId = 'dictation.pushToTalk';

/// The microphone button of a text field that takes dictation (the composer,
/// the document editor) — server-backed streaming dictation (PRD 25 §2).
///
/// Pressed, it becomes the stop control at once, with the live level of the
/// voice as its glyph; the words appear in the field as they are spoken,
/// muted until the host has settled them, and a spinner stands in while the
/// last ones settle.
/// The button is enabled ONLY when the connected server reports an installed voice model;
/// otherwise it is disabled with a "set up a voice model" tooltip.
/// The keyboard shortcut is the [dictationPushToTalkCommandId] chord; it is handled here
/// (only while the owning composer is focused) rather than the central dispatcher so it can
/// observe key-up for hold mode and `preventDefault` the browser on web.
class VoiceButton extends ConsumerStatefulWidget {
  /// Creates a [VoiceButton].
  const VoiceButton({
    super.key,
    required this.onPartial,
    required this.composerFocused,
    this.size = CcButtonSize.md,
  });

  /// The button's size: the composer's default, or smaller in a dense
  /// toolbar.
  final CcButtonSize size;

  /// Forwards the accumulated dictation transcript to the composer. `isFinal`
  /// marks the session's terminal update (commit the pending span).
  final void Function(String text, {required bool isFinal}) onPartial;

  /// Whether the owning composer's text field is focused — gates the keyboard
  /// push-to-talk shortcut so only the active composer reacts.
  final bool composerFocused;

  @override
  ConsumerState<VoiceButton> createState() => _VoiceButtonState();
}

class _VoiceButtonState extends ConsumerState<VoiceButton> {

  /// Where this button's own session is. Only this button's session forwards
  /// partials (a second composer's button stays quiet), and at most one start
  /// is ever in flight.
  _Session _session = _Session.idle;

  /// This button started the currently-live session.
  bool get _sessionActive =>
      _session == _Session.recording || _session == _Session.stopping;

  /// A keyboard hold-to-talk is in progress (started on key-down; ended on the
  /// trigger's key-up).
  bool _keyboardHold = false;

  /// A pointer hold-to-talk is in progress (started on pointer-down; ended on
  /// pointer-up / cancel).
  bool _pointerHold = false;

  /// The press now completing came from a pointer, whose down/up already
  /// started and stopped a hold session; the tap that follows must not toggle
  /// it again. Cleared once that pointer's events have been dispatched.
  bool _pointerPress = false;

  /// A stop arrived while [_start] was still waiting on the controller: a hold
  /// released (or the composer blurred) before the mic opened. The start ends
  /// the session as soon as it is live, instead of leaving it listening with
  /// nothing held. Only meaningful in [_Session.starting]; a press arriving
  /// then never clears it.
  bool _stopRequested = false;

  /// The dictation controller, kept from the first start so [dispose] can
  /// end a session without touching `ref`.
  DictationController? _dictation;

  // Derived in build() for the hardware-key handler, which runs outside build.
  bool _enabled = false;
  bool _holdMode = false;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onHardwareKey);
  }

  @override
  void didUpdateWidget(covariant VoiceButton old) {
    super.didUpdateWidget(old);
    // Losing composer focus mid-hold (e.g. clicking elsewhere) must stop the
    // keyboard hold — its key-up may never reach us once focus moves.
    if (!widget.composerFocused && _keyboardHold) {
      _keyboardHold = false;
      unawaited(_stop());
    }
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onHardwareKey);
    // A button that leaves mid-session (its field closed, its toolbar
    // changed mode) can no longer be told to stop, and the session is the
    // one microphone the app has: end it. A start still in flight ends
    // itself when it returns to an unmounted button.
    if (_session == _Session.recording) {
      final dictation = _dictation;
      if (dictation != null) {
        // After this frame: ending a session changes provider state, which
        // must not happen while the tree is being torn down.
        scheduleMicrotask(
          () => unawaited(dictation.cancel().catchError((Object _) {})),
        );
      }
    }
    super.dispose();
  }

  Future<void> _start() async {
    // A second press while the mic is opening (a quick re-press, a chord's
    // auto-repeat during the permission prompt) must neither start another
    // session nor clear a stop the first release already asked for.
    if (_session != _Session.idle) {
      return;
    }
    // Shown at once: the button turns into the recording control on the
    // press, not once the microphone and the host have answered.
    setState(() => _session = _Session.starting);
    _stopRequested = false;
    // Captured before the await: the button can be gone when it returns, and
    // a session it opened must still be ended without touching `ref`.
    final controller = ref.read(dictationControllerProvider.notifier);
    _dictation = controller;
    var started = false;
    try {
      started = await controller.start();
    } finally {
      if (!started) {
        _session = _Session.idle;
      }
    }
    if (!started) {
      if (mounted) {
        setState(() {});
      }
      return;
    }
    final stopNow = _stopRequested;
    _stopRequested = false;
    if (!mounted) {
      // Unmounted while the mic opened: no release can reach this button any
      // more, and the controller outlives it, so end the session here.
      _session = _Session.idle;
      unawaited(controller.stopAndDrain().catchError((Object _) => ''));
      return;
    }
    setState(() => _session = _Session.recording);
    // Pin the composer's pending-span anchor at the current caret immediately;
    // real windows replace this empty text as they arrive.
    widget.onPartial('', isFinal: false);
    if (stopNow) {
      await _stop();
    }
  }

  Future<void> _stop() async {
    switch (_session) {
      case _Session.starting:
        _stopRequested = true;
        return;
      case _Session.idle:
      case _Session.stopping:
        return;
      case _Session.recording:
        break;
    }
    setState(() => _session = _Session.stopping);
    final finalText = await ref
        .read(dictationControllerProvider.notifier)
        .stopAndDrain();
    if (!mounted) {
      // The composer this text belonged to may be gone with this button.
      _session = _Session.idle;
      return;
    }
    widget.onPartial(finalText, isFinal: true);
    setState(() => _session = _Session.idle);
  }

  /// A press toggles: it starts from idle, and otherwise stops — including
  /// while the mic is still opening, where it asks the start to end the
  /// session the moment it is live.
  Future<void> _toggle() async {
    if (_session == _Session.idle) {
      await _start();
    } else {
      await _stop();
    }
  }

  void _onPointerDown(PointerDownEvent _) {
    if (!_enabled) {
      return;
    }
    if (_holdMode) {
      _pointerHold = true;
      _pointerPress = true;
      unawaited(_start());
    }
  }

  void _onPointerUp(PointerUpEvent _) {
    if (_pointerHold) {
      _pointerHold = false;
      unawaited(_stop());
    }
    // The button's tap fires later in this same dispatch, after this
    // listener; a microtask runs once that dispatch has finished.
    scheduleMicrotask(() => _pointerPress = false);
  }

  void _onPointerCancel(PointerCancelEvent _) {
    _pointerPress = false;
    if (_holdMode && _pointerHold) {
      _pointerHold = false;
      unawaited(_stop());
    }
  }

  /// A press that is not a pointer's (a screen reader's activate, Enter or
  /// Space on the focused button) cannot hold, so in hold mode it toggles.
  void _onHoldModePressed() {
    if (_pointerPress) {
      return;
    }
    unawaited(_toggle());
  }

  void _announce(String message) {
    unawaited(
      SemanticsService.sendAnnouncement(
        View.of(context),
        message,
        Directionality.of(context),
      ),
    );
  }

  /// Says a session starting, or failing to, out loud: the only other sign is
  /// the button's colour and tooltip.
  void _announcePhase(
    AppLocalizations l10n,
    DictationState? prev,
    DictationState next,
  ) {
    if (prev?.phase == next.phase) {
      return;
    }
    if (next.isListening) {
      _announce(l10n.dictationListening);
    } else if (next.hasError) {
      _announce(switch (next.errorKind) {
        DictationErrorKind.micDenied => l10n.microphonePermissionDenied,
        _ => l10n.dictationFailedToStart,
      });
    }
  }

  bool _onHardwareKey(KeyEvent event) {
    if (!_enabled || !widget.composerFocused) {
      return false;
    }
    final binding = KeybindingRegistry.find(dictationPushToTalkCommandId);
    if (binding == null || event.logicalKey != binding.key) {
      return false;
    }

    // Key-up ends a hold session (best-effort; macOS can drop a non-modifier
    // key's up event while ⌘ is held — the reason toggle is the default mode).
    if (event is KeyUpEvent) {
      if (_holdMode && _keyboardHold) {
        _keyboardHold = false;
        unawaited(_stop());
        return true;
      }
      return false;
    }

    if (!_chordModifiersMatch(binding)) {
      return false;
    }

    // Swallow ordinary auto-repeat of the chord (holding must not machine-gun).
    // On macOS a command-modified "repeat" is really a fresh press (Flutter
    // #136419), so it counts as a new press for toggle.
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    final isMacFreshPress =
        event is KeyRepeatEvent &&
        isMac &&
        (binding.meta || binding.control || binding.alt);
    if (event is KeyRepeatEvent && !isMacFreshPress) {
      return true;
    }

    if (_holdMode) {
      if (!_sessionActive) {
        _keyboardHold = true;
        unawaited(_start());
      }
      return true;
    }
    unawaited(_toggle());
    return true;
  }

  /// Whether the modifiers currently held match [binding], resolving the
  /// primary command modifier the same way the keybinding layer does (⌘ on
  /// macOS, Ctrl elsewhere).
  bool _chordModifiersMatch(Keybinding binding) {
    final kb = HardwareKeyboard.instance;
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    final cmdHeld = isMac ? kb.isMetaPressed : kb.isControlPressed;
    if (binding.meta != cmdHeld) {
      return false;
    }
    if (binding.shift != kb.isShiftPressed) {
      return false;
    }
    if (binding.alt != kb.isAltPressed) {
      return false;
    }
    // Literal Ctrl only applies on macOS (elsewhere Ctrl is the command modifier).
    if (isMac && binding.control && !kb.isControlPressed) {
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final status = ref.watch(voiceModelStatusSnapshotProvider).asData?.value;
    _enabled = status?.status == ModelLifecycleStatus.installed;
    _holdMode = ref.watch(dictationHoldToTalkProvider);
    final dictation = ref.watch(dictationControllerProvider);

    // Side-effect: forward this session's finalized-window updates to the
    // composer while listening; reset ownership when it ends elsewhere (e.g.
    // the composer force-finalized on send).
    ref.listen<DictationState>(dictationControllerProvider, (prev, next) {
      if (_session != _Session.idle) {
        _announcePhase(l10n, prev, next);
      }
      if (!_sessionActive) {
        return;
      }
      if (next.phase == DictationPhase.listening) {
        if (next.text != (prev?.text ?? '')) {
          widget.onPartial(next.text, isFinal: false);
        }
      } else if (_session == _Session.recording) {
        // idle or error: the session ended without this button stopping it.
        // Hand the field the last words as settled, so nothing stays muted.
        widget.onPartial(prev?.text ?? '', isFinal: true);
        setState(() => _session = _Session.idle);
        _keyboardHold = false;
        _pointerHold = false;
      }
    });

    final binding = KeybindingRegistry.find(dictationPushToTalkCommandId);
    final shortcut = binding?.displayLabel(defaultTargetPlatform) ?? '';

    // Hold-to-talk needs pointer-down/up, which a tap callback cannot see, so
    // the pointer handlers observe raw events around the button. In hold mode
    // a pointer's tap is a no-op (the Listener already started/stopped); any
    // other activation toggles.
    final onPressed = !_enabled
        ? null
        : _holdMode
        ? _onHoldModePressed
        : () => unawaited(_toggle());

    final Widget button;
    switch (_session) {
      case _Session.stopping:
        // The host is settling the last words. Nothing to press: the text
        // lands on its own.
        button = CcTooltip(
          message: l10n.dictationFinalizing,
          child: Semantics(
            label: l10n.dictationFinalizing,
            child: SizedBox.square(
              dimension: switch (widget.size) {
                CcButtonSize.xs => 24,
                CcButtonSize.sm => 32,
                CcButtonSize.md => 40,
                CcButtonSize.lg => 48,
              },
              child: Center(
                child: CcSpinner(size: 16, color: ds.textSecondary),
              ),
            ),
          ),
        );
      case _Session.starting:
      case _Session.recording:
        // The stop control, with the voice's own level as its glyph.
        final levels = ref
            .read(dictationControllerProvider.notifier)
            .voiceLevels;
        button = CcIconButton.custom(
          glyphBuilder: (context, color) =>
              VoiceLevelBars(levels: levels, color: color),
          variant: CcButtonVariant.destructive,
          size: widget.size,
          onPressed: onPressed,
          tooltip: _pointerHold || _keyboardHold
              ? l10n.dictationReleaseToStop
              : l10n.dictationStop(shortcut),
        );
      case _Session.idle:
        final failed = _enabled && dictation.hasError;
        button = CcIconButton(
          icon: AppIcons.mic,
          size: widget.size,
          onPressed: onPressed,
          color: failed ? ds.textErrorPrimary : null,
          tooltip: !_enabled
              ? l10n.dictationUnavailable
              : failed
              ? switch (dictation.errorKind) {
                  DictationErrorKind.micDenied =>
                    l10n.microphonePermissionDenied,
                  _ => l10n.dictationFailedToStart,
                }
              : _holdMode
              ? l10n.dictationHoldToTalkTooltip(shortcut)
              : l10n.dictationStart(shortcut),
        );
    }

    return Listener(
      onPointerDown: _onPointerDown,
      onPointerUp: _onPointerUp,
      onPointerCancel: _onPointerCancel,
      child: button,
    );
  }
}

/// The life of [VoiceButton]'s own dictation session.
enum _Session {
  /// No session of this button's.
  idle,

  /// `start()` is in flight; a stop now is deferred to when it returns.
  starting,

  /// Live and forwarding partials.
  recording,

  /// `stopAndDrain()` is in flight.
  stopping,
}
