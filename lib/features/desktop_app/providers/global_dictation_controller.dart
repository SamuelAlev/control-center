import 'dart:async';

import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/core/providers/system_dictation_host_provider.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/features/desktop_app/providers/focused_field_insert.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Where a "dictate anywhere" session is.
enum GlobalDictationPhase {
  /// No session; the floating window is closed.
  hidden,

  /// The microphone is live and words are arriving.
  listening,

  /// Stopped; the last words are settling before they are inserted.
  finalizing,

  /// The text was typed where the caret was.
  inserted,

  /// The text could not be typed; it is on the clipboard.
  copied,

  /// The session ended with no words.
  nothingHeard,

  /// The session could not start (see [GlobalDictationState.error]).
  failed,
}

/// The state the floating dictation window renders.
@immutable
class GlobalDictationState {
  /// Creates a [GlobalDictationState].
  const GlobalDictationState({
    this.phase = GlobalDictationPhase.hidden,
    this.startedAt,
    this.error = DictationErrorKind.none,
  });

  /// Where the session is.
  final GlobalDictationPhase phase;

  /// When the microphone was asked for; the window counts up from it.
  final DateTime? startedAt;

  /// Why the session failed, when [phase] is [GlobalDictationPhase.failed].
  final DictationErrorKind error;

  /// Whether the floating window is on screen.
  bool get visible => phase != GlobalDictationPhase.hidden;

  @override
  bool operator ==(Object other) =>
      other is GlobalDictationState &&
      other.phase == phase &&
      other.startedAt == startedAt &&
      other.error == error;

  @override
  int get hashCode => Object.hash(phase, startedAt, error);
}

/// Dictation started by the system-wide shortcut, from anywhere: it opens the
/// floating window, listens, and on the second press puts the text where the
/// caret is, in this app or in whichever app is in front.
///
/// It drives the one [DictationController] the composer and the document
/// editor use, so a dictation already running there is left alone: the
/// shortcut does nothing until it ends.
final globalDictationControllerProvider =
    NotifierProvider<GlobalDictationController, GlobalDictationState>(
      GlobalDictationController.new,
    );

/// Notifier for [globalDictationControllerProvider].
class GlobalDictationController extends Notifier<GlobalDictationState> {
  static const String _tag = 'GlobalDictation';

  /// How long "Inserted" stays up: a glance, since the text is already there.
  static const Duration insertedLinger = Duration(milliseconds: 900);

  /// How long a message that asks something of the person stays up.
  static const Duration messageLinger = Duration(milliseconds: 2800);

  Timer? _hide;

  /// Counts sessions, so an answer that arrives for a cancelled one is
  /// dropped instead of landing on the next.
  int _session = 0;

  @override
  GlobalDictationState build() {
    ref
      ..onDispose(() => _hide?.cancel())
      // The shared session can end without this controller ending it (the
      // host stops it, the connection drops). The window must not go on
      // saying it listens.
      ..listen(dictationControllerProvider, (previous, next) {
        if (state.phase == GlobalDictationPhase.listening &&
            (previous?.isListening ?? false) &&
            !next.isListening) {
          _session++;
          _settle(
            const GlobalDictationState(
              phase: GlobalDictationPhase.failed,
              error: DictationErrorKind.startFailed,
            ),
            messageLinger,
          );
        }
      });
    return const GlobalDictationState();
  }

  /// The shortcut: starts a session, or ends the one that is listening.
  void toggle() {
    switch (state.phase) {
      case GlobalDictationPhase.listening:
        unawaited(finish());
      case GlobalDictationPhase.finalizing:
        break;
      case GlobalDictationPhase.hidden ||
          GlobalDictationPhase.inserted ||
          GlobalDictationPhase.copied ||
          GlobalDictationPhase.nothingHeard ||
          GlobalDictationPhase.failed:
        unawaited(start());
    }
  }

  /// Opens the window and the microphone.
  Future<void> start() async {
    if (state.phase == GlobalDictationPhase.listening ||
        state.phase == GlobalDictationPhase.finalizing) {
      return;
    }
    if (ref.read(dictationControllerProvider).isListening) {
      // The composer or a document is dictating; that session keeps the mic.
      AppLog.i(_tag, 'ignored: another dictation holds the microphone');
      return;
    }
    _hide?.cancel();
    final session = ++_session;
    // Shown before the microphone answers: the press is acknowledged at once.
    state = GlobalDictationState(
      phase: GlobalDictationPhase.listening,
      startedAt: DateTime.now(),
    );
    final started = await ref
        .read(dictationControllerProvider.notifier)
        .start();
    if (session != _session) {
      return;
    }
    AppLog.i(_tag, started ? 'listening' : 'the microphone did not start');
    if (!started) {
      final error = ref.read(dictationControllerProvider).errorKind;
      _settle(
        GlobalDictationState(
          phase: GlobalDictationPhase.failed,
          error: error == DictationErrorKind.none
              ? DictationErrorKind.startFailed
              : error,
        ),
        messageLinger,
      );
    }
  }

  /// Stops listening, waits for the last words, and inserts the text.
  Future<void> finish() async {
    if (state.phase != GlobalDictationPhase.listening) {
      return;
    }
    final session = _session;
    state = GlobalDictationState(
      phase: GlobalDictationPhase.finalizing,
      startedAt: state.startedAt,
    );
    final text =
        (await ref.read(dictationControllerProvider.notifier).stopAndDrain())
            .trim();
    if (session != _session) {
      return;
    }
    AppLog.i(_tag, 'heard ${text.length} characters');
    if (text.isEmpty) {
      _settle(
        const GlobalDictationState(phase: GlobalDictationPhase.nothingHeard),
        messageLinger,
      );
      return;
    }
    final inserted = await _deliver(text);
    if (session != _session) {
      return;
    }
    _settle(
      GlobalDictationState(
        phase: inserted
            ? GlobalDictationPhase.inserted
            : GlobalDictationPhase.copied,
      ),
      inserted ? insertedLinger : messageLinger,
    );
  }

  /// Whether [text] was typed at a caret (false: it is on the clipboard).
  Future<bool> _deliver(String text) async {
    final target = ref.read(focusedFieldInserterProvider)(text);
    AppLog.i(_tag, 'insert target: ${target.name}');
    switch (target) {
      case FocusedFieldInsert.inserted:
        return true;
      case FocusedFieldInsert.noField:
        // This app is in front with nowhere to type: a paste keystroke would
        // land on nothing, so keep the words where they can be fetched.
        await Clipboard.setData(ClipboardData(text: text));
        return false;
      case FocusedFieldInsert.appInBackground:
        final outcome = await ref.read(systemDictationHostProvider).paste(text);
        AppLog.i(_tag, 'paste: ${outcome.name}');
        return outcome == SystemPasteOutcome.pasted;
    }
  }

  /// Drops the session and closes the window; nothing is inserted.
  Future<void> cancel() async {
    _hide?.cancel();
    final live =
        state.phase == GlobalDictationPhase.listening ||
        state.phase == GlobalDictationPhase.finalizing;
    _session++;
    state = const GlobalDictationState();
    if (live) {
      await ref.read(dictationControllerProvider.notifier).cancel();
    }
  }

  void _settle(GlobalDictationState next, Duration linger) {
    state = next;
    _hide?.cancel();
    final session = _session;
    _hide = Timer(linger, () {
      if (session == _session && state == next) {
        state = const GlobalDictationState();
      }
    });
  }
}
