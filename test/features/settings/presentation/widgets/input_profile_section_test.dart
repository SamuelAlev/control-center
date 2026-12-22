import 'package:cc_domain/features/meetings/domain/value_objects/voice_input_processing.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/infrastructure/audio/voice_input_profile_settings.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/user/input_profile_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

void main() {
  late ProviderContainer container;

  Future<void> pump(WidgetTester tester, {TextDirection? textDirection}) async {
    container = ProviderContainer(
      overrides: [
        appPreferencesProvider.overrideWithValue(AppPreferences.inMemory()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: testWrap(
          const SingleChildScrollView(child: InputProfileSection()),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  List<CcSwitch> switches(WidgetTester tester) =>
      tester.widgetList<CcSwitch>(find.byType(CcSwitch)).toList();

  testWidgets('voice isolation is selected, with both switches on and inert', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Input profile'), findsOneWidget);
    expect(find.text('Voice isolation'), findsOneWidget);
    expect(find.text('Studio'), findsOneWidget);
    expect(find.text('Custom'), findsOneWidget);
    for (final s in switches(tester)) {
      expect(s.value, isTrue);
      expect(s.onChanged, isNull);
    }
  });

  testWidgets('studio shows both switches off', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Studio'));
    await tester.pumpAndSettle();

    expect(
      container.read(voiceInputProfileProvider).profile,
      VoiceInputProfile.studio,
    );
    for (final s in switches(tester)) {
      expect(s.value, isFalse);
      expect(s.onChanged, isNull);
    }
  });

  testWidgets('custom unlocks the switches', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();
    expect(switches(tester).every((s) => s.onChanged != null), isTrue);

    await tester.tap(find.byType(CcSwitch).last);
    await tester.pumpAndSettle();

    expect(
      container.read(voiceInputProcessingProvider),
      const VoiceInputProcessing(
        echoCancellation: true,
        noiseSuppression: false,
      ),
    );
  });

  testWidgets('lays out right to left', (tester) async {
    await pump(tester, textDirection: TextDirection.rtl);

    final radio = tester.getCenter(
      find.byType(CcRadio<VoiceInputProfile>).first,
    );
    final title = tester.getCenter(find.text('Voice isolation'));
    expect(radio.dx, greaterThan(title.dx));
    expect(tester.takeException(), isNull);
  });
}
