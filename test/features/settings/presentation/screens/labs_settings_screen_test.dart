import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/presentation/screens/labs_settings_screen.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

class _Flag extends Notifier<bool> {
  @override
  bool build() => false;

  void set({required bool enabled}) => state = enabled;
}

final _flagProvider = NotifierProvider<_Flag, bool>(_Flag.new);

/// You → Labs lists every feature that can be tried early, and says so
/// plainly when there is none.
void main() {
  Future<ProviderContainer> pump(
    WidgetTester tester,
    SettingsRegistry registry,
  ) async {
    tester.view
      ..physicalSize = const Size(1200, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [settingsRegistryProvider.overrideWithValue(registry)],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: testWrap(const LabsSettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('says there is nothing to try when no feature registered', (
    tester,
  ) async {
    await pump(tester, const SettingsRegistry());
    expect(find.text('Labs'), findsOneWidget);
    expect(find.text('Nothing to try right now'), findsOneWidget);
    expect(find.byType(CcSwitch), findsNothing);
  });

  testWidgets('a registered feature gets its stage, its consequences and a '
      'switch', (tester) async {
    final container = await pump(
      tester,
      SettingsRegistry(
        labs: [
          SettingsLabsEntry(
            id: 'test.split-view',
            stage: SettingsLabsStage.beta,
            title: (_) => 'Split view',
            description: (_) =>
                'Two conversations side by side. While off, a split you '
                'saved opens as two tabs.',
            watch: (ref) => ref.watch(_flagProvider),
            set: (ref, {required enabled}) =>
                ref.read(_flagProvider.notifier).set(enabled: enabled),
          ),
        ],
      ),
    );
    expect(find.text('Nothing to try right now'), findsNothing);
    expect(find.text('Split view'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
    expect(find.textContaining('While off'), findsOneWidget);

    expect(container.read(_flagProvider), isFalse);
    await tester.tap(find.byType(CcSwitch));
    await tester.pumpAndSettle();
    expect(container.read(_flagProvider), isTrue);
  });

  test('the app ships no unfinished feature today', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    // When this fails a feature registered a Labs entry: the manual's Labs
    // page must list it and say what happens while it is off.
    expect(container.read(settingsRegistryProvider).labs, isEmpty);
  });
}
