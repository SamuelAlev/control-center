import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/constants/app_log_level.dart';
import 'package:control_center/core/providers/app_log_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/core/storage/app_log_preferences.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/logging_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

void main() {
  testWidgets('leaving the page while a level saves throws nothing', (
    tester,
  ) async {
    final prefs = _SlowLogPreferences(AppPreferences.inMemory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appLogPreferencesProvider.overrideWithValue(prefs)],
        child: testWrap(const SingleChildScrollView(child: LoggingSection())),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(CcTappable).at(1));
    await tester.pump();
    await tester.pumpWidget(const SizedBox());

    prefs.release.complete();
    await tester.pump();

    expect(prefs.saved, [AppLogLevel.values[1]]);
    expect(tester.takeException(), isNull);
  });
}

class _SlowLogPreferences extends AppLogPreferences {
  _SlowLogPreferences(super.prefs);

  final Completer<void> release = Completer<void>();
  final List<AppLogLevel> saved = [];

  @override
  AppLogLevel get logLevel => AppLogLevel.none;

  @override
  Future<void> setLogLevel(AppLogLevel value) async {
    saved.add(value);
    await release.future;
  }
}
