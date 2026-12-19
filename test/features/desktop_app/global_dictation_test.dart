import 'dart:async';

import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/core/keybindings/key_stroke.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/core/providers/system_dictation_host_provider.dart';
import 'package:control_center/features/desktop_app/providers/focused_field_insert.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_controller.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_hotkey.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRegistration implements SystemHotkeyRegistration {
  _FakeRegistration(this.hotkey, this.onPressed);

  final SystemHotkey hotkey;
  final VoidCallback onPressed;
  final Completer<bool> answer = Completer<bool>();
  bool disposed = false;

  @override
  Future<bool> get held => answer.future;

  @override
  void dispose() => disposed = true;
}

class _FakeHost implements SystemDictationHost {
  @override
  bool hotkeysSupported = true;

  /// What the system answers a registration with; null leaves it pending.
  bool? answer = true;

  SystemPasteOutcome outcome = SystemPasteOutcome.pasted;
  final List<_FakeRegistration> registrations = [];
  final List<String> pasted = [];
  final List<String> descriptions = [];

  _FakeRegistration get live => registrations.lastWhere((r) => !r.disposed);

  @override
  SystemHotkeyRegistration register(
    SystemHotkey hotkey,
    VoidCallback onPressed, {
    required String description,
  }) {
    descriptions.add(description);
    final registration = _FakeRegistration(hotkey, onPressed);
    final answer = this.answer;
    if (answer != null) {
      registration.answer.complete(answer);
    }
    registrations.add(registration);
    return registration;
  }

  @override
  Future<SystemPasteAccess> pasteAccess() async => SystemPasteAccess.granted;

  @override
  Future<void> requestPasteAccess() async {}

  @override
  Future<SystemPasteOutcome> paste(String text) async {
    pasted.add(text);
    return outcome;
  }
}

/// The shared dictation controller with the microphone and host replaced.
class _FakeDictation extends DictationController {
  bool startSucceeds = true;
  DictationErrorKind failure = DictationErrorKind.startFailed;
  String heard = 'ship it on Friday';
  Completer<void>? gate;
  int starts = 0;
  int stops = 0;
  int cancels = 0;

  @override
  DictationState build() => DictationState.idle;

  @override
  Future<bool> start() async {
    starts++;
    await gate?.future;
    if (!startSucceeds) {
      state = DictationState(phase: DictationPhase.error, errorKind: failure);
      return false;
    }
    state = const DictationState(phase: DictationPhase.listening);
    return true;
  }

  @override
  Future<String> stopAndDrain() async {
    stops++;
    await gate?.future;
    state = DictationState.idle;
    return heard;
  }

  @override
  Future<void> cancel() async {
    cancels++;
    state = DictationState.idle;
  }
}

final SystemHotkey _hotkey = SystemHotkey.fromStroke(
  const KeyStroke(LogicalKeyboardKey.keyD, ctrl: true, alt: true),
)!;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeHost host;
  late _FakeDictation dictation;
  late FocusedFieldInsert inApp;
  late List<String> typedInApp;
  late AppPreferences prefs;

  ProviderContainer container() {
    final container = ProviderContainer(
      overrides: [
        systemDictationHostProvider.overrideWithValue(host),
        dictationControllerProvider.overrideWith(() => dictation),
        appPreferencesProvider.overrideWithValue(prefs),
        focusedFieldInserterProvider.overrideWithValue((text) {
          if (inApp == FocusedFieldInsert.inserted) {
            typedInApp.add(text);
          }
          return inApp;
        }),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  setUp(() {
    host = _FakeHost();
    dictation = _FakeDictation();
    inApp = FocusedFieldInsert.appInBackground;
    typedInApp = [];
    prefs = AppPreferences.inMemory();
  });

  group('the shortcut', () {
    test('nothing is held until one is recorded', () async {
      final c = container();
      expect(
        c.read(globalDictationHotkeyProvider).status,
        GlobalDictationHotkeyStatus.off,
      );
      expect(host.registrations, isEmpty);
    });

    test('recording one holds it, stores it, and survives a restart', () async {
      final c = container();
      c.listen(globalDictationHotkeyProvider, (_, _) {});
      await c.read(globalDictationHotkeyProvider.notifier).set(_hotkey);
      await pumpEventQueue();
      expect(
        c.read(globalDictationHotkeyProvider),
        GlobalDictationHotkeyState(
          hotkey: _hotkey,
          status: GlobalDictationHotkeyStatus.active,
        ),
      );
      expect(prefs.getString(globalDictationHotkeyKey), 'ctrl+alt+d');

      final next = container();
      next.listen(globalDictationHotkeyProvider, (_, _) {});
      await pumpEventQueue();
      expect(
        next.read(globalDictationHotkeyProvider).status,
        GlobalDictationHotkeyStatus.active,
      );
      expect(host.live.hotkey, _hotkey);
    });

    test('a shortcut the system refuses is reported, not dropped', () async {
      host.answer = false;
      final c = container();
      c.listen(globalDictationHotkeyProvider, (_, _) {});
      await c.read(globalDictationHotkeyProvider.notifier).set(_hotkey);
      await pumpEventQueue();
      final state = c.read(globalDictationHotkeyProvider);
      expect(state.status, GlobalDictationHotkeyStatus.taken);
      expect(state.hotkey, _hotkey);
    });

    test('it is pending while the desktop asks, and a late answer for a '
        'replaced shortcut is ignored', () async {
      host.answer = null;
      final c = container();
      c.listen(globalDictationHotkeyProvider, (_, _) {});
      final notifier = c.read(globalDictationHotkeyProvider.notifier);
      await notifier.set(_hotkey);
      expect(
        c.read(globalDictationHotkeyProvider).status,
        GlobalDictationHotkeyStatus.pending,
      );
      final first = host.registrations.single;

      await notifier.set(null);
      expect(first.disposed, isTrue);
      first.answer.complete(true);
      await pumpEventQueue();
      expect(
        c.read(globalDictationHotkeyProvider).status,
        GlobalDictationHotkeyStatus.off,
      );
    });

    test('replacing it gives the old one back', () async {
      final c = container();
      c.listen(globalDictationHotkeyProvider, (_, _) {});
      final notifier = c.read(globalDictationHotkeyProvider.notifier);
      await notifier.set(_hotkey);
      final first = host.live;
      await notifier.set(
        SystemHotkey.fromStroke(const KeyStroke(LogicalKeyboardKey.f13)),
      );
      expect(first.disposed, isTrue);
      expect(host.live.hotkey.accelerator, 'f13');
    });

    test('a build that cannot hold shortcuts says so', () async {
      host.hotkeysSupported = false;
      prefs = AppPreferences.inMemory({globalDictationHotkeyKey: 'ctrl+alt+d'});
      final c = container();
      expect(
        c.read(globalDictationHotkeyProvider).status,
        GlobalDictationHotkeyStatus.unsupported,
      );
      expect(host.registrations, isEmpty);
    });

    test('pressing it starts a dictation, pressing again pastes it into the '
        'app in front', () async {
      final c = container();
      c.listen(globalDictationHotkeyProvider, (_, _) {});
      c.listen(globalDictationControllerProvider, (_, _) {});
      await c.read(globalDictationHotkeyProvider.notifier).set(_hotkey);

      host.live.onPressed();
      await pumpEventQueue();
      expect(
        c.read(globalDictationControllerProvider).phase,
        GlobalDictationPhase.listening,
      );
      expect(dictation.starts, 1);
      expect(host.descriptions.last, 'Dictate anywhere');

      // A held key repeats: those are not a second press.
      host.live.onPressed();
      host.live.onPressed();
      await pumpEventQueue();
      expect(dictation.stops, 0);

      await Future<void>.delayed(const Duration(milliseconds: 400));
      host.live.onPressed();
      await pumpEventQueue();
      expect(host.pasted, ['ship it on Friday']);
      expect(
        c.read(globalDictationControllerProvider).phase,
        GlobalDictationPhase.inserted,
      );
    });
  });

  group('a session', () {
    GlobalDictationController start(ProviderContainer c) {
      c.listen(globalDictationControllerProvider, (_, _) {});
      return c.read(globalDictationControllerProvider.notifier);
    }

    GlobalDictationPhase phase(ProviderContainer c) =>
        c.read(globalDictationControllerProvider).phase;

    test('the window opens before the microphone has answered', () async {
      dictation.gate = Completer<void>();
      final c = container();
      final controller = start(c);
      unawaited(controller.start());
      expect(phase(c), GlobalDictationPhase.listening);
      expect(c.read(globalDictationControllerProvider).visible, isTrue);
      dictation.gate!.complete();
    });

    test(
      'while the last words settle it says so, and a press is ignored',
      () async {
        final c = container();
        final controller = start(c);
        await controller.start();
        dictation.gate = Completer<void>();
        unawaited(controller.finish());
        expect(phase(c), GlobalDictationPhase.finalizing);
        controller.toggle();
        expect(dictation.starts, 1);
        expect(dictation.stops, 1);
        dictation.gate!.complete();
        await pumpEventQueue();
        expect(phase(c), GlobalDictationPhase.inserted);
      },
    );

    test('with the caret in one of this app\'s own fields the text is typed '
        'there, with no clipboard and no keystroke', () async {
      inApp = FocusedFieldInsert.inserted;
      final c = container();
      final controller = start(c);
      await controller.start();
      await controller.finish();
      expect(typedInApp, ['ship it on Friday']);
      expect(host.pasted, isEmpty);
      expect(phase(c), GlobalDictationPhase.inserted);
    });

    test(
      'with this app in front and no field to type in, the text is copied',
      () async {
        String? clipboard;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (call) async {
              if (call.method == 'Clipboard.setData') {
                clipboard = (call.arguments as Map)['text'] as String?;
              }
              return null;
            });
        addTearDown(
          () => TestDefaultBinaryMessengerBinding
              .instance
              .defaultBinaryMessenger
              .setMockMethodCallHandler(SystemChannels.platform, null),
        );
        inApp = FocusedFieldInsert.noField;
        final c = container();
        final controller = start(c);
        await controller.start();
        await controller.finish();
        expect(clipboard, 'ship it on Friday');
        expect(host.pasted, isEmpty);
        expect(phase(c), GlobalDictationPhase.copied);
      },
    );

    test('where the keystroke cannot be sent the window says copied', () async {
      host.outcome = SystemPasteOutcome.copied;
      final c = container();
      final controller = start(c);
      await controller.start();
      await controller.finish();
      expect(host.pasted, ['ship it on Friday']);
      expect(phase(c), GlobalDictationPhase.copied);
    });

    test('silence inserts nothing', () async {
      dictation.heard = '   ';
      final c = container();
      final controller = start(c);
      await controller.start();
      await controller.finish();
      expect(host.pasted, isEmpty);
      expect(phase(c), GlobalDictationPhase.nothingHeard);
    });

    test('a microphone that is refused is reported with its reason', () async {
      dictation
        ..startSucceeds = false
        ..failure = DictationErrorKind.micDenied;
      final c = container();
      final controller = start(c);
      await controller.start();
      final state = c.read(globalDictationControllerProvider);
      expect(state.phase, GlobalDictationPhase.failed);
      expect(state.error, DictationErrorKind.micDenied);
    });

    test('cancel drops the words: nothing is inserted, even by a stop that '
        'was already under way', () async {
      final c = container();
      final controller = start(c);
      await controller.start();
      dictation.gate = Completer<void>();
      unawaited(controller.finish());
      await controller.cancel();
      expect(phase(c), GlobalDictationPhase.hidden);
      expect(dictation.cancels, 1);
      dictation.gate!.complete();
      await pumpEventQueue();
      expect(host.pasted, isEmpty);
      expect(phase(c), GlobalDictationPhase.hidden);
    });

    test('a session the host ends by itself stops saying it listens', () async {
      final c = container();
      final controller = start(c);
      await controller.start();
      // Not through this controller: the shared session just ends.
      await c.read(dictationControllerProvider.notifier).cancel();
      final state = c.read(globalDictationControllerProvider);
      expect(state.phase, GlobalDictationPhase.failed);
      expect(host.pasted, isEmpty);
    });

    test(
      'a dictation already running in the composer keeps the microphone',
      () async {
        final c = container();
        final controller = start(c);
        await c.read(dictationControllerProvider.notifier).start();
        await controller.start();
        expect(phase(c), GlobalDictationPhase.hidden);
        expect(dictation.starts, 1);
      },
    );

    test('the result closes the window by itself, and a new press during it '
        'starts over', () {
      fakeAsync((async) {
        final c = container();
        final controller = start(c);
        unawaited(controller.start());
        async.flushMicrotasks();
        unawaited(controller.finish());
        async.flushMicrotasks();
        expect(phase(c), GlobalDictationPhase.inserted);
        async.elapse(GlobalDictationController.insertedLinger);
        expect(phase(c), GlobalDictationPhase.hidden);

        host.outcome = SystemPasteOutcome.copied;
        unawaited(controller.start());
        async.flushMicrotasks();
        unawaited(controller.finish());
        async.flushMicrotasks();
        expect(phase(c), GlobalDictationPhase.copied);
        controller.toggle();
        async.flushMicrotasks();
        expect(phase(c), GlobalDictationPhase.listening);
        // The earlier result's timer must not close the new session.
        async.elapse(GlobalDictationController.messageLinger * 2);
        expect(phase(c), GlobalDictationPhase.listening);
      });
    });
  });
}
