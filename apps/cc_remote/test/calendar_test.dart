@TestOn('browser')
library;

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_remote/calendar_providers.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/l10n/phone_widgets_localizations.dart';
import 'package:cc_remote/l10n/remote_locales.dart';
import 'package:cc_remote/screens/calendar_screen.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

CalendarEventDto _event(
  String id,
  DateTime start,
  DateTime end, {
  String status = 'confirmed',
}) => CalendarEventDto(
  id: id,
  accountId: 'account',
  externalEventId: id,
  calendarId: 'primary',
  title: id,
  startTime: start.toUtc().toIso8601String(),
  endTime: end.toUtc().toIso8601String(),
  updatedAt: DateTime.utc(2026).toIso8601String(),
  status: status,
);

void main() {
  group('nextAgendaEvent', () {
    final now = DateTime.utc(2026, 12, 8, 10);

    test('a meeting that has ended is no longer up next', () {
      final ended = _event(
        'standup',
        now.subtract(const Duration(minutes: 45)),
        now.subtract(const Duration(minutes: 15)),
      );
      final later = _event(
        'review',
        now.add(const Duration(hours: 2)),
        now.add(const Duration(hours: 3)),
      );
      expect(nextAgendaEvent([ended, later], now)?.id, 'review');
      expect(nextAgendaEvent([ended], now), isNull);
    });

    test('the meeting under way wins over a later one', () {
      final live = _event(
        'planning',
        now.subtract(const Duration(minutes: 10)),
        now.add(const Duration(minutes: 50)),
      );
      final later = _event(
        'sync',
        now.add(const Duration(minutes: 20)),
        now.add(const Duration(minutes: 30)),
      );
      expect(nextAgendaEvent([later, live], now)?.id, 'planning');
    });

    test('a cancelled meeting is skipped', () {
      final cancelled = _event(
        'cancelled',
        now.add(const Duration(minutes: 5)),
        now.add(const Duration(minutes: 35)),
        status: 'cancelled',
      );
      expect(nextAgendaEvent([cancelled], now), isNull);
    });
  });

  group('agenda clock', () {
    Widget host({required bool onstage}) => ProviderScope(
      overrides: [
        calendarAccountsProvider.overrideWith(
          (ref) => Stream.value(const <CalendarAccountDto>[]),
        ),
        agendaEventsProvider.overrideWith(
          (ref) => Stream.value(const <CalendarEventDto>[]),
        ),
      ],
      child: WidgetsApp(
        color: const Color(0xFFFFFFFF),
        supportedLocales: kSupportedRemoteLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          PhoneWidgetsLocalizationsDelegate(),
        ],
        builder: (context, _) => CcTheme(
          data: CcThemeData.light(),
          child: TickerMode(enabled: onstage, child: const CalendarScreen()),
        ),
      ),
    );

    Future<bool> tickedAfter30s(WidgetTester tester) async {
      await tester.binding.delayed(const Duration(seconds: 31));
      return tester.element(find.byType(CalendarScreen)).dirty;
    }

    testWidgets('ticks while the agenda is on screen', (tester) async {
      await tester.pumpWidget(host(onstage: true));
      await tester.pump();
      expect(await tickedAfter30s(tester), isTrue);
    });

    testWidgets('stops while its tab is offstage, redraws on return', (
      tester,
    ) async {
      await tester.pumpWidget(host(onstage: false));
      await tester.pump();
      expect(await tickedAfter30s(tester), isFalse);

      await tester.pumpWidget(host(onstage: true));
      await tester.pump();
      expect(await tickedAfter30s(tester), isTrue);
    });

    testWidgets('keeps ticking while visible but unfocused', (tester) async {
      await tester.pumpWidget(host(onstage: true));
      await tester.pump();
      // The web engine reports `inactive` when the window merely loses focus.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(await tickedAfter30s(tester), isTrue);
    });

    testWidgets('stops while the app is in the background', (tester) async {
      await tester.pumpWidget(host(onstage: true));
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      await tester.pump();
      expect(await tickedAfter30s(tester), isFalse);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(await tickedAfter30s(tester), isFalse);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      // Coming back redraws at once.
      expect(tester.element(find.byType(CalendarScreen)).dirty, isTrue);
      await tester.pump();
      expect(await tickedAfter30s(tester), isTrue);
    });
  });
}
