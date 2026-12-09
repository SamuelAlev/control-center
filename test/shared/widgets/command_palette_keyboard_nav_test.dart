import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/keybindings/keybinding_dispatcher.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/command_palette.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Regression coverage for arrow-key navigation in the command palette.
///
/// The palette used to drive selection from a global `HardwareKeyboard`
/// handler. That broke in the real app because `KeybindingDispatcher`'s macOS
/// ghost-input workaround calls `HardwareKeyboard.clearState()` when a text
/// field focuses — and `clearState()` removes *every* registered handler,
/// including the palette's. Navigation is now driven through the focus tree
/// (Shortcuts/Actions), which `clearState()` does not touch.
///
/// These tests instantiate a live dispatcher (observing focus) so the
/// regression is actually exercised; without it the bug is invisible.

List<CommandItem> Function(BuildContext, WidgetRef) _builder(
  List<CommandItem> commands,
) =>
    (_, _) => commands;

List<CommandItem> _testCommands(int count) {
  return List.generate(
    count,
    (i) => CommandItem(
      id: 'cmd-$i',
      label: 'Command ${i + 1}',
      icon: AppIcons.star,
      category: 'Tools',
      onExecute: () {},
    ),
  );
}

/// The index of the currently-selected row, read from which cornerDownLeft
/// icon is rendered opaque (selected rows colour it; others are transparent).
int? _selectedRowIndex(WidgetTester tester) {
  final icons = tester
      .widgetList<Icon>(find.byIcon(AppIcons.cornerDownLeft))
      .toList();
  for (var i = 0; i < icons.length; i++) {
    if (icons[i].color != null && icons[i].color != Colors.transparent) {
      return i;
    }
  }
  return null;
}

void main() {
  late AppPreferences prefs;

  setUp(() async {
    prefs = AppPreferences.inMemory();
  });

  Widget wrap(Widget child) {
    return ProviderScope(
      overrides: [
        appPreferencesProvider.overrideWithValue(prefs),
        codeFontFamilyProvider.overrideWithValue('Fira Code'),
      ],
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CcTheme(
          data: CcThemeData.light(),
          child: Scaffold(body: child),
        ),
      ),
    );
  }

  Future<void> openPalette(
    WidgetTester tester,
    List<CommandItem> commands,
  ) async {
    await tester.pumpWidget(
      wrap(
        Builder(
          builder: (context) => CcButton(
            onPressed: () => showCommandPalette(context, _builder(commands)),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle(const Duration(seconds: 1));
  }

  testWidgets('arrow keys move selection while the search field is focused', (
    tester,
  ) async {
    // A live dispatcher observing focus calls HardwareKeyboard.clearState()
    // when the search field focuses — the condition that broke the old
    // global-handler implementation.
    final dispatcher = KeybindingDispatcher();
    addTearDown(dispatcher.dispose);

    await openPalette(tester, _testCommands(5));

    expect(_selectedRowIndex(tester), 0, reason: 'starts on first row');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(_selectedRowIndex(tester), 1, reason: 'arrow down -> row 1');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(_selectedRowIndex(tester), 2, reason: 'arrow down -> row 2');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(_selectedRowIndex(tester), 1, reason: 'arrow up -> row 1');
  });

  testWidgets('arrow up from the first row wraps to the last', (tester) async {
    final dispatcher = KeybindingDispatcher();
    addTearDown(dispatcher.dispose);

    await openPalette(tester, _testCommands(5));

    expect(_selectedRowIndex(tester), 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(_selectedRowIndex(tester), 4, reason: 'wraps to last row');
  });

  testWidgets('Enter after the list shrinks under the selection runs the '
      'last command instead of throwing', (tester) async {
    final dispatcher = KeybindingDispatcher();
    addTearDown(dispatcher.dispose);
    final container = ProviderContainer(
      overrides: [
        appPreferencesProvider.overrideWithValue(prefs),
        codeFontFamilyProvider.overrideWithValue('Fira Code'),
      ],
    );
    addTearDown(container.dispose);
    final executed = <String>[];
    List<CommandItem> commands(int count) => List.generate(
      count,
      (i) => CommandItem(
        id: 'cmd-$i',
        label: 'Command ${i + 1}',
        icon: AppIcons.star,
        category: 'Tools',
        onExecute: () => executed.add('cmd-$i'),
      ),
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: Builder(
                builder: (context) => CcButton(
                  onPressed: () => showCommandPalette(
                    context,
                    (_, ref) => commands(ref.watch(_commandCount)),
                  ),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    for (var i = 0; i < 4; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle(const Duration(seconds: 1));
    }
    expect(_selectedRowIndex(tester), 4);

    // A watched source emits fewer commands while the palette is open.
    container.read(_commandCount.notifier).set(2);
    await tester.pumpAndSettle(const Duration(seconds: 1));

    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(executed, ['cmd-1']);
  });
}

class _CommandCount extends Notifier<int> {
  @override
  int build() => 5;

  void set(int value) => state = value;
}

final _commandCount = NotifierProvider<_CommandCount, int>(_CommandCount.new);
